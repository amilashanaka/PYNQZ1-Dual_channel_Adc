module fir_filter #(
    parameter NUM_TAPS = 37  // Number of filter coefficients (taps)
) (
    input  wire               clk,          // System clock
    input  wire               reset,        // Synchronous reset
    input  wire               data_in_clk,  // Clock enable for data input
    input  wire signed [15:0] data_in,      // Input data sample
    output wire signed [15:0] data_out      // Filtered output data
);

  // Filter coefficients (signed 16-bit, normalized to sum = 1)
  wire signed [15:0] tap[0:NUM_TAPS-1];

  // Registers for samplesiplications and summations
  (* use_dsp = "no" *) reg signed [31:0] samples[0:NUM_TAPS-1];  // Stores products of coefficients and input
  (* use_dsp = "no" *) reg signed [31:0] sum[0:NUM_TAPS];  // Accumulates filter results

  integer i;

  // Coefficient assignments (use a separate ROM or memory file for scalability in larger designs)
  assign tap[0] = 16'h002E;
assign tap[1] = 16'h0026;
assign tap[2] = 16'h0000;
assign tap[3] = 16'hFFBA;
assign tap[4] = 16'hFF74;
assign tap[5] = 16'hFF76;
assign tap[6] = 16'h0000;
assign tap[7] = 16'h0100;
assign tap[8] = 16'h01DF;
assign tap[9] = 16'h01BA;
assign tap[10] = 16'h0000;
assign tap[11] = 16'hFD22;
assign tap[12] = 16'hFAC7;
assign tap[13] = 16'hFB31;
assign tap[14] = 16'h0000;
assign tap[15] = 16'h0900;
assign tap[16] = 16'h13C7;
assign tap[17] = 16'h1C92;
assign tap[18] = 16'h1FF5;
assign tap[19] = 16'h1C92;
assign tap[20] = 16'h13C7;
assign tap[21] = 16'h0900;
assign tap[22] = 16'h0000;
assign tap[23] = 16'hFB31;
assign tap[24] = 16'hFAC7;
assign tap[25] = 16'hFD22;
assign tap[26] = 16'h0000;
assign tap[27] = 16'h01BA;
assign tap[28] = 16'h01DF;
assign tap[29] = 16'h0100;
assign tap[30] = 16'h0000;
assign tap[31] = 16'hFF76;
assign tap[32] = 16'hFF74;
assign tap[33] = 16'hFFBA;
assign tap[34] = 16'h0000;
assign tap[35] = 16'h0026;
assign tap[36] = 16'h002E;

  // Main FIR filter logic
  always @(posedge clk) begin
    if (!reset) begin
      // Reset all registers to zero
      for (i = 0; i < NUM_TAPS; i = i + 1) begin
        samples[i] <= 0;
        sum[i] <= 0;
      end
      sum[NUM_TAPS] <= 0;
    end else if (data_in_clk) begin
      for (i = 0; i < NUM_TAPS; i = i + 1) begin
        samples[i] <= tap[i] * data_in;  // Compute samplesiplication and accumulate
        sum[i] <= sum[i+1] + samples[i];  // Perform FIR filtering
      end
    end
  end

  // Output the filtered data (most significant 16 bits of the sum)
  assign data_out = sum[0][31:16];

endmodule
