module top (
  input [7:0] a,
  output  logic y);



  always @(*)   begin
    logic abys_dumper_tmp5;
    abys_dumper_tmp5 = (^a);
    y = abys_dumper_tmp5;
  end
endmodule
