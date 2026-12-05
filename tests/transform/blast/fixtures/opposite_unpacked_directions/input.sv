module top(
  input logic [1:0] data [0:2],
  output logic [5:0] y
);
  logic [1:0] reversed [2:0];
  assign reversed = data;
  assign y = {reversed[2], reversed[1], reversed[0]};
endmodule
