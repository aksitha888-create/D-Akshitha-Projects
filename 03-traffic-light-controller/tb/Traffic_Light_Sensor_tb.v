`timescale 1ns / 1ps
 
module Traffic_Light_Sensor_tb;
 
    reg        clk;
    reg        clr;
    reg        SNS1;
    reg        SNS2;
    wire [1:0] TL1;
    wire [1:0] TL2;
 
    Traffic_Light_Sensor uut (
        .clk(clk), .clr(clr),
        .SNS1(SNS1), .SNS2(SNS2),
        .TL1(TL1), .TL2(TL2)
    );
 
    initial
    begin
        clr = 1;
        #13 clr = 0;
 
        SNS1 = 0; SNS2 = 0; #10;     // no vehicles
        SNS1 = 0; SNS2 = 1; #40;     // vehicle waiting on road 2
        SNS1 = 0; SNS2 = 0; #40;     // road 2 vehicle has gone
        SNS1 = 1; SNS2 = 0; #30;     // vehicle waiting on road 1
        SNS1 = 0; SNS2 = 0; #20;     // road 1 vehicle has gone
        SNS1 = 0; SNS2 = 1; #60;     // road 2 vehicle again
        $finish;
    end
 
    initial
    begin
        clk = 1;
        forever #(10/2) clk = ~clk;  // 10 ns clock period
    end
 
    initial
        $monitor("t=%0d ns  SNS1=%b SNS2=%b  TL1=%b TL2=%b", $time, SNS1, SNS2, TL1, TL2);
 
endmodule
