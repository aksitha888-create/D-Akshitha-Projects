module single_port_ram (
    input  wire       clk,    // positive-edge clock
    input  wire       we,     // write enable, active HIGH
    input  wire [2:0] addr,   // 3-bit address (8 locations)
    input  wire [7:0] din,    // 8-bit write data
    output reg  [7:0] dout    // 8-bit read data
);

    // 8 locations x 8 bits
    reg [7:0] mem [0:7];

    always @(posedge clk) begin
        if (we)
            mem[addr] <= din;      // WRITE (we = 1)
        else
            dout <= mem[addr];     // READ  (we = 0)
    end

endmodule
