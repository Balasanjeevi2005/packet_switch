class switch_test extends uvm_test;
  
  `uvm_component_utils(test)
  switch_env env;
  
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
  
endclass

class test_1 extends packet_switch_test;
  
  `uvm_component_utils(test)
  
  seq s1;
  function new(string name = "test",uvm_component parent);
    super.new(name,parent);
  endfunction
  
  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    s1 = seq::type_id_create("s1");
    s1.start(env.in_agnt.sqr);
    phase.phase_done.set_drain_time(this,20);
    phase.drop_objection(this);
  endtask
  
endclass
