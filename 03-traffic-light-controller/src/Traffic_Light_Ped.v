`timescale 1ns / 1ps
 
// Extended timer controller with a pedestrian push button.
// A button press is remembered (ped_pending) and served at the next
// all-red gap (S2 or S5): both roads stay red and walk = 1 for 8 clocks.
 
module Traffic_Light_Ped(
    input  wire       clk,
    input  wire       clr,
    input  wire       ped_btn,
    output reg [5:0]  lights,
    output wire       walk
);
 
    reg [2:0] state;
    reg [3:0] count;
    reg       ped_pending;
 
    parameter S0 = 3'b000, S1 = 3'b001, S2 = 3'b010, S3 = 3'b011,
              S4 = 3'b100, S5 = 3'b101,
              S6 = 3'b110,     // pedestrian phase after S2 (then go to S3)
              S7 = 3'b111;     // pedestrian phase after S5 (then go to S0)
 
    parameter SEC5 = 4'b1111, SEC1 = 4'b0011, WALK = 4'b0111;
 
    always @(posedge clk or posedge clr)
    begin
        if (clr)
        begin
            state       <= S0;
            count       <= 0;
            ped_pending <= 1'b0;
        end
        else
        begin
            if (ped_btn) ped_pending <= 1'b1;     // remember the request
 
            case (state)
                S0: if (count < SEC5) count <= count + 1;
                    else begin state <= S1; count <= 0; end
 
                S1: if (count < SEC1) count <= count + 1;
                    else begin state <= S2; count <= 0; end
 
                S2: if (count < SEC1) count <= count + 1;
                    else if (ped_pending)
                    begin
                        state       <= S6;
                        count       <= 0;
                        ped_pending <= 1'b0;      // request served
                    end
                    else begin state <= S3; count <= 0; end
 
                S3: if (count < SEC5) count <= count + 1;
                    else begin state <= S4; count <= 0; end
 
                S4: if (count < SEC1) count <= count + 1;
                    else begin state <= S5; count <= 0; end
 
                S5: if (count < SEC1) count <= count + 1;
                    else if (ped_pending)
                    begin
                        state       <= S7;
                        count       <= 0;
                        ped_pending <= 1'b0;
                    end
                    else begin state <= S0; count <= 0; end
 
                S6: if (count < WALK) count <= count + 1;
                    else begin state <= S3; count <= 0; end
 
                S7: if (count < WALK) count <= count + 1;
                    else begin state <= S0; count <= 0; end
 
                default: begin state <= S0; count <= 0; end
            endcase
        end
    end
 
    always @(*)
    begin
        case (state)
            S0: lights = 6'b100001;
            S1: lights = 6'b100010;
            S2: lights = 6'b100100;
            S3: lights = 6'b001100;
            S4: lights = 6'b010100;
            S5: lights = 6'b100100;
            S6: lights = 6'b100100;   // both red, pedestrians walk
            S7: lights = 6'b100100;   // both red, pedestrians walk
            default: lights = 6'b100001;
        endcase
    end
 
    assign walk = (state == S6) || (state == S7);
 
endmodule
