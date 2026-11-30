module top (
  input d,
  output  logic y);


  child u (
    .a(1'bx),
    .b(d),
    .y(y)  );

endmodule

module child (
  input a,
  input b,
  output  logic y);



  always @(*)   begin
    logic abys_dumper_tmp3;
    abys_dumper_tmp3 = (~b);
    y = abys_dumper_tmp3;
  end
endmodule
