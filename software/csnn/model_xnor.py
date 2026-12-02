import torch
import torch.nn as nn
import torch.nn.functional as F


def ste(hard, soft):
    """Forward: hard value. Backward: gradient of soft."""
    return soft + (hard - soft).detach()


def step(v):
    """Spike / binarize: 1 where v >= 0, with a sigmoid surrogate gradient scaled to the spread of v."""
    return ste((v >= 0).float(), torch.sigmoid(4 * v / v.detach().std().clamp(min=1e-6)))


def quant8(w):
    """8-bit weights with one shared scale."""
    s = w.detach().abs().max().clamp(min=1e-8) / 127
    return ste(torch.round(w / s) * s, w)


def binary(w):
    """1-bit weights as -1 / +1."""
    return ste(torch.where(w > 0, torch.ones_like(w), -torch.ones_like(w)), w.clamp(-1, 1))


class GestureXnor(nn.Module):
    """
    The blocks of snn_yolo_style_eff/python/model2.py with a classifier readout. One pass, no time loop.

    Input:  x   (B, 1, height, width) grayscale in [0, 1]
    Output: out (B, n_cls) class scores
    """

    def __init__(self, height=300, width=300, n_feat=32, d=64, kernel=10, stride=10, pool=5, n_cls=3,
                 beta=1 - 2**-3, t_enc=8):
        super().__init__()
        self.stride = stride
        self.pad = kernel - stride                 # 0 when the patches do not overlap
        self.pool = pool
        # A constant current I reaches theta within t_enc steps iff I >= theta * lif_gain
        self.lif_gain = (1 - beta) / (1 - beta**t_enc)
        rows = (height + 2 * self.pad - kernel) // stride + 1      # grid of cells
        cols = (width + 2 * self.pad - kernel) // stride + 1

        # Layer 1: LIF encoder, one firing threshold per neuron
        self.w1 = nn.Parameter(torch.randn(n_feat, 1, kernel, kernel) / kernel)
        self.theta = nn.Parameter(torch.ones(n_feat))

        # Layer 2: XNOR convolution (sign of w2 = stored bit)
        self.w2 = nn.Parameter(torch.randn(d, n_feat, 3, 3) * 0.1)
        self.tau = nn.Parameter(torch.zeros(d))

        # Readout: non-spiking output neurons
        self.wout = nn.Parameter(torch.randn(n_cls, d * (rows // pool) * (cols // pool)) * 0.05)
        self.bout = nn.Parameter(torch.zeros(n_cls))

    def forward(self, x):
        # Layer 1: LIF encoder (closed form), every neuron fires on its own
        w1 = self.w1 - self.w1.mean(dim=(1, 2, 3), keepdim=True)       # zero-mean filters
        cur = F.conv2d(x, quant8(w1), stride=self.stride, padding=self.pad)
        y = step(cur - self.theta.view(1, -1, 1, 1) * self.lif_gain)   # n_feat bits per cell

        # Layer 2: XNOR convolution (centered form = popcount minus a constant)
        score = F.conv2d(y, binary(self.w2), padding=1)
        bits = step(score - self.tau.view(1, -1, 1, 1))                # d bits per cell

        # OR over pool x pool cells, then a weighted sum of the active bits
        bits = F.max_pool2d(bits, self.pool)
        return F.linear(bits.flatten(1), quant8(self.wout), self.bout)
