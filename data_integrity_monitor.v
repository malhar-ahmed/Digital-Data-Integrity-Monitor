module data_integrity_monitor (
    input  [7:0] sw,
    output [8:0] led
);

    wire [3:0] difference;
    wire [2:0] error_count;

    // Each XOR bit is 1 only when the two corresponding data bits differ.
    assign difference = sw[3:0] ^ sw[7:4];

    // Extend each bit to three bits so the sum can represent 0 through 4.
    assign error_count =
        {2'b00, difference[0]} +
        {2'b00, difference[1]} +
        {2'b00, difference[2]} +
        {2'b00, difference[3]};

    assign led[3:0] = difference;
    assign led[6:4] = error_count;
    assign led[7] = (difference == 4'b0000);
    assign led[8] = (difference != 4'b0000);

endmodule
