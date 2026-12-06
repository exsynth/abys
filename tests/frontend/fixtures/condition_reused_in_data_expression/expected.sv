module top (
  input select,
  input [3:0] a,
  input [3:0] b,
  input [3:0] c,
  output  logic [3:0] y);



  always @(*)   begin
      logic [3:0] abys_dumper_tmp7;
      logic [3:0] abys_dumper_tmp9;
      if (select) begin
        abys_dumper_tmp7 = a;
      end else begin
        abys_dumper_tmp7 = b;
      end
      abys_dumper_tmp9 = (abys_dumper_tmp7 ^ c);
    if (select) begin
      y = abys_dumper_tmp9;
    end else begin
      y = b;
    end
  end
endmodule
