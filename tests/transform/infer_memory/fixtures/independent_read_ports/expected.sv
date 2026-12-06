module top (
  input clk,
  input write_enable,
  input [1:0] write_index,
  input [1:0] first_index,
  input [1:0] second_index,
  input [3:0] write_data,
  output  logic [3:0] first_data,
  output  logic [3:0] second_data);

  logic [1:0] abys_transformer_tmp6;
  logic abys_transformer_tmp7;
  logic [3:0] abys_transformer_tmp8;
  logic [1:0] abys_transformer_tmp0;
  logic abys_transformer_tmp1;
  logic [1:0] abys_transformer_tmp3;
  logic abys_transformer_tmp4;
  logic [3:0] memory [0:3];
  logic [3:0] abys_transformer_tmp2;
  logic [3:0] abys_transformer_tmp5;


  always @(*)   begin
    abys_transformer_tmp6 = write_index;
    abys_transformer_tmp7 = write_enable;
    abys_transformer_tmp8 = write_data;
  end
  always @(*)   begin
    first_data = abys_transformer_tmp2;
    abys_transformer_tmp0 = first_index;
    abys_transformer_tmp1 = 1'b1;
  end
  always @(*)   begin
    second_data = abys_transformer_tmp5;
    abys_transformer_tmp3 = second_index;
    abys_transformer_tmp4 = 1'b1;
  end
  always @(*) begin
    abys_transformer_tmp2 = memory[abys_transformer_tmp0];
  end
  always @(*) begin
    abys_transformer_tmp5 = memory[abys_transformer_tmp3];
  end
  always @(posedge clk) begin
    if (abys_transformer_tmp7) begin
      memory[abys_transformer_tmp6] <= abys_transformer_tmp8;
    end
  end
endmodule
