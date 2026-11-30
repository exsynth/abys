module top (
  input [3:0] a,
  input [3:0] b,
  output  logic all_set,
  output  logic any_set,
  output  logic not_all_set,
  output  logic none_set,
  output  logic even_parity,
  output  logic different,
  output  logic greater,
  output  logic either_nonzero,
  output  logic [3:0] unary_plus);



  always @(*)   begin
    logic abys_dumper_tmp3;
    abys_dumper_tmp3 = (&a);
    all_set = abys_dumper_tmp3;
  end
  always @(*)   begin
    logic abys_dumper_tmp3;
    abys_dumper_tmp3 = (|a);
    any_set = abys_dumper_tmp3;
  end
  always @(*)   begin
    logic abys_dumper_tmp3;
    logic abys_dumper_tmp4;
    abys_dumper_tmp3 = (&a);
    abys_dumper_tmp4 = (!abys_dumper_tmp3);
    not_all_set = abys_dumper_tmp4;
  end
  always @(*)   begin
    logic abys_dumper_tmp3;
    logic abys_dumper_tmp4;
    abys_dumper_tmp3 = (|a);
    abys_dumper_tmp4 = (!abys_dumper_tmp3);
    none_set = abys_dumper_tmp4;
  end
  always @(*)   begin
    logic abys_dumper_tmp3;
    logic abys_dumper_tmp4;
    abys_dumper_tmp3 = (^a);
    abys_dumper_tmp4 = (!abys_dumper_tmp3);
    even_parity = abys_dumper_tmp4;
  end
  always @(*)   begin
    logic abys_dumper_tmp4;
    logic abys_dumper_tmp5;
    abys_dumper_tmp4 = (a == b);
    abys_dumper_tmp5 = (!abys_dumper_tmp4);
    different = abys_dumper_tmp5;
  end
  always @(*)   begin
    logic abys_dumper_tmp4;
    abys_dumper_tmp4 = (b < a);
    greater = abys_dumper_tmp4;
  end
  always @(*)   begin
    logic abys_dumper_tmp5;
    logic abys_dumper_tmp6;
    logic abys_dumper_tmp4;
    abys_dumper_tmp5 = (|a);
    abys_dumper_tmp6 = (|b);
    abys_dumper_tmp4 = (abys_dumper_tmp5 | abys_dumper_tmp6);
    either_nonzero = abys_dumper_tmp4;
  end
  always @(*)   begin
    unary_plus = a;
  end
endmodule
