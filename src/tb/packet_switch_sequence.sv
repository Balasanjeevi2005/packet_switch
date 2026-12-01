class switch_seq extends uvm_sequence#(transactions);
  
  `uvm_object_utils(switch_seq)
  transactions req;
  
  function new(string name = "switch_seq",);
    super.new(name);
  endfunction
  
  task body();
    req = transactions::type_id::create("req");
    start_item(req);
    req.randomize();
    finish_item(req);  
  endtask
  
endclass
