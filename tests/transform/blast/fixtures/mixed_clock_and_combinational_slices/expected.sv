module top (
  input first_clock,
  input second_clock,
  input [2:0] data,
  output  logic [2:0] q);

  logic \abys_transformer_tmp0[0] ;
  logic \abys_transformer_tmp0[1] ;
  logic \abys_transformer_tmp0[2] ;
  logic \abys_builder_tmp0[0] ;
  logic \abys_builder_tmp0[1] ;
  logic \abys_transformer_tmp1[0] ;
  logic \abys_transformer_tmp1[1] ;
  logic \abys_transformer_tmp1[2] ;
  logic \abys_transformer_tmp2[0] ;
  logic \abys_transformer_tmp2[1] ;
  logic \abys_transformer_tmp2[2] ;
  logic \abys_transformer_tmp3[0] ;
  logic \abys_transformer_tmp3[1] ;
  logic \abys_transformer_tmp3[2] ;


  always @(*) begin
    \abys_transformer_tmp0[0]  = \abys_builder_tmp0[0] ;
  end
  always @(*) begin
    \abys_transformer_tmp0[1]  = \abys_builder_tmp0[1] ;
  end
  always @(*) begin
    \abys_transformer_tmp0[2]  = \abys_transformer_tmp3[2] ;
  end
  always @(*) begin
    q = {\abys_transformer_tmp0[2] , \abys_transformer_tmp0[1] , \abys_transformer_tmp0[0] };
  end
  always @(*) begin
    \abys_transformer_tmp1[0]  = data[0];
    \abys_transformer_tmp1[1]  = data[1];
    \abys_transformer_tmp1[2]  = data[2];
  end
  always @(*) begin
    \abys_transformer_tmp2[0]  = data[0];
    \abys_transformer_tmp2[1]  = data[1];
    \abys_transformer_tmp2[2]  = data[2];
  end
  always @(*) begin
    \abys_transformer_tmp3[0]  = data[0];
    \abys_transformer_tmp3[1]  = data[1];
    \abys_transformer_tmp3[2]  = data[2];
  end
  always @(posedge first_clock) begin
    \abys_builder_tmp0[0]  <= \abys_transformer_tmp1[0] ;
  end
  always @(posedge second_clock) begin
    \abys_builder_tmp0[1]  <= \abys_transformer_tmp2[1] ;
  end
endmodule
