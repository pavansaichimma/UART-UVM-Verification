class uart_test extends uvm_test;
  
  `uvm_component_utils(uart_test)
  
  uart_env env;
  uart_sequence seq;
 
  function new(string name,uvm_component parent);
    super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    env = uart_env::type_id::create("env",this);
  endfunction
  
  function void end_of_elaboration_phase(uvm_phase phase);
    super.end_of_elaboration_phase(phase);
    uvm_top.print_topology();
  endfunction
  
  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    seq = uart_sequence::type_id::create("seq");
    seq.start(env.agt.seqr);
    #5000000;
    phase.drop_objection(this);
  endtask
  
endclass
