class uart_coverage extends uvm_subscriber #(uart_transaction);

	`uvm_component_utils(uart_coverage)
  	
  	covergroup uart_data_cg;
      cp_data: coverpoint trans.data_in {
        bins zero       = {8'h00};          // all zeros
        bins ones       = {8'hFF};          // all ones
        bins alt_10     = {8'hAA};          // 10101010
        bins alt_01     = {8'h55};          // 01010101
        bins low_range  = {[8'h01:8'h7F]};  // lower half
        bins high_range = {[8'h80:8'hFE]};  // upper half
      }
    endgroup
  
    virtual uart_if vif;
  	uart_transaction trans;

	function new(string name, uvm_component parent);
      super.new(name, parent);
      uart_data_cg = new();
    endfunction
 
    // Called automatically when monitor writes to analysis port
    function void write(uart_transaction t);
        trans = t;
        uart_data_cg.sample();
        `uvm_info("COV",$sformatf("Sampled data=8'h%0h  Coverage=%.2f%%",t.data_in, uart_data_cg.get_coverage()),UVM_HIGH)
    endfunction
 
    function void report_phase(uvm_phase phase);
        `uvm_info("COV", "==========================================", UVM_NONE)
        `uvm_info("COV", "         COVERAGE REPORT                 ", UVM_NONE)
        `uvm_info("COV",$sformatf("  Data Coverage : %.2f%%",uart_data_cg.get_coverage()),UVM_NONE)
        `uvm_info("COV", "==========================================", UVM_NONE)
    endfunction

endclass
