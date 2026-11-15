"""
Image preprocessing for FPGA-SNN gesture recognition.

Supports two modes:

1. Static images:
   Input:  data/raw/<class>/<image>
   Output: data/processed/<class>/<image>.png

2. Jester video frames:
   Input:  data/20bn-jester-v1/<video_id>/<frame>
   Labels: data/jester_labels/validation.csv
   Output: data/jester_preprocessed/<split>/<class>/<video_id>/<frame>.png

Preprocessing operations:
    1. Convert RGB images to grayscale.
    2. Resize images to 32x32 pixels.
    3. Save as 8-bit grayscale PNG files.

Pixel intensities remain in [0, 255].
Normalization is handled by rate_encoder.py.
"""

import argparse
import csv
from pathlib import Path

from PIL import Image
from torchvision import transforms


# ============================================================
# Configuration
# ============================================================

IMAGE_SUFFIXES = {".jpg", ".jpeg", ".png", ".bmp"}

IMAGE_SIZE = (32, 32)


# ============================================================
# Image transformation
# ============================================================

def get_transform():
    """
    Return the preprocessing transformation.

    RGB image
        |
        v
    Grayscale
        |
        v
    Resize to 32x32

    Output remains a PIL image with 8-bit intensities.
    """

    return transforms.Compose(
        [
            transforms.Grayscale(num_output_channels=1),
            transforms.Resize(IMAGE_SIZE),
        ]
    )


# ============================================================
# Static image preprocessing
# ============================================================

def preprocess_static_images(
    input_dir: Path,
    output_dir: Path,
) -> tuple[int, int]:
    """
    Preprocess standalone gesture images.

    Expected input:

        data/raw/
            rock/
                rock_01.png
                rock_02.png

            paper/
                paper_01.png

            scissors/
                scissors_01.png

    Output:

        data/processed/
            rock/
                rock_001.png
                rock_002.png

            paper/
                paper_001.png

            scissors/
                scissors_001.png

    Returns:
        Number of classes processed.
        Number of images processed.
    """

    if not input_dir.is_dir():
        raise FileNotFoundError(
            f"Raw image directory does not exist: {input_dir}"
        )

    transform = get_transform()

    class_dirs = sorted(
        path
        for path in input_dir.iterdir()
        if path.is_dir()
    )

    if not class_dirs:
        raise ValueError(
            f"No class subdirectories found in {input_dir}"
        )

    processed_classes = 0
    processed_images = 0

    print("\nSTATIC IMAGE PREPROCESSING")
    print("--------------------------------")

    for class_dir in class_dirs:

        class_name = class_dir.name

        image_paths = sorted(
            path
            for path in class_dir.rglob("*")
            if path.is_file()
            and path.suffix.lower() in IMAGE_SUFFIXES
        )

        if not image_paths:
            print(f"Skipping empty class: {class_name}")
            continue

        target_dir = output_dir / class_name

        target_dir.mkdir(
            parents=True,
            exist_ok=True,
        )

        print(f"\nProcessing class: {class_name}")

        for image_index, image_path in enumerate(
            image_paths,
            start=1,
        ):

            with Image.open(image_path) as image:

                # Convert input to RGB for consistency.
                image = image.convert("RGB")

                # Convert to grayscale and resize.
                processed = transform(image)

                # Save as grayscale PNG.
                output_filename = (
                    f"{class_name}_{image_index:03d}.png"
                )

                output_path = (
                    target_dir / output_filename
                )

                processed.save(output_path)

            processed_images += 1

            print(
                f"  {image_path.name} "
                f"-> {output_filename}"
            )

        processed_classes += 1

    if processed_images == 0:
        raise ValueError(
            f"No supported images found in {input_dir}"
        )

    return processed_classes, processed_images


# ============================================================
# Jester annotation reader
# ============================================================

def read_annotations(
    annotation_file: Path,
) -> list[tuple[str, str]]:
    """
    Read Jester annotations.

    Expected format:

        video_id;gesture_label

    Example:

        12345;Swiping Left
        67890;Swiping Right
    """

    with annotation_file.open(
        "r",
        encoding="utf-8-sig",
        newline="",
    ) as file:

        sample = file.read(4096)
        file.seek(0)

        delimiter = ";" if ";" in sample else ","

        rows = list(
            csv.reader(
                file,
                delimiter=delimiter,
            )
        )

    annotations = []

    seen_video_ids = set()

    for row_number, row in enumerate(
        rows,
        start=1,
    ):

        if not row or not any(
            field.strip() for field in row
        ):
            continue

        # Skip optional CSV header.
        if (
            row_number == 1
            and len(row) >= 2
            and row[0].strip().lower()
            in {"video_id", "video", "id"}
        ):
            continue

        if len(row) < 2:
            raise ValueError(
                f"{annotation_file}:{row_number}: "
                "Expected video ID and label."
            )

        video_id = row[0].strip()
        label = row[1].strip()

        if not video_id or not label:
            raise ValueError(
                f"{annotation_file}:{row_number}: "
                "Video ID and label cannot be empty."
            )

        if (
            Path(video_id).name != video_id
            or video_id in {".", ".."}
        ):
            raise ValueError(
                f"Invalid video ID: {video_id}"
            )

        if video_id in seen_video_ids:
            raise ValueError(
                f"Duplicate video ID: {video_id}"
            )

        seen_video_ids.add(video_id)

        annotations.append(
            (video_id, label)
        )

    if not annotations:
        raise ValueError(
            f"No labeled videos found in {annotation_file}"
        )

    return annotations


