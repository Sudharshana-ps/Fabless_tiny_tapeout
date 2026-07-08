`timescale 1ns / 1ps
module comp_4b(
    input [3:0] A,
    input [3:0] B,
    output reg greater,
    output reg lesser,
    output reg equal
);
always @(*) begin
    if (A > B) begin
        greater = 1;
        lesser  = 0;
        equal   = 0;
    end
    else if (A < B) begin
        greater = 0;
        lesser  = 1;
        equal   = 0;
    end
    else begin
        greater = 0;
        lesser  = 0;
        equal   = 1;
    end
end
endmodule