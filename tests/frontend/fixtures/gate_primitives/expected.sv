module top (
  input a,
  input b,
  input c,
  output  logic buf_copy,
  output  logic buf_other_copy,
  output  logic inverted,
  output  logic all_high,
  output  logic any_low,
  output  logic any_high,
  output  logic all_low,
  output  logic odd,
  output  logic even);



  always @(*)   begin
    buf_other_copy = a;
    buf_copy = a;
  end
  always @(*)   begin
    logic abys_dumper_tmp3;
    abys_dumper_tmp3 = (~b);
    inverted = abys_dumper_tmp3;
  end
  always @(*)   begin
    logic abys_dumper_tmp5;
    abys_dumper_tmp5 = (a & b & c);
    all_high = abys_dumper_tmp5;
  end
  always @(*)   begin
    logic abys_dumper_tmp5;
    logic abys_dumper_tmp6;
    abys_dumper_tmp5 = (a & b & c);
    abys_dumper_tmp6 = (~abys_dumper_tmp5);
    any_low = abys_dumper_tmp6;
  end
  always @(*)   begin
    logic abys_dumper_tmp5;
    abys_dumper_tmp5 = (a | b | c);
    any_high = abys_dumper_tmp5;
  end
  always @(*)   begin
    logic abys_dumper_tmp5;
    logic abys_dumper_tmp6;
    abys_dumper_tmp5 = (a | b | c);
    abys_dumper_tmp6 = (~abys_dumper_tmp5);
    all_low = abys_dumper_tmp6;
  end
  always @(*)   begin
    logic abys_dumper_tmp5;
    abys_dumper_tmp5 = (a ^ b ^ c);
    odd = abys_dumper_tmp5;
  end
  always @(*)   begin
    logic abys_dumper_tmp5;
    logic abys_dumper_tmp6;
    abys_dumper_tmp5 = (a ^ b ^ c);
    abys_dumper_tmp6 = (~abys_dumper_tmp5);
    even = abys_dumper_tmp6;
  end
endmodule
