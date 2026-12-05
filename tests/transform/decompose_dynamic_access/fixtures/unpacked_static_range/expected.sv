module top (
  input [3:0] values [0:3],
  input [3:0] replacement [0:1],
  input enable,
  output  logic [3:0] selected [0:1],
  output  logic [3:0] updated [0:3]);



  always @(*)   begin
    logic [3:0] abys_dumper_tmp5 [0:1];
    logic [3:0] abys_dumper_tmp6;
    logic [3:0] abys_dumper_tmp7;
    abys_dumper_tmp5 = values[1'b1 +: 2];
    abys_dumper_tmp6 = abys_dumper_tmp5[1'b0];
    abys_dumper_tmp7 = abys_dumper_tmp5[1'b1];
    selected[0] = abys_dumper_tmp6;
    selected[1] = abys_dumper_tmp7;
  end
  always @(*)   begin
    logic [3:0] abys_dumper_tmp6 [0:3];
    logic [3:0] abys_dumper_tmp7;
      logic [3:0] abys_dumper_tmp9;
      logic [3:0] abys_dumper_tmp10;
      logic [3:0] abys_dumper_tmp12;
      logic [3:0] abys_dumper_tmp14;
    logic [3:0] abys_dumper_tmp17;
    if (enable) begin
      abys_dumper_tmp6 = values;
    end else begin
      abys_dumper_tmp6 = values;
    end
    abys_dumper_tmp7 = abys_dumper_tmp6[1'b0];
      abys_dumper_tmp9 = replacement[1'b0];
      abys_dumper_tmp10 = abys_dumper_tmp6[1'b1];
      abys_dumper_tmp12 = replacement[1'b1];
      abys_dumper_tmp14 = abys_dumper_tmp6[2'b10];
    abys_dumper_tmp17 = abys_dumper_tmp6[2'b11];
    updated[0] = abys_dumper_tmp7;
    if (enable) begin
      updated[1] = abys_dumper_tmp9;
    end else begin
      updated[1] = abys_dumper_tmp10;
    end
    if (enable) begin
      updated[2] = abys_dumper_tmp12;
    end else begin
      updated[2] = abys_dumper_tmp14;
    end
    updated[3] = abys_dumper_tmp17;
  end
endmodule
