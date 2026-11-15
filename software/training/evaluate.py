"""Evaluate saved gesture SNN checkpoints on a dataset split."""

import argparse
import csv
from pathlib import Path

import torch
from torch.utils.data import DataLoader

from software.training.dataset import prepare_datasets
from software.training.encoder.rate_encoder import rate_encode
from software.training.models.gesture_snn import GestureSNN


METHODS = (
    "bernoulli",
    "deterministic_even",
    "deterministic_early",
    "deterministic_late",
    "deterministic_random",
    "deterministic_phase",
)


def find_run(root, method, steps, seed):
    """Find the most recently modified checkpoint for an encoder."""

    prefix = f"{method}_T{steps}_seed{seed}"
    candidates = []

    for folder in root.iterdir():

        if not folder.is_dir():
            continue

        if not folder.name.startswith(prefix):
            continue

        suffix = folder.name[len(prefix):]

        valid_name = (
            suffix == ""
            or (
                suffix.startswith("_run")
                and suffix[4:].isdigit()
            )
        )

        if not valid_name:
            continue

        checkpoint = folder / "checkpoints" / "best.pt"

        if checkpoint.is_file():
            candidates.append(checkpoint)

    if not candidates:
        return None

    return max(
        candidates,
        key=lambda path: path.stat().st_mtime
    )


def encode(images, method, steps):
    """Encode image intensities into spike trains."""

    if method == "bernoulli":
        return rate_encode(
            images,
            num_steps=steps,
            mode="bernoulli",
        )

    distribution = method.removeprefix("deterministic_")

    return rate_encode(
        images,
        num_steps=steps,
        mode="deterministic",
        distribution=distribution,
    )


def evaluate(checkpoint_path, split, batch_size, repeats, device):
    """Load a trained SNN and evaluate its predictions."""

    # ---------------------------------------------------------
    # Load checkpoint
    # ---------------------------------------------------------

    checkpoint = torch.load(
        checkpoint_path,
        map_location="cpu",
        weights_only=True,
    )

    config = checkpoint["config"]

    method = checkpoint["encoding"]
    steps = int(config["num_steps"])

    # ---------------------------------------------------------
    # Reconstruct the original dataset split
    # ---------------------------------------------------------

    data = prepare_datasets(
        data_root=config.get("data_root", "data/processed"),
        validation_root=config.get("validation_root"),
        test_root=config.get("test_root"),
        validation_fraction=(
            0.0
            if config.get("validation_root")
            else config.get("validation_fraction", 0.2)
        ),
        test_fraction=(
            0.0
            if config.get("test_root")
            else config.get("test_fraction", 0.0)
        ),
        seed=int(config.get("seed", 42)),
    )

    # Verify that the class mapping matches training.
    if (
        data.classes != checkpoint["classes"]
        or data.class_to_idx != checkpoint["class_to_idx"]
    ):
        raise ValueError(
            "Dataset class mapping differs from checkpoint."
        )

    if data.split_indices != checkpoint["split_indices"]:
        raise ValueError(
            "Dataset split indices differ from training."
        )

    dataset = getattr(data, split)

    if dataset is None or len(dataset) == 0:
        raise ValueError(
            f"No images available in the '{split}' split."
        )

    # ---------------------------------------------------------
    # Reconstruct the SNN architecture
    # ---------------------------------------------------------

    model = GestureSNN(
        num_classes=len(data.classes)
    ).to(device)

    # Initialize the lazy input layer before loading weights.
    example, _ = dataset[0]

    with torch.no_grad():
        model(
            torch.zeros(
                1,
                1,
                example.numel(),
                device=device,
            )
        )

    # Load trained parameters.
    model.load_state_dict(
        checkpoint["model_state_dict"]
    )

    model.eval()

    # ---------------------------------------------------------
    # Data loader
    # ---------------------------------------------------------

    loader = DataLoader(
        dataset,
        batch_size=batch_size,
        shuffle=False,
    )

    # ---------------------------------------------------------
    # Evaluation statistics
    # ---------------------------------------------------------

    num_classes = len(data.classes)

    confusion = torch.zeros(
        num_classes,
        num_classes,
        dtype=torch.int64,
    )

    total = 0
    correct = 0
    silent = 0
    tied = 0

    spike_total = 0.0

    # ---------------------------------------------------------
    # Inference
    # ---------------------------------------------------------

    with torch.no_grad():

        for _ in range(repeats):

            for images, labels in loader:

                images = images.flatten(
                    start_dim=1
                ).to(device)

                spikes = encode(
                    images,
                    method,
                    steps,
                )

                # SNN forward propagation.
                outputs = model(spikes)

                # Count output spikes across time.
                counts = outputs.sum(dim=0)

                # Predict the class with the most spikes.
                predictions = counts.argmax(
                    dim=1
                ).cpu()

                # Identify samples with no output spikes.
                silent += int(
                    (counts.sum(dim=1) == 0)
                    .sum()
                    .item()
                )

                # Identify ties between output neurons.
                max_counts = counts.max(
                    dim=1,
                    keepdim=True,
                ).values

                tied += int(
                    (counts == max_counts)
                    .sum(dim=1)
                    .gt(1)
                    .sum()
                    .item()
                )

                spike_total += float(
                    counts.sum().item()
                )

                labels = labels.cpu()

                total += labels.numel()

                correct += int(
                    (predictions == labels)
                    .sum()
                    .item()
                )

                # Update confusion matrix.
                for actual, predicted in zip(
                    labels.tolist(),
                    predictions.tolist(),
                ):
                    confusion[actual, predicted] += 1

    # ---------------------------------------------------------
    # Return evaluation results
    # ---------------------------------------------------------

    summary = {
        "encoding": method,
        "checkpoint": str(checkpoint_path),
        "epoch": checkpoint["epoch"],
        "split": split,
        "images": len(dataset),
        "repeats": repeats,
        "accuracy": correct / total,
        "silent_fraction": silent / total,
        "tie_fraction": tied / total,
        "mean_output_spikes": spike_total / total,
    }

    return summary, confusion, data.classes


