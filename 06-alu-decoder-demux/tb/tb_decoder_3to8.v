// Testbench for 3:8 Decoder with enable
`timescale 1ns/1ps
module tb_decoder_3to8;
    reg        en;
    reg  [2:0] a;
    wire [7:0] y;
    integer    i;

    decoder_3to8 dut (.en(en), .a(a), .y(y));

    initial begin
        $dumpfile("decoder_3to8.vcd");
        $dumpvars(0, tb_decoder_3to8);
        $display("---- 3:8 Decoder Simulation ----");
        for (i = 0; i < 16; i = i + 1) begin
            {en, a} = i;         // en = 0 for first 8 tests, en = 1 for next 8
            #10;
            $display("Test %0d: en=%b a=%b | y=%b", i, en, a, y);
        end
        $display("---- Simulation finished ----");
        $finish;
    end
endmodule
