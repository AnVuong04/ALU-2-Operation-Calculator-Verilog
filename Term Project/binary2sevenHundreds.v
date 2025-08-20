//BCD to seven-segment decoder. Active low output.
module binary2sevenHundreds (
	input z,
	output reg a,b,c,d,e,f,g);
	always @ (z) begin
		case ({z})
			1'b0: {a,b,c,d,e,f,g} = 7'b1111111; //0
			1'b1: {a,b,c,d,e,f,g} = 7'b1001111; //1
			default: {a,b,c,d,e,f,g} = 7'b1111111; //blank
		endcase
	end
endmodule 