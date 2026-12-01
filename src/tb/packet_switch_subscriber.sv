class switch_subscriber extends uvm_component;
  
  `uvm_component_utils(switch_subscriber)
  switch_transactions tr
  
  covergroup cg;
    
    cp_sop:coverpoint tr.rst_n(
      bins low  = {0};
      bins high = {1};
    );
    
    cp_eop:coverpoint tr.ui_in[4](
      bins low  = {0};
      bins high = {1};
    );
    
    cp_len:coverpoint tr.ui_in[0](
      bins low  = {4'b0000};
      bins mid[]= {[4'b0001:4'b1110]};
      bins high = {4'b1111};
    );
    
    cp_dest:coverpoint tr.ui_in[1](
      bins port[] = {[0:3]};
    );
    
    cp_valid:coverpoint tr.ui_in[2](
      bins low  = {0};
      bins high = {1};
    );
    
    cp_ready:coverpoint tr.ui_in[3](
      bins low  = {0};
      bins high = {1};
    );
    
    cp_cross_valid_ready:cross cp_valid,cp_ready;   
    cp_cross_dest_sop_eop:cross dest,sop,eop;
 
  endgroup
  
  function new(string name = "packet_switch_subscriber",uvm_component parent);
    super.new(name,parent);
    cg=new();
  endfunction
  
  function void write(switch_transactions tx);
    $cast(tr,tx);
    cg.sample();
  endfunction
  
endclass
