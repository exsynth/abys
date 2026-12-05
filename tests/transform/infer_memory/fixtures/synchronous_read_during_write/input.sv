module top(
  input logic clk,
  input logic [1:0] write_index, read_index,
  input logic [3:0] write_data,
  output logic [3:0] read_data
);
  logic [3:0] memory[0:3];

  always_ff @(posedge clk) begin
    memory[write_index] <= write_data;
    read_data <= memory[read_index];
  end
endmodule
