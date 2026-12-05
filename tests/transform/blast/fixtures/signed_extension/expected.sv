module top (
  input signed [2:0] data,
  input select,
  output  logic signed [5:0] y);

  logic \abys_transformer_tmp0[0] ;
  logic \abys_transformer_tmp0[1] ;
  logic \abys_transformer_tmp0[2] ;
  logic \abys_transformer_tmp0[3] ;
  logic \abys_transformer_tmp0[4] ;
  logic \abys_transformer_tmp0[5] ;
  logic \abys_transformer_tmp1[0] ;
  logic \abys_transformer_tmp1[1] ;
  logic \abys_transformer_tmp1[2] ;


  always @(*)   begin
      logic abys_dumper_tmp8;
      logic signed [5:0] abys_dumper_tmp7;
      logic abys_dumper_tmp11;
      logic abys_dumper_tmp14;
      logic abys_dumper_tmp16;
      logic abys_dumper_tmp18;
      logic abys_dumper_tmp20;
      abys_dumper_tmp7 = (-6'sb100);
      abys_dumper_tmp8 = ((abys_dumper_tmp7 >> (1'b0)) & {1{1'b1}});
      abys_dumper_tmp11 = ((abys_dumper_tmp7 >> (1'b1)) & {1{1'b1}});
      abys_dumper_tmp14 = ((abys_dumper_tmp7 >> (2'b10)) & {1{1'b1}});
      abys_dumper_tmp16 = ((abys_dumper_tmp7 >> (2'b11)) & {1{1'b1}});
      abys_dumper_tmp18 = ((abys_dumper_tmp7 >> (3'b100)) & {1{1'b1}});
      abys_dumper_tmp20 = ((abys_dumper_tmp7 >> (3'b101)) & {1{1'b1}});
    if (select) begin
      \abys_transformer_tmp0[0]  = \abys_transformer_tmp1[0] ;
    end else begin
      \abys_transformer_tmp0[0]  = abys_dumper_tmp8;
    end
    if (select) begin
      \abys_transformer_tmp0[1]  = \abys_transformer_tmp1[1] ;
    end else begin
      \abys_transformer_tmp0[1]  = abys_dumper_tmp11;
    end
    if (select) begin
      \abys_transformer_tmp0[2]  = \abys_transformer_tmp1[2] ;
    end else begin
      \abys_transformer_tmp0[2]  = abys_dumper_tmp14;
    end
    if (select) begin
      \abys_transformer_tmp0[3]  = \abys_transformer_tmp1[2] ;
    end else begin
      \abys_transformer_tmp0[3]  = abys_dumper_tmp16;
    end
    if (select) begin
      \abys_transformer_tmp0[4]  = \abys_transformer_tmp1[2] ;
    end else begin
      \abys_transformer_tmp0[4]  = abys_dumper_tmp18;
    end
    if (select) begin
      \abys_transformer_tmp0[5]  = \abys_transformer_tmp1[2] ;
    end else begin
      \abys_transformer_tmp0[5]  = abys_dumper_tmp20;
    end
  end
  always @(*) begin
    y = {\abys_transformer_tmp0[5] , \abys_transformer_tmp0[4] , \abys_transformer_tmp0[3] , \abys_transformer_tmp0[2] , \abys_transformer_tmp0[1] , \abys_transformer_tmp0[0] };
  end
  always @(*) begin
    \abys_transformer_tmp1[0]  = data[0];
    \abys_transformer_tmp1[1]  = data[1];
    \abys_transformer_tmp1[2]  = data[2];
  end
endmodule
