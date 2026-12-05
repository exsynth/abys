module top(
  input logic a, b,
  output logic y, z, w
);
  function automatic logic f_abys_variant1(input logic value);
    return value;
  endfunction
  if (1) begin : first
    function automatic logic f(input logic value);
      return ~value;
    endfunction
    assign y = f(a);
  end
  if (1) begin : second
    function automatic logic f(input logic value);
      return ~value;
    endfunction
    assign z = f(b);
  end
  assign w = f_abys_variant1(a);
endmodule
