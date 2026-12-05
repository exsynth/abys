module top(output logic [7:0] y);
  always_comb begin
    logic [7:0] value;
    value = 8'd6;
    y = value * 8'd7;
  end
endmodule
