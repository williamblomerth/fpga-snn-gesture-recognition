"""
Rate-based spike encoding for FPGA-SNN gesture recognition.

Supported encoding methods:
    1. Bernoulli
    2. Deterministic Even
    3. Deterministic Early
    4. Deterministic Late
    5. Deterministic Random
    6. Deterministic Phase

Input:
    data/processed/<class>/<image>.png

Output:
    data/spikes/<method>/<class>/<image>.pt

Each output file contains:
    - spikes
    - label
    - source_image
    - method
    - num_steps
    - seed
"""

import argparse
from pathlib import Path

import numpy as np
import torch
from PIL import Image
from snntorch import spikegen


# ============================================================
# Configuration
# ============================================================

DISTRIBUTIONS = (
    "even",
    "early",
    "late",
    "random",
    "phase",
)


# ============================================================
# Spike encoding
# ============================================================

def rate_encode(
    images: torch.Tensor,
    num_steps: int = 32,
    mode: str = "bernoulli",
    seed: int | None = None,
    distribution: str = "even",
    bit_depth: int = 8,
) -> torch.Tensor:
    """
    Convert grayscale pixel intensities into binary spike trains.

    Input:
        Integer tensors: [0, 2^bit_depth - 1]
        Float tensors:   [0, 1]

    Supported shapes:
        [H, W]
        [B, H, W]
        [B, N]

    Output:
        [T, *images.shape]

    For deterministic encoding:

        N = round((P / (2^bit_depth - 1)) * T)

    where:
        P = pixel intensity
        T = number of timesteps
        N = number of spikes
    """

    # --------------------------------------------------------
    # Validate input
    # --------------------------------------------------------

    if not isinstance(images, torch.Tensor):
        raise TypeError(
            "images must be a PyTorch tensor."
        )

    if images.ndim not in (2, 3):
        raise ValueError(
            "Expected a 2D or 3D tensor."
        )

    if (
        not isinstance(num_steps, int)
        or isinstance(num_steps, bool)
        or num_steps < 1
    ):
        raise ValueError(
            "num_steps must be a positive integer."
        )

    if (
        not isinstance(bit_depth, int)
        or isinstance(bit_depth, bool)
        or bit_depth < 1
    ):
        raise ValueError(
            "bit_depth must be a positive integer."
        )

    if not torch.isfinite(images).all():
        raise ValueError(
            "Input contains NaN or infinity."
        )

    if mode not in ("bernoulli", "deterministic"):
        raise ValueError(
            f"Invalid encoding mode: {mode}"
        )

    if distribution not in DISTRIBUTIONS:
        raise ValueError(
            f"Invalid distribution: {distribution}"
        )

    # --------------------------------------------------------
    # Normalize pixel intensities
    # --------------------------------------------------------

    if images.is_floating_point():

        if torch.any(images < 0) or torch.any(images > 1):
            raise ValueError(
                "Floating-point images must be normalized to [0, 1]."
            )

        images = images.float()

    else:

        max_intensity = (1 << bit_depth) - 1

        if torch.any(images < 0) or torch.any(images > max_intensity):
            raise ValueError(
                f"Raw pixel intensities must be in [0, {max_intensity}]."
            )

        images = images.float() / max_intensity

    # --------------------------------------------------------
    # Bernoulli encoding
    # --------------------------------------------------------

    if mode == "bernoulli":

        if seed is None:

            return spikegen.rate(
                images,
                num_steps=num_steps,
            )

        with torch.random.fork_rng(
            devices=(
                [images.device.index or torch.cuda.current_device()]
                if images.is_cuda
                else []
            )
        ):

            torch.manual_seed(seed)

            return spikegen.rate(
                images,
                num_steps=num_steps,
            )

    # --------------------------------------------------------
    # Deterministic spike counts
    # --------------------------------------------------------

    counts = torch.round(
        images * num_steps
    ).to(torch.int64)

    flat_counts = counts.reshape(-1)

    t = torch.arange(
        num_steps,
        device=images.device,
        dtype=torch.int64,
    )[:, None]

    n = flat_counts[None, :]

    # --------------------------------------------------------
    # Early distribution
    # --------------------------------------------------------

    if distribution == "early":

        flat_spikes = t < n

    # --------------------------------------------------------
    # Late distribution
    # --------------------------------------------------------

    elif distribution == "late":

        flat_spikes = t >= num_steps - n

    # --------------------------------------------------------
    # Even and phase distributions
    # --------------------------------------------------------

    elif distribution in ("even", "phase"):

        phase = torch.zeros_like(
            flat_counts
        )

        if distribution == "phase":

            pixel_indices = torch.arange(
                flat_counts.numel(),
                device=images.device,
            )

            phase = (
                pixel_indices * 37
            ) % num_steps

        flat_spikes = (
            ((t + 1) * n + phase[None, :]) // num_steps
            >
            (t * n + phase[None, :]) // num_steps
        )

    # --------------------------------------------------------
    # Random distribution
    # --------------------------------------------------------

    elif distribution == "random":

        generator = None

        if seed is not None:

            generator = torch.Generator(
                device=images.device
            )

            generator.manual_seed(seed)

        random_values = torch.rand(
            (num_steps, flat_counts.numel()),
            device=images.device,
            generator=generator,
        )

        ranks = random_values.argsort(
            dim=0
        ).argsort(dim=0)

        flat_spikes = ranks < n

    # --------------------------------------------------------
    # Restore tensor dimensions
    # --------------------------------------------------------

    spikes = flat_spikes.reshape(
        num_steps,
        *images.shape,
    ).to(images.dtype)

    return spikes


