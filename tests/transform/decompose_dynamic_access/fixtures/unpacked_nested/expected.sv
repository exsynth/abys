module top (
  input [7:0] values [0:2] [0:2],
  input [1:0] index,
  input [1:0] inner_index,
  input [7:0] update [0:2],
  input [7:0] update_element,
  output  logic [7:0] selected [0:2],
  output  logic [7:0] updated [0:2] [0:2],
  output  logic [7:0] updated_nested [0:2] [0:2]);



  always @(*)   begin
    logic abys_dumper_tmp5;
      logic abys_dumper_tmp7;
        logic [7:0] abys_dumper_tmp10 [0:2];
        logic [7:0] abys_dumper_tmp11;
      logic abys_dumper_tmp13;
        logic [7:0] abys_dumper_tmp14;
      logic abys_dumper_tmp17;
        logic [7:0] abys_dumper_tmp19;
    logic abys_dumper_tmp23;
      logic abys_dumper_tmp24;
        logic [7:0] abys_dumper_tmp25 [0:2];
        logic [7:0] abys_dumper_tmp26;
      logic abys_dumper_tmp28;
        logic [7:0] abys_dumper_tmp29;
      logic abys_dumper_tmp32;
        logic [7:0] abys_dumper_tmp34;
    logic abys_dumper_tmp39;
      logic abys_dumper_tmp40;
        logic [7:0] abys_dumper_tmp42 [0:2];
        logic [7:0] abys_dumper_tmp43;
      logic abys_dumper_tmp45;
        logic [7:0] abys_dumper_tmp46;
      logic abys_dumper_tmp49;
        logic [7:0] abys_dumper_tmp51;
    logic abys_dumper_tmp56;
      logic [7:0] abys_dumper_tmp58;
      logic [7:0] abys_dumper_tmp59;
      logic [7:0] abys_dumper_tmp61;
      logic [7:0] abys_dumper_tmp63 [0:2];
    logic abys_dumper_tmp65;
      logic [7:0] abys_dumper_tmp66;
      logic [7:0] abys_dumper_tmp67;
      logic [7:0] abys_dumper_tmp69;
      logic [7:0] abys_dumper_tmp71 [0:2];
    logic abys_dumper_tmp74;
      logic [7:0] abys_dumper_tmp75;
      logic [7:0] abys_dumper_tmp76;
      logic [7:0] abys_dumper_tmp78;
      logic [7:0] abys_dumper_tmp81 [0:2];
    logic abys_dumper_tmp84;
    logic abys_dumper_tmp85;
    logic abys_dumper_tmp86;
    logic abys_dumper_tmp87;
    logic abys_dumper_tmp88;
    logic [7:0] abys_dumper_tmp103 [0:2];
      logic [7:0] abys_dumper_tmp89 [0:2];
      logic abys_dumper_tmp90;
        logic [7:0] abys_dumper_tmp91 [0:2];
        logic abys_dumper_tmp92;
        logic abys_dumper_tmp93;
          logic [7:0] abys_dumper_tmp95 [0:2];
          logic abys_dumper_tmp96;
            logic [7:0] abys_dumper_tmp98 [0:2];
    logic [7:0] abys_dumper_tmp104;
    logic [7:0] abys_dumper_tmp105;
    logic [7:0] abys_dumper_tmp107;
    abys_dumper_tmp5 = (index == 1'b0);
      abys_dumper_tmp7 = (inner_index == 1'b0);
        abys_dumper_tmp10 = values[1'b0];
        abys_dumper_tmp11 = abys_dumper_tmp10[1'b0];
      abys_dumper_tmp13 = (inner_index == 1'b1);
        abys_dumper_tmp14 = abys_dumper_tmp10[1'b1];
      abys_dumper_tmp17 = (inner_index == 2'b10);
        abys_dumper_tmp19 = abys_dumper_tmp10[2'b10];
    abys_dumper_tmp23 = (index == 1'b1);
      abys_dumper_tmp24 = (inner_index == 1'b0);
        abys_dumper_tmp25 = values[1'b1];
        abys_dumper_tmp26 = abys_dumper_tmp25[1'b0];
      abys_dumper_tmp28 = (inner_index == 1'b1);
        abys_dumper_tmp29 = abys_dumper_tmp25[1'b1];
      abys_dumper_tmp32 = (inner_index == 2'b10);
        abys_dumper_tmp34 = abys_dumper_tmp25[2'b10];
    abys_dumper_tmp39 = (index == 2'b10);
      abys_dumper_tmp40 = (inner_index == 1'b0);
        abys_dumper_tmp42 = values[2'b10];
        abys_dumper_tmp43 = abys_dumper_tmp42[1'b0];
      abys_dumper_tmp45 = (inner_index == 1'b1);
        abys_dumper_tmp46 = abys_dumper_tmp42[1'b1];
      abys_dumper_tmp49 = (inner_index == 2'b10);
        abys_dumper_tmp51 = abys_dumper_tmp42[2'b10];
    abys_dumper_tmp56 = (index == 1'b0);
      abys_dumper_tmp58 = update[1'b0];
      abys_dumper_tmp59 = update[1'b1];
      abys_dumper_tmp61 = update[2'b10];
      abys_dumper_tmp63 = values[1'b0];
    abys_dumper_tmp65 = (index == 1'b1);
      abys_dumper_tmp66 = update[1'b0];
      abys_dumper_tmp67 = update[1'b1];
      abys_dumper_tmp69 = update[2'b10];
      abys_dumper_tmp71 = values[1'b1];
    abys_dumper_tmp74 = (index == 2'b10);
      abys_dumper_tmp75 = update[1'b0];
      abys_dumper_tmp76 = update[1'b1];
      abys_dumper_tmp78 = update[2'b10];
      abys_dumper_tmp81 = values[2'b10];
    abys_dumper_tmp84 = index[1'b1];
    abys_dumper_tmp85 = (!abys_dumper_tmp84);
    abys_dumper_tmp86 = index[1'b0];
    abys_dumper_tmp87 = (!abys_dumper_tmp86);
    abys_dumper_tmp88 = (abys_dumper_tmp85 & abys_dumper_tmp87);
      abys_dumper_tmp89 = values[1'b0];
      abys_dumper_tmp90 = (abys_dumper_tmp85 & abys_dumper_tmp86);
        abys_dumper_tmp91 = values[1'b1];
        abys_dumper_tmp92 = (!abys_dumper_tmp86);
        abys_dumper_tmp93 = (abys_dumper_tmp84 & abys_dumper_tmp92);
          abys_dumper_tmp95 = values[2'b10];
          abys_dumper_tmp96 = (abys_dumper_tmp84 & abys_dumper_tmp86);
            abys_dumper_tmp98[0] = {24'bx}[0 +: 8];
            abys_dumper_tmp98[1] = {24'bx}[8 +: 8];
            abys_dumper_tmp98[2] = {24'bx}[16 +: 8];
    if (abys_dumper_tmp88) begin
      abys_dumper_tmp103 = abys_dumper_tmp89;
    end else begin
      if (abys_dumper_tmp90) begin
        abys_dumper_tmp103 = abys_dumper_tmp91;
      end else begin
        if (abys_dumper_tmp93) begin
          abys_dumper_tmp103 = abys_dumper_tmp95;
        end else begin
          if (abys_dumper_tmp96) begin
            abys_dumper_tmp103 = abys_dumper_tmp98;
          end else begin
            abys_dumper_tmp103 = selected;
          end
        end
      end
    end
    abys_dumper_tmp104 = abys_dumper_tmp103[1'b0];
    abys_dumper_tmp105 = abys_dumper_tmp103[1'b1];
    abys_dumper_tmp107 = abys_dumper_tmp103[2'b10];
    if (abys_dumper_tmp5) begin
      if (abys_dumper_tmp7) begin
        updated_nested[0][0] = update_element;
      end else begin
        updated_nested[0][0] = abys_dumper_tmp11;
      end
      if (abys_dumper_tmp13) begin
        updated_nested[0][1] = update_element;
      end else begin
        updated_nested[0][1] = abys_dumper_tmp14;
      end
      if (abys_dumper_tmp17) begin
        updated_nested[0][2] = update_element;
      end else begin
        updated_nested[0][2] = abys_dumper_tmp19;
      end
    end else begin
      updated_nested[0] = abys_dumper_tmp10;
    end
    if (abys_dumper_tmp23) begin
      if (abys_dumper_tmp24) begin
        updated_nested[1][0] = update_element;
      end else begin
        updated_nested[1][0] = abys_dumper_tmp26;
      end
      if (abys_dumper_tmp28) begin
        updated_nested[1][1] = update_element;
      end else begin
        updated_nested[1][1] = abys_dumper_tmp29;
      end
      if (abys_dumper_tmp32) begin
        updated_nested[1][2] = update_element;
      end else begin
        updated_nested[1][2] = abys_dumper_tmp34;
      end
    end else begin
      updated_nested[1] = abys_dumper_tmp25;
    end
    if (abys_dumper_tmp39) begin
      if (abys_dumper_tmp40) begin
        updated_nested[2][0] = update_element;
      end else begin
        updated_nested[2][0] = abys_dumper_tmp43;
      end
      if (abys_dumper_tmp45) begin
        updated_nested[2][1] = update_element;
      end else begin
        updated_nested[2][1] = abys_dumper_tmp46;
      end
      if (abys_dumper_tmp49) begin
        updated_nested[2][2] = update_element;
      end else begin
        updated_nested[2][2] = abys_dumper_tmp51;
      end
    end else begin
      updated_nested[2] = abys_dumper_tmp42;
    end
    if (abys_dumper_tmp56) begin
      updated[0][0] = abys_dumper_tmp58;
      updated[0][1] = abys_dumper_tmp59;
      updated[0][2] = abys_dumper_tmp61;
    end else begin
      updated[0] = abys_dumper_tmp63;
    end
    if (abys_dumper_tmp65) begin
      updated[1][0] = abys_dumper_tmp66;
      updated[1][1] = abys_dumper_tmp67;
      updated[1][2] = abys_dumper_tmp69;
    end else begin
      updated[1] = abys_dumper_tmp71;
    end
    if (abys_dumper_tmp74) begin
      updated[2][0] = abys_dumper_tmp75;
      updated[2][1] = abys_dumper_tmp76;
      updated[2][2] = abys_dumper_tmp78;
    end else begin
      updated[2] = abys_dumper_tmp81;
    end
    selected[0] = abys_dumper_tmp104;
    selected[1] = abys_dumper_tmp105;
    selected[2] = abys_dumper_tmp107;
  end
endmodule
