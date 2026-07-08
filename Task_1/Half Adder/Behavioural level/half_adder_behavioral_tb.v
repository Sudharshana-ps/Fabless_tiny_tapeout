`timescale 1ns / 1ps

module half_adder_behavioral_tb;

    reg A;
    reg B;

    wire Sum;
    wire Carry;

    // Instantiate the Unit Under Test (UUT)
    half_adder_behavioral uut (
        .A(A),
        .B(B),
        .Sum(Sum),
        .Carry(Carry)
    );

    initial begin

        A = 0; B = 0; #10;
        A = 0; B = 1; #10;
        A = 1; B = 0; #10;
        A = 1; B = 1; #10;

        $finish;

    end

endmodule
