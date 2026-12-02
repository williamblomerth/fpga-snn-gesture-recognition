"""Write the trained XNOR network as integer .mem files for rtl/xnor. From the repo root:

    python software/csnn/export_xnor.py outputs/csnn/xnor_800x480_k16s16_aug/best.pt
"""
import sys
import torch

from model_xnor import GestureXnor

p = torch.load(sys.argv[1], map_location="cpu")
lif_gain = GestureXnor().lif_gain


def pack(values, bits):                      # integers -> one word, values[0] in the lowest bits
    return sum((int(v) & (1 << bits) - 1) << (bits * i) for i, v in enumerate(values))


def write(name, words, bits):                # one hex word per line, two's complement
    with open(f"rtl/xnor/mem/xnor_{name}.mem", "w") as f:
        for word in words:
            f.write(f"{int(word) & (1 << bits) - 1:0{bits // 4}x}\n")


# Layer 1: fire when sum(pixel * weight) >= threshold, pixel 0..255, weight -127..127
w1 = p["w1"] - p["w1"].mean(dim=(1, 2, 3), keepdim=True)
s1 = w1.abs().max() / 127
w1 = torch.round(w1 / s1).flatten(1)                         # [32 filters, 256], position = 16 * y + x
thr1 = torch.ceil(p["theta"].double() * lif_gain * 255 / s1.double())
write("w1", [pack(w1[:, position], 8) for position in range(256)], 256)
write("thr1", thr1.clamp(-2**23 + 1, 2**23 - 1), 24)

# Layer 2: fire when (ones under +1 weights) - (ones under -1 weights) >= threshold
plus = (p["w2"] > 0).permute(0, 2, 3, 1).flatten(1)          # [64 neurons, 288], bit = 32 * (3 * ky + kx) + filter
write("w2", [pack(row, 1) for row in plus], 288)
write("thr2", torch.ceil(p["tau"]).clamp(-289, 289), 12)

# Readout: class sum = bias + 256 * (weights of the bits that are 1), weight -127..127
so = p["wout"].abs().max() / 127
wout = torch.round(p["wout"] / so)                           # [3 classes, 3840], index = 60 * neuron + block
write("wout", [pack(wout[:, index], 8) for index in range(wout.shape[1])], 24)
write("bias", torch.round(p["bout"].double() / so.double() * 256), 32)