def main():

    # ---------------------------------------------------------
    # CLI
    # ---------------------------------------------------------

    parser = argparse.ArgumentParser(
        description="Evaluate trained SNN models."
    )

    parser.add_argument(
        "--encoding",
        choices=(*METHODS, "all"),
        default="all",
    )

    parser.add_argument(
        "--split",
        choices=("train", "validation", "test"),
        default="validation",
    )

    parser.add_argument(
        "--input-dir",
        default="outputs/training",
    )

    parser.add_argument(
        "--output-dir",
        default="outputs/evaluation",
    )

    parser.add_argument(
        "--steps",
        type=int,
        default=20,
    )

    parser.add_argument(
        "--seed",
        type=int,
        default=42,
    )

    parser.add_argument(
        "--batch-size",
        type=int,
        default=8,
    )

    parser.add_argument(
        "--repeats",
        type=int,
        default=1,
        help="Repeat evaluation for stochastic encoders.",
    )

    args = parser.parse_args()

    if args.batch_size < 1 or args.repeats < 1:
        parser.error(
            "Batch size and repeats must be positive."
        )

    # ---------------------------------------------------------
    # Directories
    # ---------------------------------------------------------

    root = Path(args.input_dir)

    if not root.is_dir():
        parser.error(
            f"Training directory not found: {root}"
        )

    output_dir = Path(args.output_dir)

    output_dir.mkdir(
        parents=True,
        exist_ok=True,
    )

    # ---------------------------------------------------------
    # Device
    # ---------------------------------------------------------

    torch.manual_seed(args.seed)

    # TEMPORARY: CPU used because MPS crashes on this Mac.
    device = torch.device("cpu")

    # TODO: Restore automatic device selection when MPS works.
    #
    # if torch.cuda.is_available():
    #     device = torch.device("cuda")
    # elif torch.backends.mps.is_available():
    #     device = torch.device("mps")
    # else:
    #     device = torch.device("cpu")

    # ---------------------------------------------------------
    # Evaluate selected encoders
    # ---------------------------------------------------------

    methods = (
        METHODS
        if args.encoding == "all"
        else (args.encoding,)
    )

    summaries = []

    for method in methods:

        checkpoint_path = find_run(
            root,
            method,
            args.steps,
            args.seed,
        )

        if checkpoint_path is None:
            print(
                f"SKIP {method}: checkpoint not found."
            )
            continue

        try:

            summary, confusion, classes = evaluate(
                checkpoint_path,
                args.split,
                args.batch_size,
                args.repeats,
                device,
            )

        except ValueError as error:

            print(
                f"SKIP {method}: {error}"
            )
            continue

        summaries.append(summary)

        print(
            f"{method:22s} "
            f"accuracy={summary['accuracy']:.1%} "
            f"silent={summary['silent_fraction']:.1%} "
            f"ties={summary['tie_fraction']:.1%} "
            f"spikes/image={summary['mean_output_spikes']:.2f}"
        )

        # Save confusion matrix.
        confusion_path = (
            output_dir / f"{method}_confusion.csv"
        )

        with confusion_path.open(
            "w",
            newline="",
            encoding="utf-8",
        ) as file:

            writer = csv.writer(file)

            writer.writerow(
                ["actual/predicted", *classes]
            )

            for name, row in zip(
                classes,
                confusion.tolist(),
            ):
                writer.writerow(
                    [name, *row]
                )

    # ---------------------------------------------------------
    # Save summary
    # ---------------------------------------------------------

    if not summaries:
        raise SystemExit(
            "No models were evaluated."
        )

    summary_path = output_dir / "summary.csv"

    with summary_path.open(
        "w",
        newline="",
        encoding="utf-8",
    ) as file:

        writer = csv.DictWriter(
            file,
            fieldnames=list(summaries[0]),
        )

        writer.writeheader()
        writer.writerows(summaries)

    print(
        f"\nEvaluation results saved to {output_dir}"
    )


if __name__ == "__main__":
    main()