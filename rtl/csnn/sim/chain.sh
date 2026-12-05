#!/bin/bash
# One picture through the whole pipeline: pixels -> SNN -> UART (10 s). From the repo root:
#     rtl/csnn/sim/chain.sh <picture>
set -e
R=$PWD
python software/csnn/test_frame.py $1
cd data/rtl_accuracy/csnn4_pipeline
cp $R/rtl/csnn/mem/csnn4_*.mem .
xvlog -sv $R/rtl/csnn/gesture_csnn4_pipeline.sv $R/rtl/csnn/gesture_csnn4_top.sv $R/rtl/snn_core/src/lif_neuron.sv $R/rtl/csnn/sim/gesture_csnn4_pipeline_tb.sv
xvlog $R/ov5640_video_display_src/sources_1/imports/uart_data_tx.v $R/ov5640_video_display_src/sources_1/imports/uart_byte_tx.v
xelab gesture_csnn4_pipeline_tb -s chain
xsim chain -R | grep "PASS\|Fatal\|Error"
