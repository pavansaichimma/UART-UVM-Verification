class uart_sequence extends uvm_sequence #(uart_transaction);
  
  `uvm_object_utils(uart_sequence)
  
  function new(string name = "uart_sequence");
    super.new(name);
  endfunction
  
  task body();
    uart_transaction tr;
    repeat(1000) begin
      tr = uart_transaction::type_id::create("tr");
      start_item(tr);
      if(!tr.randomize())
        `uvm_error("SEQ","Randomization Fail")
      finish_item(tr);
    end
  endtask
endclass
