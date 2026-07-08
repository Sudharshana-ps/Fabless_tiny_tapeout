`timescale 1ns/1ps

module demux14_d(
    input in,
    input [1:0] sel,
    output [3:0] y
);

assign y[0] = in & ~sel[1] & ~sel[0];
assign y[1] = in & ~sel[1] &  sel[0];
assign y[2] = in &  sel[1] & ~sel[0];
assign y[3] = in &  sel[1] &  sel[0];

endmodule