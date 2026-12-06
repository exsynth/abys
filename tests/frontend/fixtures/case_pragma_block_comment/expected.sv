module top (
  input sel,
  input a,
  output  logic y);



  always @(*)   begin
      logic abys_dumper_tmp6;
      abys_dumper_tmp6 = (~a);
    case (sel) // synopsys full_case
    1'b0: begin
      y = a;
    end
    1'b1: begin
      y = abys_dumper_tmp6;
    end
    endcase
  end
endmodule
