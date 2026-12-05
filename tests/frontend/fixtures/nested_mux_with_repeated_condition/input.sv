module top(
  input logic select,
  input logic [3:0] a, b, c,
  output logic [3:0] y
);
  always_comb begin
    logic [3:0] selected;
    selected = select ? a : b;
    if (select)
      y = selected + 4'd1;
    else
      y = c;
  end
endmodule
