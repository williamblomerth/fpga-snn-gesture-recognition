"""Summarize SNN training results and evaluate best checkpoints."""

import argparse
import csv
import re
import subprocess
import sys
from pathlib import Path


ENCODING_ORDER = (
    "bernoulli",
    "deterministic_even",
    "deterministic_early",
    "deterministic_late",
    "deterministic_random",
    "deterministic_phase",
)


ENCODING_NAMES = {
    "bernoulli": "Bernoulli",
    "deterministic_even": "Deterministic Even",
    "deterministic_early": "Deterministic Early",
    "deterministic_late": "Deterministic Late",
    "deterministic_random": "Deterministic Random",
    "deterministic_phase": "Deterministic Phase",
}


LOG_PATTERN = re.compile(
    r"\[(?P<encoding>[^\]]+)\]\s+"
    r"Epoch\s+(?P<epoch>\d+)/(?P<total_epochs>\d+)\s+"
    r"train loss=(?P<train_loss>[\d.]+)\s+"
    r"acc=(?P<train_acc>[\d.]+)%\s+"
    r"val loss=(?P<val_loss>[\d.]+)\s+"
    r"acc=(?P<val_acc>[\d.]+)%"
)


ACCURACY_PATTERNS = (
    re.compile(
        r"(?:overall|classification|test|inference)"
        r"\s+accuracy\s*[:=]\s*"
        r"(\d+(?:\.\d+)?)\s*%",
        re.IGNORECASE,
    ),
    re.compile(
        r"\baccuracy\s*[:=]\s*"
        r"(\d+(?:\.\d+)?)\s*%",
        re.IGNORECASE,
    ),
    re.compile(
        r"\bacc\s*[:=]\s*"
        r"(\d+(?:\.\d+)?)\s*%",
        re.IGNORECASE,
    ),
)


def read_training_log(log_path):
    """Extract epoch metrics from a training log."""

    records = []

    with log_path.open("r", encoding="utf-8") as file:

        for line in file:

            match = LOG_PATTERN.search(line)

            if match is None:
                continue

            records.append({
                "encoding": match.group("encoding"),
                "epoch": int(match.group("epoch")),
                "total_epochs": int(
                    match.group("total_epochs")
                ),
                "train_loss": float(
                    match.group("train_loss")
                ),
                "train_accuracy": float(
                    match.group("train_acc")
                ),
                "val_loss": float(
                    match.group("val_loss")
                ),
                "val_accuracy": float(
                    match.group("val_acc")
                ),
            })

    return records


def find_training_log(run_dir):
    """Find the training log in an experiment folder."""

    for filename in (
        "training.log",
        "training.log.log",
    ):

        candidate = run_dir / filename

        if candidate.is_file():
            return candidate

    return None


def get_encoding_rank(encoding):
    """Return the preferred display order."""

    if encoding in ENCODING_ORDER:
        return ENCODING_ORDER.index(encoding)

    return len(ENCODING_ORDER)


def get_batch_size(experiment):
    """Extract batch size from an experiment folder name."""

    match = re.search(
        r"_B(\d+)(?:_|$)",
        experiment,
    )

    if match:
        return int(match.group(1))

    return 0


def get_display_name(encoding, epochs):
    """Generate a simplified experiment name."""

    name = ENCODING_NAMES.get(
        encoding,
        encoding.replace("_", " ").title(),
    )

    return f"{name} ({epochs})"


def extract_inference_accuracy(output):
    """Extract an accuracy percentage from inference output."""

    for pattern in ACCURACY_PATTERNS:

        matches = pattern.findall(output)

        if matches:

            accuracy = float(matches[-1])

            if 0.0 <= accuracy <= 100.0:
                return accuracy

    return None


