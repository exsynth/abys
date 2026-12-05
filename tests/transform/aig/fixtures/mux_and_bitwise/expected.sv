module top (
  input select,
  input a,
  input b,
  input c,
  output  logic y,
  output  logic masked);

  logic abys_transformer_tmp0;


  always @(*)   begin
    abys_transformer_tmp0 = 1'bx;
  end
  assign y = ~((~((select & ~((~((a & ~(b))) & ~((~(a) & b)))))) & ~((~(select) & (~(b) & ~(c))))));
  assign masked = (a & abys_transformer_tmp0);
endmodule
