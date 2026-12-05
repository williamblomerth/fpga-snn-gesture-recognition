# SNN pipeline alone, out of context: utilization and timing. From the repo root:
#     mkdir -p data/vivado/csnn4
#     vivado -mode batch -source rtl/csnn/build_csnn4.tcl -log data/vivado/csnn4/vivado.log -journal data/vivado/csnn4/vivado.jou
set out data/vivado/csnn4
read_verilog -sv rtl/csnn/gesture_csnn4_pipeline.sv rtl/csnn/gesture_csnn4_top.sv rtl/snn_core/src/lif_neuron.sv
read_verilog ov5640_video_display_src/sources_1/imports/uart_data_tx.v ov5640_video_display_src/sources_1/imports/uart_byte_tx.v
read_mem [glob rtl/csnn/mem/csnn4_*.mem]
synth_design -top gesture_csnn4_pipeline -part xc7z020clg484-2 -mode out_of_context
create_clock -name clk50 -period 20.000 [get_ports clk_50mhz]
create_clock -name pclk -period 11.900 [get_ports pclk]
set_clock_groups -asynchronous -group clk50 -group pclk
opt_design
place_design
phys_opt_design
route_design
report_utilization -file $out/util.txt
report_timing_summary -file $out/timing.txt
write_checkpoint -force $out/routed.dcp
