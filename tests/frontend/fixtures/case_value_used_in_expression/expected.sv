module top (
  input [1:0] select,
  input [3:0] a,
  input [3:0] b,
  output  logic [3:0] y);



  always @(*)   begin
    logic [3:0] abys_dumper_tmp13;
    logic [3:0] abys_dumper_tmp14;
    case (select)
    2'b0, 2'b11: begin
      abys_dumper_tmp13 = a;
    end
    2'b1: begin
      abys_dumper_tmp13 = b;
    end
    default: begin
      abys_dumper_tmp13 = 4'b0;
    end
    endcase
    abys_dumper_tmp14 = (~abys_dumper_tmp13);
    y = abys_dumper_tmp14;
  end
endmodule
