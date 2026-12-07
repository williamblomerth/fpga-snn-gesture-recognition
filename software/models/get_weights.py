""" python3 -m software.models.get_weights
This script quickly transforms the output model into .mem files compatible with our BRAM
implementation. You'll get one .mem file per network layer."""
import os
import torch

MODEL_PATH = './software/models/deterministic_even_E1000/best.pt'
OUTPUT_DIR = './rtl/snn_core/mem/'

# Fixed-point format (e.g., Q4.12 -> 16-bit signed: 1 sign, 3 integer, 12 fractional)
TOTAL_BITS = 16
FRAC_BITS = 12

# Set to a specific layer name (e.g., "fc1.weight") for a dedicated BRAM, or None for all layers
TARGET_LAYER = None

def float_to_fixed_hex(tensor, total_bits, frac_bits):
    scale = 1 << frac_bits
    min_val = -(1 << (total_bits - 1))
    max_val = (1 << (total_bits - 1)) - 1
    mask = (1 << total_bits) - 1
    hex_digits = (total_bits + 3) // 4

    # Scale, round, and clamp to signed integer bounds
    quantized = torch.round(tensor * scale).clamp(min_val, max_val).to(torch.int64)

    # Flatten row-major (output neuron by output neuron) into two's-complement hex
    return [f"{int(val) & mask:0{hex_digits}x}" for val in quantized.flatten()]

os.makedirs(OUTPUT_DIR, exist_ok=True)

checkpoint = torch.load(MODEL_PATH, map_location="cpu")

# Unwrap if saved inside a checkpoint dict (adjust key if needed, e.g., 'state_dict')
state_dict = checkpoint.get("model_state_dict", checkpoint)
print(list(state_dict.keys()))

for name, param in state_dict.items():
    if "weight" not in name:
        continue

    hex_weights = float_to_fixed_hex(param.detach(), TOTAL_BITS, FRAC_BITS)
    count = len(hex_weights)

    # Replace dots in layer names so filenames are clean (e.g., "fc1.weight" -> "fc1_weight.mem")
    filename = f"{name.replace('.', '_')}.mem"
    filepath = os.path.join(OUTPUT_DIR, filename)

    with open(filepath, "w") as f:
        f.write(f"// {name} | shape: {list(param.shape)} | count: {count}\n")
        f.write("\n".join(hex_weights) + "\n")

    print(f"Exported {name} -> {filepath} ({count} words)")

# export biases in the same way
for name, param in state_dict.items():
    if "bias" not in name:
        continue

    hex_biases = float_to_fixed_hex(param.detach(), TOTAL_BITS, FRAC_BITS)
    count = len(hex_biases)

    filename = f"{name.replace('.', '_')}.mem"
    filepath = os.path.join(OUTPUT_DIR, filename)

    with open(filepath, "w") as f:
        f.write(f"// {name} | shape: {list(param.shape)} | count: {count}\n")
        f.write("\n".join(hex_biases) + "\n")

    print(f"Exported {name} -> {filepath} ({count} words)")
