# software/csnn

Training and export for the conv SNN. For build and test, see [rtl/csnn/README.md](../../rtl/csnn/README.md).

| File | Purpose |
| --- | --- |
| `frames.py` | generates camera-like frames (hand on a random background) |
| `model.py` | the network on the board |
| `train_frames32.py` | trains it |
| `export_csnn4.py` | `best.pt` to `rtl/csnn/mem/csnn4_*.mem` |
| `integer_csnn4.py` | the RTL's integer math in Python |
| `test_images.py`, `test_frame.py` | inputs for the simulations |
| `check_csnn4.py` | compares RTL, integer model and PyTorch |
| `model_frames.py`, `train_frames.py` | larger 200x120 network, not in RTL |
| `train.py`, `export_csnn.py`, `*xnor*` | older experiments |

## Runs in `outputs/csnn/` (test frames right, of 1,488)

| Run | Network | Right |
| --- | --- | --- |
| `frames32_pixels_bn_e300` | **on the board** | 70.6% |
| `frames200_e217` | 200x120 | 73.9% |
| `frames200_e100` | 200x120, 100 epochs | 67.5% |
| `frames200_T8`, `_T4` | 8 or 4 time steps | 61.4%, 44.0% |
| `frames32_pixels_e300` | without batch norm | 44.0% |

The `size*` and `xnor_*` runs are older 3-class experiments.
