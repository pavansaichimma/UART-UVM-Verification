module uart_assertions (
    input logic clk,
    input logic rst,
    input logic tx_start,
    input logic tx_done,
    input logic rx_done,
    input logic tx_out,
    input logic [7:0] data_out
);
  // #1
  property p_tx_complete;
    @(posedge clk) disable iff(rst)
    tx_start |-> ##[1:2500] tx_done;
  endproperty
  
  assert property(p_tx_complete)
    else
      $error("[ASSERT FAIL] TX did not complete after tx_start");
    
  // #2
  property p_tx_idle;
    @(posedge clk) disable iff (rst)
    tx_done |-> tx_out == 1'b1;
  endproperty
    
  assert property(p_tx_idle)
    else
      $error("[ASSERT FAIL] tx_out not HIGH at tx_done");
    
  // #3  
  property p_rx_valid;
    @(posedge clk)
    rx_done |-> !$isunknown(data_out);
  endproperty
  
  assert property (p_rx_valid)
    else
      $error("[ASSERT FAIL] data_out has X/Z when rx_done");

  // #4
  property p_tx_done;
    @(posedge clk) disable iff (rst)
     tx_done |=> !tx_done;
   endproperty
    
  assert property (p_tx_done)
    else
      $error("[ASSERT FAIL] tx_done held high more than 1 cycle");
   
  // #5
  property p_rx_done;
    @(posedge clk) disable iff (rst)
    rx_done |=> !rx_done;
  endproperty
     
  assert property (p_rx_done)
    else
      $error("[ASSERT FAIL] rx_done held high more than 1 cycle");
 
  // #6
  property p_reset;
    @(posedge clk)
    $fell(rst) |=> tx_out == 1'b1;
  endproperty
      
    assert property (p_reset)
    else
      $error("[ASSERT FAIL] tx_out not idle HIGH after reset");
    
endmodule
