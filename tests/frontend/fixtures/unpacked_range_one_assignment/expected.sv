module top (
  input [7:0] values [0:0],
  output  logic [7:0] result);

  logic [7:0] updated [0:0];


  always @(*)   begin
    logic [7:0] abys_dumper_tmp11 [0:0];
    logic signed [32:0] abys_dumper_tmp8;
    logic [7:0] abys_dumper_tmp13;
    abys_dumper_tmp11 = updated;
    abys_dumper_tmp8 = 32'sb0;
    abys_dumper_tmp11[abys_dumper_tmp8 +: 1'b1] = values;
    abys_dumper_tmp13 = abys_dumper_tmp11[32'sb0];
    result = abys_dumper_tmp13;
    updated[abys_dumper_tmp8 +: 1'b1] = values;
  end
endmodule