def run_inference(
    checkpoint_path,
    dataset_path,
    log_path,
):
    """Run the existing inference module on a raw dataset."""

    command = [
        sys.executable,
        "-m",
        "software.inference.infer",
        "--folder",
        str(dataset_path),
        "--checkpoint",
        str(checkpoint_path),
    ]

    print(
        f"  Running inference: {dataset_path}",
        flush=True,
    )

    try:

        result = subprocess.run(
            command,
            capture_output=True,
            text=True,
            check=False,
        )

    except OSError as error:

        print(f"  ERROR: {error}")

        return None

    output = result.stdout

    if result.stderr:
        output += "\n" + result.stderr

    # Preserve complete inference output.
    log_path.parent.mkdir(
        parents=True,
        exist_ok=True,
    )

    log_path.write_text(
        output,
        encoding="utf-8",
    )

    if result.returncode != 0:

        print(
            f"  ERROR: Inference exited with "
            f"code {result.returncode}."
        )

        print(f"  See: {log_path}")

        return None

    accuracy = extract_inference_accuracy(output)

    if accuracy is None:

        print(
            "  WARNING: Could not extract accuracy "
            "from inference output."
        )

        print(f"  See: {log_path}")

        return None

    print(
        f"  Inference accuracy: {accuracy:.2f}%",
        flush=True,
    )

    return accuracy


def summarize_run(
    run_dir,
    records,
    rps_test_root,
    tensorflow_root,
    inference_log_root,
):
    """Extract best validation accuracy and run inference."""

    if not records:
        return None

    # Select the epoch with highest validation accuracy.
    # Retain the earliest epoch if accuracy is tied.
    best_val = max(
        records,
        key=lambda row: (
            row["val_accuracy"],
            -row["epoch"],
        ),
    )

    final = records[-1]

    encoding = final["encoding"]
    planned_epochs = final["total_epochs"]
    completed_epochs = final["epoch"]

    checkpoint_path = (
        run_dir / "checkpoints" / "best.pt"
    )

    if not checkpoint_path.is_file():

        print(
            f"SKIP {run_dir.name}: "
            f"best.pt not found."
        )

        return None

    display_name = get_display_name(
        encoding,
        planned_epochs,
    )

    print("\n" + "=" * 80)

    print(f"Experiment: {display_name}")
    print(f"Folder:     {run_dir.name}")

    print(
        f"Progress:   "
        f"{completed_epochs}/{planned_epochs}"
    )

    print(
        f"Best validation accuracy: "
        f"{best_val['val_accuracy']:.1f}% "
        f"(epoch {best_val['epoch']})"
    )

    # Use the full experiment name for log storage so
    # different configurations do not overwrite each other.
    experiment_log_dir = (
        inference_log_root / run_dir.name
    )

    # -----------------------------------------------------
    # Independent RPS test dataset.
    # -----------------------------------------------------

    rps_accuracy = run_inference(
        checkpoint_path=checkpoint_path,
        dataset_path=rps_test_root,
        log_path=(
            experiment_log_dir
            / "rps_test_inference.log"
        ),
    )

    # -----------------------------------------------------
    # Complete original TensorFlow RPS dataset.
    # -----------------------------------------------------

    tensorflow_accuracy = run_inference(
        checkpoint_path=checkpoint_path,
        dataset_path=tensorflow_root,
        log_path=(
            experiment_log_dir
            / "tensorflow_rps_inference.log"
        ),
    )

    return {
        "experiment": display_name,
        "encoding": encoding,
        "planned_epochs": planned_epochs,
        "completed_epochs": completed_epochs,
        "batch_size": get_batch_size(run_dir.name),
        "folder_name": run_dir.name,
        "best_val_accuracy": best_val["val_accuracy"],
        "rps_test_accuracy": rps_accuracy,
        "tensorflow_rps_accuracy": tensorflow_accuracy,
    }


def grouped_sort_key(row):
    """Group experiments by encoding and epoch count."""

    return (
        get_encoding_rank(row["encoding"]),
        row["encoding"],
        row["planned_epochs"],
        row["batch_size"],
        row["folder_name"],
    )


