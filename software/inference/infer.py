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


def get_true_label(path, classes):
    """Infer the ground-truth label from the parent directory."""

    class_lookup = {
        name.lower(): name
        for name in classes
    }

    return class_lookup.get(
        path.parent.name.lower()
    )


def percentage(numerator, denominator):
    """Calculate a percentage safely."""

    if denominator == 0:
        return 0.0

    return 100.0 * numerator / denominator


class AccuracyTracker:
    """Track classification accuracy and confusion statistics."""

    def __init__(self, classes):

        self.classes = classes

        self.total = 0
        self.correct = 0
        self.incorrect = 0
        self.ambiguous = 0
        self.silent = 0
        self.skipped = 0
        self.unlabeled = 0

        # Standard argmax accuracy.
        # Matches the training script and FPGA tie handling.
        self.argmax_correct = 0

        self.class_total = {
            name: 0
            for name in classes
        }

        self.class_correct = {
            name: 0
            for name in classes
        }

        self.class_argmax_correct = {
            name: 0
            for name in classes
        }

        self.class_ambiguous = {
            name: 0
            for name in classes
        }

        self.class_silent = {
            name: 0
            for name in classes
        }

        # Confusion matrix including rejected predictions.
        self.confusion = {
            actual: {
                predicted: 0
                for predicted in classes
            }
            for actual in classes
        }

        # Standard argmax confusion matrix.
        self.argmax_confusion = {
            actual: {
                predicted: 0
                for predicted in classes
            }
            for actual in classes
        }

    def update(self, true_label, predicted_label, counts):
        """Update statistics for one inference result."""

        if true_label is None:

            self.unlabeled += 1
            return

        self.total += 1
        self.class_total[true_label] += 1

        # -----------------------------------------------------
        # Standard argmax classification
        # -----------------------------------------------------

        argmax_index = int(
            torch.tensor(counts).argmax().item()
        )

        argmax_label = self.classes[argmax_index]

        self.argmax_confusion[
            true_label
        ][argmax_label] += 1

        if argmax_label == true_label:

            self.argmax_correct += 1

            self.class_argmax_correct[
                true_label
            ] += 1

        # -----------------------------------------------------
        # Classification with ambiguity rejection
        # -----------------------------------------------------

        if predicted_label == "AMBIGUOUS (tie)":

            self.ambiguous += 1
            self.class_ambiguous[true_label] += 1

        elif predicted_label == "NO DECISION (silent)":

            self.silent += 1
            self.class_silent[true_label] += 1

        else:

            self.confusion[
                true_label
            ][predicted_label] += 1

            if predicted_label == true_label:

                self.correct += 1
                self.class_correct[true_label] += 1

            else:

                self.incorrect += 1

    def print_summary(self):
        """Print overall and per-class classification results."""

        print("\n" + "=" * 80)
        print("INFERENCE ACCURACY SUMMARY")
        print("=" * 80)

        print(f"Total labeled images:      {self.total}")
        print(f"Correct predictions:       {self.correct}")
        print(f"Incorrect predictions:     {self.incorrect}")
        print(f"Ambiguous predictions:     {self.ambiguous}")
        print(f"Silent predictions:        {self.silent}")
        print(f"Unlabeled images:          {self.unlabeled}")
        print(f"Skipped images:            {self.skipped}")

        if self.total == 0:

            print(
                "\nAccuracy unavailable: "
                "no labeled images were evaluated."
            )

            print("=" * 80)
            return

        # -----------------------------------------------------
        # Overall accuracy
        # -----------------------------------------------------

        strict_accuracy = percentage(
            self.correct,
            self.total,
        )

        argmax_accuracy = percentage(
            self.argmax_correct,
            self.total,
        )

        decided = (
            self.total
            - self.ambiguous
            - self.silent
        )

        decided_accuracy = percentage(
            self.correct,
            decided,
        )

        ambiguity_rate = percentage(
            self.ambiguous,
            self.total,
        )

        silent_rate = percentage(
            self.silent,
            self.total,
        )

        coverage = percentage(
            decided,
            self.total,
        )

        print("\nOVERALL PERFORMANCE")
        print("-" * 80)

        print(
            f"Strict accuracy:           "
            f"{strict_accuracy:.2f}% "
            f"({self.correct}/{self.total})"
        )

        print(
            f"Standard argmax accuracy:  "
            f"{argmax_accuracy:.2f}% "
            f"({self.argmax_correct}/{self.total})"
        )

        if decided > 0:

            print(
                f"Accuracy excluding ties "
                f"and silence: "
                f"{decided_accuracy:.2f}% "
                f"({self.correct}/{decided})"
            )

        else:

            print(
                "Accuracy excluding ties "
                "and silence: N/A"
            )

        print(
            f"Ambiguity rate:            "
            f"{ambiguity_rate:.2f}%"
        )

        print(
            f"Silent rate:               "
            f"{silent_rate:.2f}%"
        )

        print(
            f"Decision coverage:         "
            f"{coverage:.2f}%"
        )

        # -----------------------------------------------------
        # Per-class accuracy
        # -----------------------------------------------------

        print("\nPER-CLASS ACCURACY")
        print("-" * 80)

        print(
            f"{'Class':<12}"
            f"{'Total':>8}"
            f"{'Correct':>10}"
            f"{'Ties':>8}"
            f"{'Silent':>8}"
            f"{'Strict Acc.':>14}"
            f"{'Argmax Acc.':>14}"
        )

        for name in self.classes:

            total = self.class_total[name]
            correct = self.class_correct[name]

            strict = percentage(
                correct,
                total,
            )

            argmax = percentage(
                self.class_argmax_correct[name],
                total,
            )

            strict_text = (
                f"{strict:.2f}%"
                if total > 0
                else "N/A"
            )

            argmax_text = (
                f"{argmax:.2f}%"
                if total > 0
                else "N/A"
            )

            print(
                f"{name:<12}"
                f"{total:>8}"
                f"{correct:>10}"
                f"{self.class_ambiguous[name]:>8}"
                f"{self.class_silent[name]:>8}"
                f"{strict_text:>14}"
                f"{argmax_text:>14}"
            )

        # -----------------------------------------------------
        # Confusion matrix with ambiguity rejection
        # -----------------------------------------------------

        print("\nCONFUSION MATRIX")
        print("Rows = actual class, columns = predicted class")
        print("-" * 80)

        header = f"{'Actual':<15}"

        for name in self.classes:

            header += f"{name:>12}"

        header += f"{'Tie':>12}"
        header += f"{'Silent':>12}"

        print(header)

        for actual in self.classes:

            row = f"{actual:<15}"

            for predicted in self.classes:

                row += (
                    f"{self.confusion[actual][predicted]:>12}"
                )

            row += (
                f"{self.class_ambiguous[actual]:>12}"
            )

            row += (
                f"{self.class_silent[actual]:>12}"
            )

            print(row)

        # -----------------------------------------------------
        # Standard argmax confusion matrix
        # -----------------------------------------------------

        print("\nSTANDARD ARGMAX CONFUSION MATRIX")
        print("Matches training and FPGA classification rules")
        print("-" * 80)

        header = f"{'Actual':<15}"

        for name in self.classes:

            header += f"{name:>12}"

        print(header)

        for actual in self.classes:

            row = f"{actual:<15}"

            for predicted in self.classes:

                row += (
                    f"{self.argmax_confusion[actual][predicted]:>12}"
                )

            print(row)

        print("=" * 80)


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

        return label, counts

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

        tracker = AccuracyTracker(classes)

        for path in paths:

            try:

                with Image.open(path) as image:

                    label, counts = run_one(
                        image,
                        str(path),
                    )

                true_label = get_true_label(
                    path,
                    classes,
                )

                tracker.update(
                    true_label,
                    label,
                    counts,
                )

            except (OSError, ValueError) as error:

                tracker.skipped += 1

                print(
                    f"SKIP {path}: {error}"
                )

        # Print accuracy after all images have been evaluated.
        tracker.print_summary()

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