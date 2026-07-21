class uart_monitor extends uvm_monitor;
  
  `uvm_component_utils(uart_monitor)
  
  uvm_analysis_port #(uart_transaction) ap;

  virtual uart_if vif;
  uart_transaction tr;

  function new(string name,uvm_component parent);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    ap = new("ap",this);
    if(!uvm_config_db #(virtual uart_if)::get(this," ","vif",vif))
       `uvm_fatal("MON","Unable to get vif")
  endfunction
       
  task run_phase(uvm_phase phase);
    uart_transaction tr;
    
     @(negedge vif.rst);
    `uvm_info("MON", "Reset deasserted, monitor starting", UVM_LOW)
    
    forever begin
      @(posedge vif.clk iff vif.rx_done);
      tr = uart_transaction::type_id::create("tr");
      tr.data_in = vif.data_out; //tr.data_out previous
       `uvm_info("MON", $sformatf("Captured data=8'h%0h", tr.data_in), UVM_MEDIUM)
      ap.write(tr);
      //$display("[%0t] MON = %h",$time,tr.data_in);
    end
  endtask

endclass
