module top(
  input logic sel,
  input logic a,
  output logic y
);
  always_comb begin
    case (sel) /* SYNOPSYS FULL_CASE PARALLEL_CASE */
      1'b0: y = a;
      1'b1: y = ~a;
    endcase
  end
endmodule
