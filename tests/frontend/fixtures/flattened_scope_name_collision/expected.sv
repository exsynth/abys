module top (
  input a,
  input b,
  input c,
  output  logic y,
  output  logic z,
  output  logic w);

  logic x_abys_g;
  logic abys_abys_scope_0_g_x;
  logic abys_scope_0_g_x;


  always @(*)   begin
    x_abys_g = a;
  end
  always @(*)   begin
    abys_abys_scope_0_g_x = c;
  end
  always @(*)   begin
    y = x_abys_g;
  end
  always @(*)   begin
    w = abys_abys_scope_0_g_x;
  end
  always @(*)   begin
    abys_scope_0_g_x = b;
  end
  always @(*)   begin
    z = abys_scope_0_g_x;
  end
endmodule
