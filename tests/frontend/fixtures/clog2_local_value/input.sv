module top(
  output logic [31:0] y
);
  always_comb begin
    int depth;
    depth = 9;
    y = $clog2(depth);
  end
endmodule
