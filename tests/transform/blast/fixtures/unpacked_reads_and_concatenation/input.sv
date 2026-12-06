module top(
  input logic [1:0] a, b, c, d,
  input logic index,
  output logic [1:0] direct_read, dynamic_read,
  output logic [1:0] static_range [0:1],
  output logic [1:0] dynamic_range [0:1]
);
  logic [1:0] values [0:3];
  logic [1:0] reordered [0:3];
  assign values = '{a, b, c, d};
  assign reordered = {values[2:3], values[0:1]};
  assign direct_read = reordered[2];
  assign dynamic_read = reordered[index];
  assign static_range = reordered[1:2];
  assign dynamic_range = reordered[index +: 2];
endmodule
