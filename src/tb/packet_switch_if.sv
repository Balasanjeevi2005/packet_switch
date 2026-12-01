interface switch_if(input bit clk);
  
  //import uvm_pkg::*;
  logic rst,valid,ready,sop,eop;
  logic[1:0] dest;
  logic[0:3] len;
  logic[7:0] data;
  logic[3:0] out_valid,out_sop,out_data,out_eop;

  clocking drv_cb @(posedge clk);
    default input#1 output#1;
    output valid,ready,sop,eop,dest,len,data;
  endclocking
  
  clocking inp_mon_cb @(posedge clk);
    default input#1 output#1;
    input valid,ready,sop,eop,dest,len,data;
  endclocking
  
  clocking out_mon_cb @(posedge clk);
    default input#1 output#1;
    input out_valid,out_sop,out_data,out_eop;
  endclocking
  
  modport DRV(clocking drv_cb,input rst);
    modport INP_MON(clocking inp_mon_cb,input rst);
  modport OUT_MON(clocking out_mon_cb);
    
endinterface 
