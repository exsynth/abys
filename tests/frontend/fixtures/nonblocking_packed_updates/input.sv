module top(
  input logic clk,
  input logic [3:0] a, b,
  output logic [3:0] q,
  output logic [3:0] previous
);
  always_ff @(posedge clk) begin
    q <= a;
    q[2:1] <= b[2:1];
    previous <= q;
  end
endmodule
