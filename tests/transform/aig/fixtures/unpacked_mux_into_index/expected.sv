module top (
  input [1:0] a [0:1],
  input [1:0] b [0:1],
  input select,
  input index,
  output  logic [1:0] y);



  always @(*)   begin
    logic [1:0] abys_dumper_tmp12 [0:1];
    logic [1:0] abys_dumper_tmp14;
    abys_dumper_tmp12[0] = 2'bx;
    abys_dumper_tmp12[1] = 2'bx;
    if (select) begin
      abys_dumper_tmp12 = a;
    end else begin
      abys_dumper_tmp12 = b;
    end
    abys_dumper_tmp14 = abys_dumper_tmp12[index];
    y = abys_dumper_tmp14;
  end
endmodule
