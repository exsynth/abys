module child(input logic a, output wire y, unused);
  assign y = ~a;
  assign unused = a;
endmodule

module top(input logic a, output wire y);
  child u_child(.a(a), .y(y), .unused());
endmodule
