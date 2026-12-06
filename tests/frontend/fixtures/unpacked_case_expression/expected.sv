module top (
  input [1:0] sel,
  input index,
  input [3:0] a [0:1],
  input [3:0] b [0:1],
  output  logic [3:0] y);



  always @(*)   begin
    logic [3:0] abys_dumper_tmp17 [0:1];
    logic [3:0] abys_dumper_tmp19;
    abys_dumper_tmp17[0] = 4'bx;
    abys_dumper_tmp17[1] = 4'bx;
    case (sel)
    2'b0, 2'b1: begin
      abys_dumper_tmp17[0] = 4'bx;
      abys_dumper_tmp17[1] = 4'bx;
      abys_dumper_tmp17 = a;
    end
    default: begin
      abys_dumper_tmp17[0] = 4'bx;
      abys_dumper_tmp17[1] = 4'bx;
      abys_dumper_tmp17 = b;
    end
    endcase
    abys_dumper_tmp19 = abys_dumper_tmp17[index];
    y = abys_dumper_tmp19;
  end
endmodule
