module top (
  input [1:0] data,
  output  logic [5:0] y);

  logic [5:0] repeated_data;


  always @(*)   begin
    logic [1:0] abys_dumper_tmp5;
    logic [5:0] abys_dumper_tmp6;
    abys_dumper_tmp5 = {data};
    abys_dumper_tmp6 = {abys_dumper_tmp5, abys_dumper_tmp5, abys_dumper_tmp5};
    repeated_data = abys_dumper_tmp6;
  end
  always @(*)   begin
    y = repeated_data;
  end
endmodule
