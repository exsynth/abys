module top(input logic [1:0] data, output wire [5:0] y);
  wire [5:0] repeated_data = {3{data}};
  assign y = repeated_data;
endmodule
