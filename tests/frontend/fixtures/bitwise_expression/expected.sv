module top (
  input [7:0] a,
  input [7:0] b,
  input [7:0] c,
  output  logic [7:0] y);



  always @(*)   begin
    logic [7:0] abys_dumper_tmp6;
    logic [7:0] abys_dumper_tmp8;
    abys_dumper_tmp6 = (a & b);
    abys_dumper_tmp8 = (abys_dumper_tmp6 | c);
    y = abys_dumper_tmp8;
  end
endmodule
