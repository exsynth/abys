module top(
  input logic a, b, c,
  output wire buf_copy, buf_other_copy, inverted, all_high, any_low,
  output wire any_high, all_low, odd, even
);
  buf u_buf(buf_copy, buf_other_copy, a);
  not u_not(inverted, b);
  and u_and(all_high, a, b, c);
  nand u_nand(any_low, a, b, c);
  or u_or(any_high, a, b, c);
  nor u_nor(all_low, a, b, c);
  xor u_xor(odd, a, b, c);
  xnor u_xnor(even, a, b, c);
endmodule
