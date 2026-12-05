module top(
  input logic [3:0] initial_values[0:2],
  input logic [3:0] replacement[0:1],
  output logic [3:0] updated[0:2]
);
  always_comb begin
    int base;
    base = 2;
    updated = initial_values;
    updated[base +: 2] = replacement;
  end
endmodule
