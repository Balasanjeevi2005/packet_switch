class switch_sequencer extends uvm_sequencer#(switch_transactions);
  
  `uvm_component_utils(switch_sequencer)
  
  function new(string name =  "switch_sequencer",uvm_component parent);
    super.new(name,parent);
  endfunction
  
endclass
