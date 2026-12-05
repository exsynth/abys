module top(
  input logic clk,
  input logic enable,
  input logic [7:0] write_data [0:3],
  input logic [1:0] read_index,
  output logic [7:0] read_data
);
  logic [7:0] memory [0:3];

  always_ff @(posedge clk) begin
    if (enable)
      memory <= write_data;
  end

  assign read_data = memory[read_index];
endmodule
