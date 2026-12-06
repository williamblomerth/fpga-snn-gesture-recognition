# FPGA SNN Gesture Recognition

This repository contains a Zynq camera display and an FPGA spiking neural network for rock, paper, and scissors recognition. The recognition path branches off the captured RGB565 pixels and shows predictions on the live video.

## How to use

### See the result

<<<<<<< Updated upstream
The latest prediction appears in a black panel near the upper-left corner of the live video. It displays **SCISSORS**, **PAPER**, or **ROCK** after the first prediction and updates between display frames.

The recognizer samples the 800 ? 480 RGB565 input into a 32 ? 32 grayscale image and uses Phase encoding (`GESTURE_ENCODER_METHOD = 3`) over 20 steps. It skips incoming frames while processing an accepted frame.

| Model class ID | On-screen label |
| --- | --- |
| `0` | Paper |
| `1` | Rock |
| `2` | Scissors |

This mapping comes from `class_to_idx` in `software/models/deterministic_phase/best.pt` and matches the bundled grayscale examples. The model returns a class even when no hand is visible.
=======
The latest prediction appears in a black panel near the upper-left corner of the live video. The panel appears after the first prediction and updates between display frames.

| Model class ID | On-screen label |
| --- | --- |
| `0` | PAPER |
| `1` | ROCK |
| `2` | SCISSORS |
| `3` | NO HAND (background) |

The convolutional SNN reads a 32 x 32 grayscale sample of the RGB565 camera frame and runs for 20 steps. The pipeline skips frames while inference is busy.
>>>>>>> Stashed changes

### Add sources and build

From the repository root, run the batch build to generate the overlay bitstream in `data/vivado/csnn4_board/`.

<<<<<<< Updated upstream
1. Add the video RTL from `ov5640_video_display_src/sources_1/new/` and `ov5640_video_display_src/sources_1/imports/`. Set `ov5640_top` as the top module.
2. Add `system.bd` and the PLL and FIFO IP configurations. Validate the block design, generate output products, and create the HDL wrapper `system_wrapper`. Add `ov5640_video_display_src/constrs_1/new/constraint_1.xdc` to the constraints set and review it for your target.
3. Add the five recognition files as **Design Sources**:
=======
    vivado -mode batch -nojournal -nolog -source rtl/csnn/build_board_csnn4.tcl

For a manual build, follow the steps below.

Use **Vivado 2024.2** and target **`xc7z020clg484-2`**.

1. Add the video RTL from `ov5640_video_display_src/sources_1/new/` and `ov5640_video_display_src/sources_1/imports/`. Set `ov5640_top` as the top module.
2. Add `system.bd` and the PLL and FIFO IP configurations. Validate the block design, generate output products, and create the HDL wrapper `system_wrapper`. Add `ov5640_video_display_src/constrs_1/new/constraint_1.xdc` to the constraints set.
3. Add these recognition files as **Design Sources**.
>>>>>>> Stashed changes

   ```text
   rtl/csnn/gesture_csnn4_pipeline.sv
   rtl/csnn/gesture_csnn4_top.sv
   rtl/snn_core/src/lif_neuron.sv
   ```

4. Add these six files from `rtl/csnn/mem/` as memory initialization sources. Keep their filenames because the model loads them by name.

   ```text
   csnn4_w1.mem
   csnn4_b1.mem
   csnn4_w2.mem
   csnn4_b2.mem
   csnn4_w3.mem
   csnn4_b3.mem
   ```

5. Run synthesis and implementation. Check the routed Timing Summary before generating a bitstream.

## Source file descriptions

Paths in the video subsections are relative to `ov5640_video_display_src/`. Paths beginning with `rtl/` are relative to the repository root.

### Camera capture and top-level integration

| File | Description |
| --- | --- |
| `sources_1/new/ov5640_top.v` | Top-level module connecting camera initialization and capture, DDR frame buffering through AXI, display output, HDMI transmitter initialization, the gesture pipeline, and the Zynq system wrapper. |
| `sources_1/new/ov5640_init.v` | Sequences camera reset and I2C register configuration using the selected RGB or JPEG initialization table. |
| `sources_1/new/DVP_Capture.v` | Captures the camera's 8-bit parallel DVP stream, combines bytes into 16-bit pixels, and generates pixel-valid, synchronization, and coordinate signals. |

### Camera configuration tables

| File | Description |
| --- | --- |
| `sources_1/imports/ov5640_init_table_rgb.v` | Register lookup table for OV5640 RGB565 output, with configurable image dimensions, flip, and mirror settings. |
| `sources_1/imports/ov5640_init_table_jpeg.v` | Register lookup table used by the camera initialization module when JPEG mode is selected, with configurable image dimensions, flip, and mirror settings. |

