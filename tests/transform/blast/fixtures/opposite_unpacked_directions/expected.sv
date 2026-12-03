module top (
  input [1:0] data [0:2],
  output  logic [5:0] y);

  logic \reversed[0][0] ;
  logic \reversed[0][1] ;
  logic \reversed[1][0] ;
  logic \reversed[1][1] ;
  logic \reversed[2][0] ;
  logic \reversed[2][1] ;
  logic \abys_transformer_tmp1[0] ;
  logic \abys_transformer_tmp1[1] ;
  logic \abys_transformer_tmp1[2] ;
  logic \abys_transformer_tmp1[3] ;
  logic \abys_transformer_tmp1[4] ;
  logic \abys_transformer_tmp1[5] ;


  always @(*)   begin
    logic abys_dumper_tmp22;
    logic [1:0] abys_dumper_tmp20 [0:2];
    logic [5:0] abys_dumper_tmp10;
    logic [1:0] abys_dumper_tmp11 [0:2];
    logic [5:0] abys_dumper_tmp18;
    logic [1:0] abys_dumper_tmp19 [0:2];
    logic [5:0] abys_dumper_tmp21;
    logic abys_dumper_tmp23;
    logic abys_dumper_tmp24;
    logic abys_dumper_tmp25;
    logic abys_dumper_tmp26;
    logic abys_dumper_tmp27;
    abys_dumper_tmp10 = {\reversed[2][1] , \reversed[2][0] , \reversed[1][1] , \reversed[1][0] , \reversed[0][1] , \reversed[0][0] };
    abys_dumper_tmp11[0] = {abys_dumper_tmp10}[0 +: 2];
    abys_dumper_tmp11[1] = {abys_dumper_tmp10}[2 +: 2];
    abys_dumper_tmp11[2] = {abys_dumper_tmp10}[4 +: 2];
    abys_dumper_tmp20 = abys_dumper_tmp11;
    abys_dumper_tmp18 = {\abys_transformer_tmp1[1] , \abys_transformer_tmp1[0] , \abys_transformer_tmp1[3] , \abys_transformer_tmp1[2] , \abys_transformer_tmp1[5] , \abys_transformer_tmp1[4] };
    abys_dumper_tmp19[0] = {abys_dumper_tmp18}[0 +: 2];
    abys_dumper_tmp19[1] = {abys_dumper_tmp18}[2 +: 2];
    abys_dumper_tmp19[2] = {abys_dumper_tmp18}[4 +: 2];
    abys_dumper_tmp20 = abys_dumper_tmp19;
    abys_dumper_tmp21[0 +: 2] = abys_dumper_tmp20[0];
    abys_dumper_tmp21[2 +: 2] = abys_dumper_tmp20[1];
    abys_dumper_tmp21[4 +: 2] = abys_dumper_tmp20[2];
    abys_dumper_tmp22 = ((abys_dumper_tmp21 >> (1'b0)) & {1{1'b1}});
    abys_dumper_tmp23 = ((abys_dumper_tmp21 >> (1'b1)) & {1{1'b1}});
    abys_dumper_tmp24 = ((abys_dumper_tmp21 >> (2'b10)) & {1{1'b1}});
    abys_dumper_tmp25 = ((abys_dumper_tmp21 >> (2'b11)) & {1{1'b1}});
    abys_dumper_tmp26 = ((abys_dumper_tmp21 >> (3'b100)) & {1{1'b1}});
    abys_dumper_tmp27 = ((abys_dumper_tmp21 >> (3'b101)) & {1{1'b1}});
    \reversed[0][0]  = abys_dumper_tmp22;
    \reversed[0][1]  = abys_dumper_tmp23;
    \reversed[1][0]  = abys_dumper_tmp24;
    \reversed[1][1]  = abys_dumper_tmp25;
    \reversed[2][0]  = abys_dumper_tmp26;
    \reversed[2][1]  = abys_dumper_tmp27;
  end
  always @(*) begin
    y = {\reversed[2][1] , \reversed[2][0] , \reversed[1][1] , \reversed[1][0] , \reversed[0][1] , \reversed[0][0] };
  end
  always @(*) begin
    \abys_transformer_tmp1[0]  = data[0][0];
    \abys_transformer_tmp1[1]  = data[0][1];
    \abys_transformer_tmp1[2]  = data[1][0];
    \abys_transformer_tmp1[3]  = data[1][1];
    \abys_transformer_tmp1[4]  = data[2][0];
    \abys_transformer_tmp1[5]  = data[2][1];
  end
endmodule
