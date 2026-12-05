// 4-bit ALU
// sel = 000 ADD, 001 SUB, 010 AND, 011 OR, 100 XOR, 101 NOT, 110 LSHIFT, 111 RSHIFT
module alu_4bit (
    input      [3:0] a,
    input      [3:0] b,
    input      [2:0] sel,
    output reg [3:0] result,
    output reg       cout      // carry (add), borrow (sub), bit shifted out (shifts)
);
    always @(*) begin
        result = 4'b0000;
        cout   = 1'b0;
        case (sel)
            3'b000: {cout, result} = a + b;     // addition
            3'b001: {cout, result} = a - b;     // subtraction (cout = borrow)
            3'b010: result = a & b;             // bitwise AND
            3'b011: result = a | b;             // bitwise OR
            3'b100: result = a ^ b;             // bitwise XOR
            3'b101: result = ~a;                // bitwise NOT (on a)
            3'b110: begin result = a << 1; cout = a[3]; end   // left shift
            3'b111: begin result = a >> 1; cout = a[0]; end   // right shift
            default: begin result = 4'b0000; cout = 1'b0; end
        endcase
    end
endmodule
