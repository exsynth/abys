module top (
  input a,
  input b,
  output  logic y);



  always @(*)   begin
    logic abys_dumper_tmp6;
    abys_dumper_tmp6 = (a & b);
    y = abys_dumper_tmp6;
  end
endmodule
