class switch_base_test extends uvm_test;
  
  `uvm_component_utils(test)
  switch_env env;
  switch_base_seq seq;
  function new(string name = "switch_test",uvm_component parent);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    env = switch_env::type_id::create("env",this);
  endfunction
  
  function void end_of_elaboration_phase(uvm_phase phase);
    super.end_of_elaboration_phase(phase);
    uvm_top.print_topology();
  endfunction
  
  virtual task run_stimulus(uvm_phase phase);
    seq = switch_base_seq::type_id_create("seq");
    seq.start(env.in_agnt.sqr);
  endtask
  
  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    run_stimulus(phase);
    phase.phase_done.set_drain_time(this,20);
    phase.drop_objection(this);
  endtask
  
endclass

class switch_random_test extends switch_base_test;
  
  `uvm_component_utils(switch_random_test)
  switch_random_seq seq;
  
  function new(string name = "switch_random_test",uvm_component parent);
    super.new(name,parent);
  endfunction
  
  virtual task run_stimulus(uvm_phase phase);
    seq = switch_random_seq::type_id_create("seq");
    seq.start(env.in_agnt.sqr);
  endtask
  
endclass
