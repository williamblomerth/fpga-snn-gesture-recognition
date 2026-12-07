"""
Convert PyTorch spike trains (.pt) into FPGA-compatible .mem files.

Input:
    data/spikes/tensorflow_rps/

Output:
    outputs/spike_encoding/spike_trains/

Supported spike tensor shapes:
    [T, H, W]
    [T, N]
    [1, T, H, W]
    [1, T, N]

Output format:
    One hexadecimal spike value (0 or 1) per line.

Memory layout:
    Timestep-major, followed by row-major pixel order.

    address = timestep * NUM_INPUTS + pixel_index

Run:
    python software/models/convert_pt_mem_format.py
"""

from pathlib import Path

import torch


# ============================================================
# CONFIGURATION
# ============================================================

PROJECT_ROOT = Path(__file__).resolve().parents[2]

INPUT_DIR = (
    PROJECT_ROOT
    / "data"
    / "spikes"
    / "rps-test-set"
)

OUTPUT_DIR = (
    PROJECT_ROOT
    / "outputs"
    / "spike_encoding"
    / "spike_trains"
    / "rps-test-set"
)

# None = process all encoding methods
# Example: "deterministic_phase"
ENCODING_METHOD = None

# None = process all gesture classes
# Example: "rock"
GESTURE_CLASS = None


# ============================================================
# LOAD SPIKE TENSOR
# ============================================================

def load_spike_tensor(filepath):

    data = torch.load(
        filepath,
        map_location="cpu",
        weights_only=True
    )

    if isinstance(data, torch.Tensor):
        spikes = data

    elif isinstance(data, dict):

        spikes = None

        for key in [
            "spikes",
            "spike_tensor",
            "spike_train",
            "data"
        ]:
            if key in data and isinstance(data[key], torch.Tensor):
                spikes = data[key]
                break

        if spikes is None:
            raise ValueError(
                f"No recognized spike tensor found in {filepath}"
            )

    else:
        raise ValueError(
            f"Unsupported .pt format: {filepath}"
        )

    spikes = spikes.detach().cpu()

    # Remove an optional singleton batch dimension.
    if spikes.ndim == 4 and spikes.shape[0] == 1:
        spikes = spikes.squeeze(0)

    if spikes.ndim == 3 and spikes.shape[0] == 1:
        spikes = spikes.squeeze(0)

    if spikes.ndim not in (2, 3):
        raise ValueError(
            f"Expected [T,N] or [T,H,W], got {tuple(spikes.shape)}"
        )

    if spikes.numel() == 0:
        raise ValueError("Empty spike tensor")

    if not torch.all((spikes == 0) | (spikes == 1)).item():
        raise ValueError(
            f"Spike tensor contains nonbinary values: {filepath}"
        )

    return spikes.to(torch.uint8)


# ============================================================
# CONVERT TO .MEM
# ============================================================

def convert_spike_tensor(spikes, output_path, source_path):

    shape = tuple(spikes.shape)

    num_steps = shape[0]

    num_inputs = spikes[0].numel()

    flattened = spikes.reshape(-1)

    output_path.parent.mkdir(
        parents=True,
        exist_ok=True
    )

    with open(output_path, "w", encoding="ascii") as f:

        f.write(
            f"// Source: {source_path.name}\n"
        )

        f.write(
            f"// Shape: {shape}\n"
        )

        f.write(
            f"// Timesteps: {num_steps}\n"
        )

        f.write(
            f"// Inputs per timestep: {num_inputs}\n"
        )

        f.write(
            "// Layout: timestep-major, row-major pixels\n"
        )

        f.write(
            "// Address = timestep * NUM_INPUTS + pixel_index\n"
        )

        for spike in flattened.tolist():
            f.write(f"{spike:x}\n")

    return num_steps, num_inputs, flattened.numel()


# ============================================================
# PROCESS ALL ENCODING METHODS AND CLASSES
# ============================================================

def main():

    print("=" * 60)
    print("PYTORCH SPIKE TRAIN TO FPGA MEMORY CONVERTER")
    print("=" * 60)

    print(f"\nInput directory:  {INPUT_DIR}")
    print(f"Output directory: {OUTPUT_DIR}")

    if not INPUT_DIR.exists():
        raise FileNotFoundError(
            f"Input directory does not exist:\n{INPUT_DIR}"
        )

    OUTPUT_DIR.mkdir(
        parents=True,
        exist_ok=True
    )

    total_files = 0
    successful = 0
    failed = 0

    encoding_dirs = sorted(
        d for d in INPUT_DIR.iterdir()
        if d.is_dir()
    )

    for encoding_dir in encoding_dirs:

        encoding_name = encoding_dir.name

        if ENCODING_METHOD is not None:
            if encoding_name != ENCODING_METHOD:
                continue

        print(f"\nEncoding method: {encoding_name}")
        print("-" * 60)

        class_dirs = sorted(
            d for d in encoding_dir.iterdir()
            if d.is_dir()
        )

        for class_dir in class_dirs:

            class_name = class_dir.name

            if GESTURE_CLASS is not None:
                if class_name != GESTURE_CLASS:
                    continue

            pt_files = sorted(
                class_dir.rglob("*.pt")
            )

            print(
                f"\nClass: {class_name} "
                f"({len(pt_files)} files)"
            )

            for pt_file in pt_files:

                total_files += 1

                relative_path = pt_file.relative_to(
                    INPUT_DIR
                )

                output_path = (
                    OUTPUT_DIR / relative_path
                ).with_suffix(".mem")

                try:

                    spikes = load_spike_tensor(
                        pt_file
                    )

                    (
                        num_steps,
                        num_inputs,
                        num_words
                    ) = convert_spike_tensor(
                        spikes,
                        output_path,
                        pt_file
                    )

                    successful += 1

                    print(
                        f"  OK: {pt_file.name}"
                    )

                    print(
                        f"      Shape: {tuple(spikes.shape)}"
                    )

                    print(
                        f"      Timesteps: {num_steps}"
                    )

                    print(
                        f"      Inputs: {num_inputs}"
                    )

                    print(
                        f"      Memory words: {num_words}"
                    )

                except Exception as error:

                    failed += 1

                    print(
                        f"  ERROR: {pt_file.name}"
                    )

                    print(
                        f"      {error}"
                    )

    print("\n" + "=" * 60)
    print("CONVERSION SUMMARY")
    print("=" * 60)

    print(f"Total files found: {total_files}")
    print(f"Successfully converted: {successful}")
    print(f"Failed conversions: {failed}")

    print(f"\nOutput directory:\n{OUTPUT_DIR}")

    if total_files == 0:
        print("\nWARNING: No .pt files were found.")

    if failed:
        raise SystemExit(1)

    print("\nConversion complete.")


if __name__ == "__main__":
    main()