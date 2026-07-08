`timescale 1ns/1ps
module mux41_g(input [3:0] in,input [1:0] sel,output y);
wire s0, s1;
wire w0, w1, w2, w3;
not (s0, sel[0]);
not (s1, sel[1]);
and (w0, in[0], s1, s0);
and (w1, in[1], s1, sel[0]);
and (w2, in[2], sel[1], s0);
and (w3, in[3], sel[1], sel[0]);
or (y, w0, w1, w2, w3);
endmodule