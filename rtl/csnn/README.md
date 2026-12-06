# Conv SNN, 4 classes

The board design displays the latest CSNN prediction on the live camera feed.

| Class ID | `0` | `1` | `2` | `3` |
| --- | --- | --- | --- | --- |
| Display label | PAPER | ROCK | SCISSORS | NO HAND |

**Status:** 70.4% (1,047 / 1,488) on generated test frames in RTL simulation. Not yet run on the board.

Run all commands from the repo root. The `.sh` scripts need Linux and Vivado on `PATH`.

## Build

```bash
vivado -mode batch -nojournal -nolog -source rtl/csnn/build_board_csnn4.tcl
```

This writes `data/vivado/csnn4_board/`:
- `ov5640_top.bit`: the bitstream
- `util.txt`, `timing.txt`: utilization and timing
- `project/csnn4_board.xpr`: the Vivado project

For a manual build, follow the source list in the [project README](../../README.md).

## Simulate

| Test | Command | Time |
| --- | --- | --- |
| 1 image per class | `rtl/csnn/sim/examples.sh`, or **Run Simulation** in the project | 15 s |
| Whole chain on any picture | `rtl/csnn/sim/chain.sh <picture>` | 10 s |
| All 1,488 test frames | below | 10 min |

```bash
pip install -r requirements.txt pandas
mkdir -p data/raw && cd data/raw
curl -O https://storage.googleapis.com/download.tensorflow.org/data/rps-test-set.zip
unzip -q rps-test-set.zip && cd ../..
python software/csnn/frames.py              # test frames
python software/csnn/test_images.py         # as .mem files
rtl/csnn/sim/accuracy.sh 16                 # 16 simulations in parallel
python -m software.analysis.csnn4_accuracy  # report: data/rtl_accuracy/csnn4/accuracy_report.txt
```

Expected result: `Correct: 1047 / 1488`.

## Network

```text
800x480 frame -> 32x32 gray -> conv5x5x12 + pool -> [20 steps: LIF -> conv5x5x64 + pool -> LIF -> FC -> 4 LIF] -> most spikes
```

- Fixed point is Q4.12.
- One shared `lif_neuron` updates every neuron in turn.
- 75 ms per image at 50 MHz.
- The previous board design used 3,070 LUTs and 22.5 BRAM and met timing.

## Files

| File | Purpose |
| --- | --- |
| `ov5640_top.v` | Board top that connects the camera, CSNN and display overlay |
| `gesture_csnn4_pipeline.sv` | Samples camera frames and publishes classifications to the display overlay |
| `gesture_csnn4_top.sv` | the SNN core |
| `mem/csnn4_*.mem` | weights |
| `build_board_csnn4.tcl` | full design to bitstream |
| `sim/` | testbenches and the three scripts above |

## Retrain

Training also needs `rps.zip` from the same URL, unzipped with `-d data/raw/tensorflow_rps`. It takes about 1 h on a GPU.

```bash
python software/csnn/train_frames32.py --bn --epochs 300 --name my_run --device cuda
python software/csnn/export_csnn4.py outputs/csnn/my_run/best.pt
```

## Limits

- Tested only on generated frames. Paper is the weak class (40%).
- `camera_pclk` has no clock constraint, the same as on main.
- The overlay integration was simulated in Vivado 2024.2. Board timing for the overlay build is unverified.
