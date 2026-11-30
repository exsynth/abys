module top (
  input signed [7:0] a,
  input [3:0] b,
  output  logic signed [8:0] y);



  always @(*)   begin
    logic [7:0] abys_dumper_tmp5;
    logic [8:0] abys_dumper_tmp6;
    logic [8:0] abys_dumper_tmp8;
    logic [8:0] abys_dumper_tmp9;
    logic signed [8:0] abys_dumper_tmp10;
    abys_dumper_tmp5 = a;
    abys_dumper_tmp6 = abys_dumper_tmp5;
    abys_dumper_tmp8 = b;
    abys_dumper_tmp9 = (abys_dumper_tmp6 + abys_dumper_tmp8);
    abys_dumper_tmp10 = abys_dumper_tmp9;
    y = abys_dumper_tmp10;
  end
endmodule
