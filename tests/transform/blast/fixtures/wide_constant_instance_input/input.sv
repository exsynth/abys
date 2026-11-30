module child(input logic [79:0] value, input logic select, output logic y);
  assign y = select ^ (^value);
endmodule

module top(input logic select, output logic y);
  child u(.value(80'hf123456789abcdef0123), .select(select), .y(y));
endmodule
