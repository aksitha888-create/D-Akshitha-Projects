# 4-bit ALU, 3:8 Decoder and 1:4 Demultiplexer

Three combinational building blocks in Verilog, each with a testbench that covers every input combination it was written for.

📄 Report: [`docs/ALU_Decoder_Demux_Report.docx`](docs/ALU_Decoder_Demux_Report.docx)

---

## 4-bit ALU — `src/alu_4bit.v`

| `sel` | Operation | Output |
|---|---|---|
| 000 | ADD | `{cout, result} = a + b` |
| 001 | SUB | `{cout, result} = a - b` (cout = borrow) |
| 010 | AND | `a & b` |
| 011 | OR | `a \| b` |
| 100 | XOR | `a ^ b` |
| 101 | NOT | `~a` |
| 110 | Shift left | `a << 1`, cout = a[3] |
| 111 | Shift right | `a >> 1`, cout = a[0] |

Outputs get default values at the top of `always @(*)`, so no latches are inferred.

## 3:8 Decoder with enable — `src/decoder_3to8.v`

With `en = 1`, exactly one output `y[a]` is high; with `en = 0`, all outputs are low. The testbench sweeps all 16 combinations of `{en, a}`.

## 1:4 Demultiplexer — two modeling styles

- `src/demux_1to4_dataflow.v`: `assign` equations (`y0 = d·s1'·s0'` and so on)
- `src/demux_1to4_behavioral.v`: `case` statement

The testbench drives **both** models with all 8 input combinations and reports `MATCH` / `MISMATCH`. All 8 match.

---

## Running

```bash
iverilog -g2012 -o a.vvp src/alu_4bit.v     tb/tb_alu_4bit.v     && vvp a.vvp
iverilog -g2012 -o d.vvp src/decoder_3to8.v tb/tb_decoder_3to8.v && vvp d.vvp
iverilog -g2012 -o m.vvp src/demux_1to4_dataflow.v src/demux_1to4_behavioral.v tb/tb_demux_1to4.v && vvp m.vvp
```

Saved output: [`results/`](results)

## Concepts

Combinational logic · behavioral vs dataflow modeling · latch-free `always @(*)` · 2's-complement subtraction · exhaustive testing
