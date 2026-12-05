module top(
  input logic a, b,
  input logic signed [3:0] data,
  output logic y,
  output logic signed [3:0] shifted
);
  always_comb begin
    logic signed [3:0] negative;
    logic [1:0] distance;
    negative = -4'sd6;
    distance = 2'd1;
    if ((negative >>> distance) == -4'sd3)
      y = a;
    else
      y = b;
    shifted = data >>> distance;
  end
endmodule
