module top(
  input logic [3:0] initial_values[0:3],
  input logic [3:0] replacement,
  input logic [1:0] index,
  input logic outer_enable, inner_enable,
  output logic [3:0] updated[0:3]
);
  always_comb begin
    updated = initial_values;
    if (outer_enable) begin
      if (inner_enable)
        updated[index] = replacement;
    end
  end
endmodule