### I2C communication

| File | Description |
| --- | --- |
| `sources_1/imports/i2c_control.v` | Handles register read/write transactions, device addressing, register address modes, and delays using the low-level I2C engine. |
| `sources_1/imports/i2c_bit_shift.v` | Implements I2C clock generation, byte transmission and reception, start/stop conditions, and ACK/NACK handling. |

### Frame buffering and memory access

| File | Description |
| --- | --- |
| `sources_1/imports/fifo_axi4_adapter.v` | Connects camera and display FIFO interfaces to an AXI4 master through FIFO buffering and data-width conversion. |
| `sources_1/imports/fifo2axi4.v` | Controls AXI4 burst reads and writes, arbitrates FIFO transfer requests, and manages addresses within configured memory ranges. |

### Display and HDMI configuration

| File | Description |
| --- | --- |
| `sources_1/imports/disp_driver.v` | Generates display timing, horizontal and vertical synchronization, pixel coordinates, data requests, and RGB output. |
| `sources_1/imports/disp_parameter_cfg.v` | Defines display resolution, color depth, and timing macros; currently selects an 800 x 480 TFT with RGB565 color. |
| `sources_1/imports/SII9022_init.v` | Configures the SiI9022 HDMI transmitter over I2C using its initialization lookup table. |
| `sources_1/imports/SII9022_init_table.v` | Stores the SiI9022 register settings for video input/output configuration and TMDS output enable. |

### Hardware constraints

| File | Description |
| --- | --- |
| `constrs_1/new/constraint_1.xdc` | Assigns board pins and I/O standards for the camera, display, HDMI control, reset and LED signals, and overrides dedicated clock routing for the camera pixel clock. |

<<<<<<< Updated upstream
### Recognition and test files
=======
### Recognition and overlay

| File | Description |
| --- | --- |
| `rtl/csnn/gesture_csnn4_pipeline.sv` | Samples RGB565 frames into a grayscale buffer and publishes completed CSNN predictions. |
| `rtl/csnn/gesture_csnn4_top.sv` | Implements the two convolution and pooling stages, spiking neurons, and four-class output. |
| `rtl/csnn/mem/` | Contains the six weight and bias files for the CSNN. |
| `sources_1/new/gesture_overlay.v` | Transfers predictions to the display clock and draws the corresponding label on the video. |

### Previous fully connected model and tests
>>>>>>> Stashed changes

| File | Description |
| --- | --- |
| `rtl/gesture_pipeline.sv` | Samples camera pixels into a grayscale frame buffer, hands completed frames across clock domains, and publishes the SNN prediction for the display overlay. |
| `sources_1/new/gesture_overlay.v` | Transfers the completed prediction to the display clock and draws the gesture label on the video. |
| `rtl/image_process/spike_encoder.sv` | Converts grayscale brightness into spikes. Supports Even, Early, Late, and Phase timing. |
| `rtl/snn_core/src/lif_neuron.sv` | Fixed-point leaky integrate-and-fire neuron shared by the hidden and output layers. |
<<<<<<< Updated upstream
| `rtl/snn_core/sim/gesture_pipeline_tb.sv` | Exercises the recognition pipeline from a synthetic camera frame through the display overlay. |
=======
| `rtl/snn_core/sim/gesture_pipeline_tb.sv` | Exercises the recognition pipeline from a synthetic camera frame through the UART output. |
>>>>>>> Stashed changes
| `rtl/image_process/sim/rate_encoder_tb.sv` | Checks Phase encoding against reference spike patterns using grayscale fixtures. |
| `rtl/image_process/tb_spike_encoder.sv` | Standalone spike encoder testbench. |
| `rtl/snn_core/sim/tb_lif_neuron.sv` | Checks the neuron's fixed-point state and spike output. |

### Fully connected SNN core

| File | Description |
| --- | --- |
| `rtl/snn_core/src/gesture_snn_top.sv` | Top-level two-layer fully connected SNN inference engine. Time-multiplexes a single `lif_neuron` across all hidden and output neurons, performs multiplier-free spike-gated accumulation, tracks output spike counts over `NUM_STEPS` timesteps, and outputs the `argmax` classification result. |
| `rtl/snn_core/src/bram_L1.sv` | Parameterized single-port synchronous Block RAM module (1-cycle read latency) using (* ram_style = "block" *) so Vivado automatically infers and cascades RAMB36E1/RAMB18E1 primitives. Supports $readmemh initialization for weight ROMs as well as membrane potentials. |
| `rtl/snn_core/sim/gesture_snn_top_tb.sv` | Simulation testbench for `gesture_snn_top.sv`. Models a 1-cycle latency external input spike buffer, loads a binary spike train from a selected `*_001.mem` fixture, runs inference, and logs latency, per-class spike counts, and predicted class. |
| `rtl/snn_core/sim/memory_tb.sv` | Verifies initialization and read access of inferred synchronous BRAM. |

