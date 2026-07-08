`timescale 1ns / 1ps
module comp_4b_tb;
reg [3:0] A;
reg [3:0] B;
wire greater;
wire lesser;
wire equal;
comp_4b dut (
    .A(A),
    .B(B),
    .greater(greater),
    .lesser(lesser),
    .equal(equal)
);
initial begin
    A = 4'b0000; B = 4'b0000; #10;
    A = 4'b0001; B = 4'b0010; #10;
    A = 4'b0101; B = 4'b0011; #10;
    A = 4'b1111; B = 4'b1111; #10;
    A = 4'b1000; B = 4'b1001; #10;
    A = 4'b0111; B = 4'b0011; #10;
    #10;
    $finish;
end 
endmodule