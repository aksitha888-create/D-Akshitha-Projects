# 8×8 Single-Port RAM

An 8-location × 8-bit synchronous single-port RAM in Verilog, with a self-checking testbench.

📄 Report: [`docs/Single_Port_RAM_Report.pdf`](docs/Single_Port_RAM_Report.pdf)

## Interface

| Port | Dir | Width | Description |
|---|---|---|---|
| `clk` | in | 1 | Rising-edge clock |
| `we` | in | 1 | Write enable: 1 = write, 0 = read |
| `addr` | in | 3 | Address of one of 8 locations |
| `din` | in | 8 | Write data |
| `dout` | out | 8 | Read data (registered) |

## Operation

```verilog
reg [7:0] mem [0:7];
always @(posedge clk)
    if (we) mem[addr] <= din;    // write
    else    dout      <= mem[addr]; // synchronous read
```

- A single address port, so each cycle is either a read or a write.
- The read is synchronous: `dout` updates on the clock edge after the address is applied, and holds its value during writes.

## Verification

The testbench (`tb/tb_single_port_ram.v`):

1. Writes `11, 22, … 88` to addresses 0–7.
2. Reads all 8 locations back and compares them with an expected-value array.
3. Overwrites address 3 with `AA` and checks it again.
4. Prints `PASS` / `FAIL` per check and a final summary.

Inputs are driven on the falling edge so they are stable at the sampling (rising) edge, which avoids testbench races.

**Result:** `ALL TESTS PASSED`. See [`results/single_port_ram_sim.log`](results/single_port_ram_sim.log).

```bash
iverilog -g2012 -o ram.vvp src/single_port_ram.v tb/tb_single_port_ram.v && vvp ram.vvp
```