# ============================================================
# Jester video preprocessing
# ============================================================

def preprocess_dataset(
    input_dir: Path,
    annotation_file: Path,
    output_dir: Path,
    split: str,
) -> tuple[int, int]:
    """
    Preprocess Jester video frames.

    Expected input:

        data/20bn-jester-v1/
            12345/
                00001.jpg
                00002.jpg

    Output:

        data/jester_preprocessed/
            validation/
                Swiping Left/
                    12345/
                        frame_00000.png
                        frame_00001.png

    Returns:
        Number of video clips processed.
        Number of frames processed.
    """

    if not input_dir.is_dir():
        raise FileNotFoundError(
            f"Frame directory does not exist: {input_dir}"
        )

    if (
        Path(split).name != split
        or split in {".", ".."}
    ):
        raise ValueError(
            f"Invalid split name: {split}"
        )

    annotations = read_annotations(
        annotation_file
    )

    transform = get_transform()

    processed_clips = 0
    processed_images = 0

    print("\nJESTER VIDEO PREPROCESSING")
    print("--------------------------------")

    for video_id, label in annotations:

        clip_dir = input_dir / video_id

        if not clip_dir.is_dir():
            raise FileNotFoundError(
                f"No extracted frames for video "
                f"{video_id}: {clip_dir}"
            )

        frame_paths = sorted(
            path
            for path in clip_dir.rglob("*")
            if path.is_file()
            and path.suffix.lower() in IMAGE_SUFFIXES
        )

        if not frame_paths:
            raise FileNotFoundError(
                f"No image frames found in {clip_dir}"
            )

        # Sanitize class directory name.
        class_name = (
            label.replace("/", "_")
            .replace("\\", "_")
            .strip()
        )

        if (
            not class_name
            or class_name in {".", ".."}
        ):
            raise ValueError(
                f"Invalid class label: {label}"
            )

        class_dir = (
            output_dir
            / split
            / class_name
            / video_id
        )

        class_dir.mkdir(
            parents=True,
            exist_ok=True,
        )

        print(
            f"\nVideo: {video_id} "
            f"| Class: {class_name}"
        )

        for frame_index, frame_path in enumerate(
            frame_paths
        ):

            with Image.open(frame_path) as frame:

                frame = frame.convert("RGB")

                processed = transform(frame)

                output_filename = (
                    f"frame_{frame_index:05d}.png"
                )

                output_path = (
                    class_dir / output_filename
                )

                processed.save(output_path)

        processed_clips += 1

        processed_images += len(frame_paths)

        print(
            f"  Processed {len(frame_paths)} frames"
        )

    return processed_clips, processed_images


# ============================================================
# Main
# ============================================================

def main():

    parser = argparse.ArgumentParser(
        description=(
            "Preprocess static gesture images or "
            "Jester video frames into 32x32 grayscale PNGs."
        )
    )

    # --------------------------------------------------------
    # Mode selection
    # --------------------------------------------------------

    parser.add_argument(
        "--mode",
        choices=("static", "jester"),
        default="static",
        help=(
            "static: process standalone gesture images. "
            "jester: process labeled video frames."
        ),
    )

    # --------------------------------------------------------
    # Input directory
    # --------------------------------------------------------

    parser.add_argument(
        "--input-dir",
        type=Path,
        default=None,
        help="Input directory containing raw images.",
    )

    # --------------------------------------------------------
    # Output directory
    # --------------------------------------------------------

    parser.add_argument(
        "--output-dir",
        type=Path,
        default=None,
        help="Directory for preprocessed images.",
    )

    # --------------------------------------------------------
    # Jester annotations
    # --------------------------------------------------------

    parser.add_argument(
        "--annotations",
        type=Path,
        default=Path(
            "data/jester_labels/validation.csv"
        ),
        help="Jester annotation CSV.",
    )

    # --------------------------------------------------------
    # Dataset split
    # --------------------------------------------------------

    parser.add_argument(
        "--split",
        default="validation",
        help="Jester dataset split.",
    )

    args = parser.parse_args()

    # --------------------------------------------------------
    # Static image mode
    # --------------------------------------------------------

    if args.mode == "static":

        input_dir = (
            args.input_dir
            if args.input_dir is not None
            else Path("data/raw/tensorflow_rps/rps")
        )

        output_dir = (
            args.output_dir
            if args.output_dir is not None
            else Path("data/processed/tensorflow_rps")
        )

        classes, images = preprocess_static_images(
            input_dir=input_dir,
            output_dir=output_dir,
        )

        print("\nPREPROCESSING COMPLETE")
        print("--------------------------------")
        print(f"Mode: Static images")
        print(f"Classes processed: {classes}")
        print(f"Images processed: {images}")
        print(f"Output directory: {output_dir}")

    # --------------------------------------------------------
    # Jester video mode
    # --------------------------------------------------------

    else:

        input_dir = (
            args.input_dir
            if args.input_dir is not None
            else Path("data/20bn-jester-v1")
        )

        output_dir = (
            args.output_dir
            if args.output_dir is not None
            else Path("data/jester_preprocessed")
        )

        clips, images = preprocess_dataset(
            input_dir=input_dir,
            annotation_file=args.annotations,
            output_dir=output_dir,
            split=args.split,
        )

        print("\nPREPROCESSING COMPLETE")
        print("--------------------------------")
        print(f"Mode: Jester videos")
        print(f"Clips processed: {clips}")
        print(f"Frames processed: {images}")
        print(
            f"Output directory: "
            f"{output_dir / args.split}"
        )


if __name__ == "__main__":
    main()