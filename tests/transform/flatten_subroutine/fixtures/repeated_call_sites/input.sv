module top(
  input logic [3:0] a, b,
  input logic select,
  output logic [3:0] y
);
  function automatic logic [3:0] mix(input logic [3:0] value);
    mix = value ^ 4'b1010;
  endfunction

  assign y = select ? mix(a) : mix(b);
endmodule
