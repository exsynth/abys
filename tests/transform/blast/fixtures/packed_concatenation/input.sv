module top(input logic [1:0] a, b, output logic [3:0] y);
  assign y = {a, b};
endmodule
