"""Camera-like 800 x 480 frames: a hand pasted on a random background; "nothing" = background only.
camera32() samples a frame to 32 x 32 gray like the FPGA; camera200() averages it to 200 x 120.
"""
from pathlib import Path

import numpy as np
from PIL import Image, ImageDraw, ImageEnhance, ImageFilter

W, H = 800, 480


def cut(photo):                              # hand mask: everything the white background cannot reach from the border
    a = np.asarray(photo).astype(int)
    sat = a.max(2) - a.min(2)
    luma = (77 * a[..., 0] + 150 * a[..., 1] + 29 * a[..., 2]) >> 8
    bg = Image.fromarray((((luma > 215) & (sat < 12)) * 255).astype(np.uint8)).copy()
    w, h = bg.size
    for xy in [(0, 0), (w - 1, 0), (0, h - 1), (w - 1, h - 1), (w // 2, 0), (0, h // 2), (w - 1, h // 2)]:
        if bg.getpixel(xy) == 255:
            ImageDraw.floodfill(bg, xy, 128)
    hand = Image.fromarray(((np.asarray(bg) != 128) * 255).astype(np.uint8))
    return hand.filter(ImageFilter.MinFilter(5)).filter(ImageFilter.MaxFilter(5)).filter(ImageFilter.GaussianBlur(1))


def background(rng):                         # random brightness and blotches, plus a few random shapes as distraction
    blotches = rng.integers(0, 256, (rng.integers(1, 5), rng.integers(1, 7), 3), dtype=np.uint8)
    img = Image.fromarray(blotches).resize((W, H), Image.BICUBIC)
    img = ImageEnhance.Contrast(img).enhance(rng.uniform(0.1, 1.0))
    img = ImageEnhance.Brightness(img).enhance(rng.uniform(0.4, 1.6))
    draw = ImageDraw.Draw(img)
    for _ in range(rng.integers(0, 7)):
        x, y, w, h = (int(v) for v in rng.integers(0, (W, H, 300, 300)))
        colour = tuple(int(v) for v in rng.integers(0, 256, 3))
        kind = rng.integers(0, 3)
        if kind == 0:
            draw.rectangle((x, y, x + w, y + h), fill=colour)
        elif kind == 1:
            draw.ellipse((x, y, x + w, y + h), fill=colour)
        else:
            draw.line((x, y, x + w - 150, y + h - 150), fill=colour, width=int(rng.integers(3, 40)))
    return img.filter(ImageFilter.GaussianBlur(rng.uniform(0, 3)))


def frame(photo, mask, rng):                 # photo None: the background alone
    img = background(rng)
    if photo is not None:
        size = int(rng.uniform(0.6, 1.2) * H)                    # the square photo, 288 to 576 pixels
        angle = rng.uniform(-15, 15)
        if rng.random() < 0.5:                                   # left and right hands
            photo, mask = photo.transpose(Image.FLIP_LEFT_RIGHT), mask.transpose(Image.FLIP_LEFT_RIGHT)
        hand = photo.resize((size, size)).rotate(angle, Image.BILINEAR)
        hand = ImageEnhance.Contrast(hand).enhance(rng.uniform(0.7, 1.3))
        hand = ImageEnhance.Brightness(hand).enhance(rng.uniform(0.6, 1.2))
        x = int(rng.integers(-size // 4, W - 3 * size // 4))
        if rng.random() < 0.7:                                   # arm comes in from the bottom edge
            y = H - size + int(rng.integers(0, size // 8))
        else:                                                    # anywhere
            y = int(rng.integers(-size // 4, H - 3 * size // 4))
        img.paste(hand, (x, y), mask.resize((size, size)).rotate(angle, Image.BILINEAR))
    return img


def gray(a):                                 # the pipeline's gray value of RGB pixels
    r, g, b = a[..., 0] >> 3, a[..., 1] >> 2, a[..., 2] >> 3     # RGB565, as the camera sends it
    return (77 * (r << 3 | r >> 2) + 150 * (g << 2 | g >> 4) + 29 * (b << 3 | b >> 2)) >> 8


def camera32(img):                           # the 32 x 32 gray image gesture_pipeline stores: one pixel per 25 x 15 cell
    return gray(np.asarray(img).astype(int)[7::15, 12::25]).astype(np.uint8)


def camera200(img):                          # 200 x 120: the average of every 4 x 4 block of the gray frame
    return (gray(np.asarray(img).astype(int)).reshape(H // 4, 4, W // 4, 4).sum((1, 3)) >> 4).astype(np.uint8)


def save(job):                               # one frame as .jpg and its two camera images as .png
    path, name, seed = job
    photo = Image.open(path).convert("RGB") if path else None
    img = frame(photo, cut(photo) if photo else None, np.random.default_rng(seed))
    for folder, picture, ending in (("frames", img, ".jpg"), ("frames32", Image.fromarray(camera32(img)), ".png"),
                                    ("frames200", Image.fromarray(camera200(img)), ".png")):
        out = Path("data/processed", folder, name + ending)
        out.parent.mkdir(parents=True, exist_ok=True)
        picture.save(out)


if __name__ == "__main__":                   # write the frames to data/processed, to look at: python software/csnn/frames.py
    from multiprocessing import Pool

    paths = sorted(Path("data/raw/tensorflow_rps/rps").glob("*/*.png"))
    hand = lambda path: path.name.rsplit("-", 1)[0]
    held = {max(hand(q) for q in paths if q.parent == d) for d in {q.parent for q in paths}}
    sets = {"train": ([q for q in paths if hand(q) not in held], 101),                 # train_frames.py, epoch 1
            "val": ([q for q in paths if hand(q) in held], 1),                         # its validation frames
            "test": (sorted(Path("data/raw/rps-test-set").glob("*/*.png")) * 3, 2)}    # its test frames
    jobs = []
    for name, (photos, seed) in sets.items():
        photos = photos + [None] * (len(photos) // 3)
        for i, (q, s) in enumerate(zip(photos, np.random.SeedSequence(seed).spawn(len(photos)))):
            jobs.append((q, f"{name}/{q.parent.name if q else 'nothing'}/{i:04d}_{q.stem if q else 'nothing'}", s))
    Pool().map(save, jobs)
