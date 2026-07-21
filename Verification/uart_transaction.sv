class uart_transaction extends uvm_sequence_item;

    rand bit [7:0] data_in;
  
  	constraint c_corners {
        data_in dist {
            8'h00           := 10,   // all zeros
            8'hFF           := 10,   // all ones
            8'hAA           := 10,   // 10101010
            8'h55           := 10,   // 01010101
            [8'h01:8'hFE]   := 60    // random range
        };
    }
    	
  	`uvm_object_utils_begin(uart_transaction)
  		`uvm_field_int(data_in, UVM_ALL_ON)
	`uvm_object_utils_end
    
  function new(string name = "uart_transaction");
    super.new(name);
  endfunction

  function string convert2string();
    return $sformatf("data_in=8'h%0h (%08b)", data_in, data_in);
  endfunction
  
endclass

