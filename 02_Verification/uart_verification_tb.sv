`timescale 1ns/1ps

module uart_verification_tb;

    reg clk;
    reg rst;
    reg [7:0] data_in;
    reg wr_en;
    reg rdy_clr;

    wire rdy;
    wire busy;
    wire [7:0] data_out;

    mailbox #(reg [7:0]) gen2drv = new();
    mailbox #(reg [7:0]) gen2ref = new();
    mailbox #(reg [7:0]) expected_mbx = new();
    mailbox #(reg [7:0]) actual_mbx = new();

    uart_top dut(
        rst,
        data_in,
        wr_en,
        clk,
        rdy_clr,
        rdy,
        busy,
        data_out
    );

    initial clk = 0;

    always #5 clk = ~clk;

    `include "uart_generator.sv"
    `include "uart_driver.sv"
    `include "uart_monitor.sv"
    `include "uart_reference_model.sv"
    `include "uart_scoreboard.sv"

    initial begin
        rst = 1'b1;
        data_in = 8'h00;
        wr_en = 1'b0;
        rdy_clr = 1'b0;

        repeat (2) @(negedge clk);

        rst = 1'b0;

        fork
            generator();
            driver();
            monitor();
            reference_model();
            scoreboard();
        join

        $display("UART VERIFICATION COMPLETED");

        $finish;
    end

endmodule