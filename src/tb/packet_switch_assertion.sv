module switch_assertion(
  input reset,valid,ready,sop,eop;
  input[1:0] dest;
  input[0:3] len;
  input[7:0] data;
  
  input[3:0] out_valid,out_sop,out_data,out_eop;
);
  
  property sop_assertion_test;
    @(posedge clk);
    disable iff(reset)
    $rose(sop)|=> !sop until $past(eop);
  endproperty
  
  property eop_assertion_test;
    @(posedge clk);
    disable iff(reset)
    $fell(eop) |=> !eop until $rose(sop);
  endproperty
  
  property reset_assertion_test;
    if(reset)
      (out_valid == out_sop == out_data == out_eop == 0);
  endproperty
  
  sop_assertion:assert property(sop_assertion_test);
  eop_assertion:assert property(eop_assertion_test);
  reset_assertion:assert property(reset_assertion_test);
  
endmodule
