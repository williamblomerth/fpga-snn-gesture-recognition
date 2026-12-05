"""One picture -> frame.mem, frame32.mem, frame_class.mem for gesture_csnn4_pipeline_tb.sv (used by chain.sh)."""
import sys
from pathlib import Path

import numpy as np
from PIL import Image

from frames import camera32
from integer_csnn4 import integer_counts

img = Image.open(sys.argv[1]).convert("RGB").resize((800, 480))
a = np.asarray(img).astype(int)
rgb565 = (a[..., 0] >> 3) << 11 | (a[..., 1] >> 2) << 5 | a[..., 2] >> 3
gray = camera32(img)
counts = integer_counts(gray.astype(np.int64))

out = Path("data/rtl_accuracy/csnn4_pipeline")
out.mkdir(parents=True, exist_ok=True)
(out / "frame.mem").write_text("".join(f"{v:04x}\n" for v in rgb565.flatten()))
(out / "frame32.mem").write_text("".join(f"{v:02x}\n" for v in gray.flatten()))
(out / "frame_class.mem").write_text(f"{0x30 + counts.argmax():02x}\n")
print(sys.argv[1], "spike counts", counts, "class", counts.argmax())
