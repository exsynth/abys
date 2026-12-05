module top (
  input [3:0] a,
  output  logic hi,
  output  logic lo);

  logic [3:0] abys_builder_tmp0;
  logic [1:0] abys_builder_tmp1;

  child u_child (
    .a(a),
    .y(abys_builder_tmp0)  );

  always @(*)   begin
    logic [1:0] abys_dumper_tmp5;
    abys_dumper_tmp5 = abys_builder_tmp0;
    abys_builder_tmp1 = abys_dumper_tmp5;
  end
  always @(*)   begin
    logic abys_dumper_tmp6;
    logic abys_dumper_tmp5;
    abys_dumper_tmp6 = abys_builder_tmp0[1'b0];
    abys_dumper_tmp5 = abys_builder_tmp0[1'b1];
    lo = abys_dumper_tmp6;
    hi = abys_dumper_tmp5;
  end
endmodule

module child (
  input [3:0] a,
  output  logic [3:0] y);



  always @(*)   begin
    y = a;
  end
endmodule
