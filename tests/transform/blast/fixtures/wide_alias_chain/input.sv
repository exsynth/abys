module top(
  input logic [3:0] a,
  output wire [3:0] first, second, third
);
  assign first = a;
  assign second = first;
  assign third = second;
endmodule
