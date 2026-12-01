class switch_out_agent extends uvm_agent;
  
  `uvm_component_utils(switch_out_agent)
  switch_out_mon out_m;
  
  function new(string name = "switch_out_agent",uvm_component parent);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    out_m = switch_out_mon::type_id::create("out_m");
  endfunction
  
endclass
