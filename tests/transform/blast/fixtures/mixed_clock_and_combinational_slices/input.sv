module top(
  input logic first_clock, second_clock,
  input logic [2:0] data,
  output logic [2:0] q
);
  always @(posedge first_clock)
    q[0] <= data[0];

  always @(posedge second_clock)
    q[1] <= data[1];

  always_comb
    q[2] = data[2];
endmodule
