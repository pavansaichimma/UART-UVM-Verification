class uart_driver extends uvm_driver #(uart_transaction);
    
  `uvm_component_utils(uart_driver)
  
  virtual uart_if vif;
  uvm_analysis_port #(uart_transaction) ap;
  
  function new(string name,uvm_component parent);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    ap=new("ap",this);
    if(!uvm_config_db #(virtual uart_if)::get(this,"","vif",vif))
       `uvm_fatal("DRV","Unable to get vif")
  endfunction
    
   task run_phase(uvm_phase phase);
    uart_transaction tr;
    
    vif.tx_start <= 1'b0;
    vif.data_in  <= 8'h00;
    
    @(negedge vif.rst);
        `uvm_info("DRV", "Reset deasserted, driver starting", UVM_LOW)
    
     forever begin
       seq_item_port.get_next_item(tr);
        `uvm_info("DRV", $sformatf("Driving data=8'h%0h", tr.data_in), UVM_MEDIUM)
       //$display("[%0t] DRV = %h",$time,tr.data_in);
       @(posedge vif.clk);
       vif.data_in <= tr.data_in;
       vif.tx_start <= 1'b1;
       @(posedge vif.clk);
       vif.tx_start <= 0;
       ap.write(tr);
       @(posedge vif.clk iff vif.tx_done);  
       seq_item_port.item_done();
     end
   endtask
    
endclass

