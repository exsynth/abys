module top (
  input [7:0] a,
  output  logic [7:0] y);


  child u_child (
    .a(a),
    .y(y)  );

endmodule

module child (
  input [7:0] a,
  output  logic [7:0] y);



  always @(*)   begin
    logic [7:0] abys_dumper_tmp5;
    abys_dumper_tmp5 = (~a);
    y = abys_dumper_tmp5;
  end
endmodule
