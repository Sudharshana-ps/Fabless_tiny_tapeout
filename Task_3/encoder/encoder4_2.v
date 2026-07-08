`timescale 1ns / 1ps
module encoder4_2(
    input I0, I1, I2, I3,
    output reg Y1, Y0
);

always @(*)
begin
    case ({I3, I2, I1, I0})

        4'b0001: begin
            Y1 = 0;
            Y0 = 0;
        end

        4'b0010: begin
            Y1 = 0;
            Y0 = 1;
        end

        4'b0100: begin
            Y1 = 1;
            Y0 = 0;
        end

        4'b1000: begin
            Y1 = 1;
            Y0 = 1;
        end

        default: begin
            Y1 = 0;
            Y0 = 0;
        end

    endcase
end

endmodule