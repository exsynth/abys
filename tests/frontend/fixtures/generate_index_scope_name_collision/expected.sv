module top (
  input a,
  input b,
  output  logic y,
  output  logic z);

  logic abys_scope_0_g_i2_x;
  logic abys_scope_2_g_i2_x;


  always @(*)   begin
    abys_scope_0_g_i2_x = a;
  end
  always @(*)   begin
    y = abys_scope_0_g_i2_x;
  end
  always @(*)   begin
    abys_scope_2_g_i2_x = b;
  end
  always @(*)   begin
    z = abys_scope_2_g_i2_x;
  end
endmodule
