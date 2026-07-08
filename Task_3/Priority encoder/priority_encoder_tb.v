`timescale 1ns / 1ps
module priority_encoder_tb;
    reg  [3:0] i;
    wire [1:0] y;
    wire v;
    priority_encoder uut (
        .i(i),
        .y(y),
        .v(v)
    );
    initial begin
        i = 4'b0000; #10;   
        i = 4'b0001; #10;  
        i = 4'b0010; #10;   
        i = 4'b0100; #10;   
        i = 4'b1000; #10;  
        i = 4'b0011; #10;   
        i = 4'b0110; #10;  
        i = 4'b1100; #10;   
        i = 4'b1111; #10;  
        $finish;
    end
endmodule