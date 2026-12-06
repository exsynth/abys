module top (
  input [3:0] values [0:3],
  input [3:0] replacement,
  input [1:0] select,
  input [1:0] index,
  output  logic [3:0] updated [0:3]);

  logic \abys_transformer_tmp0[0][0] ;
  logic \abys_transformer_tmp0[0][1] ;
  logic \abys_transformer_tmp0[0][2] ;
  logic \abys_transformer_tmp0[0][3] ;
  logic \abys_transformer_tmp0[1][0] ;
  logic \abys_transformer_tmp0[1][1] ;
  logic \abys_transformer_tmp0[1][2] ;
  logic \abys_transformer_tmp0[1][3] ;
  logic \abys_transformer_tmp0[2][0] ;
  logic \abys_transformer_tmp0[2][1] ;
  logic \abys_transformer_tmp0[2][2] ;
  logic \abys_transformer_tmp0[2][3] ;
  logic \abys_transformer_tmp0[3][0] ;
  logic \abys_transformer_tmp0[3][1] ;
  logic \abys_transformer_tmp0[3][2] ;
  logic \abys_transformer_tmp0[3][3] ;
  logic \abys_transformer_tmp1[0] ;
  logic \abys_transformer_tmp1[1] ;
  logic \abys_transformer_tmp2[0] ;
  logic \abys_transformer_tmp2[1] ;
  logic \abys_transformer_tmp2[2] ;
  logic \abys_transformer_tmp2[3] ;
  logic \abys_transformer_tmp3[0] ;
  logic \abys_transformer_tmp3[1] ;
  logic \abys_transformer_tmp4[0] ;
  logic \abys_transformer_tmp4[1] ;
  logic \abys_transformer_tmp4[2] ;
  logic \abys_transformer_tmp4[3] ;
  logic \abys_transformer_tmp4[4] ;
  logic \abys_transformer_tmp4[5] ;
  logic \abys_transformer_tmp4[6] ;
  logic \abys_transformer_tmp4[7] ;
  logic \abys_transformer_tmp4[8] ;
  logic \abys_transformer_tmp4[9] ;
  logic \abys_transformer_tmp4[10] ;
  logic \abys_transformer_tmp4[11] ;
  logic \abys_transformer_tmp4[12] ;
  logic \abys_transformer_tmp4[13] ;
  logic \abys_transformer_tmp4[14] ;
  logic \abys_transformer_tmp4[15] ;


  always @(*)   begin
    logic abys_dumper_tmp64;
    logic [3:0] abys_dumper_tmp62 [0:3];
    logic [15:0] abys_dumper_tmp20;
    logic [3:0] abys_dumper_tmp21 [0:3];
    logic [15:0] abys_dumper_tmp38;
    logic [3:0] abys_dumper_tmp39 [0:3];
    logic [1:0] abys_dumper_tmp42;
      logic [1:0] abys_dumper_tmp51;
      logic [3:0] abys_dumper_tmp48;
    logic [15:0] abys_dumper_tmp63;
    logic abys_dumper_tmp65;
    logic abys_dumper_tmp66;
    logic abys_dumper_tmp67;
    logic abys_dumper_tmp68;
    logic abys_dumper_tmp69;
    logic abys_dumper_tmp70;
    logic abys_dumper_tmp71;
    logic abys_dumper_tmp72;
    logic abys_dumper_tmp73;
    logic abys_dumper_tmp74;
    logic abys_dumper_tmp75;
    logic abys_dumper_tmp76;
    logic abys_dumper_tmp77;
    logic abys_dumper_tmp78;
    logic abys_dumper_tmp79;
    abys_dumper_tmp20 = {\abys_transformer_tmp0[3][3] , \abys_transformer_tmp0[3][2] , \abys_transformer_tmp0[3][1] , \abys_transformer_tmp0[3][0] , \abys_transformer_tmp0[2][3] , \abys_transformer_tmp0[2][2] , \abys_transformer_tmp0[2][1] , \abys_transformer_tmp0[2][0] , \abys_transformer_tmp0[1][3] , \abys_transformer_tmp0[1][2] , \abys_transformer_tmp0[1][1] , \abys_transformer_tmp0[1][0] , \abys_transformer_tmp0[0][3] , \abys_transformer_tmp0[0][2] , \abys_transformer_tmp0[0][1] , \abys_transformer_tmp0[0][0] };
    abys_dumper_tmp21[0] = {abys_dumper_tmp20}[0 +: 4];
    abys_dumper_tmp21[1] = {abys_dumper_tmp20}[4 +: 4];
    abys_dumper_tmp21[2] = {abys_dumper_tmp20}[8 +: 4];
    abys_dumper_tmp21[3] = {abys_dumper_tmp20}[12 +: 4];
    abys_dumper_tmp62 = abys_dumper_tmp21;
    abys_dumper_tmp38 = {\abys_transformer_tmp4[15] , \abys_transformer_tmp4[14] , \abys_transformer_tmp4[13] , \abys_transformer_tmp4[12] , \abys_transformer_tmp4[11] , \abys_transformer_tmp4[10] , \abys_transformer_tmp4[9] , \abys_transformer_tmp4[8] , \abys_transformer_tmp4[7] , \abys_transformer_tmp4[6] , \abys_transformer_tmp4[5] , \abys_transformer_tmp4[4] , \abys_transformer_tmp4[3] , \abys_transformer_tmp4[2] , \abys_transformer_tmp4[1] , \abys_transformer_tmp4[0] };
    abys_dumper_tmp39[0] = {abys_dumper_tmp38}[0 +: 4];
    abys_dumper_tmp39[1] = {abys_dumper_tmp38}[4 +: 4];
    abys_dumper_tmp39[2] = {abys_dumper_tmp38}[8 +: 4];
    abys_dumper_tmp39[3] = {abys_dumper_tmp38}[12 +: 4];
    abys_dumper_tmp62 = abys_dumper_tmp39;
    abys_dumper_tmp42 = {\abys_transformer_tmp3[1] , \abys_transformer_tmp3[0] };
      abys_dumper_tmp51 = {\abys_transformer_tmp1[1] , \abys_transformer_tmp1[0] };
      abys_dumper_tmp48 = {\abys_transformer_tmp2[3] , \abys_transformer_tmp2[2] , \abys_transformer_tmp2[1] , \abys_transformer_tmp2[0] };
    case (abys_dumper_tmp42)
    2'b0: begin
      abys_dumper_tmp62 = abys_dumper_tmp39;
      abys_dumper_tmp62[abys_dumper_tmp51] = abys_dumper_tmp48;
    end
    2'b1: begin
      abys_dumper_tmp62 = abys_dumper_tmp39;
      abys_dumper_tmp62[1][0] = \abys_transformer_tmp2[0] ;
      abys_dumper_tmp62[1][1] = \abys_transformer_tmp2[1] ;
      abys_dumper_tmp62[1][2] = \abys_transformer_tmp2[2] ;
      abys_dumper_tmp62[1][3] = \abys_transformer_tmp2[3] ;
    end
    default: begin
      abys_dumper_tmp62 = abys_dumper_tmp39;
      abys_dumper_tmp62[3][0] = \abys_transformer_tmp2[0] ;
      abys_dumper_tmp62[3][1] = \abys_transformer_tmp2[1] ;
      abys_dumper_tmp62[3][2] = \abys_transformer_tmp2[2] ;
      abys_dumper_tmp62[3][3] = \abys_transformer_tmp2[3] ;
    end
    endcase
    abys_dumper_tmp63[0 +: 4] = abys_dumper_tmp62[0];
    abys_dumper_tmp63[4 +: 4] = abys_dumper_tmp62[1];
    abys_dumper_tmp63[8 +: 4] = abys_dumper_tmp62[2];
    abys_dumper_tmp63[12 +: 4] = abys_dumper_tmp62[3];
    abys_dumper_tmp64 = ((abys_dumper_tmp63 >> (1'b0)) & {1{1'b1}});
    abys_dumper_tmp65 = ((abys_dumper_tmp63 >> (1'b1)) & {1{1'b1}});
    abys_dumper_tmp66 = ((abys_dumper_tmp63 >> (2'b10)) & {1{1'b1}});
    abys_dumper_tmp67 = ((abys_dumper_tmp63 >> (2'b11)) & {1{1'b1}});
    abys_dumper_tmp68 = ((abys_dumper_tmp63 >> (3'b100)) & {1{1'b1}});
    abys_dumper_tmp69 = ((abys_dumper_tmp63 >> (3'b101)) & {1{1'b1}});
    abys_dumper_tmp70 = ((abys_dumper_tmp63 >> (3'b110)) & {1{1'b1}});
    abys_dumper_tmp71 = ((abys_dumper_tmp63 >> (3'b111)) & {1{1'b1}});
    abys_dumper_tmp72 = ((abys_dumper_tmp63 >> (4'b1000)) & {1{1'b1}});
    abys_dumper_tmp73 = ((abys_dumper_tmp63 >> (4'b1001)) & {1{1'b1}});
    abys_dumper_tmp74 = ((abys_dumper_tmp63 >> (4'b1010)) & {1{1'b1}});
    abys_dumper_tmp75 = ((abys_dumper_tmp63 >> (4'b1011)) & {1{1'b1}});
    abys_dumper_tmp76 = ((abys_dumper_tmp63 >> (4'b1100)) & {1{1'b1}});
    abys_dumper_tmp77 = ((abys_dumper_tmp63 >> (4'b1101)) & {1{1'b1}});
    abys_dumper_tmp78 = ((abys_dumper_tmp63 >> (4'b1110)) & {1{1'b1}});
    abys_dumper_tmp79 = ((abys_dumper_tmp63 >> (4'b1111)) & {1{1'b1}});
    \abys_transformer_tmp0[0][0]  = abys_dumper_tmp64;
    \abys_transformer_tmp0[0][1]  = abys_dumper_tmp65;
    \abys_transformer_tmp0[0][2]  = abys_dumper_tmp66;
    \abys_transformer_tmp0[0][3]  = abys_dumper_tmp67;
    \abys_transformer_tmp0[1][0]  = abys_dumper_tmp68;
    \abys_transformer_tmp0[1][1]  = abys_dumper_tmp69;
    \abys_transformer_tmp0[1][2]  = abys_dumper_tmp70;
    \abys_transformer_tmp0[1][3]  = abys_dumper_tmp71;
    \abys_transformer_tmp0[2][0]  = abys_dumper_tmp72;
    \abys_transformer_tmp0[2][1]  = abys_dumper_tmp73;
    \abys_transformer_tmp0[2][2]  = abys_dumper_tmp74;
    \abys_transformer_tmp0[2][3]  = abys_dumper_tmp75;
    \abys_transformer_tmp0[3][0]  = abys_dumper_tmp76;
    \abys_transformer_tmp0[3][1]  = abys_dumper_tmp77;
    \abys_transformer_tmp0[3][2]  = abys_dumper_tmp78;
    \abys_transformer_tmp0[3][3]  = abys_dumper_tmp79;
  end
  always @(*) begin
    updated[0] = {\abys_transformer_tmp0[0][3] , \abys_transformer_tmp0[0][2] , \abys_transformer_tmp0[0][1] , \abys_transformer_tmp0[0][0] };
    updated[1] = {\abys_transformer_tmp0[1][3] , \abys_transformer_tmp0[1][2] , \abys_transformer_tmp0[1][1] , \abys_transformer_tmp0[1][0] };
    updated[2] = {\abys_transformer_tmp0[2][3] , \abys_transformer_tmp0[2][2] , \abys_transformer_tmp0[2][1] , \abys_transformer_tmp0[2][0] };
    updated[3] = {\abys_transformer_tmp0[3][3] , \abys_transformer_tmp0[3][2] , \abys_transformer_tmp0[3][1] , \abys_transformer_tmp0[3][0] };
  end
  always @(*) begin
    \abys_transformer_tmp1[0]  = index[0];
    \abys_transformer_tmp1[1]  = index[1];
  end
  always @(*) begin
    \abys_transformer_tmp2[0]  = replacement[0];
    \abys_transformer_tmp2[1]  = replacement[1];
    \abys_transformer_tmp2[2]  = replacement[2];
    \abys_transformer_tmp2[3]  = replacement[3];
  end
  always @(*) begin
    \abys_transformer_tmp3[0]  = select[0];
    \abys_transformer_tmp3[1]  = select[1];
  end
  always @(*) begin
    \abys_transformer_tmp4[0]  = values[0][0];
    \abys_transformer_tmp4[1]  = values[0][1];
    \abys_transformer_tmp4[2]  = values[0][2];
    \abys_transformer_tmp4[3]  = values[0][3];
    \abys_transformer_tmp4[4]  = values[1][0];
    \abys_transformer_tmp4[5]  = values[1][1];
    \abys_transformer_tmp4[6]  = values[1][2];
    \abys_transformer_tmp4[7]  = values[1][3];
    \abys_transformer_tmp4[8]  = values[2][0];
    \abys_transformer_tmp4[9]  = values[2][1];
    \abys_transformer_tmp4[10]  = values[2][2];
    \abys_transformer_tmp4[11]  = values[2][3];
    \abys_transformer_tmp4[12]  = values[3][0];
    \abys_transformer_tmp4[13]  = values[3][1];
    \abys_transformer_tmp4[14]  = values[3][2];
    \abys_transformer_tmp4[15]  = values[3][3];
  end
endmodule
