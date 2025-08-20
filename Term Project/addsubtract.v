module addsubtract ( //name the module
	input [7:0] A, B, //declare input ports
	input Cin,
	output [7:0] R, //declare output ports for sum
	output Cout, OVR, NEG, ZERO); //declare carry-out port
	wire [8:1] C; //declare internal nets\
	wire d, e, f, g, h, i, j, k;
	xor (d, Cin, B[0]);
	xor (e, Cin, B[1]);
	xor (f, Cin, B[2]);
	xor (g, Cin, B[3]);
	xor (h, Cin, B[4]);
	xor (i, Cin, B[5]);
	xor (j, Cin, B[6]);
	xor (k, Cin, B[7]);
	FAbehav s0 (A[0], d, Cin, R[0], C[1]); //stage 0
	FAbehav s1 (A[1], e, C[1], R[1], C[2]); //stage 1
	FAbehav s2 (A[2], f, C[2], R[2], C[3]); //stage 2
	FAbehav s3 (A[3], g, C[3], R[3], C[4]);	//stage 3
	FAbehav s4 (A[4], h, C[4], R[4], C[5]);
	FAbehav s5 (A[5], i, C[5], R[5], C[6]);
	FAbehav s6 (A[6], j, C[6], R[6], C[7]);
	FAbehav s7 (A[7], k, C[7], R[7], C[8]);
		assign Cout = C[8]; //rename carry-out port
		assign OVR = C[8] ^ C[7];
		assign NEG = R[7];
		assign ZERO = ~(R[7]|R[6]|R[5]|R[4]|R[3]|R[2]|R[1]|R[0]);
endmodule