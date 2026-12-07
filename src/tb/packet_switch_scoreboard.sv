class switch_scoreboard extends uvm_scoreboard;
  
  `uvm_component_utils(switch_scoreboard)
  
  uvm_tlm_analysis_fifo#(switch_transactions)inp_mon_fifo;
  uvm_tlm_analysis_fifo#(switch_transactions)out_mon_fifo;

  switch_transactions in_tr;
  switch_transactions out_tr;
  
  bit s_flag = 1'b0;
  //bit e_flag = 1'b0;
  bit[3:0] len_flag = 4'b0000;
  bit[3:0] temp_len = 4'b0000;
  bit[1:0] dest_flag = 2'b00;
  
  function new(string name = "switch_scoreboard",uvm_component parent);
    super.new(name,parent);
    inp_mon_fifo = new("inp_mon_fifo",this);
    out_mon_fifo = new("out_mon_fifo",this); 
  endfunction
  
  task run_phase(uvm_phase phase);
    forever begin
      inp_mon_fifo.get(in_tr);
      out_mon_fifo.get(out_tr);
      evaluate(in_tr,out_tr);
    end
  endtask
  
  //check whether all the outputs are zero
  task default_out();
    for(int i = 0;i<4;i++)begin
      //sop
      if(out_tr.out_sop[i]==1'b0)
        `uvm_info("SOP",$sformatf("Matched with expected SOP[%0d]",i),UVM_MEDIUM);
      else begin
        `uvm_error("SOP",$sformatf("Mismatch with expected SOP[%0d]",i));
        `uvm_info("SOP_value",$sformatf("actual SOP[%0d] = %0d,expected SOP[%0d] = 0",i,out_tr.out_sop[i],i),UVM_MEDIUM);
      end
      //eop
      if(out_tr.out_eop[i]==1'b0)
        `uvm_info("EOP",$sformatf("Matched with expected EOP[%0d]",i),UVM_MEDIUM);
      else begin
        `uvm_error("EOP",$sformatf("Mismatch with expected EOP[%0d]",i));
        `uvm_info("EOP_value",$sformatf("actual EOP[%0d] = %0d,expected EOP[%0d] = 0",i,out_tr.out_eop[i],i),UVM_MEDIUM);
      end
      //valid
      if(out_tr.out_valid[i]==1'b0)
        `uvm_info("VALID",$sformatf("Matched with expected VALID[%0d]",i),UVM_MEDIUM);
      else begin
        `uvm_error("VALID",$sformatf("Mismatch with expected VALID[%0d]",i));
        `uvm_info("VALID_value",$sformatf("actual VALID[%0d] = %0d,expected VALID[%0d] = 0",i,out_tr.out_valid[i],i),UVM_MEDIUM);
      end
      //data
      if(out_tr.out_data[i]==8'h00)
        `uvm_info("DATA",$sformatf("Matched with expected DATA[%0d]",i),UVM_MEDIUM);
      else begin
        `uvm_error("DATA",$sformatf("Mismatch with expected DATA[%0d]",i));
        `uvm_info("DATA_value",$sformatf("actual DATA[%0d] = %0b,expected DATA[%0d] = 8'b0000_0000",i,out_tr.out_data[i],i),UVM_MEDIUM);
      end
    end
  endtask

  //check non connected ports
  task check_other_value();
    for(int i = 0;i<4;i++)begin
      if(i!=in_tr.dest)begin
        //sop
        if(out_tr.out_sop[i]==1'b0)
          `uvm_info("SOP",$sformatf("Matched with expected SOP[%0d]",i),UVM_MEDIUM);
        else begin
          `uvm_error("SOP",$sformatf("Mismatch with expected SOP[%0d]",i));
          `uvm_info("SOP_value",$sformatf("actual SOP[%0d] = %0d,expected SOP[%0d] = 0",i,out_tr.out_sop[i],i),UVM_MEDIUM);
        end
        //eop
        if(out_tr.out_eop[i]==1'b0)
          `uvm_info("EOP",$sformatf("Matched with expected EOP[%0d]",i),UVM_MEDIUM);
        else begin
          `uvm_error("EOP",$sformatf("Mismatch with expected EOP[%0d]",i));
          `uvm_info("EOP_value",$sformatf("actual EOP[%0d] = %0d,expected EOP[%0d] = 0",i,out_tr.out_eop[i],i),UVM_MEDIUM);
        end
        //valid
        if(out_tr.out_valid[i]==1'b0)
          `uvm_info("VALID",$sformatf("Matched with expected VALID[%0d]",i),UVM_MEDIUM);
        else begin
          `uvm_error("VALID",$sformatf("Mismatch with expected VALID[%0d]",i));
          `uvm_info("VALID_value",$sformatf("actual VALID[%0d] = %0d,expected VALID[%0d] = 0",i,out_tr.out_valid[i],i),UVM_MEDIUM);
        end
        //data
        if(out_tr.out_data[i]==8'h00)
          `uvm_info("DATA",$sformatf("Matched with expected DATA[%0d]",i),UVM_MEDIUM);
        else begin
          `uvm_error("DATA",$sformatf("Mismatch with expected DATA[%0d]",i));
          `uvm_info("DATA_value",$sformatf("actual DATA[%0d] = %0b,expected DATA[%0d] = 8'b0000_0000",i,out_tr.out_data[i],i),UVM_MEDIUM);
        end
      end
    end
  endtask


  //check output sop matches the input sop for selected destination
  task check_sop();
    if(in_tr.sop == out_tr.out_sop[in_tr.des])
      `uvm_info("SOP",$sformatf("Matched with expected SOP[%0d]",in_tr.des),UVM_MEDIUM);
    else begin
      `uvm_error("SOP","Mismatch with expected SOP");
      `uvm_info("SOP_value",$sformatf("actual SOP[%0d] = %0d,expected SOP[%0d] = %0d",in_tr.des,out_tr.out_sop[in_tr.des],in_tr.des,in_tr.sop[in_tr.des]),UVM_MEDIUM);
    end
  endtask

  //check output eop matches the input eop for selected destination
  function bit check_eop();
    if(in_tr.eop == out_tr.out_eop[in_tr.des])
      `uvm_info("EOP",$sformatf("Matched with expected EOP[%0d]",in_tr.des),UVM_MEDIUM);
      return 1;
    else begin
      `uvm_error("EOP","Mismatch with expected EOP");
      `uvm_info("EOP_value",$sformatf("actual EOP[%0d] = %0d,expected EOP[%0d] = %0d",in_tr.des,out_tr.out_eop[in_tr.des],in_tr.des,in_tr.eop[in_tr.des]),UVM_MEDIUM);
      return 0;
    end
  endtask

 //check output valid matches the input valid for selected destination
  task check_valid();
   if(in_tr.valid == out_tr.out_valid[in_tr.des])
      `uvm_info("VALID",$sformatf("Matched with expected VALID[%0d]",in_tr.des),UVM_MEDIUM);
    else begin
      `uvm_error("VALID","Mismatch with expected VALID");
      `uvm_info("VALID_value",$sformatf("actual VALID[%0d] = %0d,expected VALID[%0d] = %0d",in_tr.des,out_tr.out_valid[in_tr.des],in_tr.des,in_tr.valid[in_tr.des]),UVM_MEDIUM);
    end
  endtask

  //check output data matches the input data for selected destination
  task check_data();
    if(in_tr.DATA == out_tr.out_DATA[in_tr.des])
      `uvm_info("DATA",$sformatf("Matched with expected DATA[%0d]",in_tr.des),UVM_MEDIUM);
    else begin
      `uvm_error("DATA","Mismatch with expected DATA");
      `uvm_info("DATA_value",$sformatf("actual DATA[%0d] = %0d,expected DATA[%0d] = %0d",in_tr.des,out_tr.out_data[in_tr.des],in_tr.des,in_tr.data[in_tr.des]),UVM_MEDIUM);
    end
  endtask


  task clear();
    s_flag = 1'b0;
    //e_flag = 1'b0;
    len_flag = 4'b0000;
    des_flag = 2'b00;
  endtask

  function bit check_flag();
    if((in_tr.len!=len_flag)||(in_tr.des!=des_flag)||(!in_tr.ready)||(!in_tr.valid))begin
      `uvm_info("input_invalid",$sformatf("unstable input so clearing the packet at t = %0d",$time),UVM_HIGH);
      clear();
      return 0;
    end
    return 1;
  endtask
   
  task before_start();
    default_out();
  endtask
  
  task after_start();
    check_other_value();
    if(check_flag())begin
      if(len_flag==0)begin
        check_sop();
        check_eop();
        check_valid();
        //data
        if(out_tr.out_data[dest_flag])
          `uvm_info("DATA",$sformatf("Matched with expected DATA[%0d]",dest_flag),UVM_MEDIUM);
        else begin
          `uvm_error("DATA",$sformatf("Mismatch with expected DATA[%0d]",dest_flag));
          `uvm_info("DATA_value",$sformatf("actual DATA[%0d] = %0b,expected DATA[%0d] = 8'b0000_0000",dest_flag,out_tr.out_data[dest_flag],dest_flag),UVM_MEDIUM);
        end
        clear();
      end
      else begin
        if(temp_len>1)begin
          check_sop();
          check_valid();
          check_data();
          if(!check_eop())begin
            clear();
            continue;
          end
          temp_len--;
        end
        else begin
          check_sop();
          check_valid();
          check_data();
          if(!in_tr.eop)begin
            `uvm_info("input_invalid",$sformatf("invalid input eop t = %0d",$time),UVM_HIGH);   
          end
          else begin
            check_eop();
          end
          clear();
        end
      end
    end:check_flag
  endtask
  
  task evaluate(transactions in_tr,transactions out_tr);
    //reset asserted
    if(in_tr.rst)begin
      default_out();
    end
    else begin
      if(in_tr.sop  && !s_flag)begin
        s_flag = 1'b1;
        len_flag = in_tr.len;
        temp_len = len_flag;
        dest_flag = in_tr.dest;
        after_start();
      end
      else if(in_tr.sop  && s_flag)begin
        `uvm_error("sop_error"," before end of packet another packet get started");
        
        `uvm_info("prev_packet","clearing previously started packet",UVM_HIGH);
        clear();
        s_flag = 1'b1;
        len_flag = in_tr.len;
        temp_len = len_flag;
        dest_flag = in_tr.dest;
        `uvm_info("new_packet","starting new packet",UVM_HIGH);
        after_start(); 
      end
      else if(!in_tr.sop  && s_flag)begin
        continue;
      end
      else begin
        before_start();
      end
    end
  endtask  
  
endclass
