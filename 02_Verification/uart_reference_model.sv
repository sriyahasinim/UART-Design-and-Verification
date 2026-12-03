task automatic reference_model;

    reg [7:0] data;
    reg [7:0] expected_data;

    begin
        $display("REFERENCE MODEL STARTED");

        repeat (6) begin
            gen2ref.get(data);

            expected_data = data;

            expected_mbx.put(expected_data);

            $display("EXPECTED DATA = %h", expected_data);
        end
    end

endtask