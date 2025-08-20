module Lab9 (
	input [7:0] A,
	output [6:0] Hex3, Hex2, Hex1, Hex0);
	wire [7:0] B;
	wire [3:0] ones, tens, tenspt2;
	wire [1:0] hundreds;
	wire sign;
	assign sign = A[7];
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
	
	noZeros
	(
		.in(A),
		.tensOut(tens),
		.newTens(tenspt2)
	);
	
	bcd2seven hex3
	(
		.w(1) ,
		.x(1) ,
		.y(1) ,
		.z(sign) ,
		.a(Hex3[0]) ,
		.b(Hex3[1]) ,
		.c(Hex3[2]) ,
		.d(Hex3[3]) ,
		.e(Hex3[4]) ,
		.f(Hex3[5]) ,
		.g(Hex3[6])
		
	);
	binary2sevenHundreds hex2
	(
		.z(hundreds) ,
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
		.w(tenspt2[3]) ,
		.x(tenspt2[2]) ,
		.y(tenspt2[1]) ,
		.z(tenspt2[0]) ,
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