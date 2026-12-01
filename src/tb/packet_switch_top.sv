`include "uvm_macros.svh"
`include "packet_switch_if.sv"
`include "packet_switch_pkg.sv"
`include "packet_switch_rtl.sv"

import uvm_pkg::*;
import switch_pkg::*;

module top();
  
  bit clk = 0;
  switch_if vif(clk,rst);
  
  initial begin
    forever #20 clk = ~clk; //25mhz
  end
  
  initial begin
    vif.rst = 1;
    repeat(5)@(posedge clk);
    @(negedge clk);
    vif.rst = 0;
  end
  
  initial begin
    uvm_config_db#(virtual switch_if)::set(null,"*","switch_if",vif);
    run_test();
  end
  
  switch_rtl duv(
    .clk(clk),
    .rst(vif.rst),
    .valid(vif.valid),
    .ready(vif.ready),
    .dest(vif.dest),
    .len(vif.len),
    .data(vif.data),
    .sop(vif.sop),
    .eop(vif.eop),
    .out_valid(vif.out_valid),
    .out_data(vif.out_data),
    .out_sop(vif.out_sop),
    .out_eop(vif.out_eop)
  );
  
  bind switch_rtl switch_assertion assertion(
    .clk(clk),
    .rst(rst),
    .valid(valid),
    .ready(ready),
    .dest(dest),
    .len(len),
    .data(data),
    .sop(sop),
    .eop(eop),
    .out_valid(out_valid),
    .out_data(out_data),
    .out_sop(out_sop),
    .out_eop(out_eop) 
  );
  
endmodule
