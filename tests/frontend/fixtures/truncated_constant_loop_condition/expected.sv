module top (
  output  logic [15:0] y_o);



  always @(*)   begin
    logic [15:0] abys_dumper_tmp21;
    logic [15:0] abys_dumper_tmp38;
    logic [15:0] abys_dumper_tmp55;
    logic [15:0] abys_dumper_tmp72;
    logic [15:0] abys_dumper_tmp89;
    logic [15:0] abys_dumper_tmp106;
    logic [15:0] abys_dumper_tmp123;
    logic [15:0] abys_dumper_tmp140;
    abys_dumper_tmp21 = 16'b0;
    abys_dumper_tmp21[1'b1] = 1'b1;
    abys_dumper_tmp38 = abys_dumper_tmp21;
    abys_dumper_tmp38[2'b11] = 1'b1;
    abys_dumper_tmp55 = abys_dumper_tmp38;
    abys_dumper_tmp55[3'b101] = 1'b1;
    abys_dumper_tmp72 = abys_dumper_tmp55;
    abys_dumper_tmp72[3'b111] = 1'b1;
    abys_dumper_tmp89 = abys_dumper_tmp72;
    abys_dumper_tmp89[4'b1001] = 1'b1;
    abys_dumper_tmp106 = abys_dumper_tmp89;
    abys_dumper_tmp106[4'b1011] = 1'b1;
    abys_dumper_tmp123 = abys_dumper_tmp106;
    abys_dumper_tmp123[4'b1101] = 1'b1;
    abys_dumper_tmp140 = abys_dumper_tmp123;
    abys_dumper_tmp140[4'b1111] = 1'b1;
    y_o = abys_dumper_tmp140;
  end
endmodule
