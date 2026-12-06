module top(
  input logic a,
  output logic y
);
  task report_value(input logic value);
    $display("%b", value);
  endtask

  initial report_value(a);
  final $display("%b", y);
  assign y = a;
endmodule
