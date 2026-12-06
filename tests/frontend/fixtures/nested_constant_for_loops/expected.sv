module top (
  input [3:0] a,
  output  logic [3:0] y);



  always @(*)   begin
    logic abys_dumper_tmp14;
    logic [1:0] abys_dumper_tmp13;
    logic [3:0] abys_dumper_tmp16;
    logic abys_dumper_tmp23;
    logic [1:0] abys_dumper_tmp22;
    logic [3:0] abys_dumper_tmp24;
    logic abys_dumper_tmp40;
    logic [1:0] abys_dumper_tmp39;
    logic [3:0] abys_dumper_tmp41;
    logic abys_dumper_tmp48;
    logic [1:0] abys_dumper_tmp47;
    logic [3:0] abys_dumper_tmp49;
    abys_dumper_tmp13 = a[1'b0 +: 2];
    abys_dumper_tmp14 = ((abys_dumper_tmp13 >> (1'b0)) & {1{1'b1}});
    abys_dumper_tmp16 = y;
    abys_dumper_tmp16[1'b0] = abys_dumper_tmp14;
    abys_dumper_tmp22 = a[1'b0 +: 2];
    abys_dumper_tmp23 = ((abys_dumper_tmp22 >> (1'b1)) & {1{1'b1}});
    abys_dumper_tmp24 = abys_dumper_tmp16;
    abys_dumper_tmp24[1'b1] = abys_dumper_tmp23;
    abys_dumper_tmp39 = a[2'b10 +: 2];
    abys_dumper_tmp40 = ((abys_dumper_tmp39 >> (1'b0)) & {1{1'b1}});
    abys_dumper_tmp41 = abys_dumper_tmp24;
    abys_dumper_tmp41[2'b10] = abys_dumper_tmp40;
    abys_dumper_tmp47 = a[2'b10 +: 2];
    abys_dumper_tmp48 = ((abys_dumper_tmp47 >> (1'b1)) & {1{1'b1}});
    abys_dumper_tmp49 = abys_dumper_tmp41;
    abys_dumper_tmp49[2'b11] = abys_dumper_tmp48;
    y = abys_dumper_tmp49;
  end
endmodule
