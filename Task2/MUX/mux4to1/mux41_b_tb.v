`timescale 1ns/1ps

module mux41_b_tb;

    reg [3:0] in;
    reg [1:0] sel;
    wire y;

    // Instantiate the DUT
    mux41_b uut (
        .in(in),
        .sel(sel),
        .y(y)
    );

    initial begin

        $display("Time\tin\tsel\ty");
        $monitor("%0t\t%b\t%b\t%b", $time, in, sel, y);

        // Test Case 1
        in = 4'b1010;

        sel = 2'b00; #10;
        sel = 2'b01; #10;
        sel = 2'b10; #10;
        sel = 2'b11; #10;

        // Test Case 2
        in = 4'b1101;

        sel = 2'b00; #10;
        sel = 2'b01; #10;
        sel = 2'b10; #10;
        sel = 2'b11; #10;

        $finish;

    end

endmodule