module top (
  input [1:0] select,
  input [3:0] a,
  input [3:0] b,
  input [3:0] c,
  output  logic [3:0] y);

  logic abys_transformer_tmp5;
  logic abys_transformer_tmp6;
  logic abys_transformer_tmp7;
  logic abys_transformer_tmp8;
  logic abys_transformer_tmp9;
  logic abys_transformer_tmp10;
  logic abys_transformer_tmp11;
  logic abys_transformer_tmp12;
  logic \abys_transformer_tmp1[0] ;
  logic \abys_transformer_tmp1[1] ;
  logic \abys_transformer_tmp1[2] ;
  logic \abys_transformer_tmp1[3] ;
  logic \abys_transformer_tmp2[0] ;
  logic \abys_transformer_tmp2[1] ;
  logic \abys_transformer_tmp2[2] ;
  logic \abys_transformer_tmp2[3] ;
  logic \abys_transformer_tmp3[0] ;
  logic \abys_transformer_tmp3[1] ;
  logic \abys_transformer_tmp3[2] ;
  logic \abys_transformer_tmp3[3] ;
  logic \abys_transformer_tmp4[0] ;
  logic \abys_transformer_tmp4[1] ;
  logic \abys_transformer_tmp0[0] ;
  logic \abys_transformer_tmp0[1] ;
  logic \abys_transformer_tmp0[2] ;
  logic \abys_transformer_tmp0[3] ;


  always @(*)   begin
    logic abys_dumper_tmp7;
    logic [1:0] abys_dumper_tmp6;
    logic abys_dumper_tmp8;
    logic abys_dumper_tmp10;
    logic abys_dumper_tmp11;
    logic abys_dumper_tmp12;
    logic abys_dumper_tmp14;
    logic abys_dumper_tmp15;
    logic abys_dumper_tmp16;
    abys_dumper_tmp6 = {\abys_transformer_tmp4[1] , \abys_transformer_tmp4[0] };
    abys_dumper_tmp7 = ((abys_dumper_tmp6 >> (1'b0)) & {1{1'b1}});
    abys_dumper_tmp8 = ((abys_dumper_tmp6 >> (1'b1)) & {1{1'b1}});
    abys_dumper_tmp10 = ((2'b0 >> (1'b0)) & {1{1'b1}});
    abys_dumper_tmp11 = ((2'b0 >> (1'b1)) & {1{1'b1}});
    abys_dumper_tmp12 = (abys_dumper_tmp6 == 2'b0);
    abys_dumper_tmp14 = ((2'b1 >> (1'b0)) & {1{1'b1}});
    abys_dumper_tmp15 = ((2'b1 >> (1'b1)) & {1{1'b1}});
    abys_dumper_tmp16 = (abys_dumper_tmp6 == 2'b1);
    abys_transformer_tmp5 = abys_dumper_tmp7;
    abys_transformer_tmp6 = abys_dumper_tmp8;
    abys_transformer_tmp7 = abys_dumper_tmp10;
    abys_transformer_tmp8 = abys_dumper_tmp11;
    abys_transformer_tmp9 = abys_dumper_tmp12;
    abys_transformer_tmp10 = abys_dumper_tmp14;
    abys_transformer_tmp11 = abys_dumper_tmp15;
    abys_transformer_tmp12 = abys_dumper_tmp16;
  end
  always @(*) begin
    y = {\abys_transformer_tmp0[3] , \abys_transformer_tmp0[2] , \abys_transformer_tmp0[1] , \abys_transformer_tmp0[0] };
  end
  always @(*) begin
    \abys_transformer_tmp1[0]  = b[0];
    \abys_transformer_tmp1[1]  = b[1];
    \abys_transformer_tmp1[2]  = b[2];
    \abys_transformer_tmp1[3]  = b[3];
  end
  always @(*) begin
    \abys_transformer_tmp2[0]  = a[0];
    \abys_transformer_tmp2[1]  = a[1];
    \abys_transformer_tmp2[2]  = a[2];
    \abys_transformer_tmp2[3]  = a[3];
  end
  always @(*) begin
    \abys_transformer_tmp3[0]  = c[0];
    \abys_transformer_tmp3[1]  = c[1];
    \abys_transformer_tmp3[2]  = c[2];
    \abys_transformer_tmp3[3]  = c[3];
  end
  always @(*) begin
    \abys_transformer_tmp4[0]  = select[0];
    \abys_transformer_tmp4[1]  = select[1];
  end
  assign \abys_transformer_tmp0[0]  = ~((~((abys_transformer_tmp9 & \abys_transformer_tmp2[0] )) & ~((~(abys_transformer_tmp9) & ~((~((abys_transformer_tmp12 & \abys_transformer_tmp1[0] )) & ~((~(abys_transformer_tmp12) & \abys_transformer_tmp3[0] ))))))));
  assign \abys_transformer_tmp0[1]  = ~((~((abys_transformer_tmp9 & \abys_transformer_tmp2[1] )) & ~((~(abys_transformer_tmp9) & ~((~((abys_transformer_tmp12 & \abys_transformer_tmp1[1] )) & ~((~(abys_transformer_tmp12) & \abys_transformer_tmp3[1] ))))))));
  assign \abys_transformer_tmp0[2]  = ~((~((abys_transformer_tmp9 & \abys_transformer_tmp2[2] )) & ~((~(abys_transformer_tmp9) & ~((~((abys_transformer_tmp12 & \abys_transformer_tmp1[2] )) & ~((~(abys_transformer_tmp12) & \abys_transformer_tmp3[2] ))))))));
  assign \abys_transformer_tmp0[3]  = ~((~((abys_transformer_tmp9 & \abys_transformer_tmp2[3] )) & ~((~(abys_transformer_tmp9) & ~((~((abys_transformer_tmp12 & \abys_transformer_tmp1[3] )) & ~((~(abys_transformer_tmp12) & \abys_transformer_tmp3[3] ))))))));
endmodule
