module top (
  input clk,
  input [1:0] write_index,
  input [1:0] read_index,
  input [1:0] bit_index,
  input [3:0] write_data,
  output  logic [1:0] selected);

  logic [1:0] abys_transformer_tmp3;
  logic abys_transformer_tmp4;
  logic [3:0] abys_transformer_tmp5;
  logic [1:0] abys_transformer_tmp0;
  logic abys_transformer_tmp1;
  logic [3:0] memory [0:3];
  logic [3:0] abys_transformer_tmp2;


  always @(*)   begin
    abys_transformer_tmp3 = write_index;
    abys_transformer_tmp4 = 1'b1;
    abys_transformer_tmp5 = write_data;
  end
  always @(*)   begin
    logic [1:0] abys_dumper_tmp6;
    abys_dumper_tmp6 = abys_transformer_tmp2[($signed(7'({1'b0, 1'b0})) + ($signed(7'({1'b0, bit_index})) * $signed(7'($signed(2'sb1))))) +: 2];
    selected = abys_dumper_tmp6;
    abys_transformer_tmp0 = read_index;
    abys_transformer_tmp1 = 1'b1;
  end
  always @(*) begin
    abys_transformer_tmp2 = memory[abys_transformer_tmp0];
  end
  always @(posedge clk) begin
    if (abys_transformer_tmp4) begin
      memory[abys_transformer_tmp3] <= abys_transformer_tmp5;
    end
  end
endmodule
