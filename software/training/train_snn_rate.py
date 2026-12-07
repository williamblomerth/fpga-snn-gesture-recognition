"""Train independent gesture SNN experiments with on-the-fly rate encoding."""

import argparse
import csv
import json
import random
import time
from pathlib import Path

import torch
import snntorch.functional as SF

from software.training.dataset import make_loader, prepare_datasets
from software.training.encoder.rate_encoder import rate_encode
from software.training.models.gesture_snn import GestureSNN


ENCODINGS = (
    "bernoulli",
    "deterministic_even",
    "deterministic_early",
    "deterministic_late",
    "deterministic_random",
    "deterministic_phase",
)

MILESTONES = (50, 60, 70, 80, 90, 100)


def parse_args():
    parser = argparse.ArgumentParser(description=__doc__)

    parser.add_argument(
        "--data-root",
        default="data/processed/tensorflow_rps",
    )

    parser.add_argument("--validation-root", default=None)
    parser.add_argument("--test-root", default=None)

    parser.add_argument("--validation-fraction", type=float, default=0.2)
    parser.add_argument("--test-fraction", type=float, default=0.0)

    parser.add_argument(
        "--encoding",
        choices=(*ENCODINGS, "all"),
        default="bernoulli",
    )

    parser.add_argument("--epochs", type=int, default=100)
    parser.add_argument("--batch-size", type=int, default=32)
    parser.add_argument("--num-steps", type=int, default=20)
    parser.add_argument("--num-workers", type=int, default=0)

    parser.add_argument("--lr", type=float, default=0.001)
    parser.add_argument("--seed", type=int, default=42)
    parser.add_argument("--output-dir", default="outputs/training")

    args = parser.parse_args()

    if args.epochs < 1 or args.batch_size < 1 or args.num_steps < 1:
        parser.error("--epochs, --batch-size, and --num-steps must be positive")

    if args.num_workers < 0 or args.lr <= 0:
        parser.error("--num-workers must be nonnegative and --lr positive")

    return args


def set_seed(seed):
    random.seed(seed)
    torch.manual_seed(seed)

    if torch.cuda.is_available():
        torch.cuda.manual_seed_all(seed)


def encode(images, method, steps):
    """Generate spike trains dynamically for the selected encoding method."""

    if method == "bernoulli":
        return rate_encode(
            images,
            num_steps=steps,
            mode="bernoulli",
        )

    return rate_encode(
        images,
        num_steps=steps,
        mode="deterministic",
        distribution=method.removeprefix("deterministic_"),
    )


def run_epoch(
    model,
    loader,
    criterion,
    device,
    method,
    steps,
    optimizer=None,
):
    """Run one training or validation epoch and collect diagnostics."""

    training = optimizer is not None
    model.train(training)

    totals = {
        "loss": 0.0,
        "correct": 0,
        "samples": 0,
        "input_spikes": 0.0,
        "hidden_spikes": 0.0,
        "output_spikes": 0.0,
        "input_elements": 0,
        "hidden_elements": 0,
        "output_elements": 0,
        "margin_sum": 0.0,
        "grad_norm_sum": 0.0,
        "weight_change_sum": 0.0,
        "updates": 0,
    }

    with torch.set_grad_enabled(training):

        for images, labels in loader:

            images = images.flatten(start_dim=1).to(device)
            labels = labels.to(device)

            # Generate spikes on the fly.
            spikes = encode(images, method, steps)

            # Forward propagation through the SNN.
            outputs, hidden = model(
                spikes,
                return_hidden_spikes=True,
            )

            # Calculate classification loss.
            loss = criterion(outputs, labels).mean()

            if training:

                optimizer.zero_grad(set_to_none=True)

                # Backpropagation through time.
                loss.backward()

                # Measure gradient norm without clipping gradients.
                grad_norm = torch.nn.utils.clip_grad_norm_(
                    model.parameters(),
                    max_norm=float("inf"),
                )

                totals["grad_norm_sum"] += float(grad_norm)

                # Record parameters before the optimizer update.
                before = [
                    p.detach().clone()
                    for p in model.parameters()
                ]

                # Update weights using Adam.
                optimizer.step()

                # Measure average absolute parameter changes.
                weight_change = sum(
                    (p.detach() - old).abs().mean().item()
                    for p, old in zip(model.parameters(), before)
                ) / len(before)

                totals["weight_change_sum"] += weight_change
                totals["updates"] += 1

            # Classification using output spike counts.
            counts = outputs.detach().sum(dim=0)

            predictions = counts.argmax(dim=1)

            correct_counts = counts.gather(
                1,
                labels[:, None],
            ).squeeze(1)

            competing = counts.clone()

            competing.scatter_(
                1,
                labels[:, None],
                float("-inf"),
            )

            if counts.shape[1] > 1:

                margins = (
                    correct_counts
                    - competing.max(dim=1).values
                )

                totals["margin_sum"] += margins.sum().item()

            batch = labels.numel()

            totals["loss"] += loss.detach().item() * batch

            totals["correct"] += (
                predictions == labels
            ).sum().item()

            totals["samples"] += batch

            # Record spike activity across the network.
            for name, tensor in (
                ("input", spikes),
                ("hidden", hidden),
                ("output", outputs),
            ):

                totals[f"{name}_spikes"] += (
                    tensor.detach().sum().item()
                )

                totals[f"{name}_elements"] += tensor.numel()

    n = totals["samples"]

    metrics = {
        "loss": totals["loss"] / n,
        "accuracy": totals["correct"] / n,
        "spike_margin": totals["margin_sum"] / n,
    }

    # Calculate spike density and average spikes per image.
    for name in ("input", "hidden", "output"):

        metrics[f"{name}_density"] = (
            totals[f"{name}_spikes"]
            / totals[f"{name}_elements"]
        )

        metrics[f"{name}_spikes_per_image"] = (
            totals[f"{name}_spikes"] / n
        )

    if training:

        metrics["gradient_norm"] = (
            totals["grad_norm_sum"] / totals["updates"]
        )

        metrics["mean_abs_weight_change"] = (
            totals["weight_change_sum"] / totals["updates"]
        )

    return metrics


