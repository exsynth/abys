module top (
  input [3:0] a,
  output  logic y);



  always @(*)   begin
    logic abys_dumper_tmp14;
    abys_dumper_tmp14 = a[2'b11];
    y = abys_dumper_tmp14;
  end
endmodule
