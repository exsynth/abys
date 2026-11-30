module top(input logic select, input logic [3:0] data, output logic [3:0] y);
  assign y = select ? 4'b1xz0 : data;
endmodule
