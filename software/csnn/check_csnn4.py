"""Compare RTL (accuracy.sh results), integer model and PyTorch. From the repo root:
    python software/csnn/check_csnn4.py outputs/csnn/frames32_pixels_bn_e300/best.pt
"""
import sys
from pathlib import Path

import numpy as np
import torch
import torch.nn as nn

from integer_csnn4 import integer_counts
from model import GestureCSNN

CLASSES = ["paper", "rock", "scissors", "nothing"]

rows = [line.strip().split(",") for line in open("data/rtl_accuracy/csnn4/accuracy_results.csv")][1:]
files = [row[0] for row in rows]
label = np.array([CLASSES.index(Path(f).parent.name) for f in files])
gray = np.array([[int(v, 16) for v in open(f)] for f in files]).reshape(-1, 32, 32)
rtl = np.array([row[1:5] for row in rows], int)
integer = np.array([integer_counts(g) for g in gray])

net = GestureCSNN(size=32, num_classes=4)
net.conv1, net.conv2 = nn.Sequential(net.conv1, nn.BatchNorm2d(12)), nn.Sequential(net.conv2, nn.BatchNorm2d(64))
net.load_state_dict(torch.load(sys.argv[1], map_location="cpu"))
net.eval()
x = torch.tensor(gray)[:, None] / 255
with torch.no_grad():
    pytorch = torch.cat([net(x[i].expand(20, *x[i].shape)).sum(0) for i in torch.arange(len(x)).split(64)]).numpy()

print(f"{len(files)} images; output spike counts equal in the RTL and the integer model for {(rtl == integer).all(1).sum()}")
print(f"same class in PyTorch and the RTL for {(pytorch.argmax(1) == rtl.argmax(1)).sum()}")
for name, counts in (("PyTorch", pytorch), ("integer model", integer), ("RTL simulation", rtl)):
    said = counts.argmax(1)
    print(f"\n{name}: {(said == label).sum()} of {len(label)} right ({(said == label).mean():.1%})   rows = shown, columns = said, {CLASSES}")
    print(np.array([[((label == t) & (said == c)).sum() for c in range(4)] for t in range(4)]))
