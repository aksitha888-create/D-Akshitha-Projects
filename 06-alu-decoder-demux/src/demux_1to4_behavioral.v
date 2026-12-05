// 1:4 Demultiplexer - Behavioral modeling
module demux_1to4_behavioral (
    input            d,   // data input
    input      [1:0] s,   // select lines
    output reg [3:0] y    // outputs y3 y2 y1 y0
);
    always @(*) begin
        y = 4'b0000;          // default: all outputs low
        case (s)
            2'b00: y[0] = d;
            2'b01: y[1] = d;
            2'b10: y[2] = d;
            2'b11: y[3] = d;
        endcase
    end
endmodule
