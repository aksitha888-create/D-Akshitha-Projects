#!/bin/bash
# Icarus Verilog + GTKWave (run from the sim/ folder)
iverilog -o counter_sim ../src/counter_4bit.v ../tb/counter_4bit_tb.v && vvp counter_sim
gtkwave counter_4bit.vcd &
