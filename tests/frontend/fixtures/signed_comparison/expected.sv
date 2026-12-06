module top (
  input signed [7:0] a,
  input signed [7:0] b,
  output  logic y);



  always @(*)   begin
    logic abys_dumper_tmp6;
    abys_dumper_tmp6 = (a < b);
    y = abys_dumper_tmp6;
  end
endmodule
