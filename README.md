# FPGA SNN Gesture Recognition

This repository contains a Zynq camera display and an FPGA spiking neural network for rock, paper, and scissors recognition. The recognition path branches off the captured RGB565 pixels and reports predictions over UART.

## Build and use gesture recognition

1. In the Vivado project for the working video design, keep `ov5640_top` as the top. Add `rtl/gesture_pipeline.sv`, `rtl/image_process/spike_encoder.sv`, the three SystemVerilog files in `rtl/snn_core/src/`, and `uart_data_tx.v` and `uart_byte_tx.v` from the video design's `sources_1/imports/`.
2. Add the four `fc*.mem` files from `rtl/snn_core/mem/` as memory initialization sources. For standalone simulation, make these files available under their original names in the simulator's working directory. Use `gesture_pipeline_tb` as the simulation top to check capture through UART.
3. Constrain `uart_tx` in the board's XDC to the pin wired to the serial receiver, with the I/O standard for that bank. This repository does not define that pin. If using an external USB-to-UART adapter, connect it to the FPGA's UART TX and ground and match the I/O voltage.
4. Open a serial terminal at **115200 baud, 8 data bits, no parity, 1 stop bit**. Each completed prediction sends one ASCII class digit (`0`, `1`, or `2`) followed by CR/LF. Verify the class order from the training run before assigning gesture names to those digits.

The pipeline samples the center of each cell on a 32×32 grid across the 800×480 camera frame. The board build defaults to Phase encoding (`GESTURE_ENCODER_METHOD = 3`) over 20 steps with the bundled three-class FPGA weights. While inference and UART own the captured frame, the display continues and the recognizer skips intervening frames. The model emits a class for every accepted frame, including frames without a hand.

## Vivado version compatibility

The files in `ov5640_video_display_src/` were created using **AMD Vivado 2024.2**. The project uses IP cores from that version, so Vivado 2024.2 is the recommended version for working with these sources.

Opening or rebuilding the design in another Vivado version may not work directly. Differences in IP versions and block design compatibility may require IP upgrades, regeneration of output products, or manual changes. Compatibility with other Vivado versions is not guaranteed.

## Zynq hardware requirement

This is a **Zynq-based project**. The included `system` block design uses the Zynq Processing System and connects it to the programmable logic through AXI interfaces. The block design targets the `xc7z020clg484-2` device.

The complete design therefore cannot be programmed directly onto a conventional FPGA that lacks the Zynq Processing System. Porting it to such a device would require replacing or redesigning the processing-system-dependent components and interfaces. Use compatible Zynq hardware and verify the device, board connections, and constraints before building or programming the design.

## Repository contents

- `ov5640_video_display_src/`: Vivado design sources, IP configuration files, block design, and constraints.
- `ov5640_video_display_src/sources_1/bd/system/system.bd`: Zynq system block design.
- `ov5640_video_display_src/constrs_1/new/constraint_1.xdc`: Hardware constraints.

The repository currently contains the source directory rather than a complete Vivado project (`.xpr`). To work with the design, create a project in Vivado 2024.2 for the appropriate Zynq device, add the supplied sources and constraints, and validate the block design and IP configuration before synthesis and implementation.

## Source file descriptions

The following tables describe the source and constraint files, excluding IP cores and block design files. Paths are relative to `ov5640_video_display_src/`.

### Camera capture and top-level integration

| File | Description |
| --- | --- |
| `sources_1/new/ov5640_top.v` | Top-level module connecting camera initialization and capture, DDR frame buffering through AXI, display output, HDMI transmitter initialization, and the Zynq system wrapper. |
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
| `constrs_1/new/constraint_1.xdc` | Assigns board pins and I/O standards for the camera, display, HDMI control, reset, and LED signals, and overrides dedicated clock routing for the camera pixel clock. |

### SNN Inference and Memory

| File | Description |
| --- | --- |
| `rtl/snn_core/src/gesture_snn_top.sv` | Top-level two-layer fully connected SNN inference engine. Time-multiplexes a single `lif_neuron` across all hidden and output neurons, performs multiplier-free spike-gated accumulation, tracks output spike counts over `NUM_STEPS` timesteps, and outputs the `argmax` classification result. |
| `rtl/snn_core/src/bram_L1.sv` | Parameterized single-port synchronous Block RAM module (1-cycle read latency) using (* ram_style = "block" *) so Vivado automatically infers and cascades RAMB36E1/RAMB18E1 primitives. Supports $readmemh initialization for weight ROMs as well as membrane potentials. |
| `rtl/snn_core/sim/gesture_snn_top_tb.sv` | Simulation testbench for `gesture_snn_top.sv`. Models a 1-cycle latency external input spike buffer, loads a binary spike train from a selected `*_001.mem` fixture, runs inference, and logs latency, per-class spike counts, and predicted class. |
| `rtl/snn_core/sim/memory_tb.sv` | A simple test bench that verifies initialization and read access of inferred synchronous BRAM memory. |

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

PS fabric clock (50 MHz) -> pll
  -> 100 MHz: AXI controller, FIFO AXI sides, and block design AXI interface
  -> ~33.33 MHz: display driver and display-side FIFO reads
  -> 24 MHz: camera reference clock (camera_xclk)

Camera pixel clock -> BUFG -> DVP capture and camera-side FIFO writes
```

## SNN inference architecture and memory

The SNN accelerator implements a two-layer fully connected spiking neural network (Input -> Hidden -> Output) trained with rate coding over `NUM_STEPS` discrete timesteps (default `20`). Classification is performed by counting output neuron spikes across all timesteps and selecting the class with the highest spike count (`argmax`).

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

### BRAM layout and Zynq-7020 utilization

Network layer weight ROMs and membrane potential buffers instantiate `bram_L1.sv`. Because the Layer 1 weight matrix exceeds a single 4096-deep 36Kb BRAM, Vivado automatically cascades multiple `RAMB36E1` blocks and generates the required address decoding and output muxing via the `(* ram_style = "block" *)` synthesis attribute.

| Instance | Purpose | Depth x Width | Address Width | Estimated BRAM (36Kb) |
| :--- | :--- | :--- | :--- | :--- |
| `u_bram_w1` | Layer 1 weights (Input -> Hidden) | `131,072 x 8-bit` | 17-bit (`[16:0]`) | 32 |
| `u_bram_w2` | Layer 2 weights (Hidden -> Output) | `640 x 8-bit` (for 5 classes) | 10-bit (`[9:0]`) | 1 |
| `u_bram_v1` | Hidden membrane potentials | `128 x 24-bit` | 7-bit (`[6:0]`) | 1 |
| `u_bram_v2` | Output membrane potentials | `3 x 24-bit` | 2-bit (`[1:0]`) | 1 (or LUTRAM) |

Total SNN memory footprint is ~35 of the 140 available 36Kb BRAM blocks on the Zynq-7020 (~25% utilization).

### Memory initialization files

Add the following `.mem` files as **Memory Initialization Files** in Vivado before synthesis and simulation:
- `fc1_weights.mem`, `fc2_weights.mem`: Quantized 16-bit signed (two's complement) hex weights exported in row-major order (`[neuron_idx][input_idx]`), one byte per line. These are created directly from the pytorch model output using `software/models/get_weights.py`.
- `*_001.mem` *(simulation only)*: Binary spike train (`0` or `1`, one bit per line) ordered by `[step_idx * NUM_INPUTS + pixel_idx]` (`20,480` lines for 20 steps x 1024 pixels).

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
