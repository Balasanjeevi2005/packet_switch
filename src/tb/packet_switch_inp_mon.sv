class switch_inp_mon extends uvm_monitor;
  
  `uvm_component_utils(switch_inp_mon)
  
  uvm_analysis_port#(switch_transactions)inp_mon_port;
  virtual switch_if.INP_MON vif;
  switch_transactions tr;
  
  function new(string name = "switch_inp_mon",uvm_component parent);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db#(virtual switch_if)::get(this,"","switch_if",vif))
      `uvm_fatal("config error","unable to get interface in inp_mon");
    inp_mon_Port = new("inp_mon_port",this);
  endfunction
  
  task run_phase(uvm_phase phase);
    
    tr = transactions::type_id::create("tr");
    forever begin
      @(vif.inp_mon_cb);
      tr.valid = vif.inp_mon_cb.valid; 
      tr.ready = vif.inp_mon_cb.ready;
      tr.dest  = vif.inp_mon_cb.dest;
      tr.len   = vif.inp_mon_cb.len; 
      tr.data  = vif.inp_mon_cb.data;
      tr.sop   = vif.inp_mon_cb.sop;
      tr.eop   = vif.inp_mon_cb.eop;
  
      inp_mon_port.write(tr);
    end
    
  endtask
  
endclass