### Python training and export

| Path | Description |
| --- | --- |
| `software/training/` | Class filtering, image preprocessing, model definition, and SNN training. |
| `software/models/get_weights.py` | Exports checkpoint weights as fixed-point hexadecimal words. |
| `software/models/gesture_snn_rate.pth` | Separate Python checkpoint with 13 outputs. |

## IP cores and source connections

Paths below are relative to `ov5640_video_display_src/sources_1/`. The `.xci` files store Vivado IP configurations; generate their output products in Vivado 2024.2 when rebuilding the project.

| IP configuration | Purpose and source connection |
| --- | --- |
| `ip/pll/pll.xci` | Clock generation IP instantiated as `pll` in `ov5640_top.v`. Uses the block design's 50 MHz PS fabric clock to generate the 100 MHz AXI clock, approximately 33.33 MHz display clock, and 24 MHz camera reference clock. Its `locked` output participates in reset control. |
| `ip/wr_ddr3_fifo/wr_ddr3_fifo.xci` | Independent-clock block RAM FIFO instantiated in `fifo_axi4_adapter.v`. Buffers 16-bit pixels from `DVP_Capture.v` in the camera pixel clock domain and packs them into 64-bit words for `fifo2axi4.v` in the 100 MHz AXI domain. Configured for 256 input words / 64 output words. |
| `ip/rd_ddr3_fifo/rd_ddr3_fifo.xci` | Independent-clock block RAM FIFO instantiated in `fifo_axi4_adapter.v`. Buffers 64-bit words returned by `fifo2axi4.v` and unpacks them into 16-bit pixels consumed by `disp_driver.v` in the display clock domain. Configured for 64 input words / 256 output words. |

`fifo2axi4.v` implements the AXI master control in RTL; it connects to the FIFO IPs through `fifo_axi4_adapter.v`. `ov5640_top.v` connects that adapter's 64-bit AXI interface to the block design through `system_wrapper`. The FIFO widths are fixed by the supplied IP configurations, so changes to the adapter's width parameters must be matched by changes to the FIFO IP configurations.

The camera initialization tables, I2C modules, and SiI9022 initialization modules are RTL modules connected by `ov5640_top.v`; they do not directly instantiate the configured IP cores. `DVP_Capture.v` and `disp_driver.v` exchange pixels with the FIFO IPs through the adapter. The top level also instantiates a `BUFG` device primitive to buffer the incoming camera pixel clock.

## Zynq block design

`sources_1/bd/system/system.bd` defines the Zynq processing system, AXI connection to PS memory, and reset infrastructure. Its generated HDL wrapper, `system_wrapper`, is instantiated by `ov5640_top.v`. Create or regenerate that wrapper and the block design output products in Vivado before building.

| Block design IP | Purpose and connections |
| --- | --- |
| `processing_system7_0` (`bd/system/ip/system_processing_system7_0_0/`) | Configures the Zynq-7000 Processing System, including its DDR controller and enabled PS peripherals. Exposes DDR and fixed I/O signals to the top level, supplies the 50 MHz fabric clock and PS reset, and accepts programmable-logic memory transactions through its `S_AXI_HP0` high-performance slave port. |
| `smartconnect_0` (`bd/system/ip/system_smartconnect_0_0/`) | Connects the external `pl2ps_axi_0` interface to the Processing System's `S_AXI_HP0` port, providing the AXI interconnect between the RTL frame-buffer controller and PS memory. Uses the 100 MHz AXI clock supplied by the top level. |
| `proc_sys_reset_0` (`bd/system/ip/system_proc_sys_reset_0_0/`) | Generates the reset used by SmartConnect. Its synchronization clock comes from the PS 50 MHz fabric clock; its external reset input is connected to `pl2ps_axi_reset_n`, driven by the PLL lock signal in the top level. |

The block design maps a 1 GiB PS DDR/OCM address window starting at `0x00000000` into the PL AXI address space. Frame-buffer transfers use the address range configured in `ov5640_top.v`. DDR access uses the Zynq PS DDR controller through `S_AXI_HP0`.

### Main data and clock paths

