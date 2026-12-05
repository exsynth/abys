module top (
  input [7:0] data,
  input row,
  input column,
  output  logic [1:0] selected);



  always @(*)   begin
    logic abys_dumper_tmp21;
    logic abys_dumper_tmp7;
    logic abys_dumper_tmp8;
    logic abys_dumper_tmp9;
    logic abys_dumper_tmp10;
    logic abys_dumper_tmp11;
    logic abys_dumper_tmp12;
    logic abys_dumper_tmp13;
    logic abys_dumper_tmp14;
    logic abys_dumper_tmp15;
    logic abys_dumper_tmp16;
    logic abys_dumper_tmp17;
    logic abys_dumper_tmp18;
    logic [3:0] abys_dumper_tmp19;
    logic [3:0] abys_dumper_tmp20;
    logic abys_dumper_tmp22;
    logic abys_dumper_tmp23;
    logic abys_dumper_tmp24;
    logic abys_dumper_tmp25;
    logic abys_dumper_tmp26;
    logic [1:0] abys_dumper_tmp27;
    logic [1:0] abys_dumper_tmp28;
    abys_dumper_tmp7 = data[2'b11];
    abys_dumper_tmp8 = data[3'b111];
    if (row) begin
      abys_dumper_tmp9 = abys_dumper_tmp7;
    end else begin
      abys_dumper_tmp9 = abys_dumper_tmp8;
    end
    abys_dumper_tmp10 = data[2'b10];
    abys_dumper_tmp11 = data[3'b110];
    if (row) begin
      abys_dumper_tmp12 = abys_dumper_tmp10;
    end else begin
      abys_dumper_tmp12 = abys_dumper_tmp11;
    end
    abys_dumper_tmp13 = data[1'b1];
    abys_dumper_tmp14 = data[3'b101];
    if (row) begin
      abys_dumper_tmp15 = abys_dumper_tmp13;
    end else begin
      abys_dumper_tmp15 = abys_dumper_tmp14;
    end
    abys_dumper_tmp16 = data[1'b0];
    abys_dumper_tmp17 = data[3'b100];
    if (row) begin
      abys_dumper_tmp18 = abys_dumper_tmp16;
    end else begin
      abys_dumper_tmp18 = abys_dumper_tmp17;
    end
    abys_dumper_tmp19 = {abys_dumper_tmp9, abys_dumper_tmp12, abys_dumper_tmp15, abys_dumper_tmp18};
    abys_dumper_tmp20 = abys_dumper_tmp19;
    abys_dumper_tmp21 = ((abys_dumper_tmp20 >> (2'b11)) & {1{1'b1}});
    abys_dumper_tmp22 = ((abys_dumper_tmp20 >> (1'b1)) & {1{1'b1}});
    if (column) begin
      abys_dumper_tmp23 = abys_dumper_tmp21;
    end else begin
      abys_dumper_tmp23 = abys_dumper_tmp22;
    end
    abys_dumper_tmp24 = ((abys_dumper_tmp20 >> (2'b10)) & {1{1'b1}});
    abys_dumper_tmp25 = ((abys_dumper_tmp20 >> (1'b0)) & {1{1'b1}});
    if (column) begin
      abys_dumper_tmp26 = abys_dumper_tmp24;
    end else begin
      abys_dumper_tmp26 = abys_dumper_tmp25;
    end
    abys_dumper_tmp27 = {abys_dumper_tmp23, abys_dumper_tmp26};
    abys_dumper_tmp28 = abys_dumper_tmp27;
    selected = abys_dumper_tmp28;
  end
endmodule
