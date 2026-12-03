module top (
  input [7:0] value_2_6,
  input [7:0] value_2_7,
  input [7:0] value_3_6,
  input [7:0] value_3_7,
  input [1:0] row,
  input [2:0] column,
  output  logic [7:0] ascending_descending_value,
  output  logic [7:0] descending_ascending_value);

  logic [7:0] descending_ascending [0:1] [0:1];
  logic [7:0] ascending_descending [0:1] [0:1];


  always @(*)   begin
    logic [7:0] abys_dumper_tmp52 [0:1] [0:1];
    logic signed [32:0] abys_dumper_tmp11;
    logic signed [32:0] abys_dumper_tmp13;
    logic signed [32:0] abys_dumper_tmp6;
    logic signed [32:0] abys_dumper_tmp8;
    logic signed [32:0] abys_dumper_tmp24;
    logic signed [32:0] abys_dumper_tmp26;
    logic signed [32:0] abys_dumper_tmp19;
    logic signed [32:0] abys_dumper_tmp21;
    logic signed [32:0] abys_dumper_tmp36;
    logic signed [32:0] abys_dumper_tmp38;
    logic signed [32:0] abys_dumper_tmp31;
    logic signed [32:0] abys_dumper_tmp33;
    logic signed [32:0] abys_dumper_tmp48;
    logic signed [32:0] abys_dumper_tmp50;
    logic signed [32:0] abys_dumper_tmp43;
    logic signed [32:0] abys_dumper_tmp45;
    logic signed [3:0] abys_dumper_tmp99;
    logic signed [3:0] abys_dumper_tmp101;
    logic [7:0] abys_dumper_tmp102 [0:1];
    logic signed [4:0] abys_dumper_tmp104;
    logic signed [4:0] abys_dumper_tmp106;
    logic [7:0] abys_dumper_tmp107;
    logic signed [32:0] abys_dumper_tmp59;
    logic signed [32:0] abys_dumper_tmp61;
    logic signed [32:0] abys_dumper_tmp54;
    logic signed [32:0] abys_dumper_tmp56;
    logic signed [32:0] abys_dumper_tmp71;
    logic signed [32:0] abys_dumper_tmp73;
    logic signed [32:0] abys_dumper_tmp66;
    logic signed [32:0] abys_dumper_tmp68;
    logic signed [32:0] abys_dumper_tmp82;
    logic signed [32:0] abys_dumper_tmp84;
    logic signed [32:0] abys_dumper_tmp77;
    logic signed [32:0] abys_dumper_tmp79;
    logic signed [32:0] abys_dumper_tmp93;
    logic signed [32:0] abys_dumper_tmp95;
    logic signed [32:0] abys_dumper_tmp88;
    logic signed [32:0] abys_dumper_tmp90;
    logic [7:0] abys_dumper_tmp97 [0:1] [0:1];
    logic signed [3:0] abys_dumper_tmp108;
    logic signed [3:0] abys_dumper_tmp110;
    logic [7:0] abys_dumper_tmp111 [0:1];
    logic signed [4:0] abys_dumper_tmp112;
    logic signed [4:0] abys_dumper_tmp114;
    logic [7:0] abys_dumper_tmp115;
    abys_dumper_tmp52 = ascending_descending;
    abys_dumper_tmp11 = 32'sb10;
    abys_dumper_tmp13 = (abys_dumper_tmp11 - 33'sb10);
    abys_dumper_tmp6 = 32'sb110;
    abys_dumper_tmp8 = (abys_dumper_tmp6 - 33'sb110);
    abys_dumper_tmp52[abys_dumper_tmp13][abys_dumper_tmp8] = value_2_6;
    abys_dumper_tmp24 = 32'sb10;
    abys_dumper_tmp26 = (abys_dumper_tmp24 - 33'sb10);
    abys_dumper_tmp19 = 32'sb111;
    abys_dumper_tmp21 = (abys_dumper_tmp19 - 33'sb110);
    abys_dumper_tmp52[abys_dumper_tmp26][abys_dumper_tmp21] = value_2_7;
    abys_dumper_tmp36 = 32'sb11;
    abys_dumper_tmp38 = (abys_dumper_tmp36 - 33'sb10);
    abys_dumper_tmp31 = 32'sb110;
    abys_dumper_tmp33 = (abys_dumper_tmp31 - 33'sb110);
    abys_dumper_tmp52[abys_dumper_tmp38][abys_dumper_tmp33] = value_3_6;
    abys_dumper_tmp48 = 32'sb11;
    abys_dumper_tmp50 = (abys_dumper_tmp48 - 33'sb10);
    abys_dumper_tmp43 = 32'sb111;
    abys_dumper_tmp45 = (abys_dumper_tmp43 - 33'sb110);
    abys_dumper_tmp52[abys_dumper_tmp50][abys_dumper_tmp45] = value_3_7;
    abys_dumper_tmp99 = row;
    abys_dumper_tmp101 = (abys_dumper_tmp99 - 4'sb10);
    abys_dumper_tmp102 = abys_dumper_tmp52[abys_dumper_tmp101];
    abys_dumper_tmp104 = column;
    abys_dumper_tmp106 = (abys_dumper_tmp104 - 5'sb110);
    abys_dumper_tmp107 = abys_dumper_tmp102[abys_dumper_tmp106];
    abys_dumper_tmp59 = 32'sb10;
    abys_dumper_tmp61 = (abys_dumper_tmp59 - 33'sb10);
    abys_dumper_tmp54 = 32'sb110;
    abys_dumper_tmp56 = (abys_dumper_tmp54 - 33'sb110);
    abys_dumper_tmp71 = 32'sb10;
    abys_dumper_tmp73 = (abys_dumper_tmp71 - 33'sb10);
    abys_dumper_tmp66 = 32'sb111;
    abys_dumper_tmp68 = (abys_dumper_tmp66 - 33'sb110);
    abys_dumper_tmp82 = 32'sb11;
    abys_dumper_tmp84 = (abys_dumper_tmp82 - 33'sb10);
    abys_dumper_tmp77 = 32'sb110;
    abys_dumper_tmp79 = (abys_dumper_tmp77 - 33'sb110);
    abys_dumper_tmp93 = 32'sb11;
    abys_dumper_tmp95 = (abys_dumper_tmp93 - 33'sb10);
    abys_dumper_tmp88 = 32'sb111;
    abys_dumper_tmp90 = (abys_dumper_tmp88 - 33'sb110);
    abys_dumper_tmp97 = descending_ascending;
    abys_dumper_tmp97[abys_dumper_tmp61][abys_dumper_tmp56] = value_2_6;
    abys_dumper_tmp97[abys_dumper_tmp73][abys_dumper_tmp68] = value_2_7;
    abys_dumper_tmp97[abys_dumper_tmp84][abys_dumper_tmp79] = value_3_6;
    abys_dumper_tmp97[abys_dumper_tmp95][abys_dumper_tmp90] = value_3_7;
    abys_dumper_tmp108 = row;
    abys_dumper_tmp110 = (abys_dumper_tmp108 - 4'sb10);
    abys_dumper_tmp111 = abys_dumper_tmp97[abys_dumper_tmp110];
    abys_dumper_tmp112 = column;
    abys_dumper_tmp114 = (abys_dumper_tmp112 - 5'sb110);
    abys_dumper_tmp115 = abys_dumper_tmp111[abys_dumper_tmp114];
    ascending_descending_value = abys_dumper_tmp107;
    descending_ascending[abys_dumper_tmp61][abys_dumper_tmp56] = value_2_6;
    descending_ascending[abys_dumper_tmp73][abys_dumper_tmp68] = value_2_7;
    descending_ascending[abys_dumper_tmp84][abys_dumper_tmp79] = value_3_6;
    descending_ascending[abys_dumper_tmp95][abys_dumper_tmp90] = value_3_7;
    descending_ascending_value = abys_dumper_tmp115;
    ascending_descending[abys_dumper_tmp13][abys_dumper_tmp8] = value_2_6;
    ascending_descending[abys_dumper_tmp26][abys_dumper_tmp21] = value_2_7;
    ascending_descending[abys_dumper_tmp38][abys_dumper_tmp33] = value_3_6;
    ascending_descending[abys_dumper_tmp50][abys_dumper_tmp45] = value_3_7;
  end
endmodule
