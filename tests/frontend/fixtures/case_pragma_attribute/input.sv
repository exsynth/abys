module top(
  input logic [1:0] sel,
  input logic a,
  output logic y
);
  always_comb begin
    (* full_case, parallel_case *) case (sel)
      2'b00: y = a;
      default: y = 1'b0;
    endcase
  end
endmodule
