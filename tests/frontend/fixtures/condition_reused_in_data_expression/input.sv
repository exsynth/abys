module top(
  input logic select,
  input logic [3:0] a, b, c,
  output logic [3:0] y
);
  assign y = select ? ((select ? a : b) ^ c) : b;
endmodule
