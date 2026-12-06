module top (
  input [3:0] a,
  output  logic [3:0] y);



  always @(*)   begin
    logic abys_dumper_tmp12;
    logic [3:0] abys_dumper_tmp13;
    logic abys_dumper_tmp21;
    logic [3:0] abys_dumper_tmp22;
    logic abys_dumper_tmp30;
    logic [3:0] abys_dumper_tmp31;
    logic abys_dumper_tmp39;
    logic [3:0] abys_dumper_tmp40;
    abys_dumper_tmp12 = a[2'b11];
    abys_dumper_tmp13 = 4'b0;
    abys_dumper_tmp13[1'b0] = abys_dumper_tmp12;
    abys_dumper_tmp21 = a[2'b10];
    abys_dumper_tmp22 = abys_dumper_tmp13;
    abys_dumper_tmp22[1'b1] = abys_dumper_tmp21;
    abys_dumper_tmp30 = a[1'b1];
    abys_dumper_tmp31 = abys_dumper_tmp22;
    abys_dumper_tmp31[2'b10] = abys_dumper_tmp30;
    abys_dumper_tmp39 = a[1'b0];
    abys_dumper_tmp40 = abys_dumper_tmp31;
    abys_dumper_tmp40[2'b11] = abys_dumper_tmp39;
    y = abys_dumper_tmp40;
  end
endmodule
