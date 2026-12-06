module top (
  input a,
  input b,
  output  logic [3:0] y);



  always @(*)   begin
    logic [3:0] abys_dumper_tmp10;
    logic [3:0] abys_dumper_tmp14;
    logic [3:0] abys_dumper_tmp17;
    logic [3:0] abys_dumper_tmp24;
    abys_dumper_tmp10 = y;
    abys_dumper_tmp10[1'b0] = b;
    abys_dumper_tmp14 = abys_dumper_tmp10;
    abys_dumper_tmp14[1'b1] = a;
    abys_dumper_tmp17 = abys_dumper_tmp14;
    abys_dumper_tmp17[2'b10] = a;
    abys_dumper_tmp24 = abys_dumper_tmp17;
    abys_dumper_tmp24[2'b11] = a;
    y = abys_dumper_tmp24;
  end
endmodule
