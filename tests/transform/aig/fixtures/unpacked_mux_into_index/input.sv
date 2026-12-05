module top(
  input logic [1:0] a[0:1], b[0:1],
  input logic select, index,
  output logic [1:0] y
);
  always_comb begin
    logic [1:0] selected[0:1];
    selected = select ? a : b;
    y = selected[index];
  end
endmodule
