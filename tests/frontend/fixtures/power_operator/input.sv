module top(
  input logic [7:0] base,
  output logic [7:0] y
);
  assign y = base ** 8'd2;
endmodule
