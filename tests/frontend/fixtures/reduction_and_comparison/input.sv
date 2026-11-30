module top(
  input logic [3:0] a, b,
  output logic all_set, any_set, not_all_set, none_set, even_parity,
  output logic different, greater, either_nonzero,
  output logic [3:0] unary_plus
);
  assign all_set = &a;
  assign any_set = |a;
  assign not_all_set = ~&a;
  assign none_set = ~|a;
  assign even_parity = ~^a;
  assign different = a != b;
  assign greater = a > b;
  assign either_nonzero = a || b;
  assign unary_plus = +a;
endmodule
