package switch_pkg;

  import uvm_pkg::*;
  
  `include "uvm_macros.svh"

  `include "packet_switch_seq_item.sv";
  `include "packet_switch_sequence.sv";
  `include "packet_switch_sequencer.sv";

  `include "packet_switch_drv.sv";
  `include "packet_switch_inp_mon.sv";
  `include "packet_switch_inp_agent.sv";

  `include "packet_switch_out_mon.sv";
  `include "packet_switch_out_agent.sv";

  `include "packet_switch_scoreboard.sv";
  `include "packet_switch_subscriber.sv";

  `include "packet_switch_env.sv";
  `include "packet_switch_assertion.sv";
  `include "packet_switch_test.sv";

endpackage
