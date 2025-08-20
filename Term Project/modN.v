// Modulo-N counter using M state variables
module modN #(parameter N = 10, parameter M = 4)
(
input CLK, CLEAR,
output reg [M-1:0] COUNT // COUNT is defined as an M-bit register
);
always @ (negedge CLK, negedge CLEAR)
if (CLEAR==1'b0) COUNT <= 0; // COUNT is loaded with all 0's
else
if (COUNT == N-1'd1)
COUNT <= 0; //Once COUNT = N-1 start over
else
COUNT <= COUNT + 1'b1; // COUNT is incremented
endmodule