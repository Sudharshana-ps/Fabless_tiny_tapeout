`timescale 1ns / 1ps
module demux14_d(
    input I,
    input [1:0] S,
    output [3:0] Y
);
assign Y[0] = I & ~S[1] & ~S[0];
assign Y[1] = I & ~S[1] &  S[0];
assign Y[2] = I &  S[1] & ~S[0];
assign Y[3] = I &  S[1] &  S[0];
endmodule
module demux18_d(
    input I,
    input [2:0] S,
    output [7:0] Y
);
wire I0, I1;
assign I0 = I & ~S[2];
assign I1 = I &  S[2];
demux14_d D1(
    .I(I0),
    .S(S[1:0]),
    .Y(Y[3:0])
);
demux14_d D2(
    .I(I1),
    .S(S[1:0]),
    .Y(Y[7:4])
);
endmodule