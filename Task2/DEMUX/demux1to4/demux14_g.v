`timescale 1ns/1ps

module demux14_g(
    input in,
    input [1:0] sel,
    output [3:0] y
);

wire s0,s1;

not(s0,sel[0]);
not(s1,sel[1]);

and(y[0],in,s1,s0);
and(y[1],in,s1,sel[0]);
and(y[2],in,sel[1],s0);
and(y[3],in,sel[1],sel[0]);

endmodule