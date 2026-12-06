module child #(parameter int W = 1)(
  input logic [W-1:0] a,
  output logic [W-1:0] y
);
  assign y = ~a;
endmodule

module child_abys_variant1(
  input logic a,
  output logic y
);
  assign y = a;
endmodule

module top(
  input logic a,
  input logic [1:0] b,
  output logic y,
  output logic [1:0] z,
  output logic w
);
  child first(a, y);
  child #(.W(2)) second(b, z);
  child_abys_variant1 third(a, w);
endmodule
