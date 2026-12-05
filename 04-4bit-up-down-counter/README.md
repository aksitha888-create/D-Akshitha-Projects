# Design and Simulation of a 4-Bit Counter (Verilog)

**Name:** D Akshitha  **Course:** Unlox VLSI  **Minor Project 03**

## 1. Objective
Design and simulate a 4-bit counter in Verilog and verify it with a waveform.

## 2. Design summary
4-bit **synchronous up/down counter**.

| Port | Dir | Width | Description |
|---|---|---|---|
| clk | in | 1 | Clock, rising edge |
| rst | in | 1 | Synchronous reset, active high (count -> 0) |
| en | in | 1 | Count enable (0 = hold) |
| up_down | in | 1 | 1 = count up, 0 = count down |
| count | out | 4 | Counter value |
| wrap | out | 1 | High when the next enabled clock rolls over (15 up / 0 down) |

Behaviour: up 0->15 then wraps to 0; down 15->0 then wraps to 15; reset has priority over enable.

## 3. Folder structure
```
04-4bit-up-down-counter/
├── src/counter_4bit.v        # design
├── tb/counter_4bit_tb.v      # self-checking testbench
├── sim/run_sim.sh            # Icarus Verilog + GTKWave
├── sim/run_modelsim.do       # ModelSim/Questa script
├── docs/expected_waveform.png
└── results/counter_4bit_sim.log   # saved simulation output
```

## 4. How to simulate
**Icarus Verilog + GTKWave:** `cd sim && ./run_sim.sh`
**ModelSim:** `cd sim` then `vsim -do run_modelsim.do`
**Vivado:** add `src/counter_4bit.v` as design source, `tb/counter_4bit_tb.v` as simulation source, Run Behavioral Simulation.
**Online (no install):** paste both files into EDA Playground, select Icarus Verilog, tick "Open EPWave".

## 5. Test plan
1. Reset for 2 cycles -> count = 0
2. Count up 20 cycles (includes 15 -> 0 rollover)
3. Hold with en = 0 for 4 cycles
4. Count down 20 cycles (includes 0 -> 15 rollover)
5. Reset in the middle of counting
6. Up 5 cycles then switch to down 3 cycles

The testbench compares `count` against an independent reference model every cycle and prints `TEST PASSED` if there are no mismatches.

## 6. Results
The self-checking testbench passes all checks in Icarus Verilog 12:

```
*** TEST PASSED: all checks OK ***
```

Full console log: [`results/counter_4bit_sim.log`](results/counter_4bit_sim.log)

Expected waveform (reference model):

![Expected waveform](docs/expected_waveform.png)
