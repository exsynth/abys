module top (
  input [3:0] a,
  input [3:0] b,
  input select,
  output  logic [3:0] y);



  always @(*)   begin
      logic [3:0] abys_dumper_tmp7;
      logic [3:0] abys_dumper_tmp8;
      logic [3:0] abys_dumper_tmp11;
      logic [3:0] abys_dumper_tmp12;
      abys_dumper_tmp7 = (a ^ 4'b1010);
      abys_dumper_tmp8 = abys_dumper_tmp7;
      abys_dumper_tmp11 = (b ^ 4'b1010);
      abys_dumper_tmp12 = abys_dumper_tmp11;
    if (select) begin
      y = abys_dumper_tmp8;
    end else begin
      y = abys_dumper_tmp12;
    end
  end
endmodule
