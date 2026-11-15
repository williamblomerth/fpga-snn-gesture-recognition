"""
Dataset loading and splitting for SNN gesture recognition.

Responsibilities:
    1. Load images from class-specific directories.
    2. Convert images to normalized grayscale tensors.
    3. Automatically determine class labels.
    4. Create reproducible training, validation, and test splits.
    5. Create PyTorch DataLoaders.

Spike encoding is NOT performed here.
It is handled separately by rate_encoder.py.
"""

from dataclasses import dataclass
from pathlib import Path

import torch
from torch.utils.data import DataLoader, Subset
from torchvision import datasets, transforms


# ============================================================
# Dataset container
# ============================================================

@dataclass
class DatasetBundle:
    """
    Store datasets and their associated metadata.
    """

    train: object
    validation: object
    test: object

    classes: list[str]
    class_to_idx: dict[str, int]

    split_indices: dict[str, list[int]]


# ============================================================
# Image transformations
# ============================================================

def image_transform(image_size=None):
    """
    Convert images to grayscale PyTorch tensors.

    Args:
        image_size:
            Optional image dimension.

            None:
                Preserve original image dimensions.

            Integer:
                Resize images to image_size x image_size.

    Returns:
        torchvision transformation pipeline.
    """

    transform_steps = [
        transforms.Grayscale(num_output_channels=1)
    ]

    if image_size is not None:

        if image_size < 1:
            raise ValueError(
                "image_size must be greater than zero."
            )

        transform_steps.append(
            transforms.Resize(
                (image_size, image_size)
            )
        )

    # Convert pixel values to floating-point values in [0, 1].
    transform_steps.append(
        transforms.ToTensor()
    )

    return transforms.Compose(transform_steps)


# ============================================================
# Load image dataset
# ============================================================

def load_image_folder(
    root,
    image_size=None,
):
    """
    Load images from class-specific directories.

    Expected directory structure:

        data/processed/
            paper/
                image1.png
                image2.png

            rock/
                image1.png
                image2.png

            scissors/
                image1.png
                image2.png

    Class labels are assigned automatically by ImageFolder.
    """

    root = Path(root)

    if not root.is_dir():
        raise FileNotFoundError(
            f"Dataset directory not found: {root}"
        )

    dataset = datasets.ImageFolder(
        root=str(root),
        transform=image_transform(image_size),
    )

    if len(dataset) == 0:
        raise ValueError(
            f"No images found in {root}"
        )

    return dataset


# ============================================================
# Reproducible dataset splitting
# ============================================================

def stratified_split(
    targets,
    num_classes,
    validation_fraction=0.2,
    test_fraction=0.0,
    seed=42,
):
    """
    Split images independently within each class.

    This helps preserve class representation across splits.

    The same seed and dataset produce the same split indices.
    """

    generator = torch.Generator().manual_seed(seed)

    split_indices = {
        "train": [],
        "validation": [],
        "test": [],
    }

    for class_id in range(num_classes):

        # Find all images belonging to this class.
        class_indices = [
            index
            for index, target in enumerate(targets)
            if target == class_id
        ]

        count = len(class_indices)

        if count == 0:
            raise ValueError(
                f"Class {class_id} contains no images."
            )

        # Randomly shuffle indices reproducibly.
        permutation = torch.randperm(
            count,
            generator=generator,
        ).tolist()

        shuffled = [
            class_indices[i]
            for i in permutation
        ]

        # Calculate split sizes.
        n_validation = round(
            count * validation_fraction
        )

        n_test = round(
            count * test_fraction
        )

        n_train = (
            count - n_validation - n_test
        )

        if n_train < 1:
            raise ValueError(
                f"Class {class_id} has insufficient images "
                "for the requested dataset split."
            )

        # Assign validation images.
        split_indices["validation"].extend(
            shuffled[:n_validation]
        )

        # Assign test images.
        split_indices["test"].extend(
            shuffled[
                n_validation:
                n_validation + n_test
            ]
        )

        # Assign training images.
        split_indices["train"].extend(
            shuffled[
                n_validation + n_test:
            ]
        )

    # Shuffle the final indices within each split.
    for split_name in split_indices:

        indices = split_indices[split_name]

        if len(indices) > 0:

            permutation = torch.randperm(
                len(indices),
                generator=generator,
            ).tolist()

            split_indices[split_name] = [
                indices[i]
                for i in permutation
            ]

    return split_indices


# ============================================================
# Prepare training, validation, and test datasets
# ============================================================

def prepare_datasets(
    data_root="data/processed",
    *,
    validation_root=None,
    test_root=None,
    validation_fraction=0.2,
    test_fraction=0.0,
    seed=42,
    image_size=None,
):
    """
    Load the dataset and create reproducible splits.

    Args:
        data_root:
            Directory containing class-specific image folders.

        validation_root:
            Optional separate validation dataset directory.

        test_root:
            Optional separate test dataset directory.

        validation_fraction:
            Fraction reserved for validation.

        test_fraction:
            Fraction reserved for testing.

        seed:
            Random seed for reproducible splitting.

        image_size:
            Optional image resizing dimension.

    Returns:
        DatasetBundle containing datasets and metadata.
    """

    # --------------------------------------------------------
    # Validate arguments
    # --------------------------------------------------------

    if not 0 <= validation_fraction < 1:
        raise ValueError(
            "validation_fraction must be between 0 and 1."
        )

    if not 0 <= test_fraction < 1:
        raise ValueError(
            "test_fraction must be between 0 and 1."
        )

    if validation_fraction + test_fraction >= 1:
        raise ValueError(
            "Validation and test fractions must sum "
            "to less than 1."
        )

    if (
        validation_root is not None
        and validation_fraction != 0
    ):
        raise ValueError(
            "Set validation_fraction=0 when "
            "providing validation_root."
        )

    if (
        test_root is not None
        and test_fraction != 0
    ):
        raise ValueError(
            "Set test_fraction=0 when providing test_root."
        )

    # --------------------------------------------------------
    # Load primary dataset
    # --------------------------------------------------------

    base_dataset = load_image_folder(
        root=data_root,
        image_size=image_size,
    )

    classes = list(base_dataset.classes)

    class_to_idx = dict(
        base_dataset.class_to_idx
    )

    # --------------------------------------------------------
    # Generate reproducible split indices
    # --------------------------------------------------------

    split_indices = stratified_split(
        targets=base_dataset.targets,
        num_classes=len(classes),
        validation_fraction=validation_fraction,
        test_fraction=test_fraction,
        seed=seed,
    )

    # --------------------------------------------------------
    # Training dataset
    # --------------------------------------------------------

    train_dataset = Subset(
        base_dataset,
        split_indices["train"],
    )

    # --------------------------------------------------------
    # Validation dataset
    # --------------------------------------------------------

    if validation_root is not None:

        validation_dataset = load_image_folder(
            root=validation_root,
            image_size=image_size,
        )

    else:

        validation_dataset = Subset(
            base_dataset,
            split_indices["validation"],
        )

    # --------------------------------------------------------
    # Test dataset
    # --------------------------------------------------------

    if test_root is not None:

        test_dataset = load_image_folder(
            root=test_root,
            image_size=image_size,
        )

    elif len(split_indices["test"]) > 0:

        test_dataset = Subset(
            base_dataset,
            split_indices["test"],
        )

    else:

        test_dataset = None

    # --------------------------------------------------------
    # Verify class mappings
    # --------------------------------------------------------

    for name, dataset in (
        ("validation", validation_dataset),
        ("test", test_dataset),
    ):

        if isinstance(dataset, datasets.ImageFolder):

            if dataset.class_to_idx != class_to_idx:
                raise ValueError(
                    f"{name} dataset class mapping "
                    "does not match training dataset."
                )

    # --------------------------------------------------------
    # Validate dataset sizes
    # --------------------------------------------------------

    if len(train_dataset) == 0:
        raise ValueError(
            "Training dataset is empty."
        )

    if len(validation_dataset) == 0:
        raise ValueError(
            "Validation dataset is empty. "
            "Increase the dataset size or "
            "provide a separate validation directory."
        )

    # --------------------------------------------------------
    # Return dataset bundle
    # --------------------------------------------------------

    return DatasetBundle(
        train=train_dataset,
        validation=validation_dataset,
        test=test_dataset,
        classes=classes,
        class_to_idx=class_to_idx,
        split_indices=split_indices,
    )


# ============================================================
# DataLoader creation
# ============================================================

def make_loader(
    dataset,
    *,
    batch_size=32,
    shuffle=False,
    num_workers=0,
    seed=42,
    pin_memory=False,
):
    """
    Create a PyTorch DataLoader.

    Args:
        dataset:
            Dataset to load.

        batch_size:
            Number of images processed per batch.

        shuffle:
            Whether to shuffle images each epoch.

        num_workers:
            Number of subprocesses used for data loading.

        seed:
            Random seed for reproducible shuffling.

        pin_memory:
            Enable pinned memory for CUDA transfers.

    Returns:
        PyTorch DataLoader.
    """

    if batch_size < 1:
        raise ValueError(
            "batch_size must be greater than zero."
        )

    if num_workers < 0:
        raise ValueError(
            "num_workers cannot be negative."
        )

    generator = torch.Generator().manual_seed(seed)

    loader = DataLoader(
        dataset,
        batch_size=batch_size,
        shuffle=shuffle,
        num_workers=num_workers,
        pin_memory=pin_memory,
        generator=generator,
    )

    return loader