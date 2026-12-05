module top (
  input clk,
  input [3:0] a,
  input [3:0] b,
  output  logic [3:0] q,
  output  logic [3:0] previous);



  always @(posedge clk) begin
    begin
      previous <= q;
    end
  end
  always @(posedge clk) begin
    begin
      logic [1:0] abys_dumper_tmp7;
      logic [3:0] abys_dumper_tmp8;
      abys_dumper_tmp7 = b[1'b1 +: 2];
      abys_dumper_tmp8 = a;
      abys_dumper_tmp8[1'b1 +: 2'b10] = abys_dumper_tmp7;
      q <= abys_dumper_tmp8;
    end
  end
endmodule
