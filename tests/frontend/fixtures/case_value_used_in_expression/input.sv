module top(
  input logic [1:0] select,
  input logic [3:0] a, b,
  output logic [3:0] y
);
  always_comb begin
    logic [3:0] value;
    case (select)
      2'd0, 2'd3: value = a;
      2'd1: value = b;
      default: value = '0;
    endcase
    y = ~value;
  end
endmodule
