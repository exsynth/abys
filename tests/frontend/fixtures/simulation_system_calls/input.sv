module top(
  input logic a,
  output logic y
);
  always_comb begin
    $display("input = %b", a);
    y = a;
  end
endmodule
