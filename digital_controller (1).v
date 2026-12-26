// Simulated digital controller
// Boolean specification: Y = ~reset & enable & input_a & input_b
// Clock/reset assumption: active-high synchronous reset, sampled on posedge clk.
// Output is registered and becomes valid after the active clock edge.
module digital_controller (
    input  wire clk,
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output reg  output_y
);
    always @(posedge clk) begin
        if (reset)
            output_y <= 1'b0;
        else
            output_y <= enable & input_a & input_b;
    end
endmodule
