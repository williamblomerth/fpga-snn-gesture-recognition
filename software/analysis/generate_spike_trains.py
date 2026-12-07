"""Generate spike_trains.txt manifest from class-organized .mem subdirectories."""
"""python3 -m software.analysis.generate_spike_trains -data-dir ./data/spike_trains/rps-test-set/deterministic_even/ -n 60"""

import argparse
import os
import random
from pathlib import Path


def discover_class_files(root_dir: Path) -> dict[str, list[Path]]:
    """Scan immediate subdirectories of root_dir for .mem files grouped by class folder."""
    if not root_dir.exists() or not root_dir.is_dir():
        raise FileNotFoundError(f"Directory does not exist: {root_dir}")

    class_files: dict[str, list[Path]] = {}
    for subdir in sorted(p for p in root_dir.iterdir() if p.is_dir()):
        mem_files = sorted(p.resolve() for p in subdir.rglob("*.mem") if p.is_file())
        if mem_files:
            class_files[subdir.name] = mem_files
        else:
            print(f"[WARN] Subfolder '{subdir.name}' contains no .mem files - skipping.")

    if not class_files:
        raise ValueError(f"No subfolders containing .mem files found in: {root_dir}")

    return class_files


def parse_ratios(ratio_args: list[str] | None, class_names: list[str]) -> dict[str, float]:
    """Parse class sampling ratios (defaults to equal weights across all classes)."""
    if not ratio_args:
        return {c: 1.0 for c in class_names}

    tokens: list[str] = []
    for item in ratio_args:
        if "=" in item:
            tokens.append(item)
        else:
            for part in item.replace(",", ":").split(":"):
                part = part.strip()
                if part:
                    tokens.append(part)

    if all("=" in t for t in tokens):
        ratios = {c: 0.0 for c in class_names}
        for token in tokens:
            cls_name, raw_val = token.split("=", 1)
            cls_name = cls_name.strip()
            if cls_name not in ratios:
                raise ValueError(
                    f"Unknown class '{cls_name}'. Discovered class folders: {class_names}"
                )
            val = float(raw_val)
            if val < 0:
                raise ValueError("Class ratios must be non-negative.")
            ratios[cls_name] = val
    elif any("=" in t for t in tokens):
        raise ValueError("Cannot mix 'class=weight' syntax with positional ratio values.")
    else:
        if len(tokens) != len(class_names):
            raise ValueError(
                f"Expected {len(class_names)} ratio values matching {class_names}, got {len(tokens)}."
            )
        vals = [float(t) for t in tokens]
        if any(v < 0 for v in vals):
            raise ValueError("Class ratios must be non-negative.")
        ratios = dict(zip(class_names, vals))

    if sum(ratios.values()) <= 0:
        raise ValueError("At least one class ratio must be greater than 0.")

    return ratios


def compute_target_counts(
    num_examples: int | None,
    ratios: dict[str, float],
    available: dict[str, int],
    replace: bool = False,
) -> dict[str, int]:
    """Convert total example count and class ratios into exact per-class integer counts."""
    total_weight = sum(ratios.values())
    norm_weights = {c: w / total_weight for c, w in ratios.items()}

    # If num_examples is omitted, use the largest total that fits available class counts
    if num_examples is None:
        if replace:
            num_examples = sum(available.values())
        else:
            limits = [
                int(available[c] / norm_weights[c])
                for c in ratios
                if norm_weights[c] > 0
            ]
            num_examples = min(limits)

    if num_examples < 1:
        raise ValueError("--num-examples must be at least 1.")

    # Largest Remainder (Hamilton) method so counts sum to exact num_examples
    exact = {c: num_examples * norm_weights[c] for c in ratios}
    counts = {c: int(exact[c]) for c in ratios}
    remainder = num_examples - sum(counts.values())

    by_fraction = sorted(ratios.keys(), key=lambda c: (exact[c] - counts[c]), reverse=True)
    for c in by_fraction[:remainder]:
        counts[c] += 1

    if not replace:
        for c, req in counts.items():
            if req > available[c]:
                raise ValueError(
                    f"Class '{c}' requires {req} examples, but only {available[c]} .mem files are available. "
                    f"Reduce --num-examples or pass --replace."
                )

    return counts


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "-data-dir",
        type=Path,
        default=Path("./data/spike_trains/rps-test-set/deterministic_even"),
        help="Root directory containing class subfolders of .mem spike files",
    )
    parser.add_argument(
        "-n",
        "--num-examples",
        type=int,
        default=None,
        help="Total number of examples to include (default: max balanced count available)",
    )
    parser.add_argument(
        "-r",
        "--ratio",
        nargs="+",
        default=None,
        help=(
            "Per-class ratio (default: equal across all classes). Accepts positional values "
            "(e.g. '1 1 1' or '0.5:0.3:0.2') or named pairs (e.g. 'scissors=2 paper=1 rock=1')"
        ),
    )
    parser.add_argument(
        "-o",
        "--out",
        type=Path,
        default=Path("./data/spike_trains/rps-test-set/deterministic_even/spike_trains.txt"),
        help="Output manifest filename",
    )
    parser.add_argument(
        "--relative-to",
        type=Path,
        default=None,
        help="Write paths relative to this directory instead of absolute paths",
    )
    parser.add_argument(
        "--seed",
        type=int,
        default=42,
        help="Random seed for reproducible sampling and shuffling (default: 42)",
    )
    parser.add_argument(
        "--no-shuffle",
        action="store_true",
        help="Keep files grouped by class instead of shuffling the output list",
    )
    parser.add_argument(
        "--replace",
        action="store_true",
        help="Allow sampling with replacement if requested count exceeds available files",
    )
    args = parser.parse_args()

    rng = random.Random(args.seed)

    class_files = discover_class_files(args.data_dir)
    class_names = list(class_files.keys())
    available = {c: len(files) for c, files in class_files.items()}

    ratios = parse_ratios(args.ratio, class_names)
    target_counts = compute_target_counts(
        args.num_examples,
        ratios,
        available,
        replace=args.replace,
    )

    selected_paths: list[Path] = []
    for cls_name in class_names:
        k = target_counts[cls_name]
        pool = class_files[cls_name]
        chosen = rng.choices(pool, k=k) if args.replace else rng.sample(pool, k=k)
        selected_paths.extend(chosen)

    if not args.no_shuffle:
        rng.shuffle(selected_paths)

    formatted_lines: list[str] = []
    base_dir = args.relative_to.resolve() if args.relative_to is not None else None
    for path in selected_paths:
        if base_dir is not None:
            rel_str = os.path.relpath(path, base_dir).replace("\\", "/")
            formatted_lines.append(rel_str)
        else:
            formatted_lines.append(path.as_posix())

    args.out.parent.mkdir(parents=True, exist_ok=True)
    summary_str = ", ".join(f"{c}={target_counts[c]}/{available[c]}" for c in class_names)
    header = (
        f"# Generated from {args.data_dir.resolve().as_posix()} | "
        f"total={len(formatted_lines)} | {summary_str} | seed={args.seed}\n"
    )

    with args.out.open("w", encoding="utf-8") as f:
        f.write(header)
        if formatted_lines:
            f.write("\n".join(formatted_lines) + "\n")

    print(f"Wrote {len(formatted_lines)} entries to '{args.out}':")
    for cls_name in class_names:
        pct = (target_counts[cls_name] / len(formatted_lines)) * 100.0
        print(f"  {cls_name:<12}: {target_counts[cls_name]:>4} / {available[cls_name]:<4} ({pct:5.1f}%)")


if __name__ == "__main__":
    main()
