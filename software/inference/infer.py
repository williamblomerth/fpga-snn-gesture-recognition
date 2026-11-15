"""Run trained gesture SNN inference on an image, folder, or webcam."""

import argparse
import time
from pathlib import Path

import torch
from PIL import Image, ImageOps
from torchvision import transforms

from software.training.models.gesture_snn import GestureSNN
from software.training.encoder.rate_encoder import rate_encode


IMAGE_EXTENSIONS = {
    ".jpg",
    ".jpeg",
    ".png",
    ".bmp",
    ".webp",
}


def load_model(path):
    """Load trained SNN weights and configuration."""

    checkpoint = torch.load(
        path,
        map_location="cpu",
        weights_only=True,
    )

    state = checkpoint["model_state_dict"]
    classes = checkpoint["classes"]
    config = checkpoint["config"]

    model = GestureSNN(
        num_classes=len(classes)
    )

    # Determine the trained input feature count.
    first_weight = next(
        (
            value
            for key, value in state.items()
            if key.endswith("fc1.weight")
        ),
        None,
    )

    if first_weight is None:
        raise ValueError(
            "Checkpoint missing fc1.weight."
        )

    features = first_weight.shape[1]

    # Initialize the lazy input layer.
    with torch.no_grad():
        model(
            torch.zeros(
                1,
                1,
                features,
            )
        )

    model.load_state_dict(state)
    model.eval()

    return (
        model,
        classes,
        config,
        checkpoint["encoding"],
        features,
    )


def preprocess(image, features, config):
    """Convert a raw image into the model's input tensor."""

    image = ImageOps.exif_transpose(image)

    # Convert RGB images to grayscale.
    image = image.convert("L")

    size = config.get("image_size")

    if isinstance(size, (list, tuple)) and len(size) == 2:

        height, width = map(int, size)

    elif isinstance(size, int):

        height = width = size

    else:

        # Infer square input dimensions from the trained weights.
        side = int(features ** 0.5)

        if side * side != features:
            raise ValueError(
                "Cannot infer image dimensions from checkpoint."
            )

        height = width = side

    if height * width != features:
        raise ValueError(
            f"Image dimensions {height}x{width} "
            f"do not match checkpoint input size {features}."
        )

    # Resize image to match training input dimensions.
    image = image.resize(
        (width, height),
        Image.Resampling.BILINEAR,
    )

    # Convert pixels to [0,1] and flatten.
    tensor = transforms.ToTensor()(image)

    tensor = tensor.flatten().unsqueeze(0)

    return tensor


def encode(image_tensor, method, steps):
    """Convert image intensities into spike trains."""

    if method == "bernoulli":

        return rate_encode(
            image_tensor,
            num_steps=steps,
            mode="bernoulli",
        )

    distribution = method.removeprefix(
        "deterministic_"
    )

    return rate_encode(
        image_tensor,
        num_steps=steps,
        mode="deterministic",
        distribution=distribution,
    )


def predict(
    image,
    model,
    classes,
    config,
    method,
    features,
    repeats,
):
    """Run SNN inference and classify an image."""

    # ---------------------------------------------------------
    # Preprocessing
    # ---------------------------------------------------------

    start = time.perf_counter()

    tensor = preprocess(
        image,
        features,
        config,
    )

    preprocessing_ms = (
        time.perf_counter() - start
    ) * 1000

    steps = int(
        config.get("num_steps", 20)
    )

    total_counts = torch.zeros(
        len(classes)
    )

    # ---------------------------------------------------------
    # Spike encoding and SNN inference
    # ---------------------------------------------------------

    start = time.perf_counter()

    with torch.no_grad():

        for _ in range(repeats):

            spikes = encode(
                tensor,
                method,
                steps,
            )

            outputs = model(spikes)

            # Sum output spikes over all timesteps.
            counts = outputs.sum(dim=0)

            total_counts += (
                counts.squeeze(0).cpu()
            )

    inference_ms = (
        time.perf_counter() - start
    ) * 1000

    # ---------------------------------------------------------
    # Classification
    # ---------------------------------------------------------

    top = total_counts.max()

    winners = (
        total_counts == top
    ).nonzero(as_tuple=True)[0]

    if top == 0:

        label = "NO DECISION (silent)"

    elif winners.numel() > 1:

        label = "AMBIGUOUS (tie)"

    else:

        label = classes[
            int(winners.item())
        ]

    return (
        label,
        total_counts.tolist(),
        preprocessing_ms,
        inference_ms,
    )


