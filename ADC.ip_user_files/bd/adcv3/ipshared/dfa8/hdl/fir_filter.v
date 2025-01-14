module fir_filter #(
    parameter NUM_TAPS = 19  // Number of filter coefficients (taps)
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

  // Coefficient assignments 
  assign tap[0]  = 16'h005C;
  assign tap[1]  = 16'h0000;
  assign tap[2]  = 16'hFEE9;
  assign tap[3]  = 16'h0000;
  assign tap[4]  = 16'h03BD;
  assign tap[5]  = 16'h0000;
  assign tap[6]  = 16'hF592;
  assign tap[7]  = 16'h0000;
  assign tap[8]  = 16'h2781;
  assign tap[9]  = 16'h3FD3;
  assign tap[10] = 16'h2781;
  assign tap[11] = 16'h0000;
  assign tap[12] = 16'hF592;
  assign tap[13] = 16'h0000;
  assign tap[14] = 16'h03BD;
  assign tap[15] = 16'h0000;
  assign tap[16] = 16'hFEE9;
  assign tap[17] = 16'h0000;
  assign tap[18] = 16'h005C;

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
