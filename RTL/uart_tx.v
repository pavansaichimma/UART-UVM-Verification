module uart_tx (
    input  wire       clk,
    input  wire       rst,
    input  wire       tx_start,
    input  wire       tx_en,      // Baud pulse (1 clock wide)
    input  wire [7:0] data_in,
    output reg        tx_out,
    output reg        tx_done
);

 
    localparam idle  = 2'b00;
    localparam start = 2'b01;
    localparam data  = 2'b10;
    localparam stop  = 2'b11;

  reg [1:0] state;
  reg [2:0] bit_cnt;
  reg [7:0] data_reg;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state    <= idle;
            tx_out   <= 1'b1;     // Line idle = HIGH
            tx_done  <= 1'b0;
            bit_cnt  <= 3'd0;
            data_reg <= 8'd0;
        end 
        else begin
            tx_done <= 1'b0;  // Default (1-clock pulse)
            case (state)

                idle: begin
                    tx_out <= 1'b1;   // Line high
                    bit_cnt <= 3'd0;

                    if (tx_start) begin
                        data_reg <= data_in;
                        state    <= start;
                    end
                end

                start: begin
                    if (tx_en) begin
                        tx_out <= 1'b0;   // start bit = LOW
                        state  <= data;
                    end
                end

                data: begin
                    if (tx_en) begin
                        tx_out <= data_reg[bit_cnt];

                      if (bit_cnt == 3'd7)
                            state <= stop;
                        else
                            bit_cnt <= bit_cnt + 1'b1;
                    end
                end

                stop: begin
                    if (tx_en) begin
                        tx_out  <= 1'b1;   // stop bit = HIGH
                        tx_done <= 1'b1;   // 1-clock pulse
                        state   <= idle;
                    end
                end

                default: state <= idle;

            endcase
        end
    end

endmodule
