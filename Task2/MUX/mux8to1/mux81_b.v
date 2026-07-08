`timescale 1ns / 1ps
module mux4_behavioral(
    input [3:0] I,
    input [1:0] S,
    output reg Y
);
always @(*)
begin
    case(S)
        2'b00: Y = I[0];
        2'b01: Y = I[1];
        2'b10: Y = I[2];
        2'b11: Y = I[3];
    endcase
end
endmodule
module mux81_b(
    input [7:0] I,
    input [2:0] S,
    output reg Y
);
wire Y0, Y1;
mux4_behavioral M1(
    .I(I[3:0]),
    .S(S[1:0]),
    .Y(Y0)
);
mux4_behavioral M2(
    .I(I[7:4]),
    .S(S[1:0]),
    .Y(Y1)
);
always @(*)
begin
    case(S[2])
        1'b0: Y = Y0;
        1'b1: Y = Y1;
    endcase
end
endmodule