vlib work
vlog ../src/counter_4bit.v ../tb/counter_4bit_tb.v
vsim -voptargs=+acc work.counter_4bit_tb
add wave /counter_4bit_tb/clk /counter_4bit_tb/rst /counter_4bit_tb/en /counter_4bit_tb/up_down
add wave -radix unsigned /counter_4bit_tb/count
add wave /counter_4bit_tb/wrap
run -all
wave zoom full
