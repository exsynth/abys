module top(
  input logic [3:0] values[0:3],
  input logic [3:0] replacement,
  input logic [1:0] select, index,
  output logic [3:0] updated[0:3]
);
  always_comb begin
    updated = values;
    case (select)
      2'd0: updated[index] = replacement;
      2'd1: updated[1] = replacement;
      default: updated[3] = replacement;
    endcase
  end
endmodule
