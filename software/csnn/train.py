"""Train the conv SNN on rock-paper-scissors. From the repo root:

    python software/csnn/train.py --size 64                                  # tutorial 6 conv SNN, 20 time steps
    python software/csnn/train.py --model xnor --size 300 --kernel 10 --stride 10   # one-pass XNOR network
    python software/csnn/train.py --model xnor --size 240 --width 400 --kernel 8 --stride 8   # wide frame
"""
import argparse
import time
from pathlib import Path

import torch
import snntorch.functional as SF
from torchvision import datasets, transforms

from model import GestureCSNN
from model_xnor import GestureXnor

p = argparse.ArgumentParser()
p.add_argument("--model", default="csnn", choices=["csnn", "xnor"])
p.add_argument("--size", type=int, default=64)                           # input is size x size gray
p.add_argument("--width", type=int)                                      # xnor only: photo centred in a width x size frame
p.add_argument("--kernel", type=int, default=10)                         # xnor only: layer 1 patch
p.add_argument("--stride", type=int, default=10)                         # xnor only: layer 1 step
p.add_argument("--pool", type=int, default=5)                            # xnor only: cells OR-ed before the readout
p.add_argument("--input", default="pixels", choices=["pixels", "spikes"])
p.add_argument("--augment", action="store_true")                         # random rotate / shift / zoom while training
p.add_argument("--steps", type=int, default=20)
p.add_argument("--epochs", type=int, default=20)
p.add_argument("--batch", type=int, default=32)
p.add_argument("--lr", type=float, default=1e-3)
p.add_argument("--device", default="xpu")
args = p.parse_args()
args.width = args.width or args.size
T = args.steps


def load(root):
    tf = transforms.Compose([
        transforms.Grayscale(),
        transforms.Resize((args.size, args.size)),
        transforms.Pad(((args.width - args.size) // 2, 0), fill=255),    # white on both sides
        transforms.ToTensor(),
    ])
    x, y = zip(*datasets.ImageFolder(root, tf))
    return torch.stack(x), torch.tensor(y)


def encode(img):                             # [batch, 1, H, W] in 0..1 -> [T, batch, 1, H, W]
    if args.input == "pixels":               # tutorial 6: the same image at every step
        return img.expand(T, *img.shape)
    n = torch.round(img * T)                 # the team's deterministic phase code
    phase = (37 * torch.arange(img[0].numel(), device=img.device) % T).view(img[0].shape)
    t = torch.arange(T, device=img.device).view(T, 1, 1, 1, 1)
    return (((t + 1) * n + phase) // T > (t * n + phase) // T).float()


augment = transforms.RandomAffine(15, translate=(0.1, 0.1), scale=(0.8, 1.2), fill=1.0)   # one draw per batch


def run(x, y, train=False):
    net.train(train)
    order = torch.randperm(len(x)) if train else torch.arange(len(x))
    correct = 0
    for i in order.split(args.batch):
        xb, yb = x[i].to(args.device), y[i].to(args.device)
        if train and args.augment:
            xb = augment(xb)
        with torch.set_grad_enabled(train):
            if args.model == "csnn":
                spk = net(encode(xb))            # [T, batch, classes]
            else:
                spk = net(xb)[None]              # one step
            loss = loss_fn(spk, yb)
        if train:
            optimizer.zero_grad()
            loss.backward()
            optimizer.step()
        correct += (spk.sum(0).argmax(1) == yb).sum().item()
    return correct / len(x)


torch.manual_seed(42)
x, y = load("data/raw/tensorflow_rps/rps")
x_test, y_test = load("data/raw/rps-test-set")
i = torch.randperm(len(x))
n_val = len(x) // 5
x_val, y_val, x, y = x[i[:n_val]], y[i[:n_val]], x[i[n_val:]], y[i[n_val:]]

if args.model == "csnn":
    net = GestureCSNN(args.size).to(args.device)
    name = f"size{args.size}_{args.input}"
else:
    net = GestureXnor(args.size, args.width, kernel=args.kernel, stride=args.stride, pool=args.pool).to(args.device)
    name = f"xnor_size{args.size}_k{args.kernel}s{args.stride}"
    if args.width != args.size:
        name = f"xnor_{args.width}x{args.size}_k{args.kernel}s{args.stride}"
optimizer = torch.optim.Adam(net.parameters(), lr=args.lr)
loss_fn = SF.ce_rate_loss()

out = Path("outputs/csnn", name + "_aug" * args.augment)
out.mkdir(parents=True, exist_ok=True)
best = 0
for epoch in range(1, args.epochs + 1):
    start = time.time()
    train_acc = run(x, y, train=True)
    val_acc, test_acc = run(x_val, y_val), run(x_test, y_test)
    if val_acc > best:
        best = val_acc
        torch.save(net.state_dict(), out / "best.pt")
    line = f"epoch {epoch:2d}  train {train_acc:.3f}  val {val_acc:.3f}  test {test_acc:.3f}  {time.time() - start:.1f}s"
    print(line, flush=True)
    with open(out / "log.txt", "a") as f:
        f.write(line + "\n")
