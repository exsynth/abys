module top (
  input [7:0] value4,
  input [7:0] value5,
  input [7:0] value6,
  input [7:0] value7,
  input [2:0] base,
  output  logic [7:0] ascending_up_0,
  output  logic [7:0] ascending_up_1,
  output  logic [7:0] descending_down_0,
  output  logic [7:0] descending_down_1,
  output  logic [7:0] size_one);

  logic [7:0] ascending [0:3];
  logic [7:0] descending [0:3];
  logic [7:0] ascending_up [0:1];
  logic [7:0] descending_down [0:1];
  logic [7:0] one [0:0];


  always @(*)   begin
    logic [7:0] abys_dumper_tmp64 [0:1];
    logic [7:0] abys_dumper_tmp32 [0:3];
    logic signed [32:0] abys_dumper_tmp6;
    logic signed [32:0] abys_dumper_tmp8;
    logic signed [32:0] abys_dumper_tmp14;
    logic signed [32:0] abys_dumper_tmp16;
    logic signed [32:0] abys_dumper_tmp21;
    logic signed [32:0] abys_dumper_tmp23;
    logic signed [32:0] abys_dumper_tmp28;
    logic signed [32:0] abys_dumper_tmp30;
    logic signed [4:0] abys_dumper_tmp59;
    logic signed [4:0] abys_dumper_tmp61;
    logic [7:0] abys_dumper_tmp62 [0:1];
    logic [7:0] abys_dumper_tmp83;
    logic [7:0] abys_dumper_tmp81;
    logic [7:0] abys_dumper_tmp73 [0:1];
    logic [7:0] abys_dumper_tmp57 [0:3];
    logic signed [32:0] abys_dumper_tmp34;
    logic signed [32:0] abys_dumper_tmp36;
    logic signed [32:0] abys_dumper_tmp41;
    logic signed [32:0] abys_dumper_tmp43;
    logic signed [32:0] abys_dumper_tmp47;
    logic signed [32:0] abys_dumper_tmp49;
    logic signed [32:0] abys_dumper_tmp53;
    logic signed [32:0] abys_dumper_tmp55;
    logic signed [5:0] abys_dumper_tmp65;
    logic signed [5:0] abys_dumper_tmp67;
    logic signed [5:0] abys_dumper_tmp69;
    logic [7:0] abys_dumper_tmp70 [0:1];
    logic [7:0] abys_dumper_tmp71 [0:1];
    logic [7:0] abys_dumper_tmp87;
    logic signed [4:0] abys_dumper_tmp74;
    logic signed [4:0] abys_dumper_tmp76;
    logic [7:0] abys_dumper_tmp77 [0:0];
    logic [7:0] abys_dumper_tmp79 [0:0];
    logic [7:0] abys_dumper_tmp89;
    logic [7:0] abys_dumper_tmp85;
    abys_dumper_tmp64 = ascending_up;
    abys_dumper_tmp32 = ascending;
    abys_dumper_tmp6 = 32'sb100;
    abys_dumper_tmp8 = (abys_dumper_tmp6 - 33'sb100);
    abys_dumper_tmp32[abys_dumper_tmp8] = value4;
    abys_dumper_tmp14 = 32'sb101;
    abys_dumper_tmp16 = (abys_dumper_tmp14 - 33'sb100);
    abys_dumper_tmp32[abys_dumper_tmp16] = value5;
    abys_dumper_tmp21 = 32'sb110;
    abys_dumper_tmp23 = (abys_dumper_tmp21 - 33'sb100);
    abys_dumper_tmp32[abys_dumper_tmp23] = value6;
    abys_dumper_tmp28 = 32'sb111;
    abys_dumper_tmp30 = (abys_dumper_tmp28 - 33'sb100);
    abys_dumper_tmp32[abys_dumper_tmp30] = value7;
    abys_dumper_tmp59 = base;
    abys_dumper_tmp61 = (abys_dumper_tmp59 - 5'sb100);
    abys_dumper_tmp62 = abys_dumper_tmp32[abys_dumper_tmp61 +: 2];
    abys_dumper_tmp64 = abys_dumper_tmp62;
    abys_dumper_tmp83 = abys_dumper_tmp64[32'sb1];
    abys_dumper_tmp81 = abys_dumper_tmp64[32'sb0];
    abys_dumper_tmp73 = descending_down;
    abys_dumper_tmp57 = descending;
    abys_dumper_tmp34 = 32'sb100;
    abys_dumper_tmp36 = (abys_dumper_tmp34 - 33'sb100);
    abys_dumper_tmp57[abys_dumper_tmp36] = value4;
    abys_dumper_tmp41 = 32'sb101;
    abys_dumper_tmp43 = (abys_dumper_tmp41 - 33'sb100);
    abys_dumper_tmp57[abys_dumper_tmp43] = value5;
    abys_dumper_tmp47 = 32'sb110;
    abys_dumper_tmp49 = (abys_dumper_tmp47 - 33'sb100);
    abys_dumper_tmp57[abys_dumper_tmp49] = value6;
    abys_dumper_tmp53 = 32'sb111;
    abys_dumper_tmp55 = (abys_dumper_tmp53 - 33'sb100);
    abys_dumper_tmp57[abys_dumper_tmp55] = value7;
    abys_dumper_tmp65 = base;
    abys_dumper_tmp67 = (abys_dumper_tmp65 + -6'sb1);
    abys_dumper_tmp69 = (abys_dumper_tmp67 - 6'sb100);
    abys_dumper_tmp70 = abys_dumper_tmp57[abys_dumper_tmp69 +: 2];
    abys_dumper_tmp71[0] = abys_dumper_tmp70[1];
    abys_dumper_tmp71[1] = abys_dumper_tmp70[0];
    abys_dumper_tmp73 = abys_dumper_tmp71;
    abys_dumper_tmp87 = abys_dumper_tmp73[32'sb1];
    abys_dumper_tmp74 = base;
    abys_dumper_tmp76 = (abys_dumper_tmp74 - 5'sb100);
    abys_dumper_tmp77 = abys_dumper_tmp57[abys_dumper_tmp76 +: 1];
    abys_dumper_tmp79 = one;
    abys_dumper_tmp79 = abys_dumper_tmp77;
    abys_dumper_tmp89 = abys_dumper_tmp79[32'sb0];
    abys_dumper_tmp85 = abys_dumper_tmp73[32'sb0];
    ascending_up_1 = abys_dumper_tmp83;
    ascending_up_0 = abys_dumper_tmp81;
    descending_down_1 = abys_dumper_tmp87;
    one = abys_dumper_tmp77;
    descending_down = abys_dumper_tmp71;
    ascending_up = abys_dumper_tmp62;
    size_one = abys_dumper_tmp89;
    descending[abys_dumper_tmp36] = value4;
    descending[abys_dumper_tmp43] = value5;
    descending[abys_dumper_tmp49] = value6;
    descending[abys_dumper_tmp55] = value7;
    descending_down_0 = abys_dumper_tmp85;
    ascending[abys_dumper_tmp8] = value4;
    ascending[abys_dumper_tmp16] = value5;
    ascending[abys_dumper_tmp23] = value6;
    ascending[abys_dumper_tmp30] = value7;
  end
endmodule
