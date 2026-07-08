`timescale 1ns / 1ps
module mux41_gate(
    input [3:0] I,
    input [1:0] S,
    output Y
);
wire s0_not, s1_not;
wire w1, w2, w3, w4;
not (s0_not, S[0]);
not (s1_not, S[1]);
and (w1, I[0], s1_not, s0_not);
and (w2, I[1], s1_not, S[0]);
and (w3, I[2], S[1], s0_not);
and (w4, I[3], S[1], S[0]);
or (Y, w1, w2, w3, w4);
endmodule

module mux81_gate(
    input [7:0] I,
    input [2:0] S,
    output Y
);
wire Y0, Y1;
wire S2_not;
wire w1, w2;
mux41_gate M1(
    .I(I[3:0]),
    .S(S[1:0]),
    .Y(Y0)
);
mux41_gate M2(
    .I(I[7:4]),
    .S(S[1:0]),
    .Y(Y1)
);
not (S2_not, S[2]);
and (w1, Y0, S2_not);
and (w2, Y1, S[2]);
or (Y, w1, w2);
endmodule