module baudrate_gen(clk,rst,tx_en,rx_en);
input clk,rst;
output reg tx_en,rx_en; 
parameter clk_freq = 25000000; //Input clock frequency 25MHz
parameter baud_rate = 115200;    //115200 baud rate          
parameter tx_cycles = clk_freq/baud_rate; //434 cycles for 115200 baud rate
parameter rx_cycles = clk_freq/(baud_rate*16); //16x oversampling for RX to improve accuracy
parameter tx_width = $clog2(tx_cycles); //Number of bits required to count up to tx_cycles
parameter rx_width = $clog2(rx_cycles); //Number of bits required to count up to rx_cycles
reg [tx_width-1:0] tx_count;    //Counter for TX baud rate generation
reg [rx_width-1:0] rx_count;    //Counter for RX baud rate generation

//Baud rate generator for TX
always @(posedge clk or posedge rst) begin
  if(rst) begin
    tx_count <= 0;
    tx_en <= 0;
  end
  else begin
    if (tx_count == 9'(tx_cycles-1)) begin
      tx_count <= 0;
      tx_en <= 1'b1;
    end
    else begin
      tx_count <= tx_count + 1'b1;
      tx_en <= 1'b0;
    end
  end
end

//Baud rate generator for RX
always @(posedge clk or posedge rst) begin
  if(rst) begin
    rx_count <= 0;
    rx_en <= 1'b0;
  end
  else begin
    if (rx_count == 5'(rx_cycles-1)) begin
    rx_count <= 0;
    rx_en <= 1'b1;
  end
  else begin
    rx_count <= rx_count + 1'b1;
    rx_en <= 1'b0;
  end
  end
end
endmodule
