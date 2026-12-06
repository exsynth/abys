module top (
  input [2:0] a,
  output  logic [1:0] y);

  logic signed [2:0] abys_builder_tmp0;

  child u_child (
    .a(a),
    .y(abys_builder_tmp0)  );

  always @(*)   begin
    logic [1:0] abys_dumper_tmp5;
    abys_dumper_tmp5 = abys_builder_tmp0;
    y = abys_dumper_tmp5;
  end
endmodule

module child (
  input [2:0] a,
  output  logic signed [2:0] y);



  always @(*)   begin
    logic signed [2:0] abys_dumper_tmp5;
    abys_dumper_tmp5 = a;
    y = abys_dumper_tmp5;
  end
endmodule
