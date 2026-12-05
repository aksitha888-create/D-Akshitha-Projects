# Traffic Light Controller: Timer, Sensor and Pedestrian Versions

Three FSM-based traffic light controllers for a two-road junction, written in Verilog-2001 and verified by simulation.

📄 Full report: [`docs/Traffic_Light_Controller_Report.docx`](docs/Traffic_Light_Controller_Report.docx)

| Version | File | Idea |
|---|---|---|
| A: Timer based | `src/Traffic_Light_Time.v` | Each phase lasts a fixed number of clocks, set by a counter |
| B: Sensor based | `src/Traffic_Light_Sensor.v` | Lights change only when a vehicle is waiting on the other road |
| C: Pedestrian | `src/Traffic_Light_Ped.v` | Timer controller plus a latched walk button and a WALK phase |

All three are **Moore machines**: the outputs depend only on the present state, which keeps the lamp signals glitch-free. Each design has an **asynchronous clear** (`clr`) and a `default` branch that returns unused state codes to S0.

---

## A: Timer-based controller

`lights[5:0] = {A_red, A_yellow, A_green, B_red, B_yellow, B_green}`

| State | Road A | Road B | lights | Duration |
|---|---|---|---|---|
| S0 | Red | Green | 100001 | 16 clk |
| S1 | Red | Yellow | 100010 | 4 clk |
| S2 | Red | Red | 100100 | 4 clk (safety gap) |
| S3 | Green | Red | 001100 | 16 clk |
| S4 | Yellow | Red | 010100 | 4 clk |
| S5 | Red | Red | 100100 | 4 clk → S0 |

A 4-bit counter measures the time spent in each state: limit 15 for green, 3 for the short phases. A full cycle takes 48 clocks.

```
S0 ──16──► S1 ──4──► S2 ──4──► S3 ──16──► S4 ──4──► S5 ──4──┐
 ▲                                                          │
 └──────────────────────────────────────────────────────────┘
```

## B: Sensor-based controller

Road 1 is the main road and stays green by default. `SNS1` and `SNS2` are vehicle sensors.

| State | TL1 | TL2 | Leaves when |
|---|---|---|---|
| S0 | Green | Red | `SNS2 = 1` (car waiting on road 2) |
| S1 | Yellow | Red | after 1 clock |
| S2 | Red | Green | `SNS1 = 1` (car waiting on road 1) |
| S3 | Red | Yellow | after 1 clock → S0 |

The design uses separate state-register, next-state and output-logic blocks (the classic 3-block FSM style).

## C: Pedestrian extension

- A button press sets `ped_pending`, so even a short press is remembered.
- The request is served only at an all-red gap (S2 or S5). The FSM then enters S6 or S7 (all red, `walk = 1`, 8 clocks) before continuing.
- With no request, the behaviour is identical to version A.

---

## Running the simulations

```bash
iverilog -g2005 -o tl.vvp src/Traffic_Light_Time.v   tb/Traffic_Light_Time_tb.v   && vvp tl.vvp
iverilog -g2005 -o tl.vvp src/Traffic_Light_Sensor.v tb/Traffic_Light_Sensor_tb.v && vvp tl.vvp
iverilog -g2005 -o tl.vvp src/Traffic_Light_Ped.v    tb/Traffic_Light_Ped_tb.v    && vvp tl.vvp
```

Saved console output: [`results/`](results)

## Concepts

Moore FSM · state encoding · counters for timing · asynchronous reset · non-blocking assignments · safe recovery from illegal states · request latching
