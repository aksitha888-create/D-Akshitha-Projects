# D Akshitha — Digital Design, VLSI & Embedded Systems Projects

B.E. Electronics and Communication Engineering · RR Institute of Technology, Bengaluru (VTU)

This repository collects my academic and VLSI-training projects: RTL design and verification in Verilog / SystemVerilog, finite state machines, memory design, and an ESP32-based assistive robot. Each folder has its own README explaining the design, how it works, and how to run it.

All HDL designs in this repository have been simulated with Icarus Verilog 12, and the console logs are saved in each project's `results/` folder.

---

## Projects

| # | Project | Domain | Key topics |
|---|---|---|---|
| 01 | [Smart Interactive Mini Robot for Elderly Care](01-smart-interactive-robot) | Embedded / IoT | ESP32-S3, sensors, I2C / I2S / UART, on-device speech recognition, cloud AI, PWM motor control |
| 02 | [High-Performance Digital Smart Home SoC](02-smart-home-soc) | VLSI / FPGA | SoC integration, FSM security, PWM generation, mode register, FPGA utilisation |
| 03 | [Traffic Light Controller (Timer, Sensor, Pedestrian)](03-traffic-light-controller) | Digital design | Moore FSM, counters, asynchronous reset, safe-state recovery |
| 04 | [4-bit Synchronous Up/Down Counter](04-4bit-up-down-counter) | Digital design + verification | Synchronous reset, enable, rollover flag, self-checking testbench |
| 05 | [8×8 Single-Port RAM](05-single-port-ram) | Memory design | Synchronous read/write, self-checking testbench |
| 06 | [4-bit ALU, 3:8 Decoder and 1:4 Demux](06-alu-decoder-demux) | Combinational logic | Behavioral and dataflow modeling, latch-free coding |
| 07 | [SystemVerilog Dynamic Array and Queue](07-systemverilog-dynamic-array-queue) | Verification | Dynamic arrays, `new[]` resizing, queue methods |
| 08 | [Salt Water Power — Concept Study](08-salt-water-engine-concept) | Electrochemistry concept | Metal-air cells, electrolysis, energy conservation |

---

## Skills shown

- **HDL:** Verilog-2001, SystemVerilog (IEEE 1800)
- **Design:** FSMs (Moore), counters, memories, ALU, decoders, multiplexers, PWM, SoC integration
- **Verification:** self-checking testbenches, reference models, directed tests, waveform (VCD) analysis
- **Embedded:** ESP32-S3, Arduino framework, I2C, I2S, UART, PWM, sensor interfacing, power design
- **Tools:** Icarus Verilog, GTKWave, ModelSim / QuestaSim, Xilinx Vivado, MATLAB / Simulink / Stateflow, Arduino IDE

---

## Running the HDL simulations

Install [Icarus Verilog](https://steveicarus.github.io/iverilog/) (and GTKWave for waveforms), then from any project folder:

```bash
iverilog -g2012 -o sim.vvp src/<design>.v tb/<testbench>.v
vvp sim.vvp
gtkwave <dump>.vcd     # optional: view the waveform
```

The same files run without changes in ModelSim / QuestaSim, Vivado, or [EDA Playground](https://www.edaplayground.com/).

---

## Repository layout

```
.
├── 01-smart-interactive-robot/          # report + design overview
├── 02-smart-home-soc/                   # design overview
├── 03-traffic-light-controller/         # src/ tb/ results/ docs/
├── 04-4bit-up-down-counter/             # src/ tb/ sim/ results/ docs/
├── 05-single-port-ram/                  # src/ tb/ results/ docs/
├── 06-alu-decoder-demux/                # src/ tb/ results/ docs/
├── 07-systemverilog-dynamic-array-queue/# src/ results/
└── 08-salt-water-engine-concept/        # concept notes
```

## akshithad45@gmail.com

**D Akshitha** · *add your LinkedIn and email here*
