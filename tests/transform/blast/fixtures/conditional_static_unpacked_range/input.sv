module top(
  input logic clk, enable,
  input logic [1:0] replacement[0:1],
  output logic [1:0] q[0:3]
);
  always_ff @(posedge clk)
    if (enable)
      q[1:2] <= replacement;
endmodule
