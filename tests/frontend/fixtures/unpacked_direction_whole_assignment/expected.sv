module top (
  input [7:0] value_0_2,
  input [7:0] value_0_3,
  input [7:0] value_1_2,
  input [7:0] value_1_3,
  output  logic [7:0] result_0_2,
  output  logic [7:0] result_0_3,
  output  logic [7:0] result_1_2,
  output  logic [7:0] result_1_3);

  logic [7:0] source [0:1] [0:1];
  logic [7:0] target [0:1] [0:1];


  always @(*)   begin
    logic [7:0] abys_dumper_tmp48 [0:1] [0:1];
    logic [7:0] abys_dumper_tmp40 [0:1] [0:1];
    logic signed [32:0] abys_dumper_tmp6;
    logic signed [32:0] abys_dumper_tmp8;
    logic signed [32:0] abys_dumper_tmp16;
    logic signed [32:0] abys_dumper_tmp18;
    logic signed [32:0] abys_dumper_tmp25;
    logic signed [32:0] abys_dumper_tmp27;
    logic signed [32:0] abys_dumper_tmp34;
    logic signed [32:0] abys_dumper_tmp36;
    logic [7:0] abys_dumper_tmp41 [0:1] [0:1];
    logic [7:0] abys_dumper_tmp42 [0:1];
    logic [7:0] abys_dumper_tmp43 [0:1];
    logic [7:0] abys_dumper_tmp44 [0:1];
    logic [7:0] abys_dumper_tmp45 [0:1];
    logic [7:0] abys_dumper_tmp71 [0:1];
    logic signed [32:0] abys_dumper_tmp73;
    logic signed [32:0] abys_dumper_tmp75;
    logic [7:0] abys_dumper_tmp76;
    logic [7:0] abys_dumper_tmp64 [0:1];
    logic signed [32:0] abys_dumper_tmp66;
    logic signed [32:0] abys_dumper_tmp68;
    logic [7:0] abys_dumper_tmp69;
    logic [7:0] abys_dumper_tmp57 [0:1];
    logic signed [32:0] abys_dumper_tmp59;
    logic signed [32:0] abys_dumper_tmp61;
    logic [7:0] abys_dumper_tmp62;
    logic [7:0] abys_dumper_tmp50 [0:1];
    logic signed [32:0] abys_dumper_tmp52;
    logic signed [32:0] abys_dumper_tmp54;
    logic [7:0] abys_dumper_tmp55;
    abys_dumper_tmp48 = target;
    abys_dumper_tmp40 = source;
    abys_dumper_tmp6 = 32'sb10;
    abys_dumper_tmp8 = (abys_dumper_tmp6 - 33'sb10);
    abys_dumper_tmp40[32'sb0][abys_dumper_tmp8] = value_0_2;
    abys_dumper_tmp16 = 32'sb11;
    abys_dumper_tmp18 = (abys_dumper_tmp16 - 33'sb10);
    abys_dumper_tmp40[32'sb0][abys_dumper_tmp18] = value_0_3;
    abys_dumper_tmp25 = 32'sb10;
    abys_dumper_tmp27 = (abys_dumper_tmp25 - 33'sb10);
    abys_dumper_tmp40[32'sb1][abys_dumper_tmp27] = value_1_2;
    abys_dumper_tmp34 = 32'sb11;
    abys_dumper_tmp36 = (abys_dumper_tmp34 - 33'sb10);
    abys_dumper_tmp40[32'sb1][abys_dumper_tmp36] = value_1_3;
    abys_dumper_tmp41[0] = abys_dumper_tmp40[1];
    abys_dumper_tmp41[1] = abys_dumper_tmp40[0];
    abys_dumper_tmp42 = abys_dumper_tmp41[1'b0];
    abys_dumper_tmp43[0] = abys_dumper_tmp42[1];
    abys_dumper_tmp43[1] = abys_dumper_tmp42[0];
    abys_dumper_tmp48[0] = abys_dumper_tmp43;
    abys_dumper_tmp44 = abys_dumper_tmp41[1'b1];
    abys_dumper_tmp45[0] = abys_dumper_tmp44[1];
    abys_dumper_tmp45[1] = abys_dumper_tmp44[0];
    abys_dumper_tmp48[1] = abys_dumper_tmp45;
    abys_dumper_tmp71 = abys_dumper_tmp48[32'sb1];
    abys_dumper_tmp73 = 32'sb11;
    abys_dumper_tmp75 = (abys_dumper_tmp73 - 33'sb10);
    abys_dumper_tmp76 = abys_dumper_tmp71[abys_dumper_tmp75];
    abys_dumper_tmp64 = abys_dumper_tmp48[32'sb1];
    abys_dumper_tmp66 = 32'sb10;
    abys_dumper_tmp68 = (abys_dumper_tmp66 - 33'sb10);
    abys_dumper_tmp69 = abys_dumper_tmp64[abys_dumper_tmp68];
    abys_dumper_tmp57 = abys_dumper_tmp48[32'sb0];
    abys_dumper_tmp59 = 32'sb11;
    abys_dumper_tmp61 = (abys_dumper_tmp59 - 33'sb10);
    abys_dumper_tmp62 = abys_dumper_tmp57[abys_dumper_tmp61];
    abys_dumper_tmp50 = abys_dumper_tmp48[32'sb0];
    abys_dumper_tmp52 = 32'sb10;
    abys_dumper_tmp54 = (abys_dumper_tmp52 - 33'sb10);
    abys_dumper_tmp55 = abys_dumper_tmp50[abys_dumper_tmp54];
    result_1_3 = abys_dumper_tmp76;
    result_1_2 = abys_dumper_tmp69;
    result_0_3 = abys_dumper_tmp62;
    result_0_2 = abys_dumper_tmp55;
    target[0] = abys_dumper_tmp43;
    target[1] = abys_dumper_tmp45;
    source[32'sb0][abys_dumper_tmp8] = value_0_2;
    source[32'sb0][abys_dumper_tmp18] = value_0_3;
    source[32'sb1][abys_dumper_tmp27] = value_1_2;
    source[32'sb1][abys_dumper_tmp36] = value_1_3;
  end
endmodule