def format_accuracy(value):
    """Format accuracy for terminal display."""

    if value is None:
        return "N/A"

    return f"{value:.1f}%"


def disambiguate_names(summaries):
    """Distinguish runs with the same encoding and epoch count."""

    counts = {}

    for row in summaries:

        name = row["experiment"]

        counts[name] = counts.get(name, 0) + 1

    for row in summaries:

        name = row["experiment"]

        if counts[name] > 1:

            if row["batch_size"] > 0:

                row["experiment"] = (
                    f"{name} [B{row['batch_size']}]"
                )

            else:

                row["experiment"] = (
                    f"{name} [legacy]"
                )

    # Handle repeated runs with identical configurations.
    counts = {}

    for row in summaries:

        name = row["experiment"]

        counts[name] = counts.get(name, 0) + 1

    for row in summaries:

        name = row["experiment"]

        if counts[name] > 1:

            match = re.search(
                r"_run(\d+)$",
                row["folder_name"],
            )

            if match:
                run_number = int(match.group(1))
            else:
                run_number = 1

            row["experiment"] = (
                f"{name} [Run {run_number}]"
            )


def print_comparison(summaries):
    """Display the simplified inference comparison table."""

    name_width = max(
        34,
        max(
            len(row["experiment"])
            for row in summaries
        ) + 2,
    )

    val_width = 20
    rps_width = 22
    tensorflow_width = 28

    table_width = (
        name_width
        + val_width
        + rps_width
        + tensorflow_width
    )

    print("\n" + "=" * table_width)

    print(
        "SNN TRAINING AND INFERENCE COMPARISON"
    )

    print("=" * table_width)

    print(
        f"{'Experiment':<{name_width}}"
        f"{'Best Validation':>{val_width}}"
        f"{'RPS Test Inference':>{rps_width}}"
        f"{'TensorFlow RPS Inference':>{tensorflow_width}}"
    )

    print("-" * table_width)

    previous_encoding = None

    for row in summaries:

        if (
            previous_encoding is not None
            and row["encoding"] != previous_encoding
        ):
            print("-" * table_width)

        best_val = format_accuracy(
            row["best_val_accuracy"]
        )

        rps_test = format_accuracy(
            row["rps_test_accuracy"]
        )

        tensorflow = format_accuracy(
            row["tensorflow_rps_accuracy"]
        )

        print(
            f"{row['experiment']:<{name_width}}"
            f"{best_val:>{val_width}}"
            f"{rps_test:>{rps_width}}"
            f"{tensorflow:>{tensorflow_width}}"
        )

        previous_encoding = row["encoding"]

    print("=" * table_width)


def save_summary(summaries, csv_path):
    """Save only the four requested comparison columns."""

    fieldnames = [
        "Experiment",
        "Best Validation (%)",
        "RPS Test Inference (%)",
        "TensorFlow RPS Inference (%)",
    ]

    with csv_path.open(
        "w",
        newline="",
        encoding="utf-8",
    ) as file:

        writer = csv.DictWriter(
            file,
            fieldnames=fieldnames,
        )

        writer.writeheader()

        for row in summaries:

            writer.writerow({
                "Experiment": row["experiment"],
                "Best Validation (%)": (
                    row["best_val_accuracy"]
                ),
                "RPS Test Inference (%)": (
                    row["rps_test_accuracy"]
                ),
                "TensorFlow RPS Inference (%)": (
                    row["tensorflow_rps_accuracy"]
                ),
            })


