module top(input logic [3:0] a, output logic [3:0] quotient, remainder);
  assign quotient = a / 4'd3;
  assign remainder = a % 4'd3;
endmodule
