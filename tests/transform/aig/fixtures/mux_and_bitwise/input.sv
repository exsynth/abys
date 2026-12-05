module top(
  input logic select,
  input logic a,
  input logic b,
  input logic c,
  output logic y,
  output logic masked
);
  assign y = select ? (a ^ b) : ~(b | c);
  assign masked = a & 1'bx;
endmodule
