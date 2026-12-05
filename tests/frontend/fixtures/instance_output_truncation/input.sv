module child(input logic [2:0] a, output wire signed [2:0] y);
  assign y = a;
endmodule

module top(input logic [2:0] a, output wire [1:0] y);
  child u_child(.a(a), .y(y));
endmodule
