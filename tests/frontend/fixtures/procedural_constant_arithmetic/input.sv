module top(
  input logic [7:0] a,
  output logic [3:0] y
);
  always_comb begin
    logic [3:0] count;
    count = 4'd3;
    if ((count * 4'd2) == 4'd6)
      y[0] = a[count / 4'd2];
    else
      y[0] = 1'b0;
    if ((count % 4'd2) == 4'd1)
      y[1] = a[count ** 4'd2 - 4'd4];
    else
      y[1] = 1'b0;
    if ((count << 4'd1) == 4'd6)
      y[2] = a[count >> 4'd1];
    else
      y[2] = 1'b0;
    y[3] = a[count];
  end
endmodule
