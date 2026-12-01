class switch_transactions extends uvm_sequence_item;
  
  rand bit      sop,eop,valid,ready;
  rand bit[1:0] dest;
  rand bit[0:3] len;
  rand bit[7:0] data;
  bit rst;
  
  logic      out_sop[0:3];  
  logic      out_eop[0:3];  
  logic      out_valid[0:3];
  logic[7:0] out_data[0:3];
   
  
  `uvm_object_utils(switch_transactions)
  
  constraint c1 {soft valid dist {0:=1,1:=9};}
  constraint c2 {soft ready dist {0:=1,1:=9};}
  constraint c3 {soft dest  dist {[0:3]:=1};}
  constraint c3 {soft len   dist {0:=1,[1:15]:=9};}

  function new(string name = "switch_transactions");
    super.new(name);
  endfunction
  
endclass
