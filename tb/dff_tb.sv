`timescale 1ns/1ps

module dff_tb;

    // Signal declarations
    logic clk;
    logic reset;
    logic d;
    logic q;

    // DUT instantiation
    dff dut (
        .clk   (clk),
        .reset (reset),
        .d     (d),
        .q     (q)
    );

    // Clock generation
    initial clk = 0;
    always #5 clk = ~clk;

    // Test control
    initial begin
        reset = 1;
        d = 0;

        // Test cases will be added here

        #20;
        $finish;
    end

endmodule
