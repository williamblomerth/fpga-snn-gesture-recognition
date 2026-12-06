#!/bin/bash
# One image per class through the SNN core (15 s). From the repo root: rtl/csnn/sim/examples.sh
set -e
R=$PWD
mkdir -p data/rtl_accuracy/csnn4_examples && cd data/rtl_accuracy/csnn4_examples
cp $R/rtl/csnn/mem/csnn4_*.mem $R/rtl/csnn/sim/csnn4_image_*.mem .
xvlog -sv $R/rtl/csnn/gesture_csnn4_top.sv $R/rtl/snn_core/src/lif_neuron.sv $R/rtl/csnn/sim/gesture_csnn4_top_tb.sv
xelab tb_gesture_csnn4_top -s examples
xsim examples -R | grep -v "^INFO\|^#\|^Time resolution\|^\*\*\*\*"
