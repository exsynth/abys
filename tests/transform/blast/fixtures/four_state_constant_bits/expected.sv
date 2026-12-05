module top (
  input select,
  input [3:0] data,
  output  logic [3:0] y);

  logic \abys_transformer_tmp0[0] ;
  logic \abys_transformer_tmp0[1] ;
  logic \abys_transformer_tmp0[2] ;
  logic \abys_transformer_tmp0[3] ;
  logic \abys_transformer_tmp1[0] ;
  logic \abys_transformer_tmp1[1] ;
  logic \abys_transformer_tmp1[2] ;
  logic \abys_transformer_tmp1[3] ;


  always @(*)   begin
    if (select) begin
      \abys_transformer_tmp0[0]  = 1'b0;
    end else begin
      \abys_transformer_tmp0[0]  = \abys_transformer_tmp1[0] ;
    end
    if (select) begin
      \abys_transformer_tmp0[1]  = 1'bz;
    end else begin
      \abys_transformer_tmp0[1]  = \abys_transformer_tmp1[1] ;
    end
    if (select) begin
      \abys_transformer_tmp0[2]  = 1'bx;
    end else begin
      \abys_transformer_tmp0[2]  = \abys_transformer_tmp1[2] ;
    end
    if (select) begin
      \abys_transformer_tmp0[3]  = 1'b1;
    end else begin
      \abys_transformer_tmp0[3]  = \abys_transformer_tmp1[3] ;
    end
  end
  always @(*) begin
    y = {\abys_transformer_tmp0[3] , \abys_transformer_tmp0[2] , \abys_transformer_tmp0[1] , \abys_transformer_tmp0[0] };
  end
  always @(*) begin
    \abys_transformer_tmp1[0]  = data[0];
    \abys_transformer_tmp1[1]  = data[1];
    \abys_transformer_tmp1[2]  = data[2];
    \abys_transformer_tmp1[3]  = data[3];
  end
endmodule
