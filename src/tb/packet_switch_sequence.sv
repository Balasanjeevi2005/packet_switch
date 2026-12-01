class switch_base_seq extends uvm_sequence#(switch_transactions);
  
  `uvm_object_utils(switch_base_seq)
  switch_transactions req;
  
  function new(string name = "switch_base_seq",);
    super.new(name);
  endfunction
  
  virtual task body();  
  endtask
  
endclass

class switch_random_seq extends switch_base_seq;
  
  `uvm_object_utils(switch_random_seq)
   switch_transactions req;
  
  function new(string name = "switch_random_seq ",);
    super.new(name);
  endfunction
  
  virtual task body();
    req = switch_transactions::type_id::create("req");
    start_item(req);
    req.randomize();
    finish_item(req);  
  endtask
  
endclass
