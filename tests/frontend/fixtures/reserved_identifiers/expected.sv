module top (
  input a,
  output  logic y,
  output  logic z);

  logic abys_abys_builder_tmp0;
  logic abys_abys_abys_builder_tmp0;
  logic abys_builder_tmp0;

  abys_abys_child abys_abys_u_child (
    .\abys_abys_a.in (abys_builder_tmp0),
    .abys_abys_y(y)  );

  always @(*)   begin
    abys_abys_builder_tmp0 = a;
  end
  always @(*)   begin
    abys_abys_abys_builder_tmp0 = abys_abys_builder_tmp0;
  end
  always @(*)   begin
    z = abys_abys_abys_builder_tmp0;
  end
  always @(*)   begin
    logic abys_dumper_tmp5;
    abys_dumper_tmp5 = (~a);
    abys_builder_tmp0 = abys_dumper_tmp5;
  end
endmodule

module abys_abys_child (
  input \abys_abys_a.in ,
  output  logic abys_abys_y);


function automatic abys_abys_pass (
  input abys_abys_value
);
  begin
    abys_abys_pass = abys_abys_value;
  end
endfunction


  always @(*)   begin
    logic abys_dumper_tmp5;
    abys_dumper_tmp5 = abys_abys_pass(\abys_abys_a.in );
    abys_abys_y = abys_dumper_tmp5;
  end
endmodule
