module top (
  input [3:0] initial_values [0:3],
  input [3:0] replacement,
  input [1:0] index,
  input outer_enable,
  input inner_enable,
  output  logic [3:0] updated [0:3]);



  always @(*)   begin
    logic abys_dumper_tmp6;
    logic abys_dumper_tmp8;
    logic abys_dumper_tmp9;
      logic [3:0] abys_dumper_tmp13 [0:3];
      logic [3:0] abys_dumper_tmp14;
    logic abys_dumper_tmp16;
    logic abys_dumper_tmp17;
      logic [3:0] abys_dumper_tmp18;
    logic abys_dumper_tmp21;
    logic abys_dumper_tmp22;
      logic [3:0] abys_dumper_tmp24;
    logic abys_dumper_tmp27;
    logic abys_dumper_tmp28;
      logic [3:0] abys_dumper_tmp30;
    abys_dumper_tmp6 = (outer_enable & inner_enable);
    abys_dumper_tmp8 = (index == 1'b0);
    abys_dumper_tmp9 = (abys_dumper_tmp6 & abys_dumper_tmp8);
      if (abys_dumper_tmp6) begin
        abys_dumper_tmp13 = initial_values;
      end else begin
        if (outer_enable) begin
          abys_dumper_tmp13 = initial_values;
        end else begin
          abys_dumper_tmp13 = initial_values;
        end
      end
      abys_dumper_tmp14 = abys_dumper_tmp13[1'b0];
    abys_dumper_tmp16 = (index == 1'b1);
    abys_dumper_tmp17 = (abys_dumper_tmp6 & abys_dumper_tmp16);
      abys_dumper_tmp18 = abys_dumper_tmp13[1'b1];
    abys_dumper_tmp21 = (index == 2'b10);
    abys_dumper_tmp22 = (abys_dumper_tmp6 & abys_dumper_tmp21);
      abys_dumper_tmp24 = abys_dumper_tmp13[2'b10];
    abys_dumper_tmp27 = (index == 2'b11);
    abys_dumper_tmp28 = (abys_dumper_tmp6 & abys_dumper_tmp27);
      abys_dumper_tmp30 = abys_dumper_tmp13[2'b11];
    if (abys_dumper_tmp9) begin
      updated[0] = replacement;
    end else begin
      updated[0] = abys_dumper_tmp14;
    end
    if (abys_dumper_tmp17) begin
      updated[1] = replacement;
    end else begin
      updated[1] = abys_dumper_tmp18;
    end
    if (abys_dumper_tmp22) begin
      updated[2] = replacement;
    end else begin
      updated[2] = abys_dumper_tmp24;
    end
    if (abys_dumper_tmp28) begin
      updated[3] = replacement;
    end else begin
      updated[3] = abys_dumper_tmp30;
    end
  end
endmodule
