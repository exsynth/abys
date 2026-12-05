module top (
  input [3:0] a,
  input [3:0] b,
  input select,
  output  logic [3:0] y);

  logic abys_transformer_tmp0;
  logic abys_transformer_tmp1;
  logic abys_transformer_tmp2;
  logic abys_transformer_tmp3;
  logic abys_transformer_tmp4;
  logic abys_transformer_tmp5;
  logic abys_transformer_tmp6;
  logic abys_transformer_tmp7;
  logic abys_transformer_tmp8;
  logic abys_transformer_tmp9;
  logic abys_transformer_tmp10;
  logic abys_transformer_tmp11;
  logic abys_transformer_tmp12;
  logic abys_transformer_tmp13;
  logic abys_transformer_tmp14;
  logic abys_transformer_tmp15;


  always @(*)   begin
    logic abys_dumper_tmp5;
    logic abys_dumper_tmp6;
    logic abys_dumper_tmp7;
    logic abys_dumper_tmp8;
    logic abys_dumper_tmp10;
    logic abys_dumper_tmp11;
    logic abys_dumper_tmp12;
    logic abys_dumper_tmp13;
    logic abys_dumper_tmp15;
    logic abys_dumper_tmp16;
    logic abys_dumper_tmp17;
    logic abys_dumper_tmp18;
    abys_dumper_tmp5 = a[1'b0];
    abys_dumper_tmp6 = a[1'b1];
    abys_dumper_tmp7 = a[2'b10];
    abys_dumper_tmp8 = a[2'b11];
    abys_dumper_tmp10 = b[1'b0];
    abys_dumper_tmp11 = b[1'b1];
    abys_dumper_tmp12 = b[2'b10];
    abys_dumper_tmp13 = b[2'b11];
    abys_dumper_tmp15 = ((4'b0 >> (1'b0)) & {1{1'b1}});
    abys_dumper_tmp16 = ((4'b0 >> (1'b1)) & {1{1'b1}});
    abys_dumper_tmp17 = ((4'b0 >> (2'b10)) & {1{1'b1}});
    abys_dumper_tmp18 = ((4'b0 >> (2'b11)) & {1{1'b1}});
    abys_transformer_tmp0 = abys_dumper_tmp5;
    abys_transformer_tmp1 = abys_dumper_tmp6;
    abys_transformer_tmp2 = abys_dumper_tmp7;
    abys_transformer_tmp3 = abys_dumper_tmp8;
    abys_transformer_tmp4 = abys_dumper_tmp10;
    abys_transformer_tmp5 = abys_dumper_tmp11;
    abys_transformer_tmp6 = abys_dumper_tmp12;
    abys_transformer_tmp7 = abys_dumper_tmp13;
    abys_transformer_tmp8 = abys_dumper_tmp15;
    abys_transformer_tmp9 = abys_dumper_tmp16;
    abys_transformer_tmp10 = abys_dumper_tmp17;
    abys_transformer_tmp11 = abys_dumper_tmp18;
  end
  assign abys_transformer_tmp12 = ~((~((select & (abys_transformer_tmp0 & abys_transformer_tmp4))) & ~((~(select) & abys_transformer_tmp8))));
  assign abys_transformer_tmp13 = ~((~((select & (abys_transformer_tmp1 & abys_transformer_tmp5))) & ~((~(select) & abys_transformer_tmp9))));
  assign abys_transformer_tmp14 = ~((~((select & (abys_transformer_tmp2 & abys_transformer_tmp6))) & ~((~(select) & abys_transformer_tmp10))));
  assign abys_transformer_tmp15 = ~((~((select & (abys_transformer_tmp3 & abys_transformer_tmp7))) & ~((~(select) & abys_transformer_tmp11))));
  always @(*) begin
    y = {abys_transformer_tmp15, abys_transformer_tmp14, abys_transformer_tmp13, abys_transformer_tmp12};
  end
endmodule
