"""Copy of train_frames.py for the 32 x 32 network (model.py, 4 classes). From the repo root:
    python software/csnn/train_frames32.py --bn --epochs 300 --name my_run --device cuda
Output: outputs/csnn/<name>/
"""
import argparse
import time
from multiprocessing import get_context
from pathlib import Path

import numpy as np
import torch
import torch.nn as nn
import snntorch.functional as SF
from PIL import Image

from frames import cut, frame, camera32
from model import GestureCSNN

p = argparse.ArgumentParser()
p.add_argument("--bn", action="store_true")
p.add_argument("--steps", type=int, default=20)
p.add_argument("--epochs", type=int, default=60)
p.add_argument("--batch", type=int, default=32)
p.add_argument("--lr", type=float, default=1e-3)
p.add_argument("--device", default="xpu")
p.add_argument("--name")
args = p.parse_args()
T = args.steps
CLASSES = ["paper", "rock", "scissors", "nothing"]


def photo(path):                             # (photo, hand mask, class)
    img = Image.open(path).convert("RGB")
    return img, cut(img), CLASSES.index(path.parent.name)


def shot(img, mask, seed):                   # one 32 x 32 camera image
    return camera32(frame(img, mask, np.random.default_rng(seed)))


def make(photos, seed):                      # one frame per photo, plus a third as many frames of nothing
    jobs = [(img, mask) for img, mask, _ in photos] + [(None, None)] * (len(photos) // 3)
    seeds = np.random.SeedSequence(seed).spawn(len(jobs))
    x = pool.starmap(shot, [(img, mask, s) for (img, mask), s in zip(jobs, seeds)])
    y = [label for _, _, label in photos] + [3] * (len(photos) // 3)
    return torch.tensor(np.stack(x))[:, None] / 255, torch.tensor(y)


def run(x, y, train=False):
    net.train(train)
    order = torch.randperm(len(x)) if train else torch.arange(len(x))
    correct = 0
    for i in order.split(args.batch):
        xb, yb = x[i].to(args.device), y[i].to(args.device)
        with torch.set_grad_enabled(train):
            spk = net(xb.expand(T, *xb.shape))   # [T, batch, classes]; the same image at every step
            loss = loss_fn(spk, yb)
        if train:
            optimizer.zero_grad()
            loss.backward()
            optimizer.step()
        correct += (spk.sum(0).argmax(1) == yb).sum().item()
    return correct / len(x)


pool = get_context("fork").Pool(16)          # frames are drawn on the CPU while the network trains on the GPU
torch.manual_seed(42)
paths = sorted(Path("data/raw/tensorflow_rps/rps").glob("*/*.png"))
hand = lambda path: path.name.rsplit("-", 1)[0]                           # paper01, rock07-k03, ...
held = {max(hand(q) for q in paths if q.parent == d) for d in {q.parent for q in paths}}   # last hand of each class
train = pool.map(photo, [q for q in paths if hand(q) not in held])
x_val, y_val = make(pool.map(photo, [q for q in paths if hand(q) in held]), 1)
x_test, y_test = make(pool.map(photo, sorted(Path("data/raw/rps-test-set").glob("*/*.png"))) * 3, 2)

net = GestureCSNN(size=32, num_classes=4)
if args.bn:
    net.conv1, net.conv2 = nn.Sequential(net.conv1, nn.BatchNorm2d(12)), nn.Sequential(net.conv2, nn.BatchNorm2d(64))
net = net.to(args.device)
name = args.name or f"frames32_pixels{'_bn' if args.bn else ''}_e{args.epochs}"
optimizer = torch.optim.Adam(net.parameters(), lr=args.lr)
loss_fn = SF.ce_rate_loss()

out = Path("outputs/csnn", name)
out.mkdir(parents=True, exist_ok=True)
best = 0
for epoch in range(1, args.epochs + 1):
    start = time.time()
    x, y = make(train, 100 + epoch)          # new backgrounds, places and sizes every epoch
    train_acc = run(x, y, train=True)
    val_acc, test_acc = run(x_val, y_val), run(x_test, y_test)
    if val_acc > best:
        best = val_acc
        torch.save(net.state_dict(), out / "best.pt")
    line = f"epoch {epoch:2d}  train {train_acc:.3f}  val {val_acc:.3f}  test {test_acc:.3f}  {time.time() - start:.1f}s"
    print(line, flush=True)
    with open(out / "log.txt", "a") as f:
        f.write(line + "\n")


net.load_state_dict(torch.load(out / "best.pt"))                          # the saved network on the test frames
with torch.no_grad():
    said = torch.cat([net(x_test[i].to(args.device).expand(T, len(i), 1, 32, 32)).sum(0).argmax(1).cpu() for i in torch.arange(len(x_test)).split(args.batch)])
print("test frames: rows = shown, columns = said,", CLASSES)
print(torch.stack([torch.bincount(said[y_test == c], minlength=4) for c in range(4)]).numpy())
