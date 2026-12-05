module top (
  input [3:0] a,
  output  logic [3:0] quotient,
  output  logic [3:0] remainder);



  always @(*)   begin
    logic [3:0] abys_dumper_tmp6;
    abys_dumper_tmp6 = (a / 4'b11);
    quotient = abys_dumper_tmp6;
  end
  always @(*)   begin
    logic [3:0] abys_dumper_tmp6;
    abys_dumper_tmp6 = (a % 4'b11);
    remainder = abys_dumper_tmp6;
  end
endmodule
