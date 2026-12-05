module top (
  input [1:0] sel,
  input a,
  output  logic y);



  always @(*)   begin
    case (sel)
    2'b0: begin
      y = a;
    end
    default: begin
      y = 1'b0;
    end
    endcase
  end
endmodule
