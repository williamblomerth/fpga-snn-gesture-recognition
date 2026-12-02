"""Write the trained conv SNN as Q4.12 .mem files for rtl/csnn. From the repo root:

    python software/csnn/export_csnn.py outputs/csnn/size32_pixels_aug/best.pt
"""
import sys
import torch

p = torch.load(sys.argv[1], map_location="cpu")
Q = 4096                                     # Q4.12: 1.0 = 4096


def pack(values, bits):                      # integers -> one word, values[0] in the lowest bits
    return sum((int(v) & (1 << bits) - 1) << (bits * i) for i, v in enumerate(values))


def write(name, words, bits):                # one hex word per line, two's complement
    with open(f"rtl/csnn/mem/csnn_{name}.mem", "w") as f:
        for word in words:
            f.write(f"{int(word) & (1 << bits) - 1:0{bits // 4}x}\n")


# Layer 1 works on pixels 0..255, so its weights carry the 1/255 (times 256, shifted out again in the RTL)
w1 = torch.round(p["conv1.weight"].double() * Q * 256 / 255).flatten(1)      # [12 filters, 25 taps], tap = 5 * ky + kx
write("w1", w1.flatten(), 16)
write("b1", torch.round(p["conv1.bias"].double() * Q * 256), 24)

# Layer 2: one word per filter and tap = its 12 input channels
w2 = torch.round(p["conv2.weight"].double() * Q).permute(0, 2, 3, 1).flatten(0, 2)   # [64 filters * 25 taps, 12 channels]
write("w2", [pack(row, 16) for row in w2], 192)
write("b2", torch.round(p["conv2.bias"].double() * Q), 16)

# Layer 3: one word per layer 2 neuron = its 3 class weights. Neuron = (5 * row + column) * 64 + filter
w3 = torch.round(p["fc1.weight"].double() * Q).view(3, 64, 25).permute(2, 1, 0).flatten(0, 1)   # [1600, 3 classes]
write("w3", [pack(row, 16) for row in w3], 48)
write("b3", torch.round(p["fc1.bias"].double() * Q), 16)
