module top (
  input valid,
  input [7:0] a,
  input [7:0] b,
  output  logic y);



  always @(*)   begin
    logic abys_dumper_tmp7;
    logic abys_dumper_tmp8;
    abys_dumper_tmp7 = (a == b);
    abys_dumper_tmp8 = (valid & abys_dumper_tmp7);
    y = abys_dumper_tmp8;
  end
endmodule
