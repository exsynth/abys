module top(
  input logic signed [2:0] data,
  input logic select,
  output logic signed [5:0] y
);
  assign y = select ? data : -6'sd4;
endmodule
