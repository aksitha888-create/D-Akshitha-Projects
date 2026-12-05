`timescale 1ns / 1ps
 
module Traffic_Light_Time_tb;
 
    reg        clk;
    reg        clr;
    wire [5:0] lights;
 
    Traffic_Light_Time uut (
        .clk(clk),
        .clr(clr),
        .lights(lights)
    );
 
    initial
    begin
        clk = 0;
        clr = 1;          // reset the controller
        #25 clr = 0;      // release reset
        #2000 $finish;    // run for two full cycles
    end
 
    always #10 clk = ~clk;    // 20 ns clock period
 
    initial
        $monitor("t=%0d ns  clr=%b  lights=%b", $time, clr, lights);
 
endmodule
