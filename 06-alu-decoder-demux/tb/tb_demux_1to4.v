// Testbench for 1:4 Demultiplexer (checks both models)
`timescale 1ns/1ps
module tb_demux_1to4;
    reg        d;
    reg  [1:0] s;
    wire [3:0] y_df, y_bh;
    integer    i;

    demux_1to4_dataflow   dut_df (.d(d), .s(s), .y(y_df));
    demux_1to4_behavioral dut_bh (.d(d), .s(s), .y(y_bh));

    initial begin
        $dumpfile("demux_1to4.vcd");
        $dumpvars(0, tb_demux_1to4);
        $display("---- 1:4 Demultiplexer Simulation ----");
        for (i = 0; i < 8; i = i + 1) begin
            {d, s} = i;          // apply every input combination
            #10;
            $display("Test %0d: d=%b s=%b | y_dataflow=%b y_behavioral=%b | %s",
                     i, d, s, y_df, y_bh, (y_df === y_bh) ? "MATCH" : "MISMATCH");
        end
        $display("---- Simulation finished ----");
        $finish;
    end
endmodule
