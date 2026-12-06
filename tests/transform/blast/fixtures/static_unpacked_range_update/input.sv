module top(
  input logic [3:0] values[0:3],
  input logic [3:0] replacement[0:1],
  output logic [3:0] updated[0:3]
);
  always_comb begin
    updated = values;
    updated[1:2] = replacement;
  end
endmodule
