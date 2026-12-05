#!/bin/bash
# All test frames through the SNN core, JOBS simulations in parallel. From the repo root:
#     rtl/csnn/sim/accuracy.sh [JOBS]
# Output: data/rtl_accuracy/csnn4/accuracy_results.csv
R=$PWD
mkdir -p data/rtl_accuracy/csnn4 && cd data/rtl_accuracy/csnn4
cp $R/rtl/csnn/mem/csnn4_*.mem .
xvlog -sv $R/rtl/csnn/gesture_csnn4_top.sv $R/rtl/snn_core/src/lif_neuron.sv $R/rtl/csnn/sim/csnn4_accuracy_tb.sv
xelab csnn4_accuracy_tb -s accuracy
split -n l/${1:-16} -d $R/data/processed/frames32_mem/test.txt list_
runs=
for list in list_??; do                      # one folder per simulation
    run=run_${list#list_}
    runs="$runs $run"
    mkdir -p $run && cp -r xsim.dir csnn4_*.mem $run && mv $list $run/images.txt
    (cd $run && xsim accuracy -R > /dev/null) &
done
wait
(head -1 run_00/accuracy_results.csv; for run in $runs; do tail -n +2 $run/accuracy_results.csv; done) > accuracy_results.csv
