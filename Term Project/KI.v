module KI 
//Depends: KB(clock_div,keypad_fsm, keypad_decoder), shift_reg
#( parameter DIGITS = 4
)
( input clk,
input reset,
input [3:0] row,
output [3:0] col,
output [(DIGITS*4)-1:0] out,
// Debug
output [3:0] value,
output trig,
output[16:0] outs
);

wire[8-1:0] ssgs;
KB keypad_base(
.clk(clk),
.row(row),
.col(col),
.value(value),
.valid(trig)
);
shift_reg #(.COUNT(DIGITS)) shift_reg(
.trig(trig),
.in(value),
.out(out),
.reset(reset)
);

BCD2BinarySM BCD2BinarySM_inst
(
	.BCD(out) ,	// input [15:0] BCD_sig
	.binarySM(ssgs) 	// output [N-1:0] binarySM_sig
);



twoSIGN twoSIGN_inst
(
	.A(ssgs) ,	// input [N-1:0] A_sig
	.B(outs) 	// output [N-1:0] B_sig
);




endmodule
