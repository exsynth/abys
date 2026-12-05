module top (
  output  logic a,
  output  logic c);

  logic abys_scope_0_zero_scope_b;
  logic abys_scope_2_one_scope_b;


  always @(*)   begin
    abys_scope_0_zero_scope_b = 1'b0;
  end
  always @(*)   begin
    a = abys_scope_0_zero_scope_b;
  end
  always @(*)   begin
    abys_scope_2_one_scope_b = 1'b1;
  end
  always @(*)   begin
    c = abys_scope_2_one_scope_b;
  end
endmodule
