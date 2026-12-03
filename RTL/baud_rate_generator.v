
module baud_rate_generator(
    input clk,
    input rst,
    output reg tx_enb,
    output reg rx_enb
);

reg [12:0] tx_counter;
reg [9:0] rx_counter;

always @(posedge clk) begin
    if (rst) begin
        tx_counter <= 0;
        tx_enb <= 0;
    end
    else begin
        if (tx_counter == 5207) begin
            tx_counter <= 0;
            tx_enb <= 1'b1;
        end
        else begin
            tx_counter <= tx_counter + 1'b1;
            tx_enb <= 1'b0;
        end
    end
end

always @(posedge clk) begin
    if (rst) begin
        rx_counter <= 0;
        rx_enb <= 0;
    end
    else begin
        if (rx_counter == 324) begin
            rx_counter <= 0;
            rx_enb <= 1'b1;
        end
        else begin
            rx_counter <= rx_counter + 1'b1;
            rx_enb <= 1'b0;
        end
    end
end

endmodule
