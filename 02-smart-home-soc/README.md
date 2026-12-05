# High-Performance Digital Smart Home SoC

**VLSI major project:** a smart-home controller designed as synthesizable RTL in Verilog and targeted at an FPGA (Artix-7 / DE10-Lite class devices).

The SoC integrates several hardware blocks that together control a home's climate, lighting and door security from one chip.

> RTL sources, the RTL-viewer schematic, timing waveforms and the utilisation report will be added to this folder.

---

## Block diagram

```
 temp_in ──► ┌──────────────────────┐   fan_level   ┌──────────────┐ ──► fan_pwm
             │ Thermal Intelligence │ ────────────► │              │
             └──────────────────────┘               │  PWM Gate    │
 light_in ─► ┌──────────────────────┐  brightness   │  Control     │ ──► lamp_pwm
             │ Luminance Processing │ ────────────► │              │
             └──────────────────────┘               └──────────────┘
 keypad ───► ┌──────────────────────┐
             │ FSM Security Shield  │ ──► door_unlock, alarm
             └──────────────────────┘
 mode_sel ─► ┌──────────────────────┐
             │ Global Mode Register │ ──► mode (Home / Away / Night) → all blocks
             └──────────────────────┘
                     all blocks wired together in  top_smart_home_soc
```

## Modules

| Module | Function |
|---|---|
| **Thermal intelligence** | Compares the temperature input with thresholds and selects the fan level (off / low / high). |
| **Luminance processing** | Maps the ambient-light reading to a lamp brightness: darker room, brighter lamp. |
| **FSM security shield** | Password-checking state machine (Locked → Checking → Unlocked) with a wrong-attempt counter and a Lockout / Alarm state. |
| **PWM gate control** | Counter-compare PWM generators. The duty cycle sets fan speed and lamp brightness. |
| **Global mode register** | Holds the house mode (Home / Away / Night), which changes the behaviour of every block. |
| **Top-level integration** | Instantiates and connects all modules into a single SoC. |

## How the PWM generator works

A free-running counter counts from 0 to its maximum. The output is `1` while `counter < duty` and `0` otherwise, so a larger `duty` value means a longer ON time and more average power to the fan or lamp.

## Verification and implementation flow

1. A unit testbench for each module, checked against expected outputs.
2. A top-level testbench covering mode changes, temperature and light sweeps, and correct / wrong password sequences.
3. Synthesis for the FPGA, then review of the RTL schematic, the resource utilisation (LUTs, flip-flops, I/O) and timing.
4. On-board demonstration on the FPGA.

## Skills

Synthesizable RTL coding · FSM design · PWM generation · hierarchical SoC integration · FPGA synthesis and utilisation / timing analysis
