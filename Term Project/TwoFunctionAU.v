module TwoFunctionAU (
	input [7:0] X,
	input InA, InB, Clear, Add_Subtract, Out,
	output [7:0] Rout,
	output [3:0] CCout);
	wire [7:0] Aout, Bout, R; 
	wire Cout, d, e, f;
	
	NBitRegister #(8) regA //8-bit register
	(
		.D(X) , // Register A input
		.CLK(InA) , // Register A load
		.CLR(Clear) , // Register A clear
		.Q(Aout) // Register A output
	);
	
	NBitRegister #(8) regB //8-bit register
	(
		.D(X) , // Register B input
		.CLK(InB) , // Register B load
		.CLR(Clear) , // Register B clear
		.Q(Bout) // Register B output
	);
	
	addsubtract addersubtractor
	(
		.A(Aout) ,
		.B(Bout) ,
		.Cin(Add_Subtract) ,
		.R(R) , 
		.Cout(Cout) ,
		.OVR(d) ,
		.NEG(e) ,
		.ZERO(f)
		
	);

	
	NBitRegister #(4) regCC //4-bit register
	(
		.D({d, Cout, e, f}) , // Register CC input
		.CLK(Out) , // Register CC load
		.CLR(Clear) , // Register CC clear
		.Q(CCout) // Register CC output
	);
	
	NBitRegister #(8) regR //8-bit register
	(
		.D(R) , // Register R input
		.CLK(Out) , // Register B load
		.CLR(Clear) , // Register B clear
		.Q(Rout) // Register B output
	);

endmodule