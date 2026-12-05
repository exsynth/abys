module top (
  input [7:0] a,
  input enable,
  output  logic [7:0] y);



  always @(*)   begin
    logic [7:0] abys_dumper_tmp6;
    logic [7:0] abys_dumper_tmp7;
    logic [7:0] abys_dumper_tmp8;
    abys_dumper_tmp6 = (~a);
    if (enable) begin
      abys_dumper_tmp7 = abys_dumper_tmp6;
    end else begin
      abys_dumper_tmp7 = a;
    end
    abys_dumper_tmp8 = abys_dumper_tmp7;
    y = abys_dumper_tmp8;
  end
endmodule
