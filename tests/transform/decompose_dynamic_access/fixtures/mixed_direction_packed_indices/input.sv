module top(
  input logic [0:1][1:0][1:0] data,
  input logic row, column,
  output logic [1:0] selected
);
  assign selected = data[row][column];
endmodule
