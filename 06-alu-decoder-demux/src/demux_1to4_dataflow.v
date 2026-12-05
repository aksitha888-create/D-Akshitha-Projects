// 1:4 Demultiplexer - Dataflow modeling
module demux_1to4_dataflow (
    input        d,       // data input
    input  [1:0] s,       // select lines
    output [3:0] y        // outputs y3 y2 y1 y0
);
    assign y[0] = d & ~s[1] & ~s[0];
    assign y[1] = d & ~s[1] &  s[0];
    assign y[2] = d &  s[1] & ~s[0];
    assign y[3] = d &  s[1] &  s[0];
endmodule
