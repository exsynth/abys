module top (
  input select,
  output  logic result);

  logic generated_value;


  always @(*)   begin
    logic abys_dumper_tmp6;
    abys_dumper_tmp6 = (select & generated_value);
    result = abys_dumper_tmp6;
  end
  always @(*)   begin
    generated_value = 1'b0;
  end
endmodule
