module top (
  input [3:0] a,
  input [3:0] b,
  output  logic [3:0] y);



  always @(*)   begin
    logic abys_dumper_tmp9;
    logic abys_dumper_tmp11;
    logic abys_dumper_tmp12;
    logic [3:0] abys_dumper_tmp14;
    logic abys_dumper_tmp20;
    logic abys_dumper_tmp21;
    logic abys_dumper_tmp22;
    logic [3:0] abys_dumper_tmp23;
    logic abys_dumper_tmp29;
    logic abys_dumper_tmp30;
    logic abys_dumper_tmp31;
    logic [3:0] abys_dumper_tmp32;
    logic abys_dumper_tmp38;
    logic abys_dumper_tmp39;
    logic abys_dumper_tmp40;
    logic [3:0] abys_dumper_tmp41;
    abys_dumper_tmp9 = a[1'b0];
    abys_dumper_tmp11 = b[1'b0];
    abys_dumper_tmp12 = (abys_dumper_tmp9 & abys_dumper_tmp11);
    abys_dumper_tmp14 = y;
    abys_dumper_tmp14[1'b0] = abys_dumper_tmp12;
    abys_dumper_tmp20 = a[1'b1];
    abys_dumper_tmp21 = b[1'b1];
    abys_dumper_tmp22 = (abys_dumper_tmp20 & abys_dumper_tmp21);
    abys_dumper_tmp23 = abys_dumper_tmp14;
    abys_dumper_tmp23[1'b1] = abys_dumper_tmp22;
    abys_dumper_tmp29 = a[2'b10];
    abys_dumper_tmp30 = b[2'b10];
    abys_dumper_tmp31 = (abys_dumper_tmp29 & abys_dumper_tmp30);
    abys_dumper_tmp32 = abys_dumper_tmp23;
    abys_dumper_tmp32[2'b10] = abys_dumper_tmp31;
    abys_dumper_tmp38 = a[2'b11];
    abys_dumper_tmp39 = b[2'b11];
    abys_dumper_tmp40 = (abys_dumper_tmp38 & abys_dumper_tmp39);
    abys_dumper_tmp41 = abys_dumper_tmp32;
    abys_dumper_tmp41[2'b11] = abys_dumper_tmp40;
    y = abys_dumper_tmp41;
  end
endmodule
