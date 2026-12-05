module top (
  input [3:0] upper,
  input [3:0] lower,
  output  logic [7:0] y);



  always @(*)   begin
    logic [7:0] abys_dumper_tmp6;
    abys_dumper_tmp6 = {upper, lower};
    y = abys_dumper_tmp6;
  end
endmodule
