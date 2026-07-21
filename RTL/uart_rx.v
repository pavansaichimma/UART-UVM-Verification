module uart_rx(
    input clk,
    input rst,
    input rx_in,
    input rx_en,
    output reg [7:0] data_out,
    output reg rx_done
);

// State encoding
parameter idle  = 2'b00;
parameter start = 2'b01;
parameter data  = 2'b10;
parameter stop  = 2'b11;

reg [1:0] state;
reg [7:0] data_reg;
reg [4:0] sample_cnt;   // 0?15 for 16x oversampling
reg [2:0] bit_cnt;      // Counts 0?7

always @(posedge clk or posedge rst)
begin
    if (rst) begin
        state      <= idle;
        data_out   <= 8'd0;
        data_reg   <= 8'd0;
        sample_cnt <= 5'd0;
        bit_cnt    <= 3'd0;
        rx_done    <= 1'b0;
    end
    else begin
        rx_done <= 1'b0;   
        if (rx_en) begin
            case (state)
            idle: begin
                sample_cnt <= 0;
                bit_cnt    <= 0;
                if (rx_in == 1'b0)
                    state <= start;
            end

            start: begin
                if (sample_cnt == 5'd7) begin   
                    sample_cnt <= 0;
                    if (rx_in == 1'b0)
                        state <= data;
                    else
                        state <= idle;
                end
                else
                    sample_cnt <= sample_cnt + 1;
            end
            data: begin
                if (sample_cnt == 5'd15) begin
                    sample_cnt <= 0;
                    data_reg[bit_cnt] <= rx_in;

                  if (bit_cnt == 3'd7)
                        state <= stop;
                    else
                        bit_cnt <= bit_cnt + 1;
                end
                else
                    sample_cnt <= sample_cnt + 1;
            end

            stop: begin
                if (sample_cnt == 5'd15) begin
                    sample_cnt <= 0;

                    if (rx_in == 1'b1) begin
                        data_out <= data_reg;
                        rx_done  <= 1'b1;
                    end

                    state <= idle;
                end
                else
                    sample_cnt <= sample_cnt + 1;
            end

            default: state <= idle;

            endcase
        end
    end
end

endmodule