```text
OV5640 camera
  -> DVP_Capture.v (16-bit pixels)
  -> fifo_axi4_adapter.v / wr_ddr3_fifo (16 -> 64 bits)
  -> fifo2axi4.v (AXI writes)
  -> system_wrapper / SmartConnect / PS S_AXI_HP0
  -> PS DDR memory

PS DDR memory
  -> PS S_AXI_HP0 / SmartConnect / system_wrapper
  -> fifo2axi4.v (AXI reads)
  -> fifo_axi4_adapter.v / rd_ddr3_fifo (64 -> 16 bits)
  -> disp_driver.v
  -> TFT RGB, sync, and pixel-clock outputs

DVP_Capture.v (RGB565, camera pixel clock)
  -> gesture_csnn4_pipeline.sv (32 x 32 grayscale frame buffer)
  -> gesture_csnn4_top.sv (inference at 50 MHz)
  -> gesture_overlay.v (label drawn in the display clock domain)

PS fabric clock (50 MHz) -> pll
  -> 100 MHz: AXI controller, FIFO AXI sides, and block design AXI interface
  -> ~33.33 MHz: display driver and display-side FIFO reads
  -> 24 MHz: camera reference clock (camera_xclk)

Camera pixel clock -> BUFG -> DVP capture and camera-side FIFO writes
```

## Previous fully connected model architecture and memory

The SNN accelerator implements a two-layer fully connected spiking neural network (Input -> Hidden -> Output) and runs rate-coded inference over `NUM_STEPS` discrete timesteps (default `20`). Classification is performed by counting output neuron spikes across all timesteps and selecting the class with the highest spike count (`argmax`).

### Default network parameters

| Parameter | Default | Description |
| :--- | :--- | :--- |
| `NUM_INPUTS` | `1024` | Flattened 32 x 32 grayscale input image size. |
| `NUM_HIDDEN` | `128` | Number of hidden-layer LIF neurons. |
| `NUM_OUTPUTS` | `3` | Number of gesture classes. |
| `NUM_STEPS` | `20` | Number of rate-coding timesteps per inference. |
| `WEIGHT_W` | `16` | Signed fixed-point synaptic weight bit width. |
| `MEM_W` | `24` | Signed LIF membrane potential bit width. |
| `ACC_W` | `24` | Signed synaptic current accumulator bit width. |

### Resource optimization strategy

To minimize LUT, flip-flop, and DSP utilization on the `xc7z020clg484-2`:
- **Time-multiplexed LIF neuron:** A single `lif_neuron` instance is shared sequentially across all hidden and output neurons. Membrane potentials are stored in BRAM and updated in place each timestep (reset to `0` on `step_cnt == 0`).
- **Zero-DSP synaptic integration:** Because input and hidden activations are 1-bit spikes, weighted sums are computed via spike-gated accumulation (`if (spike) acc <= acc + weight`), eliminating DSP slice usage.
- **Multiplier-free addressing:** Weight BRAM addresses are driven by running counters reset each timestep rather than index multiplications.
- **1-bit input spike interface:** The core requests one input spike per cycle (`o_step_idx`, `o_in_addr`, `i_in_spike`) with a 1-cycle read latency, allowing direct connection to an input spike BRAM or an on-the-fly rate encoder.

### SNN memory layout

Network layer weight ROMs and membrane potential buffers instantiate `bram_L1.sv`. Because the Layer 1 weight matrix exceeds a single 4096-deep 36Kb BRAM, Vivado automatically cascades multiple `RAMB36E1` blocks and generates the required address decoding and output muxing via the `(* ram_style = "block" *)` synthesis attribute.

| Instance | Purpose | Depth ? width | Address bits |
| --- | --- | --- | --- |
| `u_bram_w1` | Layer 1 weights | 131,072 ? 16 bits | 17 |
| `u_bram_w2` | Layer 2 weights | 384 ? 16 bits | 9 |
| `u_bram_v1` | Hidden membrane potentials | 128 ? 24 bits | 7 |
| `u_bram_v2` | Output membrane potentials | 3 ? 24 bits | 2 |

The model files store signed 16-bit fixed-point values as hexadecimal words. Weight files are ordered by output neuron, then input index. Each bias file holds one value per neuron. The simulation-only `*_001.mem` files contain 20,480 binary spikes in timestep-major order.

### SNN inference data path

```text
External rate encoder / spike BRAM (i_in_spike)
  -> gesture_snn_top.sv (Layer 1 spike-gated accumulation with u_bram_w1)
  -> Shared lif_neuron (membrane state in u_bram_v1)
  -> hidden_spikes buffer (128-bit FF array)
  -> gesture_snn_top.sv (Layer 2 spike-gated accumulation with u_bram_w2)
  -> Shared lif_neuron (membrane state in u_bram_v2)
  -> out_spike_counts (accumulated over NUM_STEPS)
  -> Argmax -> o_pred_class / o_done
```
