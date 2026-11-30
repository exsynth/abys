module top (
  input [1:0] data,
  output  logic [5:0] y);

  logic [5:0] repeated_data;


  always @(*)   begin
    logic [1:0] abys_dumper_tmp3;
    logic [5:0] abys_dumper_tmp4;
    abys_dumper_tmp3 = {data};
    abys_dumper_tmp4 = {abys_dumper_tmp3, abys_dumper_tmp3, abys_dumper_tmp3};
    repeated_data = abys_dumper_tmp4;
  end
  always @(*)   begin
    y = repeated_data;
  end
endmodule
