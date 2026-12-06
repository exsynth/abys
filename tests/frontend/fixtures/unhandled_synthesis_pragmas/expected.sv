module top (
  input select,
  input a,
  input b,
  output  logic y);

  logic selected;


  always @(*)   begin
    if (select) begin
      selected = a;
    end else begin
      selected = b;
    end
  end
  always @(*)   begin
    case (selected)
    1'b0: begin
      y = a;
    end
    default: begin
      y = b;
    end
    endcase
  end
endmodule
