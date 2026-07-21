module uart_main(clk,rst,rx_in,data_in,tx_out,data_out,tx_done,rx_done,tx_start);
wire tx_en,rx_en;
input clk, rst, rx_in,tx_start;
input [7:0] data_in;
output tx_out;
output [7:0] data_out;
output tx_done, rx_done;

// Instantiation of baud rate generator
baudrate_gen baud_gen(
  .clk(clk),
  .rst(rst),
  .tx_en(tx_en),
  .rx_en(rx_en)
);
// Instantiation of UART transmitter
uart_tx transmitter(
  .clk(clk),
  .rst(rst),
  .tx_start(tx_start), // Signal to start transmission, should be controlled by testbench
  .data_in(data_in),
  .tx_out(tx_out),
  .tx_en(tx_en), 
  .tx_done(tx_done)
);
// Instantiation of UART receiver
uart_rx receiver(
  .clk(clk),
  .rst(rst),
  .rx_in(rx_in),
  .data_out(data_out),
  .rx_en(rx_en), 
  .rx_done(rx_done)
);
endmodule
