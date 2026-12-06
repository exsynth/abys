module top (
  input a_i,
  input [1:0] b_i,
  output  logic a_o,
  output  logic [1:0] b_o);


  child abys_scope_1_gen_a_i0_i_child (
    .d_i(a_i),
    .d_o(a_o)  );
  abys_variant_1_child abys_scope_3_gen_b_i2_i_child (
    .d_i(b_i),
    .d_o(b_o)  );

endmodule

module child (
  input d_i,
  output  logic d_o);



  always @(*)   begin
    d_o = d_i;
  end
endmodule

module abys_variant_1_child (
  input [1:0] d_i,
  output  logic [1:0] d_o);



  always @(*)   begin
    d_o = d_i;
  end
endmodule
