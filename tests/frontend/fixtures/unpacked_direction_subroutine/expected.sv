module top (
  input [7:0] value_0_2,
  input [7:0] value_0_3,
  input [7:0] value_1_2,
  input [7:0] value_1_3,
  output  logic [31:0] result);

  logic [7:0] actual [0:1] [0:1];

function automatic [31:0] collect (
  input [7:0] formal [0:1] [0:1]
);
  begin
    logic [7:0] abys_dumper_tmp7 [0:1];
    logic signed [32:0] abys_dumper_tmp9;
    logic signed [32:0] abys_dumper_tmp11;
    logic [7:0] abys_dumper_tmp12;
    logic [7:0] abys_dumper_tmp14 [0:1];
    logic signed [32:0] abys_dumper_tmp16;
    logic signed [32:0] abys_dumper_tmp18;
    logic [7:0] abys_dumper_tmp19;
    logic [7:0] abys_dumper_tmp21 [0:1];
    logic signed [32:0] abys_dumper_tmp23;
    logic signed [32:0] abys_dumper_tmp25;
    logic [7:0] abys_dumper_tmp26;
    logic [7:0] abys_dumper_tmp28 [0:1];
    logic signed [32:0] abys_dumper_tmp30;
    logic signed [32:0] abys_dumper_tmp32;
    logic [7:0] abys_dumper_tmp33;
    logic [31:0] abys_dumper_tmp34;
    abys_dumper_tmp7 = formal[32'sb0];
    abys_dumper_tmp9 = 32'sb10;
    abys_dumper_tmp11 = (abys_dumper_tmp9 - 33'sb10);
    abys_dumper_tmp12 = abys_dumper_tmp7[abys_dumper_tmp11];
    abys_dumper_tmp14 = formal[32'sb0];
    abys_dumper_tmp16 = 32'sb11;
    abys_dumper_tmp18 = (abys_dumper_tmp16 - 33'sb10);
    abys_dumper_tmp19 = abys_dumper_tmp14[abys_dumper_tmp18];
    abys_dumper_tmp21 = formal[32'sb1];
    abys_dumper_tmp23 = 32'sb10;
    abys_dumper_tmp25 = (abys_dumper_tmp23 - 33'sb10);
    abys_dumper_tmp26 = abys_dumper_tmp21[abys_dumper_tmp25];
    abys_dumper_tmp28 = formal[32'sb1];
    abys_dumper_tmp30 = 32'sb11;
    abys_dumper_tmp32 = (abys_dumper_tmp30 - 33'sb10);
    abys_dumper_tmp33 = abys_dumper_tmp28[abys_dumper_tmp32];
    abys_dumper_tmp34 = {abys_dumper_tmp12, abys_dumper_tmp19, abys_dumper_tmp26, abys_dumper_tmp33};
    collect = abys_dumper_tmp34;
  end
endfunction


  always @(*)   begin
    logic [31:0] abys_dumper_tmp47;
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
    logic [7:0] abys_dumper_tmp46 [0:1] [0:1];
    abys_dumper_tmp40 = actual;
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
    abys_dumper_tmp44 = abys_dumper_tmp41[1'b1];
    abys_dumper_tmp45[0] = abys_dumper_tmp44[1];
    abys_dumper_tmp45[1] = abys_dumper_tmp44[0];
    abys_dumper_tmp46 = '{abys_dumper_tmp43, abys_dumper_tmp45};
    abys_dumper_tmp47 = collect(abys_dumper_tmp46);
    result = abys_dumper_tmp47;
    actual[32'sb0][abys_dumper_tmp8] = value_0_2;
    actual[32'sb0][abys_dumper_tmp18] = value_0_3;
    actual[32'sb1][abys_dumper_tmp27] = value_1_2;
    actual[32'sb1][abys_dumper_tmp36] = value_1_3;
  end
endmodule
