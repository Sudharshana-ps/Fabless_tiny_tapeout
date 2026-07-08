`timescale 1ns / 1ps
module demux18_g_tb;
reg I;
reg [2:0] S;
wire [7:0] Y;
demux18_g uut(
    .I(I),
    .S(S),
    .Y(Y)
);
initial
begin
    I = 1'b1;
    S = 3'b000; #10;
    S = 3'b001; #10;
    S = 3'b010; #10;
    S = 3'b011; #10;
    S = 3'b100; #10;
    S = 3'b101; #10;
    S = 3'b110; #10;
    S = 3'b111; #10;
    $finish;
end

endmodule