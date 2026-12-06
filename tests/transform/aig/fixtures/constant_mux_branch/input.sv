module top(
  input logic [3:0] a, b,
  input logic select,
  output logic [3:0] y
);
  assign y = select ? (a & b) : 4'b0000;
endmodule
