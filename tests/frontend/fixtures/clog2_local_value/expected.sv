module top (
  output  logic [31:0] y);



  always @(*)   begin
    logic [31:0] abys_dumper_tmp7;
    abys_dumper_tmp7 = 32'sb100;
    y = abys_dumper_tmp7;
  end
endmodule
