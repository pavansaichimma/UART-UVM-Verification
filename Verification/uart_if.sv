interface uart_if(input logic clk);
    logic rst;
    logic tx_start; 
    logic tx_out; 
    logic tx_done; 
    logic rx_in; 
    logic rx_done; 
    logic [7:0] data_in; 
    logic [7:0] data_out; 
endinterface
