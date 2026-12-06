module top (
  input a,
  input [1:0] b,
  output  logic y,
  output  logic [1:0] z,
  output  logic w);


  child first (
    .a(a),
    .y(y)  );
  abys_variant_1_child second (
    .a(b),
    .y(z)  );
  child_abys_variant1 third (
    .a(a),
    .y(w)  );

endmodule

module child (
  input a,
  output  logic y);



  always @(*)   begin
    logic abys_dumper_tmp5;
    abys_dumper_tmp5 = (~a);
    y = abys_dumper_tmp5;
  end
endmodule

module abys_variant_1_child (
  input [1:0] a,
  output  logic [1:0] y);



  always @(*)   begin
    logic [1:0] abys_dumper_tmp5;
    abys_dumper_tmp5 = (~a);
    y = abys_dumper_tmp5;
  end
endmodule

module child_abys_variant1 (
  input a,
  output  logic y);



  always @(*)   begin
    y = a;
  end
endmodule
