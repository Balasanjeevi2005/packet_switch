class switch_driver extends uvm_driver#(switch_transactions);
  
  `uvm_component_utils(switch_driver)
  switch_if.DRV vif;
  transactions tr;
  bit done = 1;
  
  function new(string name = "switch_driver",uvm_component parent);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db#(virtual switch_if)::get(this,"","switch_if",vif))
      `uvm_fatal("config error","unable to get interface in inp_drv");
  endfunction

  task run_phase(uvm_phase phase);
    drive_zero();
    @(negedge vif.rst);
    forever begin
      drive();
    end
  endtask
  
  task drive_zero();
    vif.sop   <= 1'b0;
    vif.eop   <= 1'b0;
    vif.valid <= 1'b0;
    vif.ready <= 1'b0;
    vif.dest  <= 2'b00;
    vif.len   <= 16'd0;
    vif.data  <= 8'd0;
  endtask
  
  task drive();
    seq_item_port.get_next_item(tr);
    if(vif.rst)begin
      `uvm_info("reset_asserted","disabled the transactions & driving zero",UVM_MEDIUM);
      drive_zero();
      tr.seq_item_done();
      continue;
    end
 
    @(vif.drv_cb);
    vif.sop   <= tr.sop;
    vif.eop   <= tr.eop;
    vif.valid <= tr.valid;
    vif.ready <= tr.ready;
    vif.dest  <= tr.dest;
    vif.len   <= tr.len;
    vif.data  <= tr.data;

    tr.seq_item_done();
  endtask
  
endclass
