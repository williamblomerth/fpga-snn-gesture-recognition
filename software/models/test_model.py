"""Run batch SNN inference in PyTorch on the same manifest as accuracy_tb.sv.

Usage:
    python3 -m software.models.test_model
    python3 -m software.models.test_model --manifest accuracy_results.csv
"""

import argparse
from contextlib import redirect_stdout
from pathlib import Path
import pandas as pd
import torch

from software.training.models.gesture_snn import GestureSNN


def load_manifest(manifest_path: Path) -> list[Path]:
    """Read .mem paths from spike_trains.txt, ignoring blank lines and comments."""
    if not manifest_path.is_file():
        raise FileNotFoundError(f"Manifest file not found: {manifest_path}")

    files: list[Path] = []
    with manifest_path.open("r", encoding="utf-8") as f:
        for raw_line in f:
            line = raw_line.strip()
            if not line or line.startswith("#") or line.startswith("//"):
                continue
            token = line.split()[0]
            if token.startswith("#") or token.startswith("//"):
                continue
            files.append(Path(token))
    return files


def load_mem_spikes(mem_path: Path, num_steps: int, num_inputs: int) -> tuple[torch.Tensor, int]:
    """Load binary .mem spike file into [T, 1, NUM_INPUTS] tensor matching RTL indexing."""
    bits: list[int] = []
    with mem_path.open("r", encoding="utf-8") as f:
        for raw_line in f:
            line = raw_line.strip()
            if not line or line.startswith("//") or line.startswith("#"):
                continue
            bits.append(int(line, 2))

    raw_bit_count = len(bits)
    expected_bits = num_steps * num_inputs

    # Mirror RTL $readmemb behavior if file length differs from NUM_STEPS * NUM_INPUTS
    if raw_bit_count < expected_bits:
        bits.extend([0] * (expected_bits - raw_bit_count))
    elif raw_bit_count > expected_bits:
        bits = bits[:expected_bits]

    spikes = torch.tensor(bits, dtype=torch.float32).view(num_steps, 1, num_inputs)
    return spikes, raw_bit_count


def extract_true_class(mem_path: Path, class_to_idx: dict[str, int]):
    """Match ground-truth class from parent folder name first, then filename."""
    parent_name = mem_path.parent.name.lower()
    if parent_name in class_to_idx:
        return class_to_idx[parent_name]

    stem = mem_path.name.lower()
    for label, idx in class_to_idx.items():
        if label.lower() in stem:
            return idx
    return pd.NA


def rtl_style_argmax(counts: list[int]) -> int:
    """Break ties in favor of the lowest class index, matching gesture_snn_top.sv."""
    best_class = 0
    max_count = counts[0]
    for idx in range(1, len(counts)):
        if counts[idx] > max_count:
            max_count = counts[idx]
            best_class = idx
    return best_class


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--ckpt",
        type=Path,
        default=Path("./software/models/deterministic_even_E1000/best.pt"),
        help="Path to trained PyTorch checkpoint (best.pt)",
    )
    parser.add_argument(
        "--manifest",
        type=Path,
        default=Path("./data/spike_trains/rps-test-set/deterministic_even/spike_trains.txt"),
        help="Path to spike_trains.txt manifest used by accuracy_tb.sv",
    )
    parser.add_argument(
        "--num-steps",
        type=int,
        default=None,
        help="Number of timesteps (defaults to ckpt config['num_steps'] or 20)",
    )
    parser.add_argument(
        "--num-inputs",
        type=int,
        default=1024,
        help="Flattened input size per timestep (default: 1024)",
    )
    parser.add_argument(
        "--out-csv",
        type=Path,
        default=Path("./data/spike_trains/rps-test-set/deterministic_even/pytorch_accuracy_results.csv"),
        help="Output CSV path for PyTorch inference results",
    )
    parser.add_argument(
        "--rtl-csv",
        type=Path,
        default=Path("./data/spike_trains/rps-test-set/deterministic_even/accuracy_results.csv"),
        help="Optional RTL CSV from accuracy_tb.sv for direct parity comparison",
    )
    parser.add_argument(
        "--report",
        type=Path,
        default=Path("./data/spike_trains/rps-test-set/deterministic_even/pytorch_accuracy_report.txt"),
        help="Path to save the inference report",
    )
    args = parser.parse_args()

    with args.report.open("w", encoding="utf-8") as report:
        with redirect_stdout(report):
            run_inference(args)
    print(f"Saved inference report to '{args.report}'.")