def save_checkpoint(
    path,
    model,
    optimizer,
    epoch,
    method,
    args,
    data,
    metrics,
):
    """Save the model, optimizer, configuration, and training state."""

    torch.save(
        {
            "epoch": epoch,
            "encoding": method,
            "model_state_dict": model.state_dict(),
            "optimizer_state_dict": optimizer.state_dict(),
            "classes": data.classes,
            "class_to_idx": data.class_to_idx,
            "split_indices": data.split_indices,
            "config": vars(args),
            "metrics": metrics,
        },
        path,
    )


def train_one(method, args, data, device):
    """Train one encoding method as an independent experiment."""

    # Reset the seed for identical initial model weights.
    set_seed(args.seed)

    train_loader = make_loader(
        data.train,
        batch_size=args.batch_size,
        shuffle=True,
        num_workers=args.num_workers,
        seed=args.seed,
        pin_memory=device.type == "cuda",
    )

    val_loader = make_loader(
        data.validation,
        batch_size=args.batch_size,
        shuffle=False,
        num_workers=args.num_workers,
        seed=args.seed,
        pin_memory=device.type == "cuda",
    )

    # Hidden-layer size is configured in gesture_snn.py.
    model = GestureSNN(
        num_classes=len(data.classes)
    ).to(device)

    # Initialize the automatically inferred input dimension.
    example, _ = data.train[0]

    with torch.no_grad():
        model(
            torch.zeros(
                1,
                1,
                example.numel(),
                device=device,
            )
        )

    optimizer = torch.optim.Adam(
        model.parameters(),
        lr=args.lr,
    )

    criterion = SF.ce_rate_loss()

    # Create a unique directory for this experiment.
    # Include encoding method, epochs, batch size,
    # timesteps, learning rate, and seed.
    root = Path(args.output_dir)

    run_name = (
        f"{method}"
        f"_E{args.epochs}"
        f"_B{args.batch_size}"
        f"_T{args.num_steps}"
        f"_LR{args.lr}"
        f"_seed{args.seed}"
    )

    run_dir = root / run_name

    # Prevent overwriting previous experiments.
    if run_dir.exists():

        index = 2

        while (root / f"{run_name}_run{index}").exists():
            index += 1

        run_dir = root / f"{run_name}_run{index}"

    checkpoint_dir = run_dir / "checkpoints"
    checkpoint_dir.mkdir(parents=True)

    # Save experiment configuration.
    config = {
        **vars(args),
        "active_encoding": method,
        "classes": data.classes,
        "split_indices": data.split_indices,
    }

    (run_dir / "config.json").write_text(
        json.dumps(config, indent=2),
        encoding="utf-8",
    )

    best_accuracy = -1.0
    reached = set()

    history_path = run_dir / "history.csv"
    log_path = run_dir / "training.log"

    with (
        history_path.open(
            "w",
            newline="",
            encoding="utf-8",
        ) as csv_file,
        log_path.open(
            "w",
            encoding="utf-8",
        ) as log_file,
    ):

        writer = None

        for epoch in range(1, args.epochs + 1):

            start = time.perf_counter()

            # Training.
            train = run_epoch(
                model,
                train_loader,
                criterion,
                device,
                method,
                args.num_steps,
                optimizer=optimizer,
            )

            # Validation.
            validation = run_epoch(
                model,
                val_loader,
                criterion,
                device,
                method,
                args.num_steps,
            )

            if device.type == "cuda":
                torch.cuda.synchronize()

            elapsed = time.perf_counter() - start

            # Collect epoch metrics.
            row = {
                "epoch": epoch,
                "encoding": method,
                "seconds": elapsed,
                "images_per_second": len(data.train) / elapsed,
            }

            row.update({
                f"train_{key}": value
                for key, value in train.items()
            })

            row.update({
                f"val_{key}": value
                for key, value in validation.items()
            })

            # Save metrics to CSV.
            if writer is None:

                writer = csv.DictWriter(
                    csv_file,
                    fieldnames=list(row),
                )

                writer.writeheader()

            writer.writerow(row)
            csv_file.flush()

            # Print and save training progress.
            message = (
                f"[{method}] "
                f"Epoch {epoch}/{args.epochs} "
                f"train loss={train['loss']:.4f} "
                f"acc={train['accuracy']:.1%} "
                f"val loss={validation['loss']:.4f} "
                f"acc={validation['accuracy']:.1%} "
                f"densities(in/hid/out)="
                f"{train['input_density']:.3f}/"
                f"{train['hidden_density']:.3f}/"
                f"{train['output_density']:.3f} "
                f"time={elapsed:.1f}s"
            )

            print(message, flush=True)

            log_file.write(message + "\n")
            log_file.flush()

            # Latest checkpoint.
            save_checkpoint(
                checkpoint_dir / "latest.pt",
                model,
                optimizer,
                epoch,
                method,
                args,
                data,
                row,
            )

            # Best validation checkpoint.
            if validation["accuracy"] > best_accuracy:

                best_accuracy = validation["accuracy"]

                save_checkpoint(
                    checkpoint_dir / "best.pt",
                    model,
                    optimizer,
                    epoch,
                    method,
                    args,
                    data,
                    row,
                )

            # Accuracy milestone checkpoints.
            for milestone in MILESTONES:

                if (
                    milestone not in reached
                    and validation["accuracy"] >= milestone / 100
                ):

                    reached.add(milestone)

                    save_checkpoint(
                        checkpoint_dir / f"accuracy_{milestone}.pt",
                        model,
                        optimizer,
                        epoch,
                        method,
                        args,
                        data,
                        row,
                    )

        # Final checkpoint.
        save_checkpoint(
            checkpoint_dir / "final.pt",
            model,
            optimizer,
            args.epochs,
            method,
            args,
            data,
            row,
        )

    print(f"Saved {method} results to {run_dir}")


def main():

    args = parse_args()

    set_seed(args.seed)

    # Load images and create reproducible dataset splits.
    data = prepare_datasets(
        data_root=args.data_root,
        validation_root=args.validation_root,
        test_root=args.test_root,
        validation_fraction=(
            0 if args.validation_root
            else args.validation_fraction
        ),
        test_fraction=(
            0 if args.test_root
            else args.test_fraction
        ),
        seed=args.seed,
    )

    device = torch.device("cpu")

    # Select available hardware.
    # if torch.cuda.is_available():
    #     device = torch.device("cuda")

    # elif torch.backends.mps.is_available():
    #     device = torch.device("mps")

    # else:
    #     device = torch.device("cpu")

    print(
        f"Device={device}; "
        f"classes={data.classes}; "
        f"train={len(data.train)}; "
        f"validation={len(data.validation)}"
    )

    # Each encoding method is trained independently.
    methods = (
        ENCODINGS
        if args.encoding == "all"
        else (args.encoding,)
    )

    for method in methods:

        train_one(
            method,
            args,
            data,
            device,
        )


if __name__ == "__main__":
    main()