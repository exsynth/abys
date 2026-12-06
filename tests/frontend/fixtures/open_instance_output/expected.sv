module top (
  input a,
  output  logic y);


  child u_child (
    .a(a),
    .y(y),
    .unused()  );

endmodule

module child (
  input a,
  output  logic y,
  output  logic unused);



  always @(*)   begin
    logic abys_dumper_tmp5;
    abys_dumper_tmp5 = (~a);
    y = abys_dumper_tmp5;
  end
  always @(*)   begin
    unused = a;
  end
endmodule
