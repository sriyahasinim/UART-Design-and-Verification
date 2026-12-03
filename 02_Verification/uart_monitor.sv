task automatic monitor;

    reg [7:0] data;

    begin
        $display("MONITOR STARTED");

        repeat (6) begin
            @(posedge rdy);
            #1;
            data = data_out;
            actual_mbx.put(data);
            $display("MONITOR RECEIVED DATA = %h", data);
        end
    end

endtask