`timescale 1ns/1ps

module tb_single_port_ram;

    reg        clk;
    reg        we;
    reg  [2:0] addr;
    reg  [7:0] din;
    wire [7:0] dout;

    reg  [7:0] expected [0:7];
    integer    i;
    integer    errors;

    // DUT
    single_port_ram dut (
        .clk (clk),
        .we  (we),
        .addr(addr),
        .din (din),
        .dout(dout)
    );

    // Clock: 10 ns period
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("single_port_ram.vcd");
        $dumpvars(0, tb_single_port_ram);

        errors = 0;
        we = 0; addr = 0; din = 0;

        // ---------- WRITE all 8 locations ----------
        $display("---- WRITE PHASE ----");
        for (i = 0; i < 8; i = i + 1) begin
            @(negedge clk);
            we = 1; addr = i; din = (i + 1) * 8'h11;   // 11,22,...,88
            expected[i] = din;
            $display("t=%0t WRITE addr=%0d data=%h", $time, addr, din);
        end
        @(negedge clk); we = 0;

        // ---------- READ back all 8 locations ----------
        $display("---- READ PHASE ----");
        for (i = 0; i < 8; i = i + 1) begin
            @(negedge clk); addr = i; we = 0;
            @(negedge clk);                       // dout valid after posedge
            if (dout !== expected[i]) begin
                errors = errors + 1;
                $display("FAIL addr=%0d exp=%h got=%h", i, expected[i], dout);
            end else
                $display("PASS addr=%0d data=%h", i, dout);
        end

        // ---------- OVERWRITE test ----------
        $display("---- OVERWRITE TEST ----");
        @(negedge clk); we = 1; addr = 3; din = 8'hAA; expected[3] = 8'hAA;
        @(negedge clk); we = 0;
        @(negedge clk);                           // read addr 3
        @(negedge clk);
        if (dout !== 8'hAA) begin
            errors = errors + 1;
            $display("FAIL overwrite addr=3 exp=AA got=%h", dout);
        end else
            $display("PASS overwrite addr=3 data=%h", dout);

        // ---------- Summary ----------
        if (errors == 0) $display("ALL TESTS PASSED");
        else             $display("TESTS FAILED: %0d errors", errors);

        #20 $finish;
    end

endmodule
