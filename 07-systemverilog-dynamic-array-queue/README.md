# SystemVerilog: Dynamic Array Resizing and Transaction Queue

Two SystemVerilog exercises on the data structures used in verification testbenches.

## 1. Dynamic memory allocation and resizing — `src/project1_dynamic_array.sv`

1. Declare `int dyn_arr[];`
2. Allocate 10 elements with `new[10]` and fill them with 10 … 100.
3. Resize to 15 **while keeping the data**:
   ```systemverilog
   dyn_arr = new[15](dyn_arr);   // copies the old 10 values into the new array
   ```
4. Fill the 5 new locations (110 … 150), print the array and its size (15), then release it with `delete()`.

## 2. Transaction queue management — `src/project2_transaction_queue.sv`

An `int txn_q[$]` queue goes through these operations, and a `show_queue` task prints it after every step:

| Operation | Queue after | Size |
|---|---|---|
| `push_back` 101…105 | 101 102 103 104 105 | 5 |
| `push_front(100)` | 100 101 102 103 104 105 | 6 |
| `pop_front()` | 101 102 103 104 105 | 5 |
| `insert(2, 250)` | 101 102 250 103 104 105 | 6 |
| `delete(4)` | 101 102 250 103 105 | 5 |

## Running

```bash
iverilog -g2012 -o p1.vvp src/project1_dynamic_array.sv     && vvp p1.vvp
iverilog -g2012 -o p2.vvp src/project2_transaction_queue.sv && vvp p2.vvp
```

These also run in QuestaSim, VCS, Xcelium or EDA Playground. Saved output: [`results/`](results)

## Where this is used

Dynamic arrays and queues are the everyday containers of SystemVerilog / UVM testbenches: scoreboards store expected transactions in queues, and dynamic arrays hold variable-length packets.
