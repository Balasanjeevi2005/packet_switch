 class switch_out_mon extends uvm_monitor;
  
  `uvm_component_utils(switch_out_mon)
  uvm_analysis_port#(switch_transactions)out_mon_port;
  
  switch_if.OUT_MON vif;
  switch_transactions tr;
  
  function new(string name = "switch_out_mon",uvm_component parent);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db#(virtual switch_if)::get(this,"","switch_if",vif))
      `uvm_fatal("config error","unable to get interface in out_mon");
    out_mon_Port = new("out_mon_port",this);
  endfunction
  
  task run_phase(uvm_phase phase);
    
    tr = transactions::type_id::create("tr");
 
    tr.out_valid  = vif.out_mon_cb.out_valid;
    tr.out_data = vif.out_mon_cb.out_data;
    tr.out_sop  = vif.out_mon_cb.out_sop;
    tr.out_eop  = vif.out_mon_cb.out_eop;

    out_mon_port.write(tr);
    
  endtask
  
endclass
