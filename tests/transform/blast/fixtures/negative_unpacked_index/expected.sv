module top (
  input [1:0] values [0:3],
  input signed [1:0] index,
  output  logic [1:0] selected);

  logic \abys_transformer_tmp0[0] ;
  logic \abys_transformer_tmp0[1] ;
  logic \abys_transformer_tmp1[0] ;
  logic \abys_transformer_tmp1[1] ;
  logic \abys_transformer_tmp2[0] ;
  logic \abys_transformer_tmp2[1] ;
  logic \abys_transformer_tmp2[2] ;
  logic \abys_transformer_tmp2[3] ;
  logic \abys_transformer_tmp2[4] ;
  logic \abys_transformer_tmp2[5] ;
  logic \abys_transformer_tmp2[6] ;
  logic \abys_transformer_tmp2[7] ;


  always @(*)   begin
    logic abys_dumper_tmp20;
    logic [7:0] abys_dumper_tmp12;
    logic [1:0] abys_dumper_tmp13 [0:3];
    logic signed [3:0] abys_dumper_tmp16;
    logic signed [3:0] abys_dumper_tmp18;
    logic [1:0] abys_dumper_tmp19;
    logic abys_dumper_tmp21;
    abys_dumper_tmp12 = {\abys_transformer_tmp2[7] , \abys_transformer_tmp2[6] , \abys_transformer_tmp2[5] , \abys_transformer_tmp2[4] , \abys_transformer_tmp2[3] , \abys_transformer_tmp2[2] , \abys_transformer_tmp2[1] , \abys_transformer_tmp2[0] };
    abys_dumper_tmp13[0] = {abys_dumper_tmp12}[0 +: 2];
    abys_dumper_tmp13[1] = {abys_dumper_tmp12}[2 +: 2];
    abys_dumper_tmp13[2] = {abys_dumper_tmp12}[4 +: 2];
    abys_dumper_tmp13[3] = {abys_dumper_tmp12}[6 +: 2];
    abys_dumper_tmp16 = {\abys_transformer_tmp1[1] , \abys_transformer_tmp1[1] , \abys_transformer_tmp1[1] , \abys_transformer_tmp1[0] };
    abys_dumper_tmp18 = (abys_dumper_tmp16 - -4'sb10);
    abys_dumper_tmp19 = abys_dumper_tmp13[abys_dumper_tmp18];
    abys_dumper_tmp20 = abys_dumper_tmp19[1'b0];
    abys_dumper_tmp21 = abys_dumper_tmp19[1'b1];
    \abys_transformer_tmp0[0]  = abys_dumper_tmp20;
    \abys_transformer_tmp0[1]  = abys_dumper_tmp21;
  end
  always @(*) begin
    selected = {\abys_transformer_tmp0[1] , \abys_transformer_tmp0[0] };
  end
  always @(*) begin
    \abys_transformer_tmp1[0]  = index[0];
    \abys_transformer_tmp1[1]  = index[1];
  end
  always @(*) begin
    \abys_transformer_tmp2[0]  = values[0][0];
    \abys_transformer_tmp2[1]  = values[0][1];
    \abys_transformer_tmp2[2]  = values[1][0];
    \abys_transformer_tmp2[3]  = values[1][1];
    \abys_transformer_tmp2[4]  = values[2][0];
    \abys_transformer_tmp2[5]  = values[2][1];
    \abys_transformer_tmp2[6]  = values[3][0];
    \abys_transformer_tmp2[7]  = values[3][1];
  end
endmodule
