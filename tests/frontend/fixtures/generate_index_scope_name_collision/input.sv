module top(
  input logic a, b,
  output logic y, z
);
  if (1) begin : g_i2
    wire x = a;
    assign y = x;
  end
  for (genvar i = 2; i < 3; i = i + 1) begin : g
    wire x = b;
    assign z = x;
  end
endmodule
