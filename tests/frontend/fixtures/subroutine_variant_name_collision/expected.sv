module top (
  input a,
  input b,
  output  logic y,
  output  logic z,
  output  logic w);


function automatic f_abys_variant1 (
  input value
);
  begin
    f_abys_variant1 = value;
  end
endfunction

function automatic f (
  input value
);
  begin
    logic abys_dumper_tmp5;
    abys_dumper_tmp5 = (~value);
    f = abys_dumper_tmp5;
  end
endfunction

function automatic abys_variant_1_f (
  input value
);
  begin
    logic abys_dumper_tmp5;
    abys_dumper_tmp5 = (~value);
    abys_variant_1_f = abys_dumper_tmp5;
  end
endfunction


  always @(*)   begin
    logic abys_dumper_tmp5;
    abys_dumper_tmp5 = f(a);
    y = abys_dumper_tmp5;
  end
  always @(*)   begin
    logic abys_dumper_tmp5;
    abys_dumper_tmp5 = abys_variant_1_f(b);
    z = abys_dumper_tmp5;
  end
  always @(*)   begin
    logic abys_dumper_tmp5;
    abys_dumper_tmp5 = f_abys_variant1(a);
    w = abys_dumper_tmp5;
  end
endmodule
