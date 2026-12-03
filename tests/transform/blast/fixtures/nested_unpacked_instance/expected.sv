module top (
  input [1:0] a [0:1] [0:1],
  output  logic [1:0] y [0:1] [0:1]);


  child u_child (
    .a(a),
    .y(y)  );

endmodule

module child (
  input [1:0] a [0:1] [0:1],
  output  logic [1:0] y [0:1] [0:1]);

  logic \abys_transformer_tmp0[0][0][0] ;
  logic \abys_transformer_tmp0[0][0][1] ;
  logic \abys_transformer_tmp0[0][1][0] ;
  logic \abys_transformer_tmp0[0][1][1] ;
  logic \abys_transformer_tmp0[1][0][0] ;
  logic \abys_transformer_tmp0[1][0][1] ;
  logic \abys_transformer_tmp0[1][1][0] ;
  logic \abys_transformer_tmp0[1][1][1] ;
  logic \abys_transformer_tmp1[0] ;
  logic \abys_transformer_tmp1[1] ;
  logic \abys_transformer_tmp1[2] ;
  logic \abys_transformer_tmp1[3] ;
  logic \abys_transformer_tmp1[4] ;
  logic \abys_transformer_tmp1[5] ;
  logic \abys_transformer_tmp1[6] ;
  logic \abys_transformer_tmp1[7] ;


  always @(*)   begin
    logic abys_dumper_tmp26;
    logic [1:0] abys_dumper_tmp24 [0:1] [0:1];
    logic [7:0] abys_dumper_tmp12;
    logic [1:0] abys_dumper_tmp13 [0:1] [0:1];
    logic [7:0] abys_dumper_tmp22;
    logic [1:0] abys_dumper_tmp23 [0:1] [0:1];
    logic [7:0] abys_dumper_tmp25;
    logic abys_dumper_tmp27;
    logic abys_dumper_tmp28;
    logic abys_dumper_tmp29;
    logic abys_dumper_tmp30;
    logic abys_dumper_tmp31;
    logic abys_dumper_tmp32;
    logic abys_dumper_tmp33;
    abys_dumper_tmp12 = {\abys_transformer_tmp0[1][1][1] , \abys_transformer_tmp0[1][1][0] , \abys_transformer_tmp0[1][0][1] , \abys_transformer_tmp0[1][0][0] , \abys_transformer_tmp0[0][1][1] , \abys_transformer_tmp0[0][1][0] , \abys_transformer_tmp0[0][0][1] , \abys_transformer_tmp0[0][0][0] };
    abys_dumper_tmp13[0][0] = {abys_dumper_tmp12}[0 +: 2];
    abys_dumper_tmp13[0][1] = {abys_dumper_tmp12}[2 +: 2];
    abys_dumper_tmp13[1][0] = {abys_dumper_tmp12}[4 +: 2];
    abys_dumper_tmp13[1][1] = {abys_dumper_tmp12}[6 +: 2];
    abys_dumper_tmp24 = abys_dumper_tmp13;
    abys_dumper_tmp22 = {\abys_transformer_tmp1[7] , \abys_transformer_tmp1[6] , \abys_transformer_tmp1[5] , \abys_transformer_tmp1[4] , \abys_transformer_tmp1[3] , \abys_transformer_tmp1[2] , \abys_transformer_tmp1[1] , \abys_transformer_tmp1[0] };
    abys_dumper_tmp23[0][0] = {abys_dumper_tmp22}[0 +: 2];
    abys_dumper_tmp23[0][1] = {abys_dumper_tmp22}[2 +: 2];
    abys_dumper_tmp23[1][0] = {abys_dumper_tmp22}[4 +: 2];
    abys_dumper_tmp23[1][1] = {abys_dumper_tmp22}[6 +: 2];
    abys_dumper_tmp24 = abys_dumper_tmp23;
    abys_dumper_tmp25[0 +: 2] = abys_dumper_tmp24[0][0];
    abys_dumper_tmp25[2 +: 2] = abys_dumper_tmp24[0][1];
    abys_dumper_tmp25[4 +: 2] = abys_dumper_tmp24[1][0];
    abys_dumper_tmp25[6 +: 2] = abys_dumper_tmp24[1][1];
    abys_dumper_tmp26 = ((abys_dumper_tmp25 >> (1'b0)) & {1{1'b1}});
    abys_dumper_tmp27 = ((abys_dumper_tmp25 >> (1'b1)) & {1{1'b1}});
    abys_dumper_tmp28 = ((abys_dumper_tmp25 >> (2'b10)) & {1{1'b1}});
    abys_dumper_tmp29 = ((abys_dumper_tmp25 >> (2'b11)) & {1{1'b1}});
    abys_dumper_tmp30 = ((abys_dumper_tmp25 >> (3'b100)) & {1{1'b1}});
    abys_dumper_tmp31 = ((abys_dumper_tmp25 >> (3'b101)) & {1{1'b1}});
    abys_dumper_tmp32 = ((abys_dumper_tmp25 >> (3'b110)) & {1{1'b1}});
    abys_dumper_tmp33 = ((abys_dumper_tmp25 >> (3'b111)) & {1{1'b1}});
    \abys_transformer_tmp0[0][0][0]  = abys_dumper_tmp26;
    \abys_transformer_tmp0[0][0][1]  = abys_dumper_tmp27;
    \abys_transformer_tmp0[0][1][0]  = abys_dumper_tmp28;
    \abys_transformer_tmp0[0][1][1]  = abys_dumper_tmp29;
    \abys_transformer_tmp0[1][0][0]  = abys_dumper_tmp30;
    \abys_transformer_tmp0[1][0][1]  = abys_dumper_tmp31;
    \abys_transformer_tmp0[1][1][0]  = abys_dumper_tmp32;
    \abys_transformer_tmp0[1][1][1]  = abys_dumper_tmp33;
  end
  always @(*) begin
    y[0][0] = {\abys_transformer_tmp0[0][0][1] , \abys_transformer_tmp0[0][0][0] };
    y[0][1] = {\abys_transformer_tmp0[0][1][1] , \abys_transformer_tmp0[0][1][0] };
    y[1][0] = {\abys_transformer_tmp0[1][0][1] , \abys_transformer_tmp0[1][0][0] };
    y[1][1] = {\abys_transformer_tmp0[1][1][1] , \abys_transformer_tmp0[1][1][0] };
  end
  always @(*) begin
    \abys_transformer_tmp1[0]  = a[0][0][0];
    \abys_transformer_tmp1[1]  = a[0][0][1];
    \abys_transformer_tmp1[2]  = a[0][1][0];
    \abys_transformer_tmp1[3]  = a[0][1][1];
    \abys_transformer_tmp1[4]  = a[1][0][0];
    \abys_transformer_tmp1[5]  = a[1][0][1];
    \abys_transformer_tmp1[6]  = a[1][1][0];
    \abys_transformer_tmp1[7]  = a[1][1][1];
  end
endmodule