# ============================================================
# Main
# ============================================================

def main():

    parser = argparse.ArgumentParser(
        description=(
            "Encode preprocessed grayscale images "
            "into spike tensors."
        )
    )

    # --------------------------------------------------------
    # Arguments
    # --------------------------------------------------------

    parser.add_argument(
        "image_path",
        nargs="?",
        type=Path,
        default=None,
        help="Optional path to one image.",
    )

    parser.add_argument(
        "--num-steps",
        type=int,
        default=20,
        help="Number of encoding timesteps.",
    )

    parser.add_argument(
        "--mode",
        choices=("bernoulli", "deterministic"),
        default="deterministic",
        help="Encoding mode.",
    )

    parser.add_argument(
        "--distribution",
        choices=DISTRIBUTIONS,
        default="phase",
        help="Deterministic spike distribution.",
    )

    parser.add_argument(
        "--seed",
        type=int,
        default=42,
        help="Random seed.",
    )

    parser.add_argument(
        "--all-methods",
        action="store_true",
        help="Run all six encoding methods.",
    )

    parser.add_argument(
        "--all-images",
        action="store_true",
        help="Process every PNG in data/processed/.",
    )

    parser.add_argument(
        "--save-dir",
        type=Path,
        default=None,
        help="Directory for saved spike tensors.",
    )

    args = parser.parse_args()

    # --------------------------------------------------------
    # Project directories
    # --------------------------------------------------------

    project_root = Path(__file__).resolve().parents[3]

    input_dir = (
        project_root / "data" / "processed" / "tensorflow_rps"
    )

    save_dir = (
        args.save_dir
        if args.save_dir is not None
        else project_root / "data" / "spikes" / "tensorflow_rps"
    )

    # --------------------------------------------------------
    # Select images
    # --------------------------------------------------------

    if args.all_images and args.image_path is not None:
        parser.error(
            "Cannot combine --all-images with image_path."
        )

    if args.all_images:

        image_paths = (
            sorted(input_dir.rglob("*.png"))
            if input_dir.is_dir()
            else []
        )

    elif args.image_path is not None:

        image_paths = [args.image_path]

    else:

        image_paths = (
            sorted(input_dir.rglob("*.png"))[:1]
            if input_dir.is_dir()
            else []
        )

    if not image_paths:
        parser.error(
            f"No PNG images found in {input_dir}"
        )

    # --------------------------------------------------------
    # Select encoding methods
    # --------------------------------------------------------

    if args.all_methods:

        methods = [
            ("bernoulli", "even"),
        ]

        methods += [
            ("deterministic", distribution)
            for distribution in DISTRIBUTIONS
        ]

    else:

        methods = [
            (args.mode, args.distribution)
        ]

    # --------------------------------------------------------
    # Process images
    # --------------------------------------------------------

    saved = 0

    print("\nSPIKE ENCODING")
    print("=" * 65)

    for image_path in image_paths:

        if not image_path.is_file():
            parser.error(
                f"Image not found: {image_path}"
            )

        # Load grayscale image.
        with Image.open(image_path) as img:

            pixels = torch.from_numpy(
                np.array(
                    img.convert("L"),
                    copy=True,
                )
            )

        # Preserve relative dataset structure.
        try:

            relative = (
                image_path.resolve()
                .relative_to(input_dir.resolve())
            )

        except ValueError:

            relative = (
                Path("external") / image_path.name
            )

        # Extract class label.
        if (
            len(relative.parts) > 1
            and relative.parts[0] != "external"
        ):

            label = relative.parts[0]

        else:

            label = "unlabeled"

        print(f"\nImage: {image_path.name}")
        print(f"Label: {label}")
        print(f"Shape: {tuple(pixels.shape)}")

        print(
            f"Intensity range: "
            f"{int(pixels.min())} - {int(pixels.max())}"
        )

        # ----------------------------------------------------
        # Encode using selected methods
        # ----------------------------------------------------

        for mode, distribution in methods:

            if mode == "bernoulli":

                method = "bernoulli"

            else:

                method = (
                    f"deterministic_{distribution}"
                )

            spikes = rate_encode(
                pixels,
                num_steps=args.num_steps,
                mode=mode,
                distribution=distribution,
                seed=args.seed,
                bit_depth=8,
            )

            # ------------------------------------------------
            # Save spike tensor
            # ------------------------------------------------

            output_path = (
                save_dir
                / method
                / relative.with_suffix(".pt")
            )

            output_path.parent.mkdir(
                parents=True,
                exist_ok=True,
            )

            torch.save(
                {
                    "spikes": spikes.to(torch.uint8),
                    "label": label,
                    "source_image": str(image_path),
                    "method": method,
                    "num_steps": args.num_steps,
                    "seed": args.seed,
                },
                output_path,
            )

            saved += 1

            # ------------------------------------------------
            # Statistics
            # ------------------------------------------------

            total_spikes = int(
                spikes.sum()
            )

            spike_density = (
                100 * spikes.float().mean().item()
            )

            print(
                f"  {method:24} "
                f"shape={tuple(spikes.shape)} "
                f"spikes={total_spikes:6d} "
                f"density={spike_density:.2f}%"
            )

    # --------------------------------------------------------
    # Summary
    # --------------------------------------------------------

    print("\n" + "=" * 65)

    print(
        f"Images processed: {len(image_paths)}"
    )

    print(
        f"Encoding methods: {len(methods)}"
    )

    print(
        f"Spike tensors saved: {saved}"
    )

    print(
        f"Output directory: {save_dir}"
    )

    print("=" * 65)


if __name__ == "__main__":
    main()