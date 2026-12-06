module top (
  input signed [3:0] a,
  input signed [3:0] b,
  output  logic signed [3:0] negated,
  output  logic less_or_equal);



  always @(*)   begin
    logic signed [3:0] abys_dumper_tmp5;
    abys_dumper_tmp5 = (-a);
    negated = abys_dumper_tmp5;
  end
  always @(*)   begin
    logic abys_dumper_tmp6;
    abys_dumper_tmp6 = (a <= b);
    less_or_equal = abys_dumper_tmp6;
  end
endmodule
