import torch
import torch.nn as nn
import snntorch as snn
from snntorch import surrogate


class GestureSNN(nn.Module):
    """Two-layer spiking network with a configurable hidden layer.

    Input: [timesteps, batch, input_features]
    Output: [timesteps, batch, num_classes]
    """

    def __init__(self, num_classes, hidden_size=128, beta=0.8):
        super().__init__()

        if num_classes < 1 or hidden_size < 1:
            raise ValueError("num_classes and hidden_size must be positive")

        spike_grad = surrogate.fast_sigmoid(slope=25)

        # Infer input_features from the first forward pass.
        self.fc1 = nn.LazyLinear(hidden_size)
        self.lif1 = snn.Leaky(beta=beta, spike_grad=spike_grad)

        # Connect hidden neurons to output classes.
        self.fc2 = nn.Linear(hidden_size, num_classes)
        self.lif2 = snn.Leaky(beta=beta, spike_grad=spike_grad)

    def forward(self, x, num_steps=None, return_hidden_spikes=False):
        """Run the SNN; optionally return hidden spikes for diagnostics."""

        if x.ndim != 3:
            raise ValueError(
                f"Expected [T, batch, features], got {tuple(x.shape)}"
            )

        if x.shape[0] < 1 or x.shape[1] < 1 or x.shape[2] < 1:
            raise ValueError(
                "Input must have positive time, batch, and feature dimensions"
            )

        # Infer timesteps from input unless explicitly provided.
        if num_steps is None:
            num_steps = x.shape[0]

        if num_steps != x.shape[0]:
            raise ValueError(
                f"num_steps={num_steps} does not match input T={x.shape[0]}"
            )

        # Reset membrane potentials for each new batch.
        mem1 = self.lif1.reset_mem()
        mem2 = self.lif2.reset_mem()

        hidden_spikes = [] if return_hidden_spikes else None
        output_spikes = []

        # Calculate input currents for all timesteps.
        input_currents = self.fc1(x)

        # Simulate the SNN over time.
        for step in range(num_steps):

            # Hidden LIF layer.
            spk1, mem1 = self.lif1(input_currents[step], mem1)

            # Output LIF layer.
            output_current = self.fc2(spk1)
            spk2, mem2 = self.lif2(output_current, mem2)

            # Optionally record hidden spikes.
            if return_hidden_spikes:
                hidden_spikes.append(spk1)

            # Record output spikes.
            output_spikes.append(spk2)

        outputs = torch.stack(output_spikes, dim=0)

        if return_hidden_spikes:
            return outputs, torch.stack(hidden_spikes, dim=0)

        return outputs