module top (
  input [7:0] base,
  output  logic [7:0] y);



  always @(*)   begin
    logic [7:0] abys_dumper_tmp6;
    abys_dumper_tmp6 = (base ** 8'b10);
    y = abys_dumper_tmp6;
  end
endmodule
