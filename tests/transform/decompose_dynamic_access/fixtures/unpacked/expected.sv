module top (
  input [7:0] values [0:3],
  input [1:0] index,
  input signed [2:0] signed_index,
  input [7:0] update,
  input [7:0] update_pair [0:1],
  output  logic [7:0] selected,
  output  logic [7:0] selected_range [0:1],
  output  logic [7:0] updated [0:3],
  output  logic [7:0] updated_range [0:3],
  output  logic [7:0] updated_negative_range [0:3],
  output  logic [7:0] concatenated [0:3]);



  always @(*)   begin
    logic [7:0] abys_dumper_tmp5 [0:0];
    logic [7:0] abys_dumper_tmp6 [0:2];
    logic [7:0] abys_dumper_tmp7 [0:3];
    logic [7:0] abys_dumper_tmp8;
    logic [7:0] abys_dumper_tmp9;
    logic [7:0] abys_dumper_tmp11;
    logic [7:0] abys_dumper_tmp13;
    logic abys_dumper_tmp19;
    logic signed [3:0] abys_dumper_tmp16;
    logic signed [3:0] abys_dumper_tmp18;
    logic abys_dumper_tmp20;
    logic abys_dumper_tmp21;
    logic abys_dumper_tmp22;
    logic abys_dumper_tmp23;
    logic abys_dumper_tmp24;
    logic abys_dumper_tmp25;
    logic abys_dumper_tmp26;
      logic abys_dumper_tmp27;
        logic [7:0] abys_dumper_tmp29;
        logic abys_dumper_tmp30;
          logic abys_dumper_tmp31;
            logic abys_dumper_tmp32;
              logic [7:0] abys_dumper_tmp33;
      logic [7:0] abys_dumper_tmp38;
    logic abys_dumper_tmp40;
    logic abys_dumper_tmp41;
    logic abys_dumper_tmp42;
    logic abys_dumper_tmp43;
    logic abys_dumper_tmp44;
      logic [7:0] abys_dumper_tmp50;
    logic abys_dumper_tmp52;
    logic abys_dumper_tmp53;
    logic abys_dumper_tmp54;
    logic abys_dumper_tmp55;
      logic [7:0] abys_dumper_tmp61;
    logic abys_dumper_tmp63;
    logic abys_dumper_tmp64;
    logic abys_dumper_tmp65;
    logic abys_dumper_tmp66;
    logic abys_dumper_tmp67;
      logic [7:0] abys_dumper_tmp74;
    logic abys_dumper_tmp81;
    logic signed [2:0] abys_dumper_tmp78;
    logic signed [2:0] abys_dumper_tmp80;
    logic abys_dumper_tmp82;
    logic abys_dumper_tmp83;
    logic abys_dumper_tmp84;
    logic abys_dumper_tmp85;
    logic abys_dumper_tmp86;
      logic abys_dumper_tmp87;
        logic [7:0] abys_dumper_tmp88;
        logic abys_dumper_tmp89;
          logic abys_dumper_tmp90;
            logic [7:0] abys_dumper_tmp91;
      logic [7:0] abys_dumper_tmp95;
    logic abys_dumper_tmp97;
    logic abys_dumper_tmp98;
    logic abys_dumper_tmp99;
    logic abys_dumper_tmp100;
      logic [7:0] abys_dumper_tmp105;
    logic abys_dumper_tmp107;
    logic abys_dumper_tmp108;
    logic abys_dumper_tmp109;
      logic [7:0] abys_dumper_tmp114;
    logic abys_dumper_tmp116;
    logic abys_dumper_tmp117;
    logic abys_dumper_tmp118;
    logic abys_dumper_tmp119;
      logic [7:0] abys_dumper_tmp125;
    logic abys_dumper_tmp128;
      logic [7:0] abys_dumper_tmp130;
    logic abys_dumper_tmp132;
      logic [7:0] abys_dumper_tmp133;
    logic abys_dumper_tmp136;
      logic [7:0] abys_dumper_tmp138;
    logic abys_dumper_tmp141;
      logic [7:0] abys_dumper_tmp143;
    logic abys_dumper_tmp149;
    logic signed [2:0] abys_dumper_tmp146;
    logic signed [3:0] abys_dumper_tmp148;
      logic abys_dumper_tmp151;
        logic abys_dumper_tmp152;
          logic abys_dumper_tmp153;
            logic [7:0] abys_dumper_tmp155;
            logic [7:0] abys_dumper_tmp159;
            logic [7:0] abys_dumper_tmp160;
            logic [7:0] abys_dumper_tmp162;
    logic abys_dumper_tmp175;
      logic abys_dumper_tmp176;
        logic [7:0] abys_dumper_tmp178;
        logic [7:0] abys_dumper_tmp180;
        logic [7:0] abys_dumper_tmp182;
        logic [7:0] abys_dumper_tmp183;
    abys_dumper_tmp5 = values[1'b0 +: 1];
    abys_dumper_tmp6 = values[1'b1 +: 3];
    abys_dumper_tmp7 = {abys_dumper_tmp5, abys_dumper_tmp6};
    abys_dumper_tmp8 = abys_dumper_tmp7[1'b0];
    abys_dumper_tmp9 = abys_dumper_tmp7[1'b1];
    abys_dumper_tmp11 = abys_dumper_tmp7[2'b10];
    abys_dumper_tmp13 = abys_dumper_tmp7[2'b11];
    abys_dumper_tmp16 = signed_index;
    abys_dumper_tmp18 = (abys_dumper_tmp16 + 4'sb1);
    abys_dumper_tmp19 = ((abys_dumper_tmp18 >> (2'b11)) & {1{1'b1}});
    abys_dumper_tmp20 = ((abys_dumper_tmp18 >> (2'b10)) & {1{1'b1}});
    abys_dumper_tmp21 = ((abys_dumper_tmp18 >> (1'b1)) & {1{1'b1}});
    abys_dumper_tmp22 = ((abys_dumper_tmp18 >> (1'b0)) & {1{1'b1}});
    if (abys_dumper_tmp22) begin
      abys_dumper_tmp23 = 1'b1;
    end else begin
      abys_dumper_tmp23 = 1'b1;
    end
    if (abys_dumper_tmp21) begin
      abys_dumper_tmp24 = 1'b0;
    end else begin
      abys_dumper_tmp24 = abys_dumper_tmp23;
    end
    if (abys_dumper_tmp20) begin
      abys_dumper_tmp25 = 1'b0;
    end else begin
      abys_dumper_tmp25 = abys_dumper_tmp24;
    end
    if (abys_dumper_tmp19) begin
      abys_dumper_tmp26 = 1'b0;
    end else begin
      abys_dumper_tmp26 = abys_dumper_tmp25;
    end
      abys_dumper_tmp27 = ((abys_dumper_tmp18 >> (2'b11)) & {1{1'b1}});
        abys_dumper_tmp29 = update_pair[1'b0];
        abys_dumper_tmp30 = ((abys_dumper_tmp18 >> (2'b10)) & {1{1'b1}});
          abys_dumper_tmp31 = ((abys_dumper_tmp18 >> (1'b1)) & {1{1'b1}});
            abys_dumper_tmp32 = ((abys_dumper_tmp18 >> (1'b0)) & {1{1'b1}});
              abys_dumper_tmp33 = update_pair[1'b1];
      abys_dumper_tmp38 = values[1'b0];
    if (abys_dumper_tmp22) begin
      abys_dumper_tmp40 = 1'b0;
    end else begin
      abys_dumper_tmp40 = 1'b1;
    end
    if (abys_dumper_tmp22) begin
      abys_dumper_tmp41 = 1'b1;
    end else begin
      abys_dumper_tmp41 = 1'b0;
    end
    if (abys_dumper_tmp21) begin
      abys_dumper_tmp42 = abys_dumper_tmp40;
    end else begin
      abys_dumper_tmp42 = abys_dumper_tmp41;
    end
    if (abys_dumper_tmp20) begin
      abys_dumper_tmp43 = 1'b0;
    end else begin
      abys_dumper_tmp43 = abys_dumper_tmp42;
    end
    if (abys_dumper_tmp19) begin
      abys_dumper_tmp44 = 1'b0;
    end else begin
      abys_dumper_tmp44 = abys_dumper_tmp43;
    end
      abys_dumper_tmp50 = values[1'b1];
    if (abys_dumper_tmp22) begin
      abys_dumper_tmp52 = 1'b0;
    end else begin
      abys_dumper_tmp52 = 1'b0;
    end
    if (abys_dumper_tmp21) begin
      abys_dumper_tmp53 = abys_dumper_tmp23;
    end else begin
      abys_dumper_tmp53 = abys_dumper_tmp52;
    end
    if (abys_dumper_tmp20) begin
      abys_dumper_tmp54 = 1'b0;
    end else begin
      abys_dumper_tmp54 = abys_dumper_tmp53;
    end
    if (abys_dumper_tmp19) begin
      abys_dumper_tmp55 = 1'b0;
    end else begin
      abys_dumper_tmp55 = abys_dumper_tmp54;
    end
      abys_dumper_tmp61 = values[2'b10];
    if (abys_dumper_tmp21) begin
      abys_dumper_tmp63 = 1'b0;
    end else begin
      abys_dumper_tmp63 = abys_dumper_tmp40;
    end
    if (abys_dumper_tmp22) begin
      abys_dumper_tmp64 = 1'b0;
    end else begin
      abys_dumper_tmp64 = 1'b0;
    end
    if (abys_dumper_tmp21) begin
      abys_dumper_tmp65 = abys_dumper_tmp41;
    end else begin
      abys_dumper_tmp65 = abys_dumper_tmp64;
    end
    if (abys_dumper_tmp20) begin
      abys_dumper_tmp66 = abys_dumper_tmp63;
    end else begin
      abys_dumper_tmp66 = abys_dumper_tmp65;
    end
    if (abys_dumper_tmp19) begin
      abys_dumper_tmp67 = 1'b0;
    end else begin
      abys_dumper_tmp67 = abys_dumper_tmp66;
    end
      abys_dumper_tmp74 = values[2'b11];
    abys_dumper_tmp78 = index;
    abys_dumper_tmp80 = (abys_dumper_tmp78 + 3'sb1);
    abys_dumper_tmp81 = ((abys_dumper_tmp80 >> (2'b10)) & {1{1'b1}});
    abys_dumper_tmp82 = ((abys_dumper_tmp80 >> (1'b1)) & {1{1'b1}});
    abys_dumper_tmp83 = ((abys_dumper_tmp80 >> (1'b0)) & {1{1'b1}});
    if (abys_dumper_tmp83) begin
      abys_dumper_tmp84 = 1'b1;
    end else begin
      abys_dumper_tmp84 = 1'b1;
    end
    if (abys_dumper_tmp82) begin
      abys_dumper_tmp85 = 1'b0;
    end else begin
      abys_dumper_tmp85 = abys_dumper_tmp84;
    end
    if (abys_dumper_tmp81) begin
      abys_dumper_tmp86 = 1'b0;
    end else begin
      abys_dumper_tmp86 = abys_dumper_tmp85;
    end
      abys_dumper_tmp87 = ((abys_dumper_tmp80 >> (2'b10)) & {1{1'b1}});
        abys_dumper_tmp88 = update_pair[1'b0];
        abys_dumper_tmp89 = ((abys_dumper_tmp80 >> (1'b1)) & {1{1'b1}});
          abys_dumper_tmp90 = ((abys_dumper_tmp80 >> (1'b0)) & {1{1'b1}});
            abys_dumper_tmp91 = update_pair[1'b1];
      abys_dumper_tmp95 = values[1'b0];
    if (abys_dumper_tmp83) begin
      abys_dumper_tmp97 = 1'b0;
    end else begin
      abys_dumper_tmp97 = 1'b1;
    end
    if (abys_dumper_tmp83) begin
      abys_dumper_tmp98 = 1'b1;
    end else begin
      abys_dumper_tmp98 = 1'b0;
    end
    if (abys_dumper_tmp82) begin
      abys_dumper_tmp99 = abys_dumper_tmp97;
    end else begin
      abys_dumper_tmp99 = abys_dumper_tmp98;
    end
    if (abys_dumper_tmp81) begin
      abys_dumper_tmp100 = 1'b0;
    end else begin
      abys_dumper_tmp100 = abys_dumper_tmp99;
    end
      abys_dumper_tmp105 = values[1'b1];
    if (abys_dumper_tmp83) begin
      abys_dumper_tmp107 = 1'b0;
    end else begin
      abys_dumper_tmp107 = 1'b0;
    end
    if (abys_dumper_tmp82) begin
      abys_dumper_tmp108 = abys_dumper_tmp84;
    end else begin
      abys_dumper_tmp108 = abys_dumper_tmp107;
    end
    if (abys_dumper_tmp81) begin
      abys_dumper_tmp109 = 1'b0;
    end else begin
      abys_dumper_tmp109 = abys_dumper_tmp108;
    end
      abys_dumper_tmp114 = values[2'b10];
    if (abys_dumper_tmp82) begin
      abys_dumper_tmp116 = 1'b0;
    end else begin
      abys_dumper_tmp116 = abys_dumper_tmp97;
    end
    if (abys_dumper_tmp83) begin
      abys_dumper_tmp117 = 1'b0;
    end else begin
      abys_dumper_tmp117 = 1'b0;
    end
    if (abys_dumper_tmp82) begin
      abys_dumper_tmp118 = abys_dumper_tmp98;
    end else begin
      abys_dumper_tmp118 = abys_dumper_tmp117;
    end
    if (abys_dumper_tmp81) begin
      abys_dumper_tmp119 = abys_dumper_tmp116;
    end else begin
      abys_dumper_tmp119 = abys_dumper_tmp118;
    end
      abys_dumper_tmp125 = values[2'b11];
    abys_dumper_tmp128 = (index == 1'b0);
      abys_dumper_tmp130 = values[1'b0];
    abys_dumper_tmp132 = (index == 1'b1);
      abys_dumper_tmp133 = values[1'b1];
    abys_dumper_tmp136 = (index == 2'b10);
      abys_dumper_tmp138 = values[2'b10];
    abys_dumper_tmp141 = (index == 2'b11);
      abys_dumper_tmp143 = values[2'b11];
    abys_dumper_tmp146 = index;
    abys_dumper_tmp148 = (abys_dumper_tmp146 + 4'sb1);
    abys_dumper_tmp149 = ((abys_dumper_tmp148 >> (2'b11)) & {1{1'b1}});
      abys_dumper_tmp151 = ((abys_dumper_tmp148 >> (2'b10)) & {1{1'b1}});
        abys_dumper_tmp152 = ((abys_dumper_tmp148 >> (1'b1)) & {1{1'b1}});
          abys_dumper_tmp153 = ((abys_dumper_tmp148 >> (1'b0)) & {1{1'b1}});
            abys_dumper_tmp155 = values[2'b11];
            abys_dumper_tmp159 = values[2'b10];
            abys_dumper_tmp160 = values[1'b1];
            abys_dumper_tmp162 = values[1'b0];
    abys_dumper_tmp175 = index[1'b1];
      abys_dumper_tmp176 = index[1'b0];
        abys_dumper_tmp178 = values[2'b11];
        abys_dumper_tmp180 = values[2'b10];
        abys_dumper_tmp182 = values[1'b1];
        abys_dumper_tmp183 = values[1'b0];
    concatenated[0] = abys_dumper_tmp8;
    concatenated[1] = abys_dumper_tmp9;
    concatenated[2] = abys_dumper_tmp11;
    concatenated[3] = abys_dumper_tmp13;
    if (abys_dumper_tmp26) begin
      if (abys_dumper_tmp27) begin
        updated_negative_range[0] = abys_dumper_tmp29;
      end else begin
        if (abys_dumper_tmp30) begin
          updated_negative_range[0] = abys_dumper_tmp29;
        end else begin
          if (abys_dumper_tmp31) begin
            updated_negative_range[0] = abys_dumper_tmp29;
          end else begin
            if (abys_dumper_tmp32) begin
              updated_negative_range[0] = abys_dumper_tmp29;
            end else begin
              updated_negative_range[0] = abys_dumper_tmp33;
            end
          end
        end
      end
    end else begin
      updated_negative_range[0] = abys_dumper_tmp38;
    end
    if (abys_dumper_tmp44) begin
      if (abys_dumper_tmp27) begin
        updated_negative_range[1] = abys_dumper_tmp29;
      end else begin
        if (abys_dumper_tmp30) begin
          updated_negative_range[1] = abys_dumper_tmp29;
        end else begin
          if (abys_dumper_tmp31) begin
            if (abys_dumper_tmp32) begin
              updated_negative_range[1] = abys_dumper_tmp29;
            end else begin
              updated_negative_range[1] = abys_dumper_tmp29;
            end
          end else begin
            if (abys_dumper_tmp32) begin
              updated_negative_range[1] = abys_dumper_tmp33;
            end else begin
              updated_negative_range[1] = abys_dumper_tmp29;
            end
          end
        end
      end
    end else begin
      updated_negative_range[1] = abys_dumper_tmp50;
    end
    if (abys_dumper_tmp55) begin
      if (abys_dumper_tmp27) begin
        updated_negative_range[2] = abys_dumper_tmp29;
      end else begin
        if (abys_dumper_tmp30) begin
          updated_negative_range[2] = abys_dumper_tmp29;
        end else begin
          if (abys_dumper_tmp31) begin
            if (abys_dumper_tmp32) begin
              updated_negative_range[2] = abys_dumper_tmp29;
            end else begin
              updated_negative_range[2] = abys_dumper_tmp33;
            end
          end else begin
            if (abys_dumper_tmp32) begin
              updated_negative_range[2] = abys_dumper_tmp29;
            end else begin
              updated_negative_range[2] = abys_dumper_tmp29;
            end
          end
        end
      end
    end else begin
      updated_negative_range[2] = abys_dumper_tmp61;
    end
    if (abys_dumper_tmp67) begin
      if (abys_dumper_tmp27) begin
        updated_negative_range[3] = abys_dumper_tmp29;
      end else begin
        if (abys_dumper_tmp30) begin
          if (abys_dumper_tmp31) begin
            updated_negative_range[3] = abys_dumper_tmp29;
          end else begin
            if (abys_dumper_tmp32) begin
              updated_negative_range[3] = abys_dumper_tmp29;
            end else begin
              updated_negative_range[3] = abys_dumper_tmp29;
            end
          end
        end else begin
          if (abys_dumper_tmp31) begin
            if (abys_dumper_tmp32) begin
              updated_negative_range[3] = abys_dumper_tmp33;
            end else begin
              updated_negative_range[3] = abys_dumper_tmp29;
            end
          end else begin
            if (abys_dumper_tmp32) begin
              updated_negative_range[3] = abys_dumper_tmp29;
            end else begin
              updated_negative_range[3] = abys_dumper_tmp29;
            end
          end
        end
      end
    end else begin
      updated_negative_range[3] = abys_dumper_tmp74;
    end
    if (abys_dumper_tmp86) begin
      if (abys_dumper_tmp87) begin
        updated_range[0] = abys_dumper_tmp88;
      end else begin
        if (abys_dumper_tmp89) begin
          updated_range[0] = abys_dumper_tmp88;
        end else begin
          if (abys_dumper_tmp90) begin
            updated_range[0] = abys_dumper_tmp88;
          end else begin
            updated_range[0] = abys_dumper_tmp91;
          end
        end
      end
    end else begin
      updated_range[0] = abys_dumper_tmp95;
    end
    if (abys_dumper_tmp100) begin
      if (abys_dumper_tmp87) begin
        updated_range[1] = abys_dumper_tmp88;
      end else begin
        if (abys_dumper_tmp89) begin
          if (abys_dumper_tmp90) begin
            updated_range[1] = abys_dumper_tmp88;
          end else begin
            updated_range[1] = abys_dumper_tmp88;
          end
        end else begin
          if (abys_dumper_tmp90) begin
            updated_range[1] = abys_dumper_tmp91;
          end else begin
            updated_range[1] = abys_dumper_tmp88;
          end
        end
      end
    end else begin
      updated_range[1] = abys_dumper_tmp105;
    end
    if (abys_dumper_tmp109) begin
      if (abys_dumper_tmp87) begin
        updated_range[2] = abys_dumper_tmp88;
      end else begin
        if (abys_dumper_tmp89) begin
          if (abys_dumper_tmp90) begin
            updated_range[2] = abys_dumper_tmp88;
          end else begin
            updated_range[2] = abys_dumper_tmp91;
          end
        end else begin
          if (abys_dumper_tmp90) begin
            updated_range[2] = abys_dumper_tmp88;
          end else begin
            updated_range[2] = abys_dumper_tmp88;
          end
        end
      end
    end else begin
      updated_range[2] = abys_dumper_tmp114;
    end
    if (abys_dumper_tmp119) begin
      if (abys_dumper_tmp87) begin
        if (abys_dumper_tmp89) begin
          updated_range[3] = abys_dumper_tmp88;
        end else begin
          if (abys_dumper_tmp90) begin
            updated_range[3] = abys_dumper_tmp88;
          end else begin
            updated_range[3] = abys_dumper_tmp88;
          end
        end
      end else begin
        if (abys_dumper_tmp89) begin
          if (abys_dumper_tmp90) begin
            updated_range[3] = abys_dumper_tmp91;
          end else begin
            updated_range[3] = abys_dumper_tmp88;
          end
        end else begin
          if (abys_dumper_tmp90) begin
            updated_range[3] = abys_dumper_tmp88;
          end else begin
            updated_range[3] = abys_dumper_tmp88;
          end
        end
      end
    end else begin
      updated_range[3] = abys_dumper_tmp125;
    end
    if (abys_dumper_tmp128) begin
      updated[0] = update;
    end else begin
      updated[0] = abys_dumper_tmp130;
    end
    if (abys_dumper_tmp132) begin
      updated[1] = update;
    end else begin
      updated[1] = abys_dumper_tmp133;
    end
    if (abys_dumper_tmp136) begin
      updated[2] = update;
    end else begin
      updated[2] = abys_dumper_tmp138;
    end
    if (abys_dumper_tmp141) begin
      updated[3] = update;
    end else begin
      updated[3] = abys_dumper_tmp143;
    end
    if (abys_dumper_tmp149) begin
      selected_range[0] = 8'bx;
    end else begin
      if (abys_dumper_tmp151) begin
        if (abys_dumper_tmp152) begin
          selected_range[0] = 8'bx;
        end else begin
          if (abys_dumper_tmp153) begin
            selected_range[0] = 8'bx;
          end else begin
            selected_range[0] = abys_dumper_tmp155;
          end
        end
      end else begin
        if (abys_dumper_tmp152) begin
          if (abys_dumper_tmp153) begin
            selected_range[0] = abys_dumper_tmp159;
          end else begin
            selected_range[0] = abys_dumper_tmp160;
          end
        end else begin
          if (abys_dumper_tmp153) begin
            selected_range[0] = abys_dumper_tmp162;
          end else begin
            selected_range[0] = 8'bx;
          end
        end
      end
    end
    if (abys_dumper_tmp149) begin
      selected_range[1] = 8'bx;
    end else begin
      if (abys_dumper_tmp151) begin
        if (abys_dumper_tmp152) begin
          selected_range[1] = 8'bx;
        end else begin
          if (abys_dumper_tmp153) begin
            selected_range[1] = 8'bx;
          end else begin
            selected_range[1] = 8'bx;
          end
        end
      end else begin
        if (abys_dumper_tmp152) begin
          if (abys_dumper_tmp153) begin
            selected_range[1] = abys_dumper_tmp155;
          end else begin
            selected_range[1] = abys_dumper_tmp159;
          end
        end else begin
          if (abys_dumper_tmp153) begin
            selected_range[1] = abys_dumper_tmp160;
          end else begin
            selected_range[1] = abys_dumper_tmp162;
          end
        end
      end
    end
    if (abys_dumper_tmp175) begin
      if (abys_dumper_tmp176) begin
        selected = abys_dumper_tmp178;
      end else begin
        selected = abys_dumper_tmp180;
      end
    end else begin
      if (abys_dumper_tmp176) begin
        selected = abys_dumper_tmp182;
      end else begin
        selected = abys_dumper_tmp183;
      end
    end
  end
endmodule
