package types_pkg;
  typedef logic [2:0] word_t;
endpackage

module child #(parameter type T = logic)(input T a, output wire T y);
  assign y = a;
endmodule

module top(input logic [2:0] a, output wire [2:0] y);
  import types_pkg::*;
  child #(.T(word_t)) u_child(.a(a), .y(y));
endmodule
