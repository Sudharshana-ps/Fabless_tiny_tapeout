`timescale 1ns / 1ps
module mux41_d(
    input [3:0] I,
    input [1:0] S,
    output Y
);
assign Y = (~S[1] & ~S[0] & I[0]) |
           (~S[1] &  S[0] & I[1]) |
           ( S[1] & ~S[0] & I[2]) |
           ( S[1] &  S[0] & I[3]);
endmodule
module mux81_d(
    input [7:0] I,
    input [2:0] S,
    output Y
);
wire Y0, Y1;
mux41_d M1(
    .I(I[3:0]),
    .S(S[1:0]),
    .Y(Y0)
);
mux41_d M2(
    .I(I[7:4]),
    .S(S[1:0]),
    .Y(Y1)
);
assign Y = (~S[2] & Y0) | (S[2] & Y1);
endmodule