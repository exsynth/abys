module top(
  input logic [3:0] a,
  output logic y
);
  always_comb begin
    logic select;
    logic [1:0] base;
    logic [1:0] offset;
    select = 1'b0;
    base = 2'd2;
    offset = 2'd1;
    if ((select ? base : (base | offset)) == 2'd3)
      y = a[3];
    else
      y = a[0];
  end
endmodule
