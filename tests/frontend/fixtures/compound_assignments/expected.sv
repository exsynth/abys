module top (
  input [7:0] a,
  input [2:0] shift,
  output  logic [7:0] y);



  always @(*)   begin
    logic [7:0] abys_dumper_tmp6;
    logic [7:0] abys_dumper_tmp8;
    logic [7:0] abys_dumper_tmp10;
    logic [7:0] abys_dumper_tmp12;
    logic [7:0] abys_dumper_tmp14;
    logic [7:0] abys_dumper_tmp16;
    logic [7:0] abys_dumper_tmp18;
    abys_dumper_tmp6 = (a + 8'b11);
    abys_dumper_tmp8 = (abys_dumper_tmp6 - 8'b1);
    abys_dumper_tmp10 = (abys_dumper_tmp8 & 8'b11111110);
    abys_dumper_tmp12 = (abys_dumper_tmp10 | 8'b10000);
    abys_dumper_tmp14 = (abys_dumper_tmp12 ^ 8'b1010101);
    abys_dumper_tmp16 = (abys_dumper_tmp14 << shift);
    abys_dumper_tmp18 = (abys_dumper_tmp16 >> 32'sb1);
    y = abys_dumper_tmp18;
  end
endmodule
