//==============================================================================
// Module      : counter_4bit
// Description : 4-bit synchronous up/down counter
//               - Synchronous, active-high reset  (rst)
//               - Count enable                    (en)
//               - Direction control               (up_down: 1 = up, 0 = down)
//               - Wraps around: 15 -> 0 (up), 0 -> 15 (down)
//               - 'wrap' flag is high when the next enabled clock will roll over
//==============================================================================
`timescale 1ns / 1ps

module counter_4bit (
    input  wire       clk,      // clock, rising-edge triggered
    input  wire       rst,      // synchronous reset, active high
    input  wire       en,       // count enable
    input  wire       up_down,  // 1 = count up, 0 = count down
    output reg  [3:0] count,    // 4-bit counter value
    output wire       wrap      // high when next enabled clock will roll over
);

    always @(posedge clk) begin
        if (rst)
            count <= 4'b0000;
        else if (en) begin
            if (up_down)
                count <= count + 4'd1;   // wraps 1111 -> 0000 automatically
            else
                count <= count - 4'd1;   // wraps 0000 -> 1111 automatically
        end
        // else: hold current value
    end

    // Rollover indicator
    assign wrap = up_down ? (count == 4'd15) : (count == 4'd0);

endmodule
