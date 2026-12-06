module top (
  input [3:0] initial_values [0:2],
  input [3:0] replacement [0:1],
  output  logic [3:0] updated [0:2]);



  always @(*)   begin
    logic [3:0] abys_dumper_tmp5;
    logic [3:0] abys_dumper_tmp6;
    logic [3:0] abys_dumper_tmp8;
    abys_dumper_tmp5 = initial_values[1'b0];
    abys_dumper_tmp6 = initial_values[1'b1];
    abys_dumper_tmp8 = replacement[1'b0];
    updated[0] = abys_dumper_tmp5;
    updated[1] = abys_dumper_tmp6;
    updated[2] = abys_dumper_tmp8;
  end
endmodule
