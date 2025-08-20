module noZeros(
input[7:0] tensOut, in,
output reg [7:0] newTens);

always @(tensOut) 
if( (in > 7'b1100100) && (in <= 7'b1101101)) begin
newTens = 4'b1111;
end

else if ((in < 7'b0001010) && (in >= 7'b0000000)) begin
newTens = 4'b1010;
end

else if ((in == 8'b11111111) || (in == 8'b11111110) || (in == 8'b11111101) ||

(in == 8'b11111100) || (in == 8'b11111011) ||(in == 8'b11111010) ||(in == 8'b11111001) ||

(in == 8'b11111000) || (in == 8'b11110111)) begin
newTens = 4'b1010;
 end 
 else begin
  newTens = tensOut;
 end
endmodule 