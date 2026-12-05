module top(
  input logic [3:0] a,
  output logic [3:0] y
);
  always_comb begin
    int i;
    y = '0;
    for (i = 0; i < 4; i = i + 1) begin
      y[i] = a[3 - i];
    end
  end
endmodule
