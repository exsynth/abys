module top (
  input clk,
  input a,
  input b,
  output  logic q);



  always @(posedge clk) begin
    q <= a;
  end
endmodule
