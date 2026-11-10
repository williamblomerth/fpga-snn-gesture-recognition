"""
Visualize saved spike tensors for FPGA-SNN gesture recognition.

Reads existing .pt files without regenerating spikes.

Supports:
    --all-images
    --image paper/paper_001.png
    --method all
    --method bernoulli
    --method even
    --method early
    --method late
    --method random
    --method phase

Each image produces its own visualization containing:
    1. Spike raster
    2. Spike-count map
    3. Population activity
"""

import argparse
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np
import torch


ROOT = Path(__file__).resolve().parents[3]

METHODS = (
    "bernoulli",
    "deterministic_even",
    "deterministic_early",
    "deterministic_late",
    "deterministic_random",
    "deterministic_phase",
)


def main():

    parser = argparse.ArgumentParser(
        description=__doc__
    )

    parser.add_argument(
        "--image",
        default=None,
        help=(
            "Image relative to data/processed/, "
            "e.g. paper/paper_001.png"
        ),
    )

    parser.add_argument(
        "--all-images",
        action="store_true",
        help="Visualize every image with saved spike tensors.",
    )

    parser.add_argument(
        "--method",
        choices=(
            "all",
            *METHODS,
            "even",
            "early",
            "late",
            "random",
            "phase",
        ),
        default="all",
        help="Encoding method to visualize.",
    )

    parser.add_argument(
        "--spikes-dir",
        type=Path,
        default=ROOT / "data/spikes",
        help="Directory containing saved spike tensors.",
    )

    parser.add_argument(
        "--output-dir",
        type=Path,
        default=ROOT / "data/visualizations",
        help="Directory for visualization PNG files.",
    )

    parser.add_argument(
        "--no-show",
        action="store_true",
        help="Save without opening a plot window.",
    )

    args = parser.parse_args()

    # ========================================================
    # Select encoding methods
    # ========================================================

    if args.method == "all":

        methods = METHODS

    elif args.method in METHODS:

        methods = (args.method,)

    else:

        methods = (
            f"deterministic_{args.method}",
        )

    # ========================================================
    # Select images
    # ========================================================

    if args.all_images and args.image:

        parser.error(
            "Use --all-images or --image, not both."
        )

    if args.all_images:

        targets = sorted({
            path.relative_to(args.spikes_dir / method)
            for method in methods
            for path in (
                args.spikes_dir / method
            ).rglob("*.pt")
        })

    elif args.image:

        relative = Path(args.image)

        if relative.is_absolute():

            try:

                relative = relative.relative_to(
                    ROOT / "data/processed"
                )

            except ValueError:

                parser.error(
                    "Absolute image path must be inside "
                    "data/processed/"
                )

        if ".." in relative.parts:

            parser.error(
                "--image cannot contain '..'"
            )

        targets = [
            relative.with_suffix(".pt")
        ]

    else:

        method_dir = (
            args.spikes_dir / methods[0]
        )

        candidates = sorted(
            method_dir.rglob("*.pt")
        )

        targets = (
            [
                candidates[0].relative_to(method_dir)
            ]
            if candidates
            else []
        )

    if not targets:

        parser.error(
            "No saved spike tensors found. "
            "Run rate_encoder.py first."
        )

    # ========================================================
    # Process each image separately
    # ========================================================

    saved = 0

    print("\nSPIKE VISUALIZATION")
    print("=" * 70)

    print(f"Images selected: {len(targets)}")
    print(f"Methods selected: {len(methods)}")

    for target in targets:

        loaded = []

        # ----------------------------------------------------
        # Load saved tensors
        # ----------------------------------------------------

        for method in methods:

            path = (
                args.spikes_dir
                / method
                / target
            )

            if not path.is_file():

                print(
                    f"Skipping missing tensor: {path}"
                )

                continue

            record = torch.load(
                path,
                map_location="cpu",
                weights_only=True,
            )

            spikes = (
                record["spikes"]
                .detach()
                .cpu()
                .numpy()
            )

            if spikes.ndim != 3:

                raise ValueError(
                    f"Expected [T,H,W] in {path}, "
                    f"got {spikes.shape}"
                )

            if not np.isin(
                spikes, [0, 1]
            ).all():

                raise ValueError(
                    f"Nonbinary spikes in {path}"
                )

            loaded.append(
                (method, record, spikes)
            )

        if not loaded:

            print(
                f"Skipping {target}: "
                "No matching tensors."
            )

            continue

        # ----------------------------------------------------
        # Create figure for this image
        # ----------------------------------------------------

        fig, axes = plt.subplots(
            len(loaded),
            3,
            figsize=(
                16,
                3.6 * len(loaded)
            ),
            squeeze=False,
            constrained_layout=True,
        )

        # ----------------------------------------------------
        # Visualize each method
        # ----------------------------------------------------

        for row, (
            method,
            record,
            spikes,
        ) in enumerate(loaded):

            timesteps, height, width = (
                spikes.shape
            )

            # [T,H,W] -> [pixels,T]
            raster = spikes.reshape(
                timesteps, -1
            ).T

            # Total spikes per pixel
            counts = spikes.sum(axis=0)

            # Active pixels per timestep
            activity = spikes.sum(
                axis=(1, 2)
            )

            # -----------------------------------------------
            # Plot 1: Spike raster
            # -----------------------------------------------

            ax = axes[row, 0]

            ax.imshow(
                raster,
                aspect="auto",
                interpolation="nearest",
                cmap="Greys",
                vmin=0,
                vmax=1,
                origin="lower",
            )

            ax.set(
                title=f"{method} | Spike Raster",
                xlabel="Timestep",
                ylabel="Pixel index",
            )

            # -----------------------------------------------
            # Plot 2: Spike-count map
            # -----------------------------------------------

            ax = axes[row, 1]

            ax.imshow(
                counts,
                cmap="viridis",
                vmin=0,
                vmax=timesteps,
                interpolation="nearest",
            )

            ax.set(
                title="Spike-Count Map",
                xlabel="Column",
                ylabel="Row",
            )

            # -----------------------------------------------
            # Plot 3: Population activity
            # -----------------------------------------------

            ax = axes[row, 2]

            ax.bar(
                np.arange(timesteps),
                activity,
            )

            ax.set(
                xlim=(
                    -0.5,
                    timesteps - 0.5,
                ),
                ylim=(
                    0,
                    height * width,
                ),
                title=(
                    "Population Activity | "
                    f"Total={int(activity.sum())}"
                ),
                xlabel="Timestep",
                ylabel="Active pixels",
            )

            # -----------------------------------------------
            # Statistics
            # -----------------------------------------------

            print(
                f"{target} | {method} | "
                f"shape={spikes.shape} | "
                f"spikes={int(activity.sum())} | "
                f"peak={int(activity.max())} | "
                f"label={record.get('label', 'unknown')}"
            )

        # ----------------------------------------------------
        # Save this image's visualization
        # ----------------------------------------------------

        fig.suptitle(
            f"Saved Spike Tensors: {target.as_posix()}"
        )

        output = (
            args.output_dir
            / target.parent
            / (
                f"{target.stem}_"
                f"{args.method}_comparison.png"
            )
        )

        output.parent.mkdir(
            parents=True,
            exist_ok=True,
        )

        fig.savefig(
            output,
            dpi=150,
        )

        print(
            f"Saved visualization: {output}"
        )

        # Avoid opening 10 separate windows.
        if (
            not args.no_show
            and not args.all_images
        ):

            plt.show()

        plt.close(fig)

        saved += 1

    # ========================================================
    # Summary
    # ========================================================

    print("\n" + "=" * 70)

    print(
        f"Visualizations saved: {saved}"
    )

    print(
        f"Output directory: {args.output_dir}"
    )

    print("=" * 70)


if __name__ == "__main__":
    main()