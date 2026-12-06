module top(
  input logic clk,
  input logic [1:0] write_index, read_index, bit_index,
  input logic [3:0] write_data,
  output logic [1:0] selected
);
  logic [3:0] memory[0:3];

  always_ff @(posedge clk)
    memory[write_index] <= write_data;

  assign selected = memory[read_index][bit_index +: 2];
endmodule
