module demux14_b(
    input I,
    input [1:0] S,
    output reg [3:0] Y
);
always @(*)
begin
    Y = 4'b0000;
    case(S)
        2'b00: Y[0] = I;
        2'b01: Y[1] = I;
        2'b10: Y[2] = I;
        2'b11: Y[3] = I;
    endcase
end
endmodule
module demux18_b(
    input I,
    input [2:0] S,
    output [7:0] Y
);
reg I0, I1;
always @(*)
begin
    if(S[2] == 1'b0)
    begin
        I0 = I;
        I1 = 1'b0;
    end
    else
    begin
        I0 = 1'b0;
        I1 = I;
    end
end
demux14_b D1(
    .I(I0),
    .S(S[1:0]),
    .Y(Y[3:0])
);
demux14_b D2(
    .I(I1),
    .S(S[1:0]),
    .Y(Y[7:4])
);
endmodule