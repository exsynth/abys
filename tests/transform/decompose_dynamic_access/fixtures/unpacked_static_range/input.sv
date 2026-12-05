module top(
  input logic [3:0] values[0:3],
  input logic [3:0] replacement[0:1],
  input logic enable,
  output logic [3:0] selected[0:1],
  output logic [3:0] updated[0:3]
);
  assign selected = values[1:2];

  always_comb begin
    updated = values;
    if (enable)
      updated[1:2] = replacement;
  end
endmodule
