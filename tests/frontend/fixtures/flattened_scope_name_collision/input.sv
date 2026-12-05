module top(
  input logic a, b, c,
  output logic y, z, w
);
  wire x_abys_g = a;
  wire abys_scope_0_g_x = c;
  assign y = x_abys_g;
  assign w = abys_scope_0_g_x;
  if (1) begin : g
    wire x = b;
    assign z = x;
  end
endmodule
