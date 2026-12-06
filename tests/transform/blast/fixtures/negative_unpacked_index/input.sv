module top(
  input logic [1:0] values[-2:1],
  input logic signed [1:0] index,
  output logic [1:0] selected
);
  assign selected = values[index];
endmodule
