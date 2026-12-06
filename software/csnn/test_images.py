"""Test frames (data/processed/frames32) -> .mem files and the list test.txt, for accuracy.sh."""
from pathlib import Path

import numpy as np
from PIL import Image

out = Path("data/processed/frames32_mem").resolve()
names = []
for png in sorted(Path("data/processed/frames32/test").glob("*/*.png")):
    mem = out / "test" / png.parent.name / (png.stem + ".mem")
    mem.parent.mkdir(parents=True, exist_ok=True)
    mem.write_text("".join(f"{v:02x}\n" for v in np.asarray(Image.open(png)).flatten()))
    names.append(str(mem))
(out / "test.txt").write_text("\n".join(names) + "\n")
