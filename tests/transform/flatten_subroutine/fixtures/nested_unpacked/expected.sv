module top (
  input [3:0] data [0:1],
  input select,
  output  logic [3:0] y);



  always @(*)   begin
    logic [3:0] abys_dumper_tmp6;
    logic [3:0] abys_dumper_tmp7;
    logic [3:0] abys_dumper_tmp8;
    logic [3:0] abys_dumper_tmp9;
    abys_dumper_tmp6 = data[select];
    abys_dumper_tmp7 = abys_dumper_tmp6;
    abys_dumper_tmp8 = (~abys_dumper_tmp7);
    abys_dumper_tmp9 = abys_dumper_tmp8;
    y = abys_dumper_tmp9;
  end
endmodule
