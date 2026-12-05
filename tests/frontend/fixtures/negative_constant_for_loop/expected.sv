module top (
  input [3:0] a,
  output  logic [3:0] y);



  always @(*)   begin
    logic abys_dumper_tmp14;
    logic [3:0] abys_dumper_tmp17;
    logic abys_dumper_tmp25;
    logic [3:0] abys_dumper_tmp28;
    logic abys_dumper_tmp36;
    logic [3:0] abys_dumper_tmp39;
    logic abys_dumper_tmp47;
    logic [3:0] abys_dumper_tmp50;
    abys_dumper_tmp14 = a[1'b0];
    abys_dumper_tmp17 = 4'b0;
    abys_dumper_tmp17[1'b0] = abys_dumper_tmp14;
    abys_dumper_tmp25 = a[1'b1];
    abys_dumper_tmp28 = abys_dumper_tmp17;
    abys_dumper_tmp28[1'b1] = abys_dumper_tmp25;
    abys_dumper_tmp36 = a[2'b10];
    abys_dumper_tmp39 = abys_dumper_tmp28;
    abys_dumper_tmp39[2'b10] = abys_dumper_tmp36;
    abys_dumper_tmp47 = a[2'b11];
    abys_dumper_tmp50 = abys_dumper_tmp39;
    abys_dumper_tmp50[2'b11] = abys_dumper_tmp47;
    y = abys_dumper_tmp50;
  end
endmodule
