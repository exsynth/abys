module top (
  input a,
  output  logic y);


  \child.mod  \u.child  (
    .\wire (a),
    .\y.out (y)  );

endmodule

module \child.mod  (
  input \wire ,
  output  logic \y.out );


function automatic \pass.value  (
  input \value.in ,
  input enable
);
  begin
    logic abys_dumper_tmp6;
    abys_dumper_tmp6 = (enable & \value.in );
    \pass.value  = abys_dumper_tmp6;
  end
endfunction


  always @(*)   begin
    logic abys_dumper_tmp5;
    abys_dumper_tmp5 = \pass.value (\wire , 1'b1);
    \y.out  = abys_dumper_tmp5;
  end
endmodule
