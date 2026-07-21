`uvm_analysis_imp_decl(_expected)   
`uvm_analysis_imp_decl(_actual)

class uart_scoreboard extends uvm_scoreboard;

  `uvm_component_utils(uart_scoreboard)
  
  uvm_analysis_imp_expected #(uart_transaction, uart_scoreboard) exp_imp;
  uvm_analysis_imp_actual   #(uart_transaction, uart_scoreboard) act_imp;
  
   uart_transaction exp_q[$];
 
   int pass_count = 0;
   int fail_count = 0;
   int total      = 0;
  
  
  function new(string name,uvm_component parent);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    exp_imp = new("exp_imp", this);   
    act_imp = new("act_imp", this);   
  endfunction
  
  function void write_expected(uart_transaction tr);
    uart_transaction clone_tr;
    $cast(clone_tr, tr.clone());
    exp_q.push_back(clone_tr);
    `uvm_info("SB",$sformatf("Expected queued: 8'h%0h  q_size=%0d",
              tr.data_in, exp_q.size()),UVM_HIGH)
  endfunction

 function void write_actual(uart_transaction act);
    uart_transaction exp;
    total++;
    if(exp_q.size() == 0) begin
      `uvm_error("SB","No expected transaction in queue")
      return;
    end
    exp = exp_q.pop_front();
    if(act.data_in === exp.data_in) begin
      `uvm_info("SB",$sformatf("PASS [%0d]  TX=8'h%0h  RX=8'h%0h",
                total, exp.data_in, act.data_in),UVM_LOW)
      pass_count++;
    end else begin
      `uvm_error("SB",$sformatf("FAIL [%0d]  TX=8'h%0h  RX=8'h%0h <-- MISMATCH",
                total, exp.data_in, act.data_in))
      fail_count++;
    end
  endfunction
     
  function void report_phase(uvm_phase phase);
    `uvm_info("SB", "==========================================", UVM_NONE)
    `uvm_info("SB", "         SCOREBOARD REPORT               ", UVM_NONE)
    `uvm_info("SB", $sformatf("  TOTAL : %0d", total),      UVM_NONE)
    `uvm_info("SB", $sformatf("  PASS  : %0d", pass_count), UVM_NONE)
    `uvm_info("SB", $sformatf("  FAIL  : %0d", fail_count), UVM_NONE)
    `uvm_info("SB", "==========================================", UVM_NONE)
    if(fail_count == 0)
      `uvm_info("SB", "*** ALL TESTS PASSED ***", UVM_NONE)
      else
        `uvm_error("SB", "*** SOME TESTS FAILED ***")
  endfunction

endclass
