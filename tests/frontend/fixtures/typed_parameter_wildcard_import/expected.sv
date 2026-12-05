module top (
  input [2:0] a,
  output  logic [2:0] y);


  child u_child (
    .a(a),
    .y(y)  );

endmodule

module child (
  input [2:0] a,
  output  logic [2:0] y);



  always @(*)   begin
    y = a;
  end
endmodule
