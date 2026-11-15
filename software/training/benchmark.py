"""Compare SNN encoder training histories and save plots."""

import argparse
import csv
from pathlib import Path

import matplotlib

matplotlib.use("Agg")

import matplotlib.pyplot as plt


# Encoding methods used during training.
METHODS = (
    "bernoulli",
    "deterministic_even",
    "deterministic_early",
    "deterministic_late",
    "deterministic_random",
    "deterministic_phase",
)


def read_history(path):
    """Read training metrics from a CSV file."""

    with path.open(newline="", encoding="utf-8") as file:
        rows = list(csv.DictReader(file))

    if not rows:
        raise ValueError(f"Empty history: {path}")

    return [
        {
            key: value if key == "encoding" else float(value)
            for key, value in row.items()
        }
        for row in rows
    ]


def main():

    # ---------------------------------------------------------
    # CLI arguments
    # ---------------------------------------------------------

    parser = argparse.ArgumentParser(
        description="Compare SNN encoding methods."
    )

    parser.add_argument(
        "--input-dir",
        default="outputs/training/tensorflow_rps",
        help="Directory containing training results.",
    )

    parser.add_argument(
        "--output-dir",
        default="outputs/benchmark/tensorflow_rps",
        help="Directory for benchmark results.",
    )

    parser.add_argument(
        "--steps",
        type=int,
        default=20,
        help="Number of encoding timesteps used during training.",
    )

    parser.add_argument(
        "--seed",
        type=int,
        default=42,
        help="Random seed used during training.",
    )

    args = parser.parse_args()

    # ---------------------------------------------------------
    # Directories
    # ---------------------------------------------------------

    source = Path(args.input_dir)

    if not source.is_dir():
        parser.error(
            f"Input directory does not exist: {source}"
        )

    output = Path(args.output_dir)
    output.mkdir(parents=True, exist_ok=True)

    # ---------------------------------------------------------
    # Load training histories
    # ---------------------------------------------------------

    histories = {}

    for method in METHODS:

        prefix = f"{method}_T{args.steps}_seed{args.seed}"

        candidates = []

        for folder in source.iterdir():

            suffix = (
                folder.name[len(prefix):]
                if folder.name.startswith(prefix)
                else None
            )

            if suffix is not None and (
                suffix == ""
                or (
                    suffix.startswith("_run")
                    and suffix[4:].isdigit()
                )
            ):

                history = folder / "history.csv"

                if history.is_file():
                    candidates.append(history)

        if not candidates:
            print(f"Missing: {method}")
            continue

        # Select the most recently modified matching run.
        path = max(
            candidates,
            key=lambda p: p.stat().st_mtime
        )

        histories[method] = read_history(path)

        print(
            f"Loaded {method}: {path} "
            f"({len(histories[method])} epochs)"
        )

    if not histories:
        parser.error(
            "No matching history.csv files found."
        )

    # ---------------------------------------------------------
    # Generate comparison summary
    # ---------------------------------------------------------

    summary = []

    for method, rows in histories.items():

        final = rows[-1]

        best = max(
            rows,
            key=lambda r: (
                r["val_accuracy"],
                -r["val_loss"]
            )
        )

        item = {
            "encoding": method,
            "epochs": int(final["epoch"]),
            "final_train_accuracy": final["train_accuracy"],
            "final_val_accuracy": final["val_accuracy"],
            "best_val_accuracy": best["val_accuracy"],
            "best_val_epoch": int(best["epoch"]),
            "final_train_loss": final["train_loss"],
            "final_val_loss": final["val_loss"],
            "final_input_density": final["train_input_density"],
            "final_hidden_density": final["train_hidden_density"],
            "final_output_density": final["train_output_density"],
        }

        # First epoch reaching each validation milestone.
        for threshold in (50, 60, 70, 80, 90, 100):

            item[f"epoch_to_{threshold}pct"] = next(
                (
                    int(row["epoch"])
                    for row in rows
                    if row["val_accuracy"] >= threshold / 100
                ),
                ""
            )

        summary.append(item)

        print(
            f"{method:22s} "
            f"train={final['train_accuracy']:.1%} "
            f"val={final['val_accuracy']:.1%} "
            f"best={best['val_accuracy']:.1%}"
        )

    # Save summary table.
    summary_path = output / "summary.csv"

    with summary_path.open(
        "w",
        newline="",
        encoding="utf-8"
    ) as file:

        writer = csv.DictWriter(
            file,
            fieldnames=summary[0].keys()
        )

        writer.writeheader()
        writer.writerows(summary)

    # ---------------------------------------------------------
    # Plot configurations
    # ---------------------------------------------------------

    plots = {

        "accuracy": (
            ("train_accuracy", "Train"),
            ("val_accuracy", "Validation"),
        ),

        "loss": (
            ("train_loss", "Train"),
            ("val_loss", "Validation"),
        ),

        "input_density": (
            ("train_input_density", "Input"),
        ),

        "hidden_density": (
            ("train_hidden_density", "Hidden"),
        ),

        "output_density": (
            ("train_output_density", "Output"),
        ),

        "gradient_norm": (
            ("train_gradient_norm", "Gradient"),
        ),

        "weight_change": (
            ("train_mean_abs_weight_change", "Weight change"),
        ),
    }

    # ---------------------------------------------------------
    # Generate plots
    # ---------------------------------------------------------

    for title, fields in plots.items():

        fig, ax = plt.subplots(figsize=(10, 6))

        for method, rows in histories.items():

            epochs = [
                row["epoch"]
                for row in rows
            ]

            for key, label in fields:

                if key not in rows[0]:
                    continue

                values = [
                    row[key]
                    for row in rows
                ]

                ax.plot(
                    epochs,
                    values,
                    label=f"{method} ({label})",
                    linestyle=(
                        "--"
                        if label == "Validation"
                        else "-"
                    ),
                )

        ax.set(
            xlabel="Epoch",
            ylabel=title.replace("_", " ").title(),
            title=title.replace("_", " ").title(),
        )

        ax.grid(alpha=0.3)
        ax.legend(fontsize=8)

        fig.tight_layout()

        fig.savefig(
            output / f"{title}.png",
            dpi=160
        )

        plt.close(fig)

    print(f"\nBenchmark saved to {output}")


if __name__ == "__main__":
    main()