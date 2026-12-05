//==============================================================================
// Testbench   : counter_4bit_tb
// Description : Self-checking testbench with a reference model.
//               Tests: reset, up count (with wrap), hold (en=0),
//               down count (with wrap), mid-run reset, direction change.
//               Dumps counter_4bit.vcd for waveform viewing.
//==============================================================================
`timescale 1ns / 1ps

module counter_4bit_tb;

    reg        clk, rst, en, up_down;
    wire [3:0] count;
    wire       wrap;

    reg  [3:0] expected;     // reference model
    integer    errors;

    // Device under test
    counter_4bit dut (
        .clk(clk), .rst(rst), .en(en), .up_down(up_down),
        .count(count), .wrap(wrap)
    );

    // 10 ns clock (100 MHz)
    initial clk = 1'b0;
    always #5 clk = ~clk;

    // Reference model (independent description of the same behaviour)
    always @(posedge clk) begin
        if (rst)      expected <= 4'd0;
        else if (en)  expected <= up_down ? expected + 4'd1 : expected - 4'd1;
    end

    // Checker: compare on every falling edge (outputs are stable by then)
    always @(negedge clk) begin
        if (count !== expected) begin
            errors = errors + 1;
            $display("[FAIL] t=%0t  count=%0d  expected=%0d", $time, count, expected);
        end
    end

    // Stimulus
    initial begin
        $dumpfile("counter_4bit.vcd");
        $dumpvars(0, counter_4bit_tb);
        errors = 0; rst = 1; en = 0; up_down = 1;

        // 1. Reset
        repeat (2) @(posedge clk);
        #1 rst = 0;

        // 2. Count up 20 cycles (covers 15 -> 0 wrap)
        $display("--- Up count with wrap ---");
        en = 1; up_down = 1;
        repeat (20) @(posedge clk);

        // 3. Hold for 4 cycles
        $display("--- Hold (en = 0) ---");
        #1 en = 0;
        repeat (4) @(posedge clk);

        // 4. Count down 20 cycles (covers 0 -> 15 wrap)
        $display("--- Down count with wrap ---");
        #1 en = 1; up_down = 0;
        repeat (20) @(posedge clk);

        // 5. Reset in the middle of counting
        $display("--- Mid-run reset ---");
        #1 rst = 1;
        @(posedge clk);
        #1 rst = 0;

        // 6. Up for 5 cycles, then change direction and count down for 3
        $display("--- Direction change ---");
        up_down = 1;
        repeat (5) @(posedge clk);
        #1 up_down = 0;
        repeat (3) @(posedge clk);

        #1 en = 0;
        repeat (2) @(posedge clk);

        if (errors == 0) $display("\n*** TEST PASSED: all checks OK ***");
        else             $display("\n*** TEST FAILED: %0d errors ***", errors);
        $finish;
    end

    // Console trace
    initial $monitor("t=%4t | rst=%b en=%b up=%b | count=%2d (%b) wrap=%b",
                     $time, rst, en, up_down, count, count, wrap);

endmodule
