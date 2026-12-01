class switch_inp_agent extends uvm_agent;
  
  `uvm_component_utils(switch_inp_agent)
  switch_driver    drv;
  switch_inp_mon   in_m;
  switch_sequencer sqr;
  
  function new(string name = "switch_inp_agent",uvm_component parent);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    drv  = switch_driver::type_id::create("drv",this);
    in_m = switch_inp_mon::type_id::create("in_m",this);
    sqr  = switch_sequencer::type_id::create("sqr",this);
  endfunction
  
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    drv.seq_item_port.connect(sqr.seq_item_export);
  endfunction
  
endclass
