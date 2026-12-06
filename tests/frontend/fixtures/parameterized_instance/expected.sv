module top (
  input [3:0] a,
  output  logic [3:0] y);


  child u_child (
    .a(a),
    .y(y)  );

endmodule

module child (
  input [3:0] a,
  output  logic [3:0] y);



  always @(*)   begin
    logic [3:0] abys_dumper_tmp5;
    logic [3:0] abys_dumper_tmp6;
    abys_dumper_tmp5 = 1'b1;
    abys_dumper_tmp6 = (a + abys_dumper_tmp5);
    y = abys_dumper_tmp6;
  end
endmodule
