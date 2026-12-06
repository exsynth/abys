module child(input logic [3:0] a, output wire [3:0] y);
  assign y = a;
endmodule

module top(input logic [3:0] a, output wire hi, lo);
  child u_child(.a(a), .y({hi, lo}));
endmodule
