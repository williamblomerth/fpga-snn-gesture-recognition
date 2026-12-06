# software/csnn

Training and export for the conv SNN. For build and test, see [rtl/csnn/README.md](../../rtl/csnn/README.md).

| File | Purpose |
| --- | --- |
| `frames.py` | generates camera-like frames (hand on a random background) |
| `model.py` | the network |
| `train_frames32.py` | trains it |
| `export_csnn4.py` | `best.pt` to `rtl/csnn/mem/csnn4_*.mem` |
| `integer_csnn4.py` | the RTL's integer math in Python |
| `test_images.py`, `test_frame.py` | inputs for the simulations |
| `check_csnn4.py` | compares RTL, integer model and PyTorch |

The trained network on the board: `outputs/csnn/frames32_pixels_bn_e300/best.pt` (70.6% on the test frames).
