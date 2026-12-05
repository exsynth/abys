module top (
  input a,
  output  logic y);



  always @(*)   begin
    y = a;
  end
endmodule
