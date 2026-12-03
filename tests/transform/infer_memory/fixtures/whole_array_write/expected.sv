module top (
  input clk,
  input enable,
  input [7:0] write_data [0:3],
  input [1:0] read_index,
  output  logic [7:0] read_data);

  logic abys_transformer_tmp3;
  logic abys_transformer_tmp4;
  logic [7:0] abys_transformer_tmp5 [0:3];
  logic [1:0] abys_transformer_tmp0;
  logic abys_transformer_tmp1;
  logic [7:0] memory [0:3];
  logic [7:0] abys_transformer_tmp2;


  always @(*)   begin
    abys_transformer_tmp3 = 1'b0;
    abys_transformer_tmp4 = enable;
    abys_transformer_tmp5 = write_data;
  end
  always @(*)   begin
    read_data = abys_transformer_tmp2;
    abys_transformer_tmp0 = read_index;
    abys_transformer_tmp1 = 1'b1;
  end
  always @(*) begin
    abys_transformer_tmp2 = memory[abys_transformer_tmp0];
  end
  always @(posedge clk) begin
    if (abys_transformer_tmp4) begin
      memory[abys_transformer_tmp3 +: 4] <= abys_transformer_tmp5;
    end
  end
endmodule
