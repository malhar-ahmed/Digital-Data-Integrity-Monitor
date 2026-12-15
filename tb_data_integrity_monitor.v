`timescale 1ns/1ps

module tb_data_integrity_monitor;

    reg [7:0] sw;
    wire [8:0] led;
    integer original_value, received_value;
    integer tests_passed;

    data_integrity_monitor dut (
        .sw(sw),
        .led(led)
    );

    // Independent expected result: compare one bit at a time.
    task check_case;
        input [3:0] original;
        input [3:0] received;
        reg [3:0] expected_difference;
        reg [2:0] expected_count;
        integer bit_index;
        begin
            sw = {received, original};
            expected_difference = 4'b0000;
            expected_count = 3'b000;

            for (bit_index = 0; bit_index < 4; bit_index = bit_index + 1) begin
                if (original[bit_index] != received[bit_index]) begin
                    expected_difference[bit_index] = 1'b1;
                    expected_count = expected_count + 3'd1;
                end
            end

            #10;
            if (led[3:0] !== expected_difference ||
                led[6:4] !== expected_count ||
                led[7] !== (expected_count == 0) ||
                led[8] !== (expected_count != 0)) begin
                $display("FAIL: original=%b received=%b led=%b",
                         original, received, led);
                $finish;
            end

            tests_passed = tests_passed + 1;
        end
    endtask

    initial begin
        tests_passed = 0;

        // Five demonstration cases: visible at 0 to 50 ns.
        check_case(4'b0000, 4'b0000);
        check_case(4'b1010, 4'b1010);
        check_case(4'b1010, 4'b1000);
        check_case(4'b1010, 4'b0110);
        check_case(4'b1010, 4'b0101);

        // All 16 x 16 possible input pairs.
        for (original_value = 0; original_value < 16; original_value = original_value + 1)
            for (received_value = 0; received_value < 16; received_value = received_value + 1)
                check_case(original_value[3:0], received_value[3:0]);

        $display("PASS: %0d checks (5 demonstration + 256 exhaustive).", tests_passed);
        $finish;
    end

endmodule
