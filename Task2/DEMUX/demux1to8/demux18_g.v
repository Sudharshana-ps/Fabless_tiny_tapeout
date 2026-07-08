`timescale 1ns / 1ps
module demux14_g(
    input I,
    input [1:0] S,
    output [3:0] Y
);
wire s0_not, s1_not;
not (s0_not, S[0]);
not (s1_not, S[1]);
and (Y[0], I, s1_not, s0_not);
and (Y[1], I, s1_not, S[0]);
and (Y[2], I, S[1], s0_not);
and (Y[3], I, S[1], S[0]);
endmodule
module demux18_g(
    input I,
    input [2:0] S,
    output [7:0] Y
);
wire I0, I1;
wire s2_not;
not (s2_not, S[2]);
and (I0, I, s2_not);
and (I1, I, S[2]);
demux14_g D1(
    .I(I0),
    .S(S[1:0]),
    .Y(Y[3:0])
);
demux14_g D2(
    .I(I1),
    .S(S[1:0]),
    .Y(Y[7:4])
);
endmodule