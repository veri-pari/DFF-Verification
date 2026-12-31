/*This D FlipFlop implements:
- Rising-edge-triggered data capture.
- Active-high synchronous reset.
- Reset priority over data.
- Output stability between rising edges.
- No explicit initialization before the first effective reset.
*/

module dff (
    input  logic clk,
    input  logic reset,
    input  logic d,
    output logic q
);

    always_ff @(posedge clk) begin
        if (reset)
            q <= 1'b0;
        else
            q <= d;
    end

endmodule
