"""Copy of export_csnn.py: batch norm folded in, 24-bit layer 1 weights, 4 classes. From the repo root:
    python software/csnn/export_csnn4.py outputs/csnn/frames32_pixels_bn_e300/best.pt
"""
import sys
import torch

p = torch.load(sys.argv[1], map_location="cpu")
Q = 4096                                     # Q4.12: 1.0 = 4096


def pack(values, bits):                      # integers -> one word, values[0] in the lowest bits
    return sum((int(v) & (1 << bits) - 1) << (bits * i) for i, v in enumerate(values))


def write(name, words, bits):                # one hex word per line, two's complement
    with open(f"rtl/csnn/mem/csnn4_{name}.mem", "w") as f:
        for word in words:
            f.write(f"{int(word) & (1 << bits) - 1:0{bits // 4}x}\n")


def fold(n):                                 # conv n with its batch norm folded in: weights, bias
    scale = p[f"conv{n}.1.weight"].double() / (p[f"conv{n}.1.running_var"].double() + 1e-5).sqrt()
    bias = (p[f"conv{n}.0.bias"].double() - p[f"conv{n}.1.running_mean"].double()) * scale + p[f"conv{n}.1.bias"].double()
    return p[f"conv{n}.0.weight"].double() * scale.view(-1, 1, 1, 1), bias


# Layer 1 works on pixels 0..255, so its weights carry the 1/255 (times 256, shifted out again in the RTL)
weight, bias = fold(1)
w1 = torch.round(weight * Q * 256 / 255).flatten(1)                           # [12 filters, 25 taps], tap = 5 * ky + kx
write("w1", w1.flatten(), 24)
write("b1", torch.round(bias * Q * 256), 24)

# Layer 2: one word per filter and tap = its 12 input channels
weight, bias = fold(2)
w2 = torch.round(weight * Q).permute(0, 2, 3, 1).flatten(0, 2)                # [64 filters * 25 taps, 12 channels]
write("w2", [pack(row, 16) for row in w2], 192)
write("b2", torch.round(bias * Q), 16)

# Layer 3: one word per layer 2 neuron = its 4 class weights. Neuron = (5 * row + column) * 64 + filter
w3 = torch.round(p["fc1.weight"].double() * Q).view(4, 64, 25).permute(2, 1, 0).flatten(0, 1)   # [1600, 4 classes]
write("w3", [pack(row, 16) for row in w3], 64)
write("b3", torch.round(p["fc1.bias"].double() * Q), 16)
