module top (
  output  logic [15:0] y);



  always @(*)   begin
    y = 16'b100000101000010;
  end
endmodule