def run_inference(args):
    # 1. Load checkpoint and inspect metadata
    ckpt = torch.load(args.ckpt, map_location="cpu")
    class_to_idx: dict[str, int] = ckpt["class_to_idx"]
    idx_to_class: dict[int, str] = {v: k for k, v in class_to_idx.items()}
    num_classes = len(class_to_idx)

    ckpt_cfg = ckpt.get("config", {})
    num_steps = args.num_steps or ckpt_cfg.get("num_steps", 20)
    state_dict = ckpt["model_state_dict"]
    hidden_size = state_dict["fc1.weight"].shape[0]
    beta = float(state_dict["lif1.beta"].item()) if "lif1.beta" in state_dict else 0.8

    print("=" * 68)
    print(f"Checkpoint:      {args.ckpt}")
    print(f"class_to_idx:    {class_to_idx}")
    print(f"Encoding:        {ckpt.get('encoding', 'unknown')}")
    print(f"Config:          {ckpt_cfg}")
    print(f"Val Accuracy:    {ckpt.get('metrics', {}).get('val_accuracy', 'N/A')}")
    print(f"Model Params:    hidden_size={hidden_size}, beta={beta}, num_steps={num_steps}")
    print("=" * 68)

    # 2. Build and load GestureSNN
    model = GestureSNN(num_classes=num_classes, hidden_size=hidden_size, beta=beta)
    with torch.no_grad():
        model(torch.zeros(1, 1, args.num_inputs))
    model.load_state_dict(state_dict)
    model.eval()

    # 3. Load manifest and evaluate every .mem file
    mem_files = load_manifest(args.manifest)
    if not mem_files:
        print(f"[ERROR] No .mem files listed in {args.manifest}")
        return

    rows = []
    bit_lengths = set()

    with torch.no_grad():
        for mem_path in mem_files:
            if not mem_path.is_file():
                print(f"[WARN] Missing .mem file, skipping: {mem_path}")
                continue

            spikes, raw_bits = load_mem_spikes(mem_path, num_steps, args.num_inputs)
            bit_lengths.add(raw_bits)

            out_spikes = model(spikes)  # [T, 1, num_classes]
            counts = out_spikes.sum(dim=0).squeeze(0).to(torch.int64).tolist()
            pred_class = rtl_style_argmax(counts)
            true_class = extract_true_class(mem_path, class_to_idx)

            row = {"filename": mem_path.name, "full_path": mem_path.as_posix()}
            for c in range(num_classes):
                row[f"class_{c}_spikes"] = counts[c]
            row["predicted_class"] = pred_class
            row["true_class"] = true_class
            row["raw_bits"] = raw_bits
            rows.append(row)

    df = pd.DataFrame(rows)
    if df.empty:
        print("[ERROR] No valid .mem files were processed.")
        return

    expected_bits = num_steps * args.num_inputs
    if bit_lengths != {expected_bits}:
        print(
            f"[WARN] .mem bit count mismatch! Expected {expected_bits} bits "
            f"({num_steps} steps x {args.num_inputs} inputs), but found bit counts: {sorted(bit_lengths)}"
        )

    # Save RTL-compatible CSV
    export_cols = ["filename"] + [f"class_{c}_spikes" for c in range(num_classes)] + ["predicted_class"]
    df[export_cols].to_csv(args.out_csv, index=False)

    # 4. Accuracy & Confusion Matrix Report
    df_eval = df.dropna(subset=["true_class"]).copy()
    df_eval["true_class"] = df_eval["true_class"].astype(int)
    df_eval["correct"] = df_eval["predicted_class"] == df_eval["true_class"]
    spike_cols = [f"class_{c}_spikes" for c in range(num_classes)]
    df_eval["total_spikes"] = df_eval[spike_cols].sum(axis=1)

    total = len(df_eval)
    correct = int(df_eval["correct"].sum())
    acc = (correct / total) * 100.0 if total > 0 else 0.0
    zero_runs = int((df_eval["total_spikes"] == 0).sum())

    print(f"\nPyTorch Accuracy Summary ({args.manifest})")
    print("=" * 68)
    print(f"Total Samples:    {total}")
    print(f"Correct:          {correct} / {total}")
    print(f"Overall Accuracy: {acc:.2f}%")
    print(f"Zero-Spike Runs:  {zero_runs}")
    print("-" * 68)
    print("Per-Class Accuracy (using checkpoint class_to_idx):")
    for idx in range(num_classes):
        label = idx_to_class[idx]
        sub = df_eval[df_eval["true_class"] == idx]
        c_corr = int(sub["correct"].sum())
        c_tot = len(sub)
        c_acc = (c_corr / c_tot) * 100.0 if c_tot > 0 else 0.0
        avg_spk = sub[f"class_{idx}_spikes"].mean() if c_tot > 0 else 0.0
        print(
            f"  Class {idx} ({label:<8}): {c_corr:>3}/{c_tot:<3} "
            f"({c_acc:6.2f}%) | avg target spikes: {avg_spk:.2f}"
        )

    print("-" * 68)
    print("Confusion Matrix (Rows = True Class, Cols = Predicted Class):")
    ordered_labels = [idx_to_class[i] for i in range(num_classes)]
    cm = pd.crosstab(
        df_eval["true_class"].map(idx_to_class),
        df_eval["predicted_class"].map(idx_to_class),
        rownames=["True"],
        colnames=["Predicted"],
        dropna=False,
    ).reindex(index=ordered_labels, columns=ordered_labels, fill_value=0)
    print(cm)
    print("=" * 68)
    print(f"Saved PyTorch results to '{args.out_csv}'.")

    # 5. Direct Side-by-Side Comparison Against RTL CSV (if available)
    if args.rtl_csv.is_file():
        rtl_df = pd.read_csv(args.rtl_csv)
        rtl_df["basename"] = rtl_df["filename"].apply(lambda p: Path(str(p)).name)
        merged = pd.merge(
            df,
            rtl_df,
            left_on="filename",
            right_on="basename",
            suffixes=("_pt", "_rtl"),
        )
        if not merged.empty:
            exact_spike_match = pd.Series(True, index=merged.index)
            for c in range(num_classes):
                exact_spike_match &= (
                    merged[f"class_{c}_spikes_pt"] == merged[f"class_{c}_spikes_rtl"]
                )
            pred_match = merged["predicted_class_pt"] == merged["predicted_class_rtl"]

            print(f"\nPyTorch vs. RTL Hardware Parity ({len(merged)} matched files)")
            print("=" * 68)
            print(
                f"Exact Spike Count Match: {int(exact_spike_match.sum())}/{len(merged)} "
                f"({exact_spike_match.mean() * 100.0:.2f}%)"
            )
            print(
                f"Predicted Class Match:   {int(pred_match.sum())}/{len(merged)} "
                f"({pred_match.mean() * 100.0:.2f}%)"
            )

            diffs = merged[~exact_spike_match]
            if not diffs.empty:
                print("-" * 68)
                print(f"Samples with PyTorch vs. RTL Spike Differences ({len(diffs)}):")
                for _, r in diffs.head(15).iterrows():
                    pt_s = [int(r[f"class_{c}_spikes_pt"]) for c in range(num_classes)]
                    rtl_s = [int(r[f"class_{c}_spikes_rtl"]) for c in range(num_classes)]
                    print(f"  {r['filename_pt']}: PyTorch={pt_s} vs RTL={rtl_s}")
            print("=" * 68)


if __name__ == "__main__":
    main()