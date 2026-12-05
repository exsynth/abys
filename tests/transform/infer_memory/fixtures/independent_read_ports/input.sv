module top(
  input logic clk, write_enable,
  input logic [1:0] write_index, first_index, second_index,
  input logic [3:0] write_data,
  output logic [3:0] first_data, second_data
);
  logic [3:0] memory[0:3];

  always_ff @(posedge clk)
    if (write_enable)
      memory[write_index] <= write_data;

  assign first_data = memory[first_index];
  assign second_data = memory[second_index];
endmodule
