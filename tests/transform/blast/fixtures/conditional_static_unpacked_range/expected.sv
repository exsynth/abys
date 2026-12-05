module top (
  input clk,
  input enable,
  input [1:0] replacement [0:1],
  output  logic [1:0] q [0:3]);

  logic \abys_transformer_tmp0[0][0] ;
  logic \abys_transformer_tmp0[0][1] ;
  logic \abys_transformer_tmp0[1][0] ;
  logic \abys_transformer_tmp0[1][1] ;
  logic \abys_transformer_tmp0[2][0] ;
  logic \abys_transformer_tmp0[2][1] ;
  logic \abys_transformer_tmp0[3][0] ;
  logic \abys_transformer_tmp0[3][1] ;
  logic \abys_transformer_tmp1[0] ;
  logic \abys_transformer_tmp1[1] ;
  logic \abys_transformer_tmp1[2] ;
  logic \abys_transformer_tmp1[3] ;


  always @(*) begin
    q[0] = {\abys_transformer_tmp0[0][1] , \abys_transformer_tmp0[0][0] };
    q[1] = {\abys_transformer_tmp0[1][1] , \abys_transformer_tmp0[1][0] };
    q[2] = {\abys_transformer_tmp0[2][1] , \abys_transformer_tmp0[2][0] };
    q[3] = {\abys_transformer_tmp0[3][1] , \abys_transformer_tmp0[3][0] };
  end
  always @(*) begin
    \abys_transformer_tmp1[0]  = replacement[0][0];
    \abys_transformer_tmp1[1]  = replacement[0][1];
    \abys_transformer_tmp1[2]  = replacement[1][0];
    \abys_transformer_tmp1[3]  = replacement[1][1];
  end
  always @(posedge clk) begin
    begin
      logic abys_dumper_tmp14;
      logic [1:0] abys_dumper_tmp12 [0:3];
      logic [7:0] abys_dumper_tmp13;
      if (enable) begin
        abys_dumper_tmp12[1][0] = \abys_transformer_tmp1[0] ;
        abys_dumper_tmp12[1][1] = \abys_transformer_tmp1[1] ;
        abys_dumper_tmp12[2][0] = \abys_transformer_tmp1[2] ;
        abys_dumper_tmp12[2][1] = \abys_transformer_tmp1[3] ;
      end else begin
      end
      abys_dumper_tmp13[0 +: 2] = abys_dumper_tmp12[0];
      abys_dumper_tmp13[2 +: 2] = abys_dumper_tmp12[1];
      abys_dumper_tmp13[4 +: 2] = abys_dumper_tmp12[2];
      abys_dumper_tmp13[6 +: 2] = abys_dumper_tmp12[3];
      abys_dumper_tmp14 = ((abys_dumper_tmp13 >> (1'b0)) & {1{1'b1}});
      \abys_transformer_tmp0[0][0]  <= abys_dumper_tmp14;
    end
  end
  always @(posedge clk) begin
    begin
      logic abys_dumper_tmp15;
      logic [1:0] abys_dumper_tmp12 [0:3];
      logic [7:0] abys_dumper_tmp13;
      if (enable) begin
        abys_dumper_tmp12[1][0] = \abys_transformer_tmp1[0] ;
        abys_dumper_tmp12[1][1] = \abys_transformer_tmp1[1] ;
        abys_dumper_tmp12[2][0] = \abys_transformer_tmp1[2] ;
        abys_dumper_tmp12[2][1] = \abys_transformer_tmp1[3] ;
      end else begin
      end
      abys_dumper_tmp13[0 +: 2] = abys_dumper_tmp12[0];
      abys_dumper_tmp13[2 +: 2] = abys_dumper_tmp12[1];
      abys_dumper_tmp13[4 +: 2] = abys_dumper_tmp12[2];
      abys_dumper_tmp13[6 +: 2] = abys_dumper_tmp12[3];
      abys_dumper_tmp15 = ((abys_dumper_tmp13 >> (1'b1)) & {1{1'b1}});
      \abys_transformer_tmp0[0][1]  <= abys_dumper_tmp15;
    end
  end
  always @(posedge clk) begin
    begin
      logic abys_dumper_tmp16;
      logic [1:0] abys_dumper_tmp12 [0:3];
      logic [7:0] abys_dumper_tmp13;
      if (enable) begin
        abys_dumper_tmp12[1][0] = \abys_transformer_tmp1[0] ;
        abys_dumper_tmp12[1][1] = \abys_transformer_tmp1[1] ;
        abys_dumper_tmp12[2][0] = \abys_transformer_tmp1[2] ;
        abys_dumper_tmp12[2][1] = \abys_transformer_tmp1[3] ;
      end else begin
      end
      abys_dumper_tmp13[0 +: 2] = abys_dumper_tmp12[0];
      abys_dumper_tmp13[2 +: 2] = abys_dumper_tmp12[1];
      abys_dumper_tmp13[4 +: 2] = abys_dumper_tmp12[2];
      abys_dumper_tmp13[6 +: 2] = abys_dumper_tmp12[3];
      abys_dumper_tmp16 = ((abys_dumper_tmp13 >> (2'b10)) & {1{1'b1}});
      \abys_transformer_tmp0[1][0]  <= abys_dumper_tmp16;
    end
  end
  always @(posedge clk) begin
    begin
      logic abys_dumper_tmp17;
      logic [1:0] abys_dumper_tmp12 [0:3];
      logic [7:0] abys_dumper_tmp13;
      if (enable) begin
        abys_dumper_tmp12[1][0] = \abys_transformer_tmp1[0] ;
        abys_dumper_tmp12[1][1] = \abys_transformer_tmp1[1] ;
        abys_dumper_tmp12[2][0] = \abys_transformer_tmp1[2] ;
        abys_dumper_tmp12[2][1] = \abys_transformer_tmp1[3] ;
      end else begin
      end
      abys_dumper_tmp13[0 +: 2] = abys_dumper_tmp12[0];
      abys_dumper_tmp13[2 +: 2] = abys_dumper_tmp12[1];
      abys_dumper_tmp13[4 +: 2] = abys_dumper_tmp12[2];
      abys_dumper_tmp13[6 +: 2] = abys_dumper_tmp12[3];
      abys_dumper_tmp17 = ((abys_dumper_tmp13 >> (2'b11)) & {1{1'b1}});
      \abys_transformer_tmp0[1][1]  <= abys_dumper_tmp17;
    end
  end
  always @(posedge clk) begin
    begin
      logic abys_dumper_tmp18;
      logic [1:0] abys_dumper_tmp12 [0:3];
      logic [7:0] abys_dumper_tmp13;
      if (enable) begin
        abys_dumper_tmp12[1][0] = \abys_transformer_tmp1[0] ;
        abys_dumper_tmp12[1][1] = \abys_transformer_tmp1[1] ;
        abys_dumper_tmp12[2][0] = \abys_transformer_tmp1[2] ;
        abys_dumper_tmp12[2][1] = \abys_transformer_tmp1[3] ;
      end else begin
      end
      abys_dumper_tmp13[0 +: 2] = abys_dumper_tmp12[0];
      abys_dumper_tmp13[2 +: 2] = abys_dumper_tmp12[1];
      abys_dumper_tmp13[4 +: 2] = abys_dumper_tmp12[2];
      abys_dumper_tmp13[6 +: 2] = abys_dumper_tmp12[3];
      abys_dumper_tmp18 = ((abys_dumper_tmp13 >> (3'b100)) & {1{1'b1}});
      \abys_transformer_tmp0[2][0]  <= abys_dumper_tmp18;
    end
  end
  always @(posedge clk) begin
    begin
      logic abys_dumper_tmp19;
      logic [1:0] abys_dumper_tmp12 [0:3];
      logic [7:0] abys_dumper_tmp13;
      if (enable) begin
        abys_dumper_tmp12[1][0] = \abys_transformer_tmp1[0] ;
        abys_dumper_tmp12[1][1] = \abys_transformer_tmp1[1] ;
        abys_dumper_tmp12[2][0] = \abys_transformer_tmp1[2] ;
        abys_dumper_tmp12[2][1] = \abys_transformer_tmp1[3] ;
      end else begin
      end
      abys_dumper_tmp13[0 +: 2] = abys_dumper_tmp12[0];
      abys_dumper_tmp13[2 +: 2] = abys_dumper_tmp12[1];
      abys_dumper_tmp13[4 +: 2] = abys_dumper_tmp12[2];
      abys_dumper_tmp13[6 +: 2] = abys_dumper_tmp12[3];
      abys_dumper_tmp19 = ((abys_dumper_tmp13 >> (3'b101)) & {1{1'b1}});
      \abys_transformer_tmp0[2][1]  <= abys_dumper_tmp19;
    end
  end
  always @(posedge clk) begin
    begin
      logic abys_dumper_tmp20;
      logic [1:0] abys_dumper_tmp12 [0:3];
      logic [7:0] abys_dumper_tmp13;
      if (enable) begin
        abys_dumper_tmp12[1][0] = \abys_transformer_tmp1[0] ;
        abys_dumper_tmp12[1][1] = \abys_transformer_tmp1[1] ;
        abys_dumper_tmp12[2][0] = \abys_transformer_tmp1[2] ;
        abys_dumper_tmp12[2][1] = \abys_transformer_tmp1[3] ;
      end else begin
      end
      abys_dumper_tmp13[0 +: 2] = abys_dumper_tmp12[0];
      abys_dumper_tmp13[2 +: 2] = abys_dumper_tmp12[1];
      abys_dumper_tmp13[4 +: 2] = abys_dumper_tmp12[2];
      abys_dumper_tmp13[6 +: 2] = abys_dumper_tmp12[3];
      abys_dumper_tmp20 = ((abys_dumper_tmp13 >> (3'b110)) & {1{1'b1}});
      \abys_transformer_tmp0[3][0]  <= abys_dumper_tmp20;
    end
  end
  always @(posedge clk) begin
    begin
      logic abys_dumper_tmp21;
      logic [1:0] abys_dumper_tmp12 [0:3];
      logic [7:0] abys_dumper_tmp13;
      if (enable) begin
        abys_dumper_tmp12[1][0] = \abys_transformer_tmp1[0] ;
        abys_dumper_tmp12[1][1] = \abys_transformer_tmp1[1] ;
        abys_dumper_tmp12[2][0] = \abys_transformer_tmp1[2] ;
        abys_dumper_tmp12[2][1] = \abys_transformer_tmp1[3] ;
      end else begin
      end
      abys_dumper_tmp13[0 +: 2] = abys_dumper_tmp12[0];
      abys_dumper_tmp13[2 +: 2] = abys_dumper_tmp12[1];
      abys_dumper_tmp13[4 +: 2] = abys_dumper_tmp12[2];
      abys_dumper_tmp13[6 +: 2] = abys_dumper_tmp12[3];
      abys_dumper_tmp21 = ((abys_dumper_tmp13 >> (3'b111)) & {1{1'b1}});
      \abys_transformer_tmp0[3][1]  <= abys_dumper_tmp21;
    end
  end
endmodule
