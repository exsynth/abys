module abys_child(
  input  logic \abys_a.in ,
  output logic abys_y
);
  function automatic logic abys_pass(input logic abys_value);
    return abys_value;
  endfunction

  assign abys_y = abys_pass(\abys_a.in );
endmodule

module top(
  input  logic a,
  output logic y,
  output logic z
);
  logic abys_builder_tmp0;
  logic abys_abys_builder_tmp0;

  assign abys_builder_tmp0 = a;
  assign abys_abys_builder_tmp0 = abys_builder_tmp0;
  assign z = abys_abys_builder_tmp0;

  abys_child abys_u_child(.\abys_a.in (~a), .abys_y(y));
endmodule
