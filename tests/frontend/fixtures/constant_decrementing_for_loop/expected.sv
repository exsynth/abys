module top (
  input [3:0] a,
  output  logic [3:0] y);



  always @(*)   begin
    logic abys_dumper_tmp10;
    logic [3:0] abys_dumper_tmp11;
    logic abys_dumper_tmp17;
    logic [3:0] abys_dumper_tmp18;
    logic abys_dumper_tmp24;
    logic [3:0] abys_dumper_tmp25;
    logic abys_dumper_tmp31;
    logic [3:0] abys_dumper_tmp32;
    abys_dumper_tmp10 = a[2'b11];
    abys_dumper_tmp11 = 4'b0;
    abys_dumper_tmp11[2'b11] = abys_dumper_tmp10;
    abys_dumper_tmp17 = a[2'b10];
    abys_dumper_tmp18 = abys_dumper_tmp11;
    abys_dumper_tmp18[2'b10] = abys_dumper_tmp17;
    abys_dumper_tmp24 = a[1'b1];
    abys_dumper_tmp25 = abys_dumper_tmp18;
    abys_dumper_tmp25[1'b1] = abys_dumper_tmp24;
    abys_dumper_tmp31 = a[1'b0];
    abys_dumper_tmp32 = abys_dumper_tmp25;
    abys_dumper_tmp32[1'b0] = abys_dumper_tmp31;
    y = abys_dumper_tmp32;
  end
endmodule