def main():

    # ---------------------------------------------------------
    # CLI
    # ---------------------------------------------------------

    parser = argparse.ArgumentParser(
        description="Run trained gesture SNN inference."
    )

    source = parser.add_mutually_exclusive_group(
        required=True
    )

    source.add_argument(
        "--image",
        help="Path to one image.",
    )

    source.add_argument(
        "--folder",
        help="Folder containing images.",
    )

    source.add_argument(
        "--webcam",
        action="store_true",
        help="Use a live webcam.",
    )

    parser.add_argument(
        "--checkpoint",
        required=True,
        help="Path to saved best.pt or final.pt.",
    )

    parser.add_argument(
        "--repeats",
        type=int,
        default=1,
        help="Number of spike-train samples per image.",
    )

    parser.add_argument(
        "--camera",
        type=int,
        default=0,
        help="Webcam index.",
    )

    args = parser.parse_args()

    if args.repeats < 1:
        parser.error(
            "--repeats must be >= 1."
        )

    torch.manual_seed(42)

    # ---------------------------------------------------------
    # Load model
    # ---------------------------------------------------------

    (
        model,
        classes,
        config,
        method,
        features,
    ) = load_model(args.checkpoint)

    print(
        f"Loaded {args.checkpoint}\n"
        f"Encoder: {method}\n"
        f"Classes: {classes}"
    )

    # ---------------------------------------------------------
    # Inference helper
    # ---------------------------------------------------------

    def run_one(image, name):

        (
            label,
            counts,
            prep_ms,
            infer_ms,
        ) = predict(
            image,
            model,
            classes,
            config,
            method,
            features,
            args.repeats,
        )

        print(
            f"{name}: {label} | "
            f"spikes={dict(zip(classes, counts))} | "
            f"preprocess={prep_ms:.1f}ms "
            f"inference={infer_ms:.1f}ms"
        )

        return label

    # ---------------------------------------------------------
    # Single image
    # ---------------------------------------------------------

    if args.image:

        with Image.open(args.image) as image:

            run_one(
                image,
                args.image,
            )

    # ---------------------------------------------------------
    # Folder
    # ---------------------------------------------------------

    elif args.folder:

        paths = sorted(
            path
            for path in Path(args.folder).rglob("*")
            if (
                path.is_file()
                and path.suffix.lower()
                in IMAGE_EXTENSIONS
            )
        )

        if not paths:
            parser.error(
                "No supported images found in folder."
            )

        for path in paths:

            try:

                with Image.open(path) as image:

                    run_one(
                        image,
                        str(path),
                    )

            except (OSError, ValueError) as error:

                print(
                    f"SKIP {path}: {error}"
                )

    # ---------------------------------------------------------
    # Live webcam
    # ---------------------------------------------------------

    else:

        try:
            import cv2

        except ImportError as error:

            raise SystemExit(
                "Install webcam support: "
                "pip install opencv-python"
            ) from error

        camera = cv2.VideoCapture(
            args.camera
        )

        if not camera.isOpened():
            raise SystemExit(
                f"Cannot open camera {args.camera}"
            )

        print("Press Q to quit.")

        try:

            while True:

                ok, frame = camera.read()

                if not ok:
                    print(
                        "Camera frame unavailable."
                    )
                    break

                rgb = cv2.cvtColor(
                    frame,
                    cv2.COLOR_BGR2RGB,
                )

                image = Image.fromarray(rgb)

                (
                    label,
                    counts,
                    prep_ms,
                    infer_ms,
                ) = predict(
                    image,
                    model,
                    classes,
                    config,
                    method,
                    features,
                    args.repeats,
                )

                cv2.putText(
                    frame,
                    label,
                    (20, 40),
                    cv2.FONT_HERSHEY_SIMPLEX,
                    0.8,
                    (0, 255, 0),
                    2,
                )

                cv2.putText(
                    frame,
                    f"Inference {infer_ms:.0f} ms",
                    (20, 75),
                    cv2.FONT_HERSHEY_SIMPLEX,
                    0.6,
                    (0, 255, 0),
                    2,
                )

                cv2.imshow(
                    "Gesture SNN - Q to quit",
                    frame,
                )

                if cv2.waitKey(1) & 0xFF == ord("q"):
                    break

        finally:

            camera.release()
            cv2.destroyAllWindows()


if __name__ == "__main__":
    main()