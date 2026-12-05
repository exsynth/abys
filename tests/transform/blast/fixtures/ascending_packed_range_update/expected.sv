module top (
  input [7:0] data,
  input [2:0] replacement,
  output  logic [7:0] updated,
  output  logic [2:0] selected);

  logic \abys_transformer_tmp2[0] ;
  logic \abys_transformer_tmp2[1] ;
  logic \abys_transformer_tmp2[2] ;
  logic \abys_transformer_tmp2[3] ;
  logic \abys_transformer_tmp2[4] ;
  logic \abys_transformer_tmp2[5] ;
  logic \abys_transformer_tmp2[6] ;
  logic \abys_transformer_tmp2[7] ;
  logic \abys_transformer_tmp3[0] ;
  logic \abys_transformer_tmp3[1] ;
  logic \abys_transformer_tmp3[2] ;
  logic \abys_transformer_tmp4[0] ;
  logic \abys_transformer_tmp4[1] ;
  logic \abys_transformer_tmp4[2] ;
  logic \abys_transformer_tmp4[3] ;
  logic \abys_transformer_tmp4[4] ;
  logic \abys_transformer_tmp4[5] ;
  logic \abys_transformer_tmp4[6] ;
  logic \abys_transformer_tmp4[7] ;


  always @(*) begin
    updated = {\abys_transformer_tmp4[7] , \abys_transformer_tmp4[6] , \abys_transformer_tmp3[2] , \abys_transformer_tmp3[1] , \abys_transformer_tmp3[0] , \abys_transformer_tmp4[2] , \abys_transformer_tmp4[1] , \abys_transformer_tmp4[0] };
  end
  always @(*) begin
    selected = {\abys_transformer_tmp2[5] , \abys_transformer_tmp2[4] , \abys_transformer_tmp2[3] };
  end
  always @(*) begin
    \abys_transformer_tmp2[0]  = data[0];
    \abys_transformer_tmp2[1]  = data[1];
    \abys_transformer_tmp2[2]  = data[2];
    \abys_transformer_tmp2[3]  = data[3];
    \abys_transformer_tmp2[4]  = data[4];
    \abys_transformer_tmp2[5]  = data[5];
    \abys_transformer_tmp2[6]  = data[6];
    \abys_transformer_tmp2[7]  = data[7];
  end
  always @(*) begin
    \abys_transformer_tmp3[0]  = replacement[0];
    \abys_transformer_tmp3[1]  = replacement[1];
    \abys_transformer_tmp3[2]  = replacement[2];
  end
  always @(*) begin
    \abys_transformer_tmp4[0]  = data[0];
    \abys_transformer_tmp4[1]  = data[1];
    \abys_transformer_tmp4[2]  = data[2];
    \abys_transformer_tmp4[3]  = data[3];
    \abys_transformer_tmp4[4]  = data[4];
    \abys_transformer_tmp4[5]  = data[5];
    \abys_transformer_tmp4[6]  = data[6];
    \abys_transformer_tmp4[7]  = data[7];
  end
endmodule
