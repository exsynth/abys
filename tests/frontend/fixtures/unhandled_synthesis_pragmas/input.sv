module top(input logic select, a, b, output logic y);
  (* keep = 1 *) logic selected;
  // synthesis custom_hint
  assign selected = select ? a : b;
  always_comb begin
    (* parallel_case, custom_hint *) case (selected) /* synthesis custom_hint */
      1'b0: y = a;
      default: y = b;
    endcase
  end
endmodule
