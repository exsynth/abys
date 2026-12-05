module top (
  output  logic [7:0] y);

  logic \abys_transformer_tmp0[0] ;
  logic \abys_transformer_tmp0[1] ;
  logic \abys_transformer_tmp0[2] ;
  logic \abys_transformer_tmp0[3] ;
  logic \abys_transformer_tmp0[4] ;
  logic \abys_transformer_tmp0[5] ;
  logic \abys_transformer_tmp0[6] ;
  logic \abys_transformer_tmp0[7] ;


  always @(*)   begin
    logic abys_dumper_tmp7;
    logic [7:0] abys_dumper_tmp6;
    logic abys_dumper_tmp8;
    logic abys_dumper_tmp9;
    logic abys_dumper_tmp10;
    logic abys_dumper_tmp11;
    logic abys_dumper_tmp12;
    logic abys_dumper_tmp13;
    logic abys_dumper_tmp14;
    abys_dumper_tmp6 = (8'b110 * 8'b111);
    abys_dumper_tmp7 = ((abys_dumper_tmp6 >> (1'b0)) & {1{1'b1}});
    abys_dumper_tmp8 = ((abys_dumper_tmp6 >> (1'b1)) & {1{1'b1}});
    abys_dumper_tmp9 = ((abys_dumper_tmp6 >> (2'b10)) & {1{1'b1}});
    abys_dumper_tmp10 = ((abys_dumper_tmp6 >> (2'b11)) & {1{1'b1}});
    abys_dumper_tmp11 = ((abys_dumper_tmp6 >> (3'b100)) & {1{1'b1}});
    abys_dumper_tmp12 = ((abys_dumper_tmp6 >> (3'b101)) & {1{1'b1}});
    abys_dumper_tmp13 = ((abys_dumper_tmp6 >> (3'b110)) & {1{1'b1}});
    abys_dumper_tmp14 = ((abys_dumper_tmp6 >> (3'b111)) & {1{1'b1}});
    \abys_transformer_tmp0[0]  = abys_dumper_tmp7;
    \abys_transformer_tmp0[1]  = abys_dumper_tmp8;
    \abys_transformer_tmp0[2]  = abys_dumper_tmp9;
    \abys_transformer_tmp0[3]  = abys_dumper_tmp10;
    \abys_transformer_tmp0[4]  = abys_dumper_tmp11;
    \abys_transformer_tmp0[5]  = abys_dumper_tmp12;
    \abys_transformer_tmp0[6]  = abys_dumper_tmp13;
    \abys_transformer_tmp0[7]  = abys_dumper_tmp14;
  end
  assign y = 8'b101010;
endmodule
