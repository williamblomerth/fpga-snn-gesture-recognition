"""Conv SNN for camera-like frames: the 800 x 480 gray frame averaged over 4 x 4 blocks (200 x 120) in, 4 classes out.

    conv 5x5, 16 filters -> max over 10 x 10 -> neurons      19 x 11 x 16   computed once: the image does not change
    conv 3x3, 32 filters -> neurons                          17 x 9 x 32    every time step
    linear -> 4 neurons                                      the class is the neuron that spiked most

Batch norm follows each conv so the neurons are not silent when training starts. Once trained it is a fixed
scale and offset per filter, so for the hardware it folds into the conv weights and biases.
"""
import torch
import torch.nn as nn
import torch.nn.functional as F
import snntorch as snn
from snntorch import surrogate


class GestureFrameSNN(nn.Module):
    def __init__(self, num_classes=4, c1=16, c2=32, beta=0.5):
        super().__init__()
        spike_grad = surrogate.fast_sigmoid(slope=25)

        self.conv1 = nn.Conv2d(1, c1, 5)
        self.bn1 = nn.BatchNorm2d(c1)
        self.lif1 = snn.Leaky(beta=beta, spike_grad=spike_grad)
        self.conv2 = nn.Conv2d(c1, c2, 3)
        self.bn2 = nn.BatchNorm2d(c2)
        self.lif2 = snn.Leaky(beta=beta, spike_grad=spike_grad)
        self.fc1 = nn.Linear(c2 * 9 * 17, num_classes)
        self.lif3 = snn.Leaky(beta=beta, spike_grad=spike_grad)

    def forward(self, x, steps=20):          # x: [batch, 1, 120, 200] in 0..1
        mem1 = self.lif1.init_leaky()
        mem2 = self.lif2.init_leaky()
        mem3 = self.lif3.init_leaky()

        cur1 = F.max_pool2d(self.bn1(self.conv1(x)), 10)
        spikes = []
        for step in range(steps):
            spk1, mem1 = self.lif1(cur1, mem1)

            cur2 = self.bn2(self.conv2(spk1))
            spk2, mem2 = self.lif2(cur2, mem2)

            cur3 = self.fc1(spk2.flatten(1))
            spk3, mem3 = self.lif3(cur3, mem3)
            spikes.append(spk3)

        return torch.stack(spikes)           # [steps, batch, num_classes]
