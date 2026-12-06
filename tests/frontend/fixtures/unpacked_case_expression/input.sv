module top(
  input logic [1:0] sel,
  input logic index,
  input logic [3:0] a[0:1], b[0:1],
  output logic [3:0] y
);
  always_comb begin
    logic [3:0] selected[0:1];
    case (sel)
      2'd0, 2'd1: selected = a;
      default: selected = b;
    endcase
    y = selected[index];
  end
endmodule
