module BCD2BinarySM #(parameter N=8)
(
input [15:0] BCD,
output reg [N-1:0] binarySM
);

always @(BCD)
if (BCD[15:0] == 16'b1110000000000000)
binarySM = 0;
else
binarySM[7:0] = BCD[15]*(8'b10000000) + BCD[11:8]*(8'b01100100) + BCD[7:4]*(8'b1010) + BCD[3:0];

endmodule