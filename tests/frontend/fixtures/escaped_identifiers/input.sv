module \child.mod (
  input  logic \wire ,
  output logic \y.out
);
  function automatic logic \pass.value (input logic \value.in , input logic enable);
    \pass.value = enable & \value.in ;
  endfunction

  assign \y.out = \pass.value (\wire , 1'b1);
endmodule

module top(
  input  logic a,
  output logic y
);
  \child.mod \u.child (.\wire (a), .\y.out (y));
endmodule
