module top (
  input [7:0] value4,
  input [7:0] value5,
  input [7:0] value6,
  input [7:0] value7,
  input [2:0] index,
  output  logic [7:0] ascending_value,
  output  logic [7:0] descending_value,
  output  logic [7:0] positional_value);

  logic [7:0] descending [0:3];
  logic [7:0] positional_copy [0:3];
  logic [7:0] ascending [0:3];


  always @(*)   begin
    logic [7:0] abys_dumper_tmp60 [0:3];
    logic [7:0] abys_dumper_tmp57 [0:3];
    logic signed [32:0] abys_dumper_tmp34;
    logic signed [32:0] abys_dumper_tmp36;
    logic signed [32:0] abys_dumper_tmp41;
    logic signed [32:0] abys_dumper_tmp43;
    logic signed [32:0] abys_dumper_tmp47;
    logic signed [32:0] abys_dumper_tmp49;
    logic signed [32:0] abys_dumper_tmp53;
    logic signed [32:0] abys_dumper_tmp55;
    logic [7:0] abys_dumper_tmp58 [0:3];
    logic signed [32:0] abys_dumper_tmp71;
    logic signed [32:0] abys_dumper_tmp73;
    logic [7:0] abys_dumper_tmp74;
    logic signed [4:0] abys_dumper_tmp66;
    logic signed [4:0] abys_dumper_tmp68;
    logic [7:0] abys_dumper_tmp69;
    logic [7:0] abys_dumper_tmp32 [0:3];
    logic signed [32:0] abys_dumper_tmp6;
    logic signed [32:0] abys_dumper_tmp8;
    logic signed [32:0] abys_dumper_tmp14;
    logic signed [32:0] abys_dumper_tmp16;
    logic signed [32:0] abys_dumper_tmp21;
    logic signed [32:0] abys_dumper_tmp23;
    logic signed [32:0] abys_dumper_tmp28;
    logic signed [32:0] abys_dumper_tmp30;
    logic signed [4:0] abys_dumper_tmp62;
    logic signed [4:0] abys_dumper_tmp64;
    logic [7:0] abys_dumper_tmp65;
    abys_dumper_tmp60 = positional_copy;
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
    abys_dumper_tmp58[0] = abys_dumper_tmp57[3];
    abys_dumper_tmp58[1] = abys_dumper_tmp57[2];
    abys_dumper_tmp58[2] = abys_dumper_tmp57[1];
    abys_dumper_tmp58[3] = abys_dumper_tmp57[0];
    abys_dumper_tmp60 = abys_dumper_tmp58;
    abys_dumper_tmp71 = 32'sb100;
    abys_dumper_tmp73 = (abys_dumper_tmp71 - 33'sb100);
    abys_dumper_tmp74 = abys_dumper_tmp60[abys_dumper_tmp73];
    abys_dumper_tmp66 = index;
    abys_dumper_tmp68 = (abys_dumper_tmp66 - 5'sb100);
    abys_dumper_tmp69 = abys_dumper_tmp57[abys_dumper_tmp68];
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
    abys_dumper_tmp62 = index;
    abys_dumper_tmp64 = (abys_dumper_tmp62 - 5'sb100);
    abys_dumper_tmp65 = abys_dumper_tmp32[abys_dumper_tmp64];
    positional_value = abys_dumper_tmp74;
    descending_value = abys_dumper_tmp69;
    descending[abys_dumper_tmp36] = value4;
    descending[abys_dumper_tmp43] = value5;
    descending[abys_dumper_tmp49] = value6;
    descending[abys_dumper_tmp55] = value7;
    ascending_value = abys_dumper_tmp65;
    positional_copy = abys_dumper_tmp58;
    ascending[abys_dumper_tmp8] = value4;
    ascending[abys_dumper_tmp16] = value5;
    ascending[abys_dumper_tmp23] = value6;
    ascending[abys_dumper_tmp30] = value7;
  end
endmodule
