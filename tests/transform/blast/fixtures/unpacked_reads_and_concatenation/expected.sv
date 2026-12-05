module top (
  input [1:0] a,
  input [1:0] b,
  input [1:0] c,
  input [1:0] d,
  input index,
  output  logic [1:0] direct_read,
  output  logic [1:0] dynamic_read,
  output  logic [1:0] static_range [0:1],
  output  logic [1:0] dynamic_range [0:1]);

  logic \values[0][0] ;
  logic \values[0][1] ;
  logic \values[1][0] ;
  logic \values[1][1] ;
  logic \values[2][0] ;
  logic \values[2][1] ;
  logic \values[3][0] ;
  logic \values[3][1] ;
  logic \reordered[0][0] ;
  logic \reordered[0][1] ;
  logic \reordered[1][0] ;
  logic \reordered[1][1] ;
  logic \reordered[2][0] ;
  logic \reordered[2][1] ;
  logic \reordered[3][0] ;
  logic \reordered[3][1] ;
  logic \abys_transformer_tmp1[0] ;
  logic \abys_transformer_tmp1[1] ;
  logic \abys_transformer_tmp2[0][0] ;
  logic \abys_transformer_tmp2[0][1] ;
  logic \abys_transformer_tmp2[1][0] ;
  logic \abys_transformer_tmp2[1][1] ;
  logic \abys_transformer_tmp3[0][0] ;
  logic \abys_transformer_tmp3[0][1] ;
  logic \abys_transformer_tmp3[1][0] ;
  logic \abys_transformer_tmp3[1][1] ;
  logic \abys_transformer_tmp4[0] ;
  logic \abys_transformer_tmp4[1] ;
  logic \abys_transformer_tmp5[0] ;
  logic \abys_transformer_tmp5[1] ;
  logic \abys_transformer_tmp6[0] ;
  logic \abys_transformer_tmp6[1] ;
  logic \abys_transformer_tmp7[0] ;
  logic \abys_transformer_tmp7[1] ;


  always @(*)   begin
    logic abys_dumper_tmp26;
    logic [1:0] abys_dumper_tmp24 [0:3];
    logic [7:0] abys_dumper_tmp12;
    logic [1:0] abys_dumper_tmp13 [0:3];
    logic [7:0] abys_dumper_tmp22;
    logic [1:0] abys_dumper_tmp23 [0:3];
    logic [7:0] abys_dumper_tmp25;
    logic abys_dumper_tmp27;
    logic abys_dumper_tmp28;
    logic abys_dumper_tmp29;
    logic abys_dumper_tmp30;
    logic abys_dumper_tmp31;
    logic abys_dumper_tmp32;
    logic abys_dumper_tmp33;
    abys_dumper_tmp12 = {\values[3][1] , \values[3][0] , \values[2][1] , \values[2][0] , \values[1][1] , \values[1][0] , \values[0][1] , \values[0][0] };
    abys_dumper_tmp13[0] = {abys_dumper_tmp12}[0 +: 2];
    abys_dumper_tmp13[1] = {abys_dumper_tmp12}[2 +: 2];
    abys_dumper_tmp13[2] = {abys_dumper_tmp12}[4 +: 2];
    abys_dumper_tmp13[3] = {abys_dumper_tmp12}[6 +: 2];
    abys_dumper_tmp24 = abys_dumper_tmp13;
    abys_dumper_tmp22 = {\abys_transformer_tmp6[1] , \abys_transformer_tmp6[0] , \abys_transformer_tmp4[1] , \abys_transformer_tmp4[0] , \abys_transformer_tmp5[1] , \abys_transformer_tmp5[0] , \abys_transformer_tmp7[1] , \abys_transformer_tmp7[0] };
    abys_dumper_tmp23[0] = {abys_dumper_tmp22}[0 +: 2];
    abys_dumper_tmp23[1] = {abys_dumper_tmp22}[2 +: 2];
    abys_dumper_tmp23[2] = {abys_dumper_tmp22}[4 +: 2];
    abys_dumper_tmp23[3] = {abys_dumper_tmp22}[6 +: 2];
    abys_dumper_tmp24 = abys_dumper_tmp23;
    abys_dumper_tmp25[0 +: 2] = abys_dumper_tmp24[0];
    abys_dumper_tmp25[2 +: 2] = abys_dumper_tmp24[1];
    abys_dumper_tmp25[4 +: 2] = abys_dumper_tmp24[2];
    abys_dumper_tmp25[6 +: 2] = abys_dumper_tmp24[3];
    abys_dumper_tmp26 = ((abys_dumper_tmp25 >> (1'b0)) & {1{1'b1}});
    abys_dumper_tmp27 = ((abys_dumper_tmp25 >> (1'b1)) & {1{1'b1}});
    abys_dumper_tmp28 = ((abys_dumper_tmp25 >> (2'b10)) & {1{1'b1}});
    abys_dumper_tmp29 = ((abys_dumper_tmp25 >> (2'b11)) & {1{1'b1}});
    abys_dumper_tmp30 = ((abys_dumper_tmp25 >> (3'b100)) & {1{1'b1}});
    abys_dumper_tmp31 = ((abys_dumper_tmp25 >> (3'b101)) & {1{1'b1}});
    abys_dumper_tmp32 = ((abys_dumper_tmp25 >> (3'b110)) & {1{1'b1}});
    abys_dumper_tmp33 = ((abys_dumper_tmp25 >> (3'b111)) & {1{1'b1}});
    \values[0][0]  = abys_dumper_tmp26;
    \values[0][1]  = abys_dumper_tmp27;
    \values[1][0]  = abys_dumper_tmp28;
    \values[1][1]  = abys_dumper_tmp29;
    \values[2][0]  = abys_dumper_tmp30;
    \values[2][1]  = abys_dumper_tmp31;
    \values[3][0]  = abys_dumper_tmp32;
    \values[3][1]  = abys_dumper_tmp33;
  end
  always @(*)   begin
    logic abys_dumper_tmp26;
    logic [1:0] abys_dumper_tmp24 [0:3];
    logic [7:0] abys_dumper_tmp12;
    logic [1:0] abys_dumper_tmp13 [0:3];
    logic [7:0] abys_dumper_tmp22;
    logic [1:0] abys_dumper_tmp23 [0:3];
    logic [7:0] abys_dumper_tmp25;
    logic abys_dumper_tmp27;
    logic abys_dumper_tmp28;
    logic abys_dumper_tmp29;
    logic abys_dumper_tmp30;
    logic abys_dumper_tmp31;
    logic abys_dumper_tmp32;
    logic abys_dumper_tmp33;
    abys_dumper_tmp12 = {\reordered[3][1] , \reordered[3][0] , \reordered[2][1] , \reordered[2][0] , \reordered[1][1] , \reordered[1][0] , \reordered[0][1] , \reordered[0][0] };
    abys_dumper_tmp13[0] = {abys_dumper_tmp12}[0 +: 2];
    abys_dumper_tmp13[1] = {abys_dumper_tmp12}[2 +: 2];
    abys_dumper_tmp13[2] = {abys_dumper_tmp12}[4 +: 2];
    abys_dumper_tmp13[3] = {abys_dumper_tmp12}[6 +: 2];
    abys_dumper_tmp24 = abys_dumper_tmp13;
    abys_dumper_tmp22 = {\values[1][1] , \values[1][0] , \values[0][1] , \values[0][0] , \values[3][1] , \values[3][0] , \values[2][1] , \values[2][0] };
    abys_dumper_tmp23[0] = {abys_dumper_tmp22}[0 +: 2];
    abys_dumper_tmp23[1] = {abys_dumper_tmp22}[2 +: 2];
    abys_dumper_tmp23[2] = {abys_dumper_tmp22}[4 +: 2];
    abys_dumper_tmp23[3] = {abys_dumper_tmp22}[6 +: 2];
    abys_dumper_tmp24 = abys_dumper_tmp23;
    abys_dumper_tmp25[0 +: 2] = abys_dumper_tmp24[0];
    abys_dumper_tmp25[2 +: 2] = abys_dumper_tmp24[1];
    abys_dumper_tmp25[4 +: 2] = abys_dumper_tmp24[2];
    abys_dumper_tmp25[6 +: 2] = abys_dumper_tmp24[3];
    abys_dumper_tmp26 = ((abys_dumper_tmp25 >> (1'b0)) & {1{1'b1}});
    abys_dumper_tmp27 = ((abys_dumper_tmp25 >> (1'b1)) & {1{1'b1}});
    abys_dumper_tmp28 = ((abys_dumper_tmp25 >> (2'b10)) & {1{1'b1}});
    abys_dumper_tmp29 = ((abys_dumper_tmp25 >> (2'b11)) & {1{1'b1}});
    abys_dumper_tmp30 = ((abys_dumper_tmp25 >> (3'b100)) & {1{1'b1}});
    abys_dumper_tmp31 = ((abys_dumper_tmp25 >> (3'b101)) & {1{1'b1}});
    abys_dumper_tmp32 = ((abys_dumper_tmp25 >> (3'b110)) & {1{1'b1}});
    abys_dumper_tmp33 = ((abys_dumper_tmp25 >> (3'b111)) & {1{1'b1}});
    \reordered[0][0]  = abys_dumper_tmp26;
    \reordered[0][1]  = abys_dumper_tmp27;
    \reordered[1][0]  = abys_dumper_tmp28;
    \reordered[1][1]  = abys_dumper_tmp29;
    \reordered[2][0]  = abys_dumper_tmp30;
    \reordered[2][1]  = abys_dumper_tmp31;
    \reordered[3][0]  = abys_dumper_tmp32;
    \reordered[3][1]  = abys_dumper_tmp33;
  end
  always @(*)   begin
    logic abys_dumper_tmp16;
    logic [7:0] abys_dumper_tmp12;
    logic [1:0] abys_dumper_tmp13 [0:3];
    logic [1:0] abys_dumper_tmp15;
    logic abys_dumper_tmp17;
    abys_dumper_tmp12 = {\reordered[3][1] , \reordered[3][0] , \reordered[2][1] , \reordered[2][0] , \reordered[1][1] , \reordered[1][0] , \reordered[0][1] , \reordered[0][0] };
    abys_dumper_tmp13[0] = {abys_dumper_tmp12}[0 +: 2];
    abys_dumper_tmp13[1] = {abys_dumper_tmp12}[2 +: 2];
    abys_dumper_tmp13[2] = {abys_dumper_tmp12}[4 +: 2];
    abys_dumper_tmp13[3] = {abys_dumper_tmp12}[6 +: 2];
    abys_dumper_tmp15 = abys_dumper_tmp13[index];
    abys_dumper_tmp16 = abys_dumper_tmp15[1'b0];
    abys_dumper_tmp17 = abys_dumper_tmp15[1'b1];
    \abys_transformer_tmp1[0]  = abys_dumper_tmp16;
    \abys_transformer_tmp1[1]  = abys_dumper_tmp17;
  end
  always @(*)   begin
    logic abys_dumper_tmp18;
    logic [1:0] abys_dumper_tmp16 [0:1];
    logic [3:0] abys_dumper_tmp8;
    logic [1:0] abys_dumper_tmp9 [0:1];
    logic [3:0] abys_dumper_tmp14;
    logic [1:0] abys_dumper_tmp15 [0:1];
    logic [3:0] abys_dumper_tmp17;
    logic abys_dumper_tmp19;
    logic abys_dumper_tmp20;
    logic abys_dumper_tmp21;
    abys_dumper_tmp8 = {\abys_transformer_tmp2[1][1] , \abys_transformer_tmp2[1][0] , \abys_transformer_tmp2[0][1] , \abys_transformer_tmp2[0][0] };
    abys_dumper_tmp9[0] = {abys_dumper_tmp8}[0 +: 2];
    abys_dumper_tmp9[1] = {abys_dumper_tmp8}[2 +: 2];
    abys_dumper_tmp16 = abys_dumper_tmp9;
    abys_dumper_tmp14 = {\reordered[2][1] , \reordered[2][0] , \reordered[1][1] , \reordered[1][0] };
    abys_dumper_tmp15[0] = {abys_dumper_tmp14}[0 +: 2];
    abys_dumper_tmp15[1] = {abys_dumper_tmp14}[2 +: 2];
    abys_dumper_tmp16 = abys_dumper_tmp15;
    abys_dumper_tmp17[0 +: 2] = abys_dumper_tmp16[0];
    abys_dumper_tmp17[2 +: 2] = abys_dumper_tmp16[1];
    abys_dumper_tmp18 = ((abys_dumper_tmp17 >> (1'b0)) & {1{1'b1}});
    abys_dumper_tmp19 = ((abys_dumper_tmp17 >> (1'b1)) & {1{1'b1}});
    abys_dumper_tmp20 = ((abys_dumper_tmp17 >> (2'b10)) & {1{1'b1}});
    abys_dumper_tmp21 = ((abys_dumper_tmp17 >> (2'b11)) & {1{1'b1}});
    \abys_transformer_tmp2[0][0]  = abys_dumper_tmp18;
    \abys_transformer_tmp2[0][1]  = abys_dumper_tmp19;
    \abys_transformer_tmp2[1][0]  = abys_dumper_tmp20;
    \abys_transformer_tmp2[1][1]  = abys_dumper_tmp21;
  end
  always @(*)   begin
    logic abys_dumper_tmp25;
    logic [1:0] abys_dumper_tmp23 [0:1];
    logic [3:0] abys_dumper_tmp8;
    logic [1:0] abys_dumper_tmp9 [0:1];
    logic [7:0] abys_dumper_tmp18;
    logic [1:0] abys_dumper_tmp19 [0:3];
    logic signed [1:0] abys_dumper_tmp21;
    logic [1:0] abys_dumper_tmp22 [0:1];
    logic [3:0] abys_dumper_tmp24;
    logic abys_dumper_tmp26;
    logic abys_dumper_tmp27;
    logic abys_dumper_tmp28;
    abys_dumper_tmp8 = {\abys_transformer_tmp3[1][1] , \abys_transformer_tmp3[1][0] , \abys_transformer_tmp3[0][1] , \abys_transformer_tmp3[0][0] };
    abys_dumper_tmp9[0] = {abys_dumper_tmp8}[0 +: 2];
    abys_dumper_tmp9[1] = {abys_dumper_tmp8}[2 +: 2];
    abys_dumper_tmp23 = abys_dumper_tmp9;
    abys_dumper_tmp18 = {\reordered[3][1] , \reordered[3][0] , \reordered[2][1] , \reordered[2][0] , \reordered[1][1] , \reordered[1][0] , \reordered[0][1] , \reordered[0][0] };
    abys_dumper_tmp19[0] = {abys_dumper_tmp18}[0 +: 2];
    abys_dumper_tmp19[1] = {abys_dumper_tmp18}[2 +: 2];
    abys_dumper_tmp19[2] = {abys_dumper_tmp18}[4 +: 2];
    abys_dumper_tmp19[3] = {abys_dumper_tmp18}[6 +: 2];
    abys_dumper_tmp21 = {1'b0, index};
    abys_dumper_tmp22 = abys_dumper_tmp19[abys_dumper_tmp21 +: 2];
    abys_dumper_tmp23 = abys_dumper_tmp22;
    abys_dumper_tmp24[0 +: 2] = abys_dumper_tmp23[0];
    abys_dumper_tmp24[2 +: 2] = abys_dumper_tmp23[1];
    abys_dumper_tmp25 = ((abys_dumper_tmp24 >> (1'b0)) & {1{1'b1}});
    abys_dumper_tmp26 = ((abys_dumper_tmp24 >> (1'b1)) & {1{1'b1}});
    abys_dumper_tmp27 = ((abys_dumper_tmp24 >> (2'b10)) & {1{1'b1}});
    abys_dumper_tmp28 = ((abys_dumper_tmp24 >> (2'b11)) & {1{1'b1}});
    \abys_transformer_tmp3[0][0]  = abys_dumper_tmp25;
    \abys_transformer_tmp3[0][1]  = abys_dumper_tmp26;
    \abys_transformer_tmp3[1][0]  = abys_dumper_tmp27;
    \abys_transformer_tmp3[1][1]  = abys_dumper_tmp28;
  end
  always @(*) begin
    direct_read = {\reordered[2][1] , \reordered[2][0] };
  end
  always @(*) begin
    dynamic_read = {\abys_transformer_tmp1[1] , \abys_transformer_tmp1[0] };
  end
  always @(*) begin
    static_range[0] = {\abys_transformer_tmp2[0][1] , \abys_transformer_tmp2[0][0] };
    static_range[1] = {\abys_transformer_tmp2[1][1] , \abys_transformer_tmp2[1][0] };
  end
  always @(*) begin
    dynamic_range[0] = {\abys_transformer_tmp3[0][1] , \abys_transformer_tmp3[0][0] };
    dynamic_range[1] = {\abys_transformer_tmp3[1][1] , \abys_transformer_tmp3[1][0] };
  end
  always @(*) begin
    \abys_transformer_tmp4[0]  = c[0];
    \abys_transformer_tmp4[1]  = c[1];
  end
  always @(*) begin
    \abys_transformer_tmp5[0]  = b[0];
    \abys_transformer_tmp5[1]  = b[1];
  end
  always @(*) begin
    \abys_transformer_tmp6[0]  = d[0];
    \abys_transformer_tmp6[1]  = d[1];
  end
  always @(*) begin
    \abys_transformer_tmp7[0]  = a[0];
    \abys_transformer_tmp7[1]  = a[1];
  end
endmodule
