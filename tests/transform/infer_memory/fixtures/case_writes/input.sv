module top(
  input logic clk,
  input logic [1:0] command,
  input logic [1:0] write_index,
  input logic [1:0] read_index,
  input logic [7:0] write_data,
  output logic [7:0] read_data
);
  logic [7:0] memory [0:3];

  always_ff @(posedge clk) begin
    case (command)
      2'd0: memory[write_index] <= write_data;
      2'd1: memory[write_index] <= ~write_data;
      default: ;
    endcase
  end

  assign read_data = memory[read_index];
endmodule
