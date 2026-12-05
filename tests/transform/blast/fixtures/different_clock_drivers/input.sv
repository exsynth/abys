module top(
  input logic clk,
  input logic clk_b,
  input logic a,
  input logic b,
  output logic q
);
  always @(posedge clk)
    q <= a;
  always @(posedge clk_b)
    q <= b;
endmodule
