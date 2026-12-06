module top(input logic select, input logic signed [64:0] data, output logic signed [64:0] y);
  localparam logic signed [64:0] NEGATIVE = -65'sh1000000000000000c;
  assign y = select ? NEGATIVE : data;
endmodule
