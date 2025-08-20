module controlUnit
(
input clock, clearEntry, clearAll,
input [3:0] row,
output [3:0] col,
output [6:0] hex3, hex2, hex1, hex0,
output valid, OVR,
output [3:0] value
);

wire clk, enter_out, LdA, LdB, LdR, Cout, NEG, ZERO/*, IUAU, reset, AddSub*/;
wire [7:0] muxout, Rout, out;
//wire [3:0] value;

assign muxout = (IUAU == 0) ? out : Rout;

reg [2:0] state;

reg LoadA = 1'b0;
reg LoadB = 1'b0;
reg LoadR = 1'b0;
reg AddSub = 1'b0;
reg IUAU = 1'b0;
reg Reset = 1'b1;

always @(negedge clk, negedge clearAll) begin
    if (~clearAll) begin state <= 0; LoadA = 0; LoadB = 0; LoadR = 0; end
    else begin
    case (state)
      0: begin state = 1; Reset = 0; LoadA = 1; LoadB = 1; LoadR = 1; IUAU = 0; end // Output for state S0
      1: if (value == 10 || value == 11) begin state = 2; Reset = 1; LoadA = 0; LoadB = 1; LoadR = 1; IUAU = 0; end // Output for state S1
      2: begin AddSub = (value == 11) ? 1 : 0;  state = 3; Reset = 1; LoadA = 1; LoadB = 1; LoadR = 1; IUAU = 0; end // Output for state S2
      3: if (value == 15) begin state = 4; Reset = 1; LoadA = 1; LoadB = 0; LoadR = 1; IUAU = 0; end // Output for state S3
      4: begin Reset = 1; LoadA = 1; LoadB = 1; LoadR = (LoadR) ? 0 : 1; IUAU = 1; end // Output for state S4
    endcase
	 end
	 end


/*FSM FSM
(
.value(value),
.clk(clk),
.CLR(clearAll),
.Reset(reset),
.LoadA(LdA),
.LoadB(LdB),
.LoadR(LdR),
.IUAU(IUAU),
.AddSub(AddSub)
);
*/

Lab10 Lab10
(
.clk(clock),
.reset(clearEntry & clearAll),
.row(row),
.col(col),
.valid(valid),
.outs(out),
.value(value)
);

TwoFunctionAU AU
(
.X(out),
.InA(LoadA),
.InB(LoadB),
.Out(LoadR),
.Add_Subtract(AddSub),
.Clear(Reset),
.Rout(Rout),
.CCout({OVR, Cout, NEG, ZERO})
);

Lab9 OU
(
.A(muxout) ,
.Hex0(hex0) ,
.Hex1(hex1) ,
.Hex2(hex2) ,
.Hex3(hex3)
);


endmodule