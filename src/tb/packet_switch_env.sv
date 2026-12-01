class switch_env extends uvm_environment;
  
  `uvm_component_utils(switch_env)
  switch_inp_agent  in_agnt;
  switch_out_agent  out_agnt;
  switch_subscriber sub_h;
  switch_scoreboard sb_h;
  
  function new(string name = "switch_env",uvm_component parent);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    in_agnt  = switch_inp_agent::type_id::create("in_agnt",this);
    out_agnt = switch_out_agent::type_id::create("out_agnt",this);
    sub_h    = switch_subscriber::type_id::create("sub_h",this);
    sb_h     = switch_scoreboard::type_id::create("sb_h",this);
  endfunction
  
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    //scoreboard connection from monitor
    in_agnt.in_mon.inp_mon_port.connect(sb_h.inp_mon_fifo.analysis_export);
    out_agnt.out_mon.out_mon_port.connect(sb_h.out_mon_fifo.analysis_export);
    //subscriber connection from monitor
    in_agnt.in_mon.inp_mon_port.connect(sub_h.analysis_export);
    out_agnt.out_mon.out_mon_port.connect(sub_h.analysis_export);
  endfunction
  
endclass
