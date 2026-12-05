// Testbench for 4-bit ALU
`timescale 1ns/1ps
module tb_alu_4bit;
    reg  [3:0] a, b;
    reg  [2:0] sel;
    wire [3:0] result;
    wire       cout;
    integer    n;

    alu_4bit dut (.a(a), .b(b), .sel(sel), .result(result), .cout(cout));

    task apply(input [3:0] ta, input [3:0] tb, input [2:0] ts);
        begin
            a = ta; b = tb; sel = ts;
            #10;
            n = n + 1;
            $display("Test %0d: a=%b (%0d) b=%b (%0d) sel=%b | result=%b (%0d) cout=%b",
                     n, a, a, b, b, sel, result, result, cout);
        end
    endtask

    initial begin
        $dumpfile("alu_4bit.vcd");
        $dumpvars(0, tb_alu_4bit);
        n = 0;
        $display("---- 4-bit ALU Simulation ----");
        apply(4'd10, 4'd3,  3'b000);   // ADD
        apply(4'd15, 4'd1,  3'b000);   // ADD with carry
        apply(4'd10, 4'd3,  3'b001);   // SUB
        apply(4'd3,  4'd10, 3'b001);   // SUB with borrow
        apply(4'd10, 4'd3,  3'b010);   // AND
        apply(4'd10, 4'd3,  3'b011);   // OR
        apply(4'd10, 4'd3,  3'b100);   // XOR
        apply(4'd10, 4'd3,  3'b101);   // NOT a
        apply(4'd10, 4'd3,  3'b110);   // LEFT SHIFT
        apply(4'd10, 4'd3,  3'b111);   // RIGHT SHIFT
        apply(4'd6,  4'd5,  3'b000);   // ADD
        apply(4'd12, 4'd5,  3'b111);   // RIGHT SHIFT
        apply(4'd9,  4'd9,  3'b001);   // SUB (zero result)
        $display("---- Simulation finished ----");
        $finish;
    end
endmodule
