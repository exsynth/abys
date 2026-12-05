module top (
  input [5:0] data,
  input [1:0] index,
  output  logic [2:0] selected);

  logic \abys_transformer_tmp0[0] ;
  logic \abys_transformer_tmp0[1] ;
  logic \abys_transformer_tmp0[2] ;
  logic \abys_transformer_tmp1[0] ;
  logic \abys_transformer_tmp1[1] ;
  logic \abys_transformer_tmp2[0] ;
  logic \abys_transformer_tmp2[1] ;
  logic \abys_transformer_tmp2[2] ;
  logic \abys_transformer_tmp2[3] ;
  logic \abys_transformer_tmp2[4] ;
  logic \abys_transformer_tmp2[5] ;


  always @(*)   begin
    logic abys_dumper_tmp15;
    logic [2:0] abys_dumper_tmp14;
    logic [5:0] abys_dumper_tmp10;
    logic [1:0] abys_dumper_tmp13;
    logic abys_dumper_tmp16;
    logic abys_dumper_tmp17;
    abys_dumper_tmp10 = {\abys_transformer_tmp2[5] , \abys_transformer_tmp2[4] , \abys_transformer_tmp2[3] , \abys_transformer_tmp2[2] , \abys_transformer_tmp2[1] , \abys_transformer_tmp2[0] };
    abys_dumper_tmp13 = {\abys_transformer_tmp1[1] , \abys_transformer_tmp1[0] };
    abys_dumper_tmp14 = ((abys_dumper_tmp10 >> (($signed(7'({1'b0, 1'b0})) + ($signed(7'({1'b0, abys_dumper_tmp13})) * $signed(7'($signed(2'sb1))))))) & {3{1'b1}});
    abys_dumper_tmp15 = ((abys_dumper_tmp14 >> (1'b0)) & {1{1'b1}});
    abys_dumper_tmp16 = ((abys_dumper_tmp14 >> (1'b1)) & {1{1'b1}});
    abys_dumper_tmp17 = ((abys_dumper_tmp14 >> (2'b10)) & {1{1'b1}});
    \abys_transformer_tmp0[0]  = abys_dumper_tmp15;
    \abys_transformer_tmp0[1]  = abys_dumper_tmp16;
    \abys_transformer_tmp0[2]  = abys_dumper_tmp17;
  end
  always @(*) begin
    selected = {\abys_transformer_tmp0[2] , \abys_transformer_tmp0[1] , \abys_transformer_tmp0[0] };
  end
  always @(*) begin
    \abys_transformer_tmp1[0]  = index[0];
    \abys_transformer_tmp1[1]  = index[1];
  end
  always @(*) begin
    \abys_transformer_tmp2[0]  = data[0];
    \abys_transformer_tmp2[1]  = data[1];
    \abys_transformer_tmp2[2]  = data[2];
    \abys_transformer_tmp2[3]  = data[3];
    \abys_transformer_tmp2[4]  = data[4];
    \abys_transformer_tmp2[5]  = data[5];
  end
endmodule
