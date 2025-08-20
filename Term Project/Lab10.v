module Lab10
#( parameter DIGITS = 4
)
(input clk,
input reset,
input [3:0] row,
output reg valid,
output [3:0] col,
output [(DIGITS*4)-1:0] out,
output [10-1:0] outs,
output value
);

wire[8-1:0] ssgs;

KeyPad KeyPad_inst
(
	.clk(clk) ,	// input  clk_sig
	.reset(reset) ,	// input  reset_sig
	.row(row) ,	// input [3:0] row_sig
	.col(col) ,	// output [3:0] col_sig
	.out(out),	// output [DIGITS*4-1:0] out_sig
	.value(value)
);

always @(out)
	begin  if ((out[11:8] >= 4'b0001) && (out[7:4] >= 4'b0010) && (out[3:0] > 4'b0111)          
|| (out[11:8] >= 4'b0001) && (out[7:4] > 4'b0010)|| (out[11:8] > 4'b0001))
	begin
		valid = 1'b1;
	end 
	else
	begin 
		valid = 1'b0; end   
	end


BCD2BinarySM BCD2BinarySM_inst
(
	.BCD(out) ,	// input [15:0] BCD_sig
	.binarySM(ssgs) 	// output [N-1:0] binarySM_sig
);




twoSIGN twoSIGN_inst
( 
	.A(ssgs) ,	// input [N-1:0] A_sig
	.B(outs[6:0]) 	// output [N-1:0] B_sig
);

assign outs[7] = ssgs[7];

assign outs[8] = 0;

assign outs[9] = valid;


endmodule