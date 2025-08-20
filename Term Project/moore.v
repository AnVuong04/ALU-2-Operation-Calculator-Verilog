module moore (
  input wire clk,       // Clock input
  input wire reset,     // Reset input
  output reg [2:0] state, // 2-bit register for state
  output reg LOADA   // Output based on state
);

  // Define state parameters
  parameter S0 = 3'b000;
  parameter S1 = 3'b001;
  parameter S2 = 3'b011;
  parameter S3 = 3'b111;
  parameter S4 = 3'b100;
  
  
  // State register
  always @(posedge clk) begin
    if (reset) begin
      state <= S0; // Initial state on reset
    end else begin
      // State transitions
      case (state)
        S0: state <= S1;
        S1: state <= S2;
        S2: state <= S3;
        S3: state <= S4;
        default: state <= S0; // Default state on undefined condition
      endcase
end
end
  // Moore state outputs
  always @(posedge clk) begin
		always @(state) begin
      // State outputs
      case (state)
        S0: begin reset = 0; LoadA = 1; LoadB = 1; LoadR = 1; IUAU = 0; end // Output for state S0
        S1: begin reset = 1; LoadA =0; LoadB = 1; LoadR = 1; IUAU = 0; end // Output for state S1
        S2: begin reset = 1; LoadA =1; LoadB = 1; LoadR = 1; IUAU = 0; end // Output for state S2
        S3: begin reset = 1; LoadA =1; LoadB = 1; LoadR = 1; IUAU = 0; end // Output for state S3
		  S4: begin reset = 1; LoadA =1; LoadB = 1; LoadR = 1; IUAU = 0; end// Output for state S3
        default: state <= S0; // Default output on undefined condition
      endcase

end
end
endmodule