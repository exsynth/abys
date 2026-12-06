module top (
  input select,
  input [3:0] a,
  input [3:0] b,
  input [3:0] c,
  output  logic [3:0] y);



  always @(*)   begin
      logic [3:0] abys_dumper_tmp8;
      logic [3:0] abys_dumper_tmp10;
      if (select) begin
        abys_dumper_tmp8 = a;
      end else begin
        abys_dumper_tmp8 = b;
      end
      abys_dumper_tmp10 = (abys_dumper_tmp8 + 4'b1);
    if (select) begin
      y = abys_dumper_tmp10;
    end else begin
      y = c;
    end
  end
endmodule
