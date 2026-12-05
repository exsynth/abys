module top(
  input logic a, b,
  output logic [3:0] y
);
  always_comb begin
    logic [3:0] mask;
    mask = 4'b1011;
    if (&mask)
      y[0] = a;
    else
      y[0] = b;
    if (|mask)
      y[1] = a;
    else
      y[1] = b;
    if (^mask)
      y[2] = a;
    else
      y[2] = b;
    if ((~mask & 4'b0100) == 4'b0100)
      y[3] = a;
    else
      y[3] = b;
  end
endmodule
