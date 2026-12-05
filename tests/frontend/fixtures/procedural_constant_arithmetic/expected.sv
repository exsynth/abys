module top (
  input [7:0] a,
  output  logic [3:0] y);



  always @(*)   begin
    logic abys_dumper_tmp13;
    logic [3:0] abys_dumper_tmp16;
    logic abys_dumper_tmp25;
    logic [3:0] abys_dumper_tmp27;
    logic abys_dumper_tmp34;
    logic [3:0] abys_dumper_tmp36;
    logic abys_dumper_tmp37;
    logic [3:0] abys_dumper_tmp39;
    abys_dumper_tmp13 = a[1'b1];
    abys_dumper_tmp16 = y;
    abys_dumper_tmp16[1'b0] = abys_dumper_tmp13;
    abys_dumper_tmp25 = a[3'b101];
    abys_dumper_tmp27 = abys_dumper_tmp16;
    abys_dumper_tmp27[1'b1] = abys_dumper_tmp25;
    abys_dumper_tmp34 = a[1'b1];
    abys_dumper_tmp36 = abys_dumper_tmp27;
    abys_dumper_tmp36[2'b10] = abys_dumper_tmp34;
    abys_dumper_tmp37 = a[2'b11];
    abys_dumper_tmp39 = abys_dumper_tmp36;
    abys_dumper_tmp39[2'b11] = abys_dumper_tmp37;
    y = abys_dumper_tmp39;
  end
endmodule
