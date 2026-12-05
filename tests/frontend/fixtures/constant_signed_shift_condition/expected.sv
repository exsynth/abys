module top (
  input a,
  input b,
  input signed [3:0] data,
  output  logic y,
  output  logic signed [3:0] shifted);



  always @(*)   begin
    logic signed [3:0] abys_dumper_tmp15;
    abys_dumper_tmp15 = ($signed(data) >>> 2'b1);
    shifted = abys_dumper_tmp15;
    y = a;
  end
endmodule
