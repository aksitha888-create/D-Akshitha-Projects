`timescale 1ns / 1ps
 
module Traffic_Light_Ped_tb;
 
    reg        clk;
    reg        clr;
    reg        ped_btn;
    wire [5:0] lights;
    wire       walk;
 
    Traffic_Light_Ped uut (
        .clk(clk), .clr(clr), .ped_btn(ped_btn),
        .lights(lights), .walk(walk)
    );
 
    initial
    begin
        clk = 0; clr = 1; ped_btn = 0;
        #25  clr = 0;
        #100 ped_btn = 1;        // pedestrian presses button during S0
        #20  ped_btn = 0;
        #1000 ped_btn = 1;       // second press later in the cycle
        #20  ped_btn = 0;
        #1500 $finish;
    end
 
    always #10 clk = ~clk;
 
    initial
        $monitor("t=%0d ns  btn=%b  lights=%b  walk=%b", $time, ped_btn, lights, walk);
 
endmodule
