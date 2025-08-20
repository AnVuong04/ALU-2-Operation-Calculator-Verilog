module FSM (
input clk, CLR, value,      // Clock input   // Reset input
  output reg Reset, LoadA, LoadB, LoadR, IUAU, AddSub // Output based on state
);

  reg [2:0] state; // 3-bit register for state

  // State register
  always @(posedge clk, posedge CLR) begin
    if (CLR == 1) begin state <= 0; LoadA = 0; LoadB = 0; LoadR = 0; end
    else begin
    case (state)
      0: begin Reset = 0; LoadA = 1; LoadB = 1; LoadR = 1; IUAU = 0; state = 1; end // Output for state S0
      1: if (value == 10 || value == 11) begin Reset = 1; LoadA = 0; LoadB = 1; LoadR = 1; IUAU = 0; state = 2; end // Output for state S1
      2: begin AddSub = (value == 11) ? 1 : 0; Reset = 1; LoadA = 1; LoadB = 1; LoadR = 1; IUAU = 0; state = 3; end // Output for state S2
      3: if (value == 15) begin Reset = 1; LoadA = 1; LoadB = 0; LoadR = 1; IUAU = 0; state = 4; end // Output for state S3
      4: begin Reset = 1; LoadA = 1; LoadB = 1; LoadR = (LoadR) ? 0 : 1; IUAU = 1; end // Output for state S4
    endcase
	 end
	 end
endmodule
