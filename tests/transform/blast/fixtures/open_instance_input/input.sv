module child(input logic a, input logic b, output logic y);
  assign y = ~b;
endmodule

module top(input logic d, output logic y);
  child u(.a(), .b(d), .y(y));
endmodule
