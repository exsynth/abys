module top (
  input [7:0] a,
  input [7:0] b,
  output  logic [15:0] y);



  always @(*)   begin
    logic [15:0] abys_dumper_tmp5;
    logic [15:0] abys_dumper_tmp7;
    logic [15:0] abys_dumper_tmp8;
    abys_dumper_tmp5 = a;
    abys_dumper_tmp7 = b;
    abys_dumper_tmp8 = (abys_dumper_tmp5 * abys_dumper_tmp7);
    y = abys_dumper_tmp8;
  end
endmodule
