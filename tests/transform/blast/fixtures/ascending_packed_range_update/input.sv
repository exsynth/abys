module top(
  input logic [0:7] data,
  input logic [0:2] replacement,
  output logic [0:7] updated,
  output logic [2:0] selected
);
  assign selected = data[2:4];
  always_comb begin
    updated = data;
    updated[2:4] = replacement;
  end
endmodule