def main():

    parser = argparse.ArgumentParser(
        description=__doc__
    )

    parser.add_argument(
        "--input-dir",
        default="outputs/training/tensorflow_rps",
    )

    parser.add_argument(
        "--output-dir",
        default="outputs/evaluation/training_summary",
    )

    parser.add_argument(
        "--rps-test-root",
        default="data/raw/rps-test-set",
    )

    parser.add_argument(
        "--tensorflow-root",
        default="data/raw/tensorflow_rps",
    )

    parser.add_argument(
        "--filter",
        default=None,
        help=(
            "Only include experiment folders "
            "containing this text."
        ),
    )

    parser.add_argument(
        "--encoding",
        choices=(*ENCODING_ORDER, "all"),
        default="all",
    )

    parser.add_argument(
        "--epochs",
        type=int,
        nargs="+",
        default=None,
        help=(
            "Only include selected planned epoch counts. "
            "Example: --epochs 30 100 1000"
        ),
    )

    parser.add_argument(
        "--completed-only",
        action="store_true",
        help="Skip incomplete training experiments.",
    )

    args = parser.parse_args()

    # -----------------------------------------------------
    # Validate directories.
    # -----------------------------------------------------

    root = Path(args.input_dir)

    if not root.is_dir():

        parser.error(
            f"Training directory not found: {root}"
        )

    rps_test_root = Path(args.rps_test_root)

    if not rps_test_root.is_dir():

        parser.error(
            f"RPS test dataset not found: "
            f"{rps_test_root}"
        )

    tensorflow_root = Path(args.tensorflow_root)

    if not tensorflow_root.is_dir():

        parser.error(
            f"TensorFlow RPS dataset not found: "
            f"{tensorflow_root}"
        )

    output_dir = Path(args.output_dir)

    output_dir.mkdir(
        parents=True,
        exist_ok=True,
    )

    inference_log_root = (
        output_dir / "inference_logs"
    )

    summaries = []

    # -----------------------------------------------------
    # Discover training experiments.
    # -----------------------------------------------------

    for run_dir in sorted(root.iterdir()):

        if not run_dir.is_dir():
            continue

        if (
            args.filter
            and args.filter not in run_dir.name
        ):
            continue

        log_path = find_training_log(run_dir)

        if log_path is None:

            print(
                f"SKIP {run_dir.name}: "
                f"training log not found."
            )

            continue

        records = read_training_log(log_path)

        if not records:

            print(
                f"SKIP {run_dir.name}: "
                f"no valid epoch records."
            )

            continue

        final = records[-1]

        # Filter by encoding.
        if (
            args.encoding != "all"
            and final["encoding"] != args.encoding
        ):
            continue

        # Filter by planned epoch count.
        if (
            args.epochs is not None
            and final["total_epochs"] not in args.epochs
        ):
            continue

        # Optionally skip incomplete training.
        if (
            args.completed_only
            and final["epoch"] != final["total_epochs"]
        ):

            print(
                f"SKIP {run_dir.name}: "
                f"training incomplete."
            )

            continue

        summary = summarize_run(
            run_dir=run_dir,
            records=records,
            rps_test_root=rps_test_root,
            tensorflow_root=tensorflow_root,
            inference_log_root=inference_log_root,
        )

        if summary is not None:
            summaries.append(summary)

    if not summaries:

        raise SystemExit(
            "No experiments were evaluated."
        )

    # -----------------------------------------------------
    # Group results by encoding and epoch count.
    # -----------------------------------------------------

    summaries.sort(
        key=grouped_sort_key,
    )

    disambiguate_names(summaries)

    # -----------------------------------------------------
    # Print final comparison.
    # -----------------------------------------------------

    print_comparison(summaries)

    # -----------------------------------------------------
    # Save CSV.
    # -----------------------------------------------------

    csv_path = (
        output_dir / "training_summary.csv"
    )

    save_summary(
        summaries,
        csv_path,
    )

    print(
        f"\nExperiments evaluated: {len(summaries)}"
    )

    print(
        f"Dataset inference runs: {2 * len(summaries)}"
    )

    print(
        f"Summary saved to: {csv_path}"
    )

    print(
        f"Inference logs saved to: "
        f"{inference_log_root}"
    )


if __name__ == "__main__":
    main()