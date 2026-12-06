module top(
  input logic [3:0] data [0:1],
  input logic select,
  output logic [3:0] y
);
  function automatic logic [3:0] pick(input logic [3:0] values [0:1]);
    pick = values[select];
  endfunction

  function automatic logic [3:0] invert(input logic [3:0] values [0:1]);
    invert = ~pick(values);
  endfunction

  assign y = invert(data);
endmodule
