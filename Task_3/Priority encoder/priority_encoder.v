`timescale 1ns / 1ps

module priority_encoder (

    input  [3:0] i,
    output reg [1:0] y,
    output reg v
);
always @(*) begin
    if (i[3]) begin
        y = 2'b11;
        v = 1'b1;
    end
    else if (i[2]) begin
        y = 2'b10;
        v = 1'b1;
    end
    else if (i[1]) begin
        y = 2'b01;
        v = 1'b1;
    end
    else if (i[0]) begin
        y = 2'b00;
        v = 1'b1;
    end
    else begin
        y = 2'b00;
        v = 1'b0;
    end
end
endmodule