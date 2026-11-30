module top (
  input [1:0] a,
  input [1:0] b,
  output  logic [3:0] y);

  logic [3:0] abys_transformer_tmp0;
  logic \abys_transformer_tmp1[0] ;
  logic \abys_transformer_tmp1[1] ;
  logic \abys_transformer_tmp2[0] ;
  logic \abys_transformer_tmp2[1] ;


  always @(*) begin
    y = {\abys_transformer_tmp2[1] , \abys_transformer_tmp2[0] , \abys_transformer_tmp1[1] , \abys_transformer_tmp1[0] };
  end
  always @(*) begin
    \abys_transformer_tmp1[0]  = b[0];
    \abys_transformer_tmp1[1]  = b[1];
  end
  always @(*) begin
    \abys_transformer_tmp2[0]  = a[0];
    \abys_transformer_tmp2[1]  = a[1];
  end
endmodule
