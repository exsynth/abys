module top (
  input [3:0] a,
  input [3:0] b,
  input select,
  output  logic [3:0] y);

  logic [3:0] abys_transformer_tmp0;


  always @(*)   begin
    abys_transformer_tmp0 = 4'b0;
  end
  assign y = ~((~(({4{select}} & (a & b))) & ~((~({4{select}}) & abys_transformer_tmp0))));
endmodule
