//Zero to 59 second timer
module Bonus //top level
(
input clock1, reset, OnOff,
output [0:6] Hex3, Hex2, Hex1, Hex0
);
wire [7:0] A, B;
wire [3:0] ones, tens;
wire [1:0] hundreds;
wire clock2, five, sec0, sec1, sec2;
//instantiations
OnOffToggle switch
(
.OnOff(OnOff),
.IN(clock1),
.OUT(clock2)
);
FiveHzClock OneHzClock_inst
(
.clock(clock2) , // input 50-MHz clock
.reset(reset) , // input reset
.FiveHz(five) // output OneHz clock k0
);
modN #(256, 8)
(
.CLK(five),
.CLEAR(reset),
.COUNT(A)
);
twoSIGN twoSIGN_inst
	(
		.A(A) ,	
		.B(B) 
	);
	binary2bcd binary2bcd_inst
	(
		.A(B) ,
		.ONES(ones) ,	
		.TENS(tens) ,	
		.HUNDREDS(hundreds) 
	);
bcd2seven hex3
	(
		.w(1) ,
		.x(1) ,
		.y(1) ,
		.z(A[7]) ,
		.a(Hex3[0]) ,
		.b(Hex3[1]) ,
		.c(Hex3[2]) ,
		.d(Hex3[3]) ,
		.e(Hex3[4]) ,
		.f(Hex3[5]) ,
		.g(Hex3[6])
		
	);
	
	bcd2seven hex2
	(
		.w(0) ,
		.x(0) ,
		.y(hundreds[1]) ,
		.z(hundreds[0]) ,
		.a(Hex2[0]) ,
		.b(Hex2[1]) ,
		.c(Hex2[2]) ,
		.d(Hex2[3]) ,
		.e(Hex2[4]) ,
		.f(Hex2[5]) ,
		.g(Hex2[6])
		
	);
	bcd2seven hex1
	(
		.w(tens[3]) ,
		.x(tens[2]) ,
		.y(tens[1]) ,
		.z(tens[0]) ,
		.a(Hex1[0]) ,
		.b(Hex1[1]) ,
		.c(Hex1[2]) ,
		.d(Hex1[3]) ,
		.e(Hex1[4]) ,
		.f(Hex1[5]) ,
		.g(Hex1[6])
		
	);
	bcd2seven hex0
	(
		.w(ones[3]) ,
		.x(ones[2]) ,
		.y(ones[1]) ,
		.z(ones[0]) ,
		.a(Hex0[0]) ,
		.b(Hex0[1]) ,
		.c(Hex0[2]) ,
		.d(Hex0[3]) ,
		.e(Hex0[4]) ,
		.f(Hex0[5]) ,
		.g(Hex0[6])
		
	);
endmodule