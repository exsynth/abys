module top(
  input logic clk,
  input logic [1:0] a,
  input logic [1:0] b,
  output logic [3:0] y
);
  logic [1:0] q [0:1];

  always @(posedge clk) begin
    q[0] <= a;
  end
  always @(posedge clk) begin
    q[1] <= b;
  end
  assign y = {q[0], q[1]};
endmodule
