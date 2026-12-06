# Full design to bitstream. From the repo root:
#     vivado -mode batch -nojournal -nolog -source rtl/csnn/build_board_csnn4.tcl
# Output: data/vivado/csnn4_board/. BD and IP are copied there, so ov5640_video_display_src is not changed.
cd [file dirname [file normalize [info script]]]/../..
set out data/vivado/csnn4_board
set src ov5640_video_display_src
file delete -force $out
file mkdir $out/sources
file copy $src/sources_1/bd $src/sources_1/ip $out/sources

create_project csnn4_board $out/project -part xc7z020clg484-2
set video_sources [glob $src/sources_1/new/*.v $src/sources_1/imports/*.v]
add_files [lsearch -all -inline -not -glob $video_sources */uart_*.v]
add_files [list rtl/csnn/gesture_csnn4_pipeline.sv rtl/csnn/gesture_csnn4_top.sv rtl/snn_core/src/lif_neuron.sv]
add_files [glob rtl/csnn/mem/csnn4_*.mem]
add_files [glob $out/sources/ip/*/*.xci]
add_files $out/sources/bd/system/system.bd
add_files -fileset constrs_1 $src/constrs_1/new/constraint_1.xdc
set_property top ov5640_top [current_fileset]
add_files -fileset sim_1 [glob rtl/csnn/sim/gesture_csnn4_top_tb.sv rtl/csnn/sim/csnn4_image_*.mem]
set_property top tb_gesture_csnn4_top [get_filesets sim_1]
set_property xsim.simulate.runtime all [get_filesets sim_1]

upgrade_ip [get_ips]                                     ;# only for Vivado newer than 2024.2
open_bd_design [get_files system.bd]
upgrade_ip [get_bd_cells -hierarchical -filter {TYPE == ip}]
validate_bd_design
save_bd_design
generate_target all [get_files system.bd]
add_files -norecurse [make_wrapper -files [get_files system.bd] -top]
update_compile_order -fileset sources_1

launch_runs synth_1 -jobs 8
wait_on_run synth_1
launch_runs impl_1 -to_step write_bitstream -jobs 8
wait_on_run impl_1
open_run impl_1
report_utilization -file $out/util.txt
report_timing_summary -file $out/timing.txt
file copy -force $out/project/csnn4_board.runs/impl_1/ov5640_top.bit $out
