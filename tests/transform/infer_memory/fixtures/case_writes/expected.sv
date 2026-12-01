module top (
  input clk,
  input [1:0] command,
  input [1:0] write_index,
  input [1:0] read_index,
  input [7:0] write_data,
  output  logic [7:0] read_data);

  logic [7:0] memory [0:3];
  logic [1:0] abys_transformer_tmp0;
  logic abys_transformer_tmp1;
  logic [7:0] abys_transformer_tmp2;
  logic [1:0] abys_transformer_tmp3;
  logic abys_transformer_tmp4;
  logic [7:0] abys_transformer_tmp5;
  logic [1:0] abys_transformer_tmp6;
  logic abys_transformer_tmp7;
  logic [7:0] abys_transformer_tmp8;


  always @(*)   begin
    logic abys_dumper_tmp7;
    logic abys_dumper_tmp9;
    logic abys_dumper_tmp11;
    logic abys_dumper_tmp12;
    logic [7:0] abys_dumper_tmp13;
    abys_dumper_tmp7 = (command == 2'b0);
    abys_dumper_tmp9 = (!abys_dumper_tmp7);
    abys_dumper_tmp11 = (command == 2'b1);
    abys_dumper_tmp12 = (abys_dumper_tmp9 & abys_dumper_tmp11);
    abys_dumper_tmp13 = (~write_data);
    abys_transformer_tmp3 = write_index;
    abys_transformer_tmp4 = abys_dumper_tmp7;
    abys_transformer_tmp5 = write_data;
    abys_transformer_tmp6 = write_index;
    abys_transformer_tmp7 = abys_dumper_tmp12;
    abys_transformer_tmp8 = abys_dumper_tmp13;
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
      memory[abys_transformer_tmp3] <= abys_transformer_tmp5;
    end
    if (abys_transformer_tmp7) begin
      memory[abys_transformer_tmp6] <= abys_transformer_tmp8;
    end
  end
endmodule
