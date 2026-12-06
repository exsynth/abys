module top (
  input [3:0] a,
  output  logic [3:0] first,
  output  logic [3:0] second,
  output  logic [3:0] third);

  logic \abys_transformer_tmp3[0] ;
  logic \abys_transformer_tmp3[1] ;
  logic \abys_transformer_tmp3[2] ;
  logic \abys_transformer_tmp3[3] ;


  always @(*) begin
    first = {\abys_transformer_tmp3[3] , \abys_transformer_tmp3[2] , \abys_transformer_tmp3[1] , \abys_transformer_tmp3[0] };
  end
  always @(*) begin
    second = {\abys_transformer_tmp3[3] , \abys_transformer_tmp3[2] , \abys_transformer_tmp3[1] , \abys_transformer_tmp3[0] };
  end
  always @(*) begin
    third = {\abys_transformer_tmp3[3] , \abys_transformer_tmp3[2] , \abys_transformer_tmp3[1] , \abys_transformer_tmp3[0] };
  end
  always @(*) begin
    \abys_transformer_tmp3[0]  = a[0];
    \abys_transformer_tmp3[1]  = a[1];
    \abys_transformer_tmp3[2]  = a[2];
    \abys_transformer_tmp3[3]  = a[3];
  end
endmodule
