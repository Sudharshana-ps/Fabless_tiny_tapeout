`timescale 1ns/1ps

module demux14_b_tb;

reg in;
reg [1:0] sel;
wire [3:0] y;

demux14_behavioral uut(
    .in(in),
    .sel(sel),
    .y(y)
);

initial
begin

    $display("Time\tin\tsel\ty");
    $monitor("%0t\t%b\t%b\t%b",$time,in,sel,y);

    in = 1'b1;

    sel = 2'b00; #10;
    sel = 2'b01; #10;
    sel = 2'b10; #10;
    sel = 2'b11; #10;

    in = 1'b0;

    sel = 2'b00; #10;
    sel = 2'b01; #10;
    sel = 2'b10; #10;
    sel = 2'b11; #10;

    $finish;

end

endmodule