task automatic driver;

    reg [7:0] data;
    integer timeout_count;

    begin
        $display("DRIVER STARTED");

        repeat (6) begin
            gen2drv.get(data);

            while (busy !== 1'b0)
                @(negedge clk);

            @(negedge clk);
            data_in = data;
            wr_en = 1'b1;

            @(negedge clk);
            wr_en = 1'b0;

            timeout_count = 0;

            while (rdy !== 1'b1 && timeout_count < 500000) begin
                @(negedge clk);
                timeout_count = timeout_count + 1;
            end

            if (rdy === 1'b1) begin
                repeat (2) @(negedge clk);
                rdy_clr = 1'b1;
                @(negedge clk);
                rdy_clr = 1'b0;
            end
            else begin
                $display("DRIVER TIMEOUT");
            end
        end
    end

endtask