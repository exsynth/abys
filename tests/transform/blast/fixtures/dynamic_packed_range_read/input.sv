module top(
  input logic [5:0] data,
  input logic [1:0] index,
  output logic [2:0] selected
);
  assign selected = data[index +: 3];
endmodule
