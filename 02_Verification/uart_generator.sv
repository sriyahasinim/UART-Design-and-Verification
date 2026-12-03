task automatic generator;

    reg [7:0] test_data [0:5];
    integer i;

    begin
        test_data[0] = 8'h41;
        test_data[1] = 8'h55;
        test_data[2] = 8'hA3;
        test_data[3] = 8'hF0;
        test_data[4] = 8'h0F;
        test_data[5] = 8'hAA;

        $display("GENERATOR STARTED");

        for (i = 0; i < 6; i = i + 1) begin
            gen2drv.put(test_data[i]);
            gen2ref.put(test_data[i]);
            $display("GENERATED DATA = %h", test_data[i]);
        end
    end

endtask