import torch
import torch.nn as nn
import torch.nn.functional as F
import snntorch as snn
from snntorch import surrogate


class GestureCSNN(nn.Module):
    """snnTorch tutorial 6 network (12C5-MP2-64C5-MP2-FC) on a size x size gray image."""

    def __init__(self, size=64, num_classes=3, c1=12, c2=64, beta=0.5):
        super().__init__()
        spike_grad = surrogate.fast_sigmoid(slope=25)
        side = ((size - 4) // 2 - 4) // 2    # feature-map side after conv5, pool2, conv5, pool2

        self.conv1 = nn.Conv2d(1, c1, 5)
        self.lif1 = snn.Leaky(beta=beta, spike_grad=spike_grad)
        self.conv2 = nn.Conv2d(c1, c2, 5)
        self.lif2 = snn.Leaky(beta=beta, spike_grad=spike_grad)
        self.fc1 = nn.Linear(c2 * side * side, num_classes)
        self.lif3 = snn.Leaky(beta=beta, spike_grad=spike_grad)

    def forward(self, x):                    # x: [T, batch, 1, size, size]
        mem1 = self.lif1.init_leaky()
        mem2 = self.lif2.init_leaky()
        mem3 = self.lif3.init_leaky()

        spikes = []
        for step in range(x.shape[0]):
            cur1 = F.max_pool2d(self.conv1(x[step]), 2)
            spk1, mem1 = self.lif1(cur1, mem1)

            cur2 = F.max_pool2d(self.conv2(spk1), 2)
            spk2, mem2 = self.lif2(cur2, mem2)

            cur3 = self.fc1(spk2.flatten(1))
            spk3, mem3 = self.lif3(cur3, mem3)
            spikes.append(spk3)

        return torch.stack(spikes)           # [T, batch, num_classes]
