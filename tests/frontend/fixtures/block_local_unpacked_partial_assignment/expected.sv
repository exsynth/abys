module top (
  input [3:0] d_i,
  output  logic [3:0] d_o);



  always @(*)   begin
    logic [3:0] abys_dumper_tmp11 [0:1];
    logic [3:0] abys_dumper_tmp13;
    abys_dumper_tmp11[0] = 4'bxxxx;
    abys_dumper_tmp11[1] = 4'bxxxx;
    abys_dumper_tmp11[32'sb0] = d_i;
    abys_dumper_tmp13 = abys_dumper_tmp11[32'sb1];
    d_o = abys_dumper_tmp13;
  end
endmodule
