module top(
  input logic signed [3:0] a,
  input logic signed [3:0] b,
  output logic signed [3:0] negated,
  output logic less_or_equal
);
  assign negated = -a;
  assign less_or_equal = a <= b;
endmodule
