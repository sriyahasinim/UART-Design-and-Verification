task automatic scoreboard;

    reg [7:0] expected_data;
    reg [7:0] actual_data;

    integer pass_count;
    integer fail_count;

    begin
        pass_count = 0;
        fail_count = 0;

        $display("SCOREBOARD STARTED");

        repeat (6) begin
            expected_mbx.get(expected_data);
            actual_mbx.get(actual_data);

            if (expected_data === actual_data) begin
                $display("PASS: Expected = %h Actual = %h",
                         expected_data, actual_data);
                pass_count = pass_count + 1;
            end
            else begin
                $display("FAIL: Expected = %h Actual = %h",
                         expected_data, actual_data);
                fail_count = fail_count + 1;
            end
        end

        $display("-----------------------------");
        $display("TOTAL PASSED = %0d", pass_count);
        $display("TOTAL FAILED = %0d", fail_count);
        $display("-----------------------------");
    end

endtask