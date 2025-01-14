// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.1.2 (win64) Build 5164865 Thu Sep  5 14:37:11 MDT 2024
// Date        : Mon Jan 13 14:04:32 2025
// Host        : DonGun running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ adcv3_Decim5_0_0_sim_netlist.v
// Design      : adcv3_Decim5_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z007sclg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_Decim5
   (dout_rdy,
    data_out,
    clk,
    data_in,
    din_rdy,
    en,
    reset_n);
  output dout_rdy;
  output [15:0]data_out;
  input clk;
  input [15:0]data_in;
  input din_rdy;
  input en;
  input reset_n;

  wire RSTM;
  wire clk;
  wire [15:0]data_in;
  wire [15:0]data_out;
  wire din_rdy;
  wire din_rdy_d;
  wire dout_rdy;
  wire dout_rdy_flg_i_1_n_0;
  wire dout_rdy_flg_i_2_n_0;
  wire dout_rdy_flg_reg_n_0;
  wire en;
  wire reset_n;
  wire [7:0]sample_count;
  wire \sample_count[2]_i_2_n_0 ;
  wire \sample_count[7]_i_1_n_0 ;
  wire \sample_count[7]_i_3_n_0 ;
  wire [7:0]sample_count_0;

  FDCE din_rdy_d_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(RSTM),
        .D(din_rdy),
        .Q(din_rdy_d));
  LUT3 #(
    .INIT(8'hB8)) 
    dout_rdy_INST_0
       (.I0(dout_rdy_flg_reg_n_0),
        .I1(en),
        .I2(din_rdy),
        .O(dout_rdy));
  LUT6 #(
    .INIT(64'hF1FF000001000000)) 
    dout_rdy_flg_i_1
       (.I0(sample_count[0]),
        .I1(dout_rdy_flg_i_2_n_0),
        .I2(din_rdy_d),
        .I3(din_rdy),
        .I4(en),
        .I5(dout_rdy_flg_reg_n_0),
        .O(dout_rdy_flg_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hFD)) 
    dout_rdy_flg_i_2
       (.I0(sample_count[2]),
        .I1(sample_count[1]),
        .I2(\sample_count[2]_i_2_n_0 ),
        .O(dout_rdy_flg_i_2_n_0));
  FDCE dout_rdy_flg_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(RSTM),
        .D(dout_rdy_flg_i_1_n_0),
        .Q(dout_rdy_flg_reg_n_0));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fir_filter fir_filter_inst
       (.RSTM(RSTM),
        .clk(clk),
        .data_in(data_in),
        .data_out(data_out),
        .din_rdy(din_rdy),
        .din_rdy_d(din_rdy_d),
        .en(en),
        .reset_n(reset_n));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'h00EF)) 
    \sample_count[0]_i_1 
       (.I0(\sample_count[2]_i_2_n_0 ),
        .I1(sample_count[1]),
        .I2(sample_count[2]),
        .I3(sample_count[0]),
        .O(sample_count_0[0]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \sample_count[1]_i_1 
       (.I0(sample_count[0]),
        .I1(sample_count[1]),
        .O(sample_count_0[1]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'h66C8)) 
    \sample_count[2]_i_1 
       (.I0(sample_count[0]),
        .I1(sample_count[2]),
        .I2(\sample_count[2]_i_2_n_0 ),
        .I3(sample_count[1]),
        .O(sample_count_0[2]));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \sample_count[2]_i_2 
       (.I0(sample_count[3]),
        .I1(sample_count[6]),
        .I2(sample_count[7]),
        .I3(sample_count[5]),
        .I4(sample_count[4]),
        .O(\sample_count[2]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \sample_count[3]_i_1 
       (.I0(sample_count[0]),
        .I1(sample_count[1]),
        .I2(sample_count[2]),
        .I3(sample_count[3]),
        .O(sample_count_0[3]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \sample_count[4]_i_1 
       (.I0(sample_count[3]),
        .I1(sample_count[2]),
        .I2(sample_count[1]),
        .I3(sample_count[0]),
        .I4(sample_count[4]),
        .O(sample_count_0[4]));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \sample_count[5]_i_1 
       (.I0(sample_count[4]),
        .I1(sample_count[0]),
        .I2(sample_count[1]),
        .I3(sample_count[2]),
        .I4(sample_count[3]),
        .I5(sample_count[5]),
        .O(sample_count_0[5]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'h9)) 
    \sample_count[6]_i_1 
       (.I0(\sample_count[7]_i_3_n_0 ),
        .I1(sample_count[6]),
        .O(sample_count_0[6]));
  LUT3 #(
    .INIT(8'h40)) 
    \sample_count[7]_i_1 
       (.I0(din_rdy_d),
        .I1(din_rdy),
        .I2(en),
        .O(\sample_count[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hD2)) 
    \sample_count[7]_i_2 
       (.I0(sample_count[6]),
        .I1(\sample_count[7]_i_3_n_0 ),
        .I2(sample_count[7]),
        .O(sample_count_0[7]));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    \sample_count[7]_i_3 
       (.I0(sample_count[4]),
        .I1(sample_count[0]),
        .I2(sample_count[1]),
        .I3(sample_count[2]),
        .I4(sample_count[3]),
        .I5(sample_count[5]),
        .O(\sample_count[7]_i_3_n_0 ));
  FDCE \sample_count_reg[0] 
       (.C(clk),
        .CE(\sample_count[7]_i_1_n_0 ),
        .CLR(RSTM),
        .D(sample_count_0[0]),
        .Q(sample_count[0]));
  FDCE \sample_count_reg[1] 
       (.C(clk),
        .CE(\sample_count[7]_i_1_n_0 ),
        .CLR(RSTM),
        .D(sample_count_0[1]),
        .Q(sample_count[1]));
  FDCE \sample_count_reg[2] 
       (.C(clk),
        .CE(\sample_count[7]_i_1_n_0 ),
        .CLR(RSTM),
        .D(sample_count_0[2]),
        .Q(sample_count[2]));
  FDCE \sample_count_reg[3] 
       (.C(clk),
        .CE(\sample_count[7]_i_1_n_0 ),
        .CLR(RSTM),
        .D(sample_count_0[3]),
        .Q(sample_count[3]));
  FDCE \sample_count_reg[4] 
       (.C(clk),
        .CE(\sample_count[7]_i_1_n_0 ),
        .CLR(RSTM),
        .D(sample_count_0[4]),
        .Q(sample_count[4]));
  FDCE \sample_count_reg[5] 
       (.C(clk),
        .CE(\sample_count[7]_i_1_n_0 ),
        .CLR(RSTM),
        .D(sample_count_0[5]),
        .Q(sample_count[5]));
  FDCE \sample_count_reg[6] 
       (.C(clk),
        .CE(\sample_count[7]_i_1_n_0 ),
        .CLR(RSTM),
        .D(sample_count_0[6]),
        .Q(sample_count[6]));
  FDCE \sample_count_reg[7] 
       (.C(clk),
        .CE(\sample_count[7]_i_1_n_0 ),
        .CLR(RSTM),
        .D(sample_count_0[7]),
        .Q(sample_count[7]));
endmodule

(* CHECK_LICENSE_TYPE = "adcv3_Decim5_0_0,Decim5,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* X_CORE_INFO = "Decim5,Vivado 2024.1.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (clk,
    reset_n,
    data_in,
    data_out,
    din_rdy,
    dout_rdy,
    en);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN adcv3_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 reset_n RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME reset_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input reset_n;
  input [15:0]data_in;
  output [15:0]data_out;
  input din_rdy;
  output dout_rdy;
  input en;

  wire clk;
  wire [15:0]data_in;
  wire [15:0]data_out;
  wire din_rdy;
  wire dout_rdy;
  wire en;
  wire reset_n;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_Decim5 inst
       (.clk(clk),
        .data_in(data_in),
        .data_out(data_out),
        .din_rdy(din_rdy),
        .dout_rdy(dout_rdy),
        .en(en),
        .reset_n(reset_n));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fir_filter
   (RSTM,
    data_out,
    clk,
    data_in,
    en,
    din_rdy,
    din_rdy_d,
    reset_n);
  output RSTM;
  output [15:0]data_out;
  input clk;
  input [15:0]data_in;
  input en;
  input din_rdy;
  input din_rdy_d;
  input reset_n;

  wire RSTM;
  wire clk;
  wire [15:0]data_in;
  wire [15:0]data_out;
  wire din_rdy;
  wire din_rdy_d;
  wire en;
  wire reset_n;
  wire \sum_reg[10]_i_1_n_0 ;
  wire \sum_reg[16]_i_1_n_0 ;
  wire \sum_reg[21]_i_1_n_0 ;
  wire \sum_reg[26]_i_1_n_0 ;
  wire \sum_reg[32]_i_1_n_0 ;
  wire \sum_reg[37]_i_1_n_0 ;
  wire \sum_reg[43]_i_1_n_0 ;
  wire \sum_reg[48]_i_1_n_0 ;
  wire \sum_reg[5]_i_1_n_0 ;
  wire \sum_reg_n_100_[0] ;
  wire \sum_reg_n_100_[10] ;
  wire \sum_reg_n_100_[11] ;
  wire \sum_reg_n_100_[12] ;
  wire \sum_reg_n_100_[15] ;
  wire \sum_reg_n_100_[16] ;
  wire \sum_reg_n_100_[17] ;
  wire \sum_reg_n_100_[1] ;
  wire \sum_reg_n_100_[20] ;
  wire \sum_reg_n_100_[21] ;
  wire \sum_reg_n_100_[22] ;
  wire \sum_reg_n_100_[23] ;
  wire \sum_reg_n_100_[24] ;
  wire \sum_reg_n_100_[25] ;
  wire \sum_reg_n_100_[26] ;
  wire \sum_reg_n_100_[27] ;
  wire \sum_reg_n_100_[2] ;
  wire \sum_reg_n_100_[30] ;
  wire \sum_reg_n_100_[31] ;
  wire \sum_reg_n_100_[32] ;
  wire \sum_reg_n_100_[35] ;
  wire \sum_reg_n_100_[36] ;
  wire \sum_reg_n_100_[37] ;
  wire \sum_reg_n_100_[40] ;
  wire \sum_reg_n_100_[41] ;
  wire \sum_reg_n_100_[42] ;
  wire \sum_reg_n_100_[45] ;
  wire \sum_reg_n_100_[46] ;
  wire \sum_reg_n_100_[47] ;
  wire \sum_reg_n_100_[48] ;
  wire \sum_reg_n_100_[5] ;
  wire \sum_reg_n_100_[6] ;
  wire \sum_reg_n_100_[7] ;
  wire \sum_reg_n_101_[0] ;
  wire \sum_reg_n_101_[10] ;
  wire \sum_reg_n_101_[11] ;
  wire \sum_reg_n_101_[12] ;
  wire \sum_reg_n_101_[15] ;
  wire \sum_reg_n_101_[16] ;
  wire \sum_reg_n_101_[17] ;
  wire \sum_reg_n_101_[1] ;
  wire \sum_reg_n_101_[20] ;
  wire \sum_reg_n_101_[21] ;
  wire \sum_reg_n_101_[22] ;
  wire \sum_reg_n_101_[23] ;
  wire \sum_reg_n_101_[24] ;
  wire \sum_reg_n_101_[25] ;
  wire \sum_reg_n_101_[26] ;
  wire \sum_reg_n_101_[27] ;
  wire \sum_reg_n_101_[2] ;
  wire \sum_reg_n_101_[30] ;
  wire \sum_reg_n_101_[31] ;
  wire \sum_reg_n_101_[32] ;
  wire \sum_reg_n_101_[35] ;
  wire \sum_reg_n_101_[36] ;
  wire \sum_reg_n_101_[37] ;
  wire \sum_reg_n_101_[40] ;
  wire \sum_reg_n_101_[41] ;
  wire \sum_reg_n_101_[42] ;
  wire \sum_reg_n_101_[45] ;
  wire \sum_reg_n_101_[46] ;
  wire \sum_reg_n_101_[47] ;
  wire \sum_reg_n_101_[48] ;
  wire \sum_reg_n_101_[5] ;
  wire \sum_reg_n_101_[6] ;
  wire \sum_reg_n_101_[7] ;
  wire \sum_reg_n_102_[0] ;
  wire \sum_reg_n_102_[10] ;
  wire \sum_reg_n_102_[11] ;
  wire \sum_reg_n_102_[12] ;
  wire \sum_reg_n_102_[15] ;
  wire \sum_reg_n_102_[16] ;
  wire \sum_reg_n_102_[17] ;
  wire \sum_reg_n_102_[1] ;
  wire \sum_reg_n_102_[20] ;
  wire \sum_reg_n_102_[21] ;
  wire \sum_reg_n_102_[22] ;
  wire \sum_reg_n_102_[23] ;
  wire \sum_reg_n_102_[24] ;
  wire \sum_reg_n_102_[25] ;
  wire \sum_reg_n_102_[26] ;
  wire \sum_reg_n_102_[27] ;
  wire \sum_reg_n_102_[2] ;
  wire \sum_reg_n_102_[30] ;
  wire \sum_reg_n_102_[31] ;
  wire \sum_reg_n_102_[32] ;
  wire \sum_reg_n_102_[35] ;
  wire \sum_reg_n_102_[36] ;
  wire \sum_reg_n_102_[37] ;
  wire \sum_reg_n_102_[40] ;
  wire \sum_reg_n_102_[41] ;
  wire \sum_reg_n_102_[42] ;
  wire \sum_reg_n_102_[45] ;
  wire \sum_reg_n_102_[46] ;
  wire \sum_reg_n_102_[47] ;
  wire \sum_reg_n_102_[48] ;
  wire \sum_reg_n_102_[5] ;
  wire \sum_reg_n_102_[6] ;
  wire \sum_reg_n_102_[7] ;
  wire \sum_reg_n_103_[0] ;
  wire \sum_reg_n_103_[10] ;
  wire \sum_reg_n_103_[11] ;
  wire \sum_reg_n_103_[12] ;
  wire \sum_reg_n_103_[15] ;
  wire \sum_reg_n_103_[16] ;
  wire \sum_reg_n_103_[17] ;
  wire \sum_reg_n_103_[1] ;
  wire \sum_reg_n_103_[20] ;
  wire \sum_reg_n_103_[21] ;
  wire \sum_reg_n_103_[22] ;
  wire \sum_reg_n_103_[23] ;
  wire \sum_reg_n_103_[24] ;
  wire \sum_reg_n_103_[25] ;
  wire \sum_reg_n_103_[26] ;
  wire \sum_reg_n_103_[27] ;
  wire \sum_reg_n_103_[2] ;
  wire \sum_reg_n_103_[30] ;
  wire \sum_reg_n_103_[31] ;
  wire \sum_reg_n_103_[32] ;
  wire \sum_reg_n_103_[35] ;
  wire \sum_reg_n_103_[36] ;
  wire \sum_reg_n_103_[37] ;
  wire \sum_reg_n_103_[40] ;
  wire \sum_reg_n_103_[41] ;
  wire \sum_reg_n_103_[42] ;
  wire \sum_reg_n_103_[45] ;
  wire \sum_reg_n_103_[46] ;
  wire \sum_reg_n_103_[47] ;
  wire \sum_reg_n_103_[48] ;
  wire \sum_reg_n_103_[5] ;
  wire \sum_reg_n_103_[6] ;
  wire \sum_reg_n_103_[7] ;
  wire \sum_reg_n_104_[0] ;
  wire \sum_reg_n_104_[10] ;
  wire \sum_reg_n_104_[11] ;
  wire \sum_reg_n_104_[12] ;
  wire \sum_reg_n_104_[15] ;
  wire \sum_reg_n_104_[16] ;
  wire \sum_reg_n_104_[17] ;
  wire \sum_reg_n_104_[1] ;
  wire \sum_reg_n_104_[20] ;
  wire \sum_reg_n_104_[21] ;
  wire \sum_reg_n_104_[22] ;
  wire \sum_reg_n_104_[23] ;
  wire \sum_reg_n_104_[24] ;
  wire \sum_reg_n_104_[25] ;
  wire \sum_reg_n_104_[26] ;
  wire \sum_reg_n_104_[27] ;
  wire \sum_reg_n_104_[2] ;
  wire \sum_reg_n_104_[30] ;
  wire \sum_reg_n_104_[31] ;
  wire \sum_reg_n_104_[32] ;
  wire \sum_reg_n_104_[35] ;
  wire \sum_reg_n_104_[36] ;
  wire \sum_reg_n_104_[37] ;
  wire \sum_reg_n_104_[40] ;
  wire \sum_reg_n_104_[41] ;
  wire \sum_reg_n_104_[42] ;
  wire \sum_reg_n_104_[45] ;
  wire \sum_reg_n_104_[46] ;
  wire \sum_reg_n_104_[47] ;
  wire \sum_reg_n_104_[48] ;
  wire \sum_reg_n_104_[5] ;
  wire \sum_reg_n_104_[6] ;
  wire \sum_reg_n_104_[7] ;
  wire \sum_reg_n_105_[0] ;
  wire \sum_reg_n_105_[10] ;
  wire \sum_reg_n_105_[11] ;
  wire \sum_reg_n_105_[12] ;
  wire \sum_reg_n_105_[15] ;
  wire \sum_reg_n_105_[16] ;
  wire \sum_reg_n_105_[17] ;
  wire \sum_reg_n_105_[1] ;
  wire \sum_reg_n_105_[20] ;
  wire \sum_reg_n_105_[21] ;
  wire \sum_reg_n_105_[22] ;
  wire \sum_reg_n_105_[23] ;
  wire \sum_reg_n_105_[24] ;
  wire \sum_reg_n_105_[25] ;
  wire \sum_reg_n_105_[26] ;
  wire \sum_reg_n_105_[27] ;
  wire \sum_reg_n_105_[2] ;
  wire \sum_reg_n_105_[30] ;
  wire \sum_reg_n_105_[31] ;
  wire \sum_reg_n_105_[32] ;
  wire \sum_reg_n_105_[35] ;
  wire \sum_reg_n_105_[36] ;
  wire \sum_reg_n_105_[37] ;
  wire \sum_reg_n_105_[40] ;
  wire \sum_reg_n_105_[41] ;
  wire \sum_reg_n_105_[42] ;
  wire \sum_reg_n_105_[45] ;
  wire \sum_reg_n_105_[46] ;
  wire \sum_reg_n_105_[47] ;
  wire \sum_reg_n_105_[48] ;
  wire \sum_reg_n_105_[5] ;
  wire \sum_reg_n_105_[6] ;
  wire \sum_reg_n_105_[7] ;
  wire \sum_reg_n_106_[11] ;
  wire \sum_reg_n_106_[12] ;
  wire \sum_reg_n_106_[13] ;
  wire \sum_reg_n_106_[16] ;
  wire \sum_reg_n_106_[17] ;
  wire \sum_reg_n_106_[18] ;
  wire \sum_reg_n_106_[1] ;
  wire \sum_reg_n_106_[21] ;
  wire \sum_reg_n_106_[22] ;
  wire \sum_reg_n_106_[23] ;
  wire \sum_reg_n_106_[24] ;
  wire \sum_reg_n_106_[25] ;
  wire \sum_reg_n_106_[26] ;
  wire \sum_reg_n_106_[27] ;
  wire \sum_reg_n_106_[28] ;
  wire \sum_reg_n_106_[2] ;
  wire \sum_reg_n_106_[31] ;
  wire \sum_reg_n_106_[32] ;
  wire \sum_reg_n_106_[33] ;
  wire \sum_reg_n_106_[36] ;
  wire \sum_reg_n_106_[37] ;
  wire \sum_reg_n_106_[38] ;
  wire \sum_reg_n_106_[3] ;
  wire \sum_reg_n_106_[41] ;
  wire \sum_reg_n_106_[42] ;
  wire \sum_reg_n_106_[43] ;
  wire \sum_reg_n_106_[46] ;
  wire \sum_reg_n_106_[47] ;
  wire \sum_reg_n_106_[48] ;
  wire \sum_reg_n_106_[6] ;
  wire \sum_reg_n_106_[7] ;
  wire \sum_reg_n_106_[8] ;
  wire \sum_reg_n_107_[11] ;
  wire \sum_reg_n_107_[12] ;
  wire \sum_reg_n_107_[13] ;
  wire \sum_reg_n_107_[16] ;
  wire \sum_reg_n_107_[17] ;
  wire \sum_reg_n_107_[18] ;
  wire \sum_reg_n_107_[1] ;
  wire \sum_reg_n_107_[21] ;
  wire \sum_reg_n_107_[22] ;
  wire \sum_reg_n_107_[23] ;
  wire \sum_reg_n_107_[24] ;
  wire \sum_reg_n_107_[25] ;
  wire \sum_reg_n_107_[26] ;
  wire \sum_reg_n_107_[27] ;
  wire \sum_reg_n_107_[28] ;
  wire \sum_reg_n_107_[2] ;
  wire \sum_reg_n_107_[31] ;
  wire \sum_reg_n_107_[32] ;
  wire \sum_reg_n_107_[33] ;
  wire \sum_reg_n_107_[36] ;
  wire \sum_reg_n_107_[37] ;
  wire \sum_reg_n_107_[38] ;
  wire \sum_reg_n_107_[3] ;
  wire \sum_reg_n_107_[41] ;
  wire \sum_reg_n_107_[42] ;
  wire \sum_reg_n_107_[43] ;
  wire \sum_reg_n_107_[46] ;
  wire \sum_reg_n_107_[47] ;
  wire \sum_reg_n_107_[48] ;
  wire \sum_reg_n_107_[6] ;
  wire \sum_reg_n_107_[7] ;
  wire \sum_reg_n_107_[8] ;
  wire \sum_reg_n_108_[11] ;
  wire \sum_reg_n_108_[12] ;
  wire \sum_reg_n_108_[13] ;
  wire \sum_reg_n_108_[16] ;
  wire \sum_reg_n_108_[17] ;
  wire \sum_reg_n_108_[18] ;
  wire \sum_reg_n_108_[1] ;
  wire \sum_reg_n_108_[21] ;
  wire \sum_reg_n_108_[22] ;
  wire \sum_reg_n_108_[23] ;
  wire \sum_reg_n_108_[24] ;
  wire \sum_reg_n_108_[25] ;
  wire \sum_reg_n_108_[26] ;
  wire \sum_reg_n_108_[27] ;
  wire \sum_reg_n_108_[28] ;
  wire \sum_reg_n_108_[2] ;
  wire \sum_reg_n_108_[31] ;
  wire \sum_reg_n_108_[32] ;
  wire \sum_reg_n_108_[33] ;
  wire \sum_reg_n_108_[36] ;
  wire \sum_reg_n_108_[37] ;
  wire \sum_reg_n_108_[38] ;
  wire \sum_reg_n_108_[3] ;
  wire \sum_reg_n_108_[41] ;
  wire \sum_reg_n_108_[42] ;
  wire \sum_reg_n_108_[43] ;
  wire \sum_reg_n_108_[46] ;
  wire \sum_reg_n_108_[47] ;
  wire \sum_reg_n_108_[48] ;
  wire \sum_reg_n_108_[6] ;
  wire \sum_reg_n_108_[7] ;
  wire \sum_reg_n_108_[8] ;
  wire \sum_reg_n_109_[11] ;
  wire \sum_reg_n_109_[12] ;
  wire \sum_reg_n_109_[13] ;
  wire \sum_reg_n_109_[16] ;
  wire \sum_reg_n_109_[17] ;
  wire \sum_reg_n_109_[18] ;
  wire \sum_reg_n_109_[1] ;
  wire \sum_reg_n_109_[21] ;
  wire \sum_reg_n_109_[22] ;
  wire \sum_reg_n_109_[23] ;
  wire \sum_reg_n_109_[24] ;
  wire \sum_reg_n_109_[25] ;
  wire \sum_reg_n_109_[26] ;
  wire \sum_reg_n_109_[27] ;
  wire \sum_reg_n_109_[28] ;
  wire \sum_reg_n_109_[2] ;
  wire \sum_reg_n_109_[31] ;
  wire \sum_reg_n_109_[32] ;
  wire \sum_reg_n_109_[33] ;
  wire \sum_reg_n_109_[36] ;
  wire \sum_reg_n_109_[37] ;
  wire \sum_reg_n_109_[38] ;
  wire \sum_reg_n_109_[3] ;
  wire \sum_reg_n_109_[41] ;
  wire \sum_reg_n_109_[42] ;
  wire \sum_reg_n_109_[43] ;
  wire \sum_reg_n_109_[46] ;
  wire \sum_reg_n_109_[47] ;
  wire \sum_reg_n_109_[48] ;
  wire \sum_reg_n_109_[6] ;
  wire \sum_reg_n_109_[7] ;
  wire \sum_reg_n_109_[8] ;
  wire \sum_reg_n_110_[11] ;
  wire \sum_reg_n_110_[12] ;
  wire \sum_reg_n_110_[13] ;
  wire \sum_reg_n_110_[16] ;
  wire \sum_reg_n_110_[17] ;
  wire \sum_reg_n_110_[18] ;
  wire \sum_reg_n_110_[1] ;
  wire \sum_reg_n_110_[21] ;
  wire \sum_reg_n_110_[22] ;
  wire \sum_reg_n_110_[23] ;
  wire \sum_reg_n_110_[24] ;
  wire \sum_reg_n_110_[25] ;
  wire \sum_reg_n_110_[26] ;
  wire \sum_reg_n_110_[27] ;
  wire \sum_reg_n_110_[28] ;
  wire \sum_reg_n_110_[2] ;
  wire \sum_reg_n_110_[31] ;
  wire \sum_reg_n_110_[32] ;
  wire \sum_reg_n_110_[33] ;
  wire \sum_reg_n_110_[36] ;
  wire \sum_reg_n_110_[37] ;
  wire \sum_reg_n_110_[38] ;
  wire \sum_reg_n_110_[3] ;
  wire \sum_reg_n_110_[41] ;
  wire \sum_reg_n_110_[42] ;
  wire \sum_reg_n_110_[43] ;
  wire \sum_reg_n_110_[46] ;
  wire \sum_reg_n_110_[47] ;
  wire \sum_reg_n_110_[48] ;
  wire \sum_reg_n_110_[6] ;
  wire \sum_reg_n_110_[7] ;
  wire \sum_reg_n_110_[8] ;
  wire \sum_reg_n_111_[11] ;
  wire \sum_reg_n_111_[12] ;
  wire \sum_reg_n_111_[13] ;
  wire \sum_reg_n_111_[16] ;
  wire \sum_reg_n_111_[17] ;
  wire \sum_reg_n_111_[18] ;
  wire \sum_reg_n_111_[1] ;
  wire \sum_reg_n_111_[21] ;
  wire \sum_reg_n_111_[22] ;
  wire \sum_reg_n_111_[23] ;
  wire \sum_reg_n_111_[24] ;
  wire \sum_reg_n_111_[25] ;
  wire \sum_reg_n_111_[26] ;
  wire \sum_reg_n_111_[27] ;
  wire \sum_reg_n_111_[28] ;
  wire \sum_reg_n_111_[2] ;
  wire \sum_reg_n_111_[31] ;
  wire \sum_reg_n_111_[32] ;
  wire \sum_reg_n_111_[33] ;
  wire \sum_reg_n_111_[36] ;
  wire \sum_reg_n_111_[37] ;
  wire \sum_reg_n_111_[38] ;
  wire \sum_reg_n_111_[3] ;
  wire \sum_reg_n_111_[41] ;
  wire \sum_reg_n_111_[42] ;
  wire \sum_reg_n_111_[43] ;
  wire \sum_reg_n_111_[46] ;
  wire \sum_reg_n_111_[47] ;
  wire \sum_reg_n_111_[48] ;
  wire \sum_reg_n_111_[6] ;
  wire \sum_reg_n_111_[7] ;
  wire \sum_reg_n_111_[8] ;
  wire \sum_reg_n_112_[11] ;
  wire \sum_reg_n_112_[12] ;
  wire \sum_reg_n_112_[13] ;
  wire \sum_reg_n_112_[16] ;
  wire \sum_reg_n_112_[17] ;
  wire \sum_reg_n_112_[18] ;
  wire \sum_reg_n_112_[1] ;
  wire \sum_reg_n_112_[21] ;
  wire \sum_reg_n_112_[22] ;
  wire \sum_reg_n_112_[23] ;
  wire \sum_reg_n_112_[24] ;
  wire \sum_reg_n_112_[25] ;
  wire \sum_reg_n_112_[26] ;
  wire \sum_reg_n_112_[27] ;
  wire \sum_reg_n_112_[28] ;
  wire \sum_reg_n_112_[2] ;
  wire \sum_reg_n_112_[31] ;
  wire \sum_reg_n_112_[32] ;
  wire \sum_reg_n_112_[33] ;
  wire \sum_reg_n_112_[36] ;
  wire \sum_reg_n_112_[37] ;
  wire \sum_reg_n_112_[38] ;
  wire \sum_reg_n_112_[3] ;
  wire \sum_reg_n_112_[41] ;
  wire \sum_reg_n_112_[42] ;
  wire \sum_reg_n_112_[43] ;
  wire \sum_reg_n_112_[46] ;
  wire \sum_reg_n_112_[47] ;
  wire \sum_reg_n_112_[48] ;
  wire \sum_reg_n_112_[6] ;
  wire \sum_reg_n_112_[7] ;
  wire \sum_reg_n_112_[8] ;
  wire \sum_reg_n_113_[11] ;
  wire \sum_reg_n_113_[12] ;
  wire \sum_reg_n_113_[13] ;
  wire \sum_reg_n_113_[16] ;
  wire \sum_reg_n_113_[17] ;
  wire \sum_reg_n_113_[18] ;
  wire \sum_reg_n_113_[1] ;
  wire \sum_reg_n_113_[21] ;
  wire \sum_reg_n_113_[22] ;
  wire \sum_reg_n_113_[23] ;
  wire \sum_reg_n_113_[24] ;
  wire \sum_reg_n_113_[25] ;
  wire \sum_reg_n_113_[26] ;
  wire \sum_reg_n_113_[27] ;
  wire \sum_reg_n_113_[28] ;
  wire \sum_reg_n_113_[2] ;
  wire \sum_reg_n_113_[31] ;
  wire \sum_reg_n_113_[32] ;
  wire \sum_reg_n_113_[33] ;
  wire \sum_reg_n_113_[36] ;
  wire \sum_reg_n_113_[37] ;
  wire \sum_reg_n_113_[38] ;
  wire \sum_reg_n_113_[3] ;
  wire \sum_reg_n_113_[41] ;
  wire \sum_reg_n_113_[42] ;
  wire \sum_reg_n_113_[43] ;
  wire \sum_reg_n_113_[46] ;
  wire \sum_reg_n_113_[47] ;
  wire \sum_reg_n_113_[48] ;
  wire \sum_reg_n_113_[6] ;
  wire \sum_reg_n_113_[7] ;
  wire \sum_reg_n_113_[8] ;
  wire \sum_reg_n_114_[11] ;
  wire \sum_reg_n_114_[12] ;
  wire \sum_reg_n_114_[13] ;
  wire \sum_reg_n_114_[16] ;
  wire \sum_reg_n_114_[17] ;
  wire \sum_reg_n_114_[18] ;
  wire \sum_reg_n_114_[1] ;
  wire \sum_reg_n_114_[21] ;
  wire \sum_reg_n_114_[22] ;
  wire \sum_reg_n_114_[23] ;
  wire \sum_reg_n_114_[24] ;
  wire \sum_reg_n_114_[25] ;
  wire \sum_reg_n_114_[26] ;
  wire \sum_reg_n_114_[27] ;
  wire \sum_reg_n_114_[28] ;
  wire \sum_reg_n_114_[2] ;
  wire \sum_reg_n_114_[31] ;
  wire \sum_reg_n_114_[32] ;
  wire \sum_reg_n_114_[33] ;
  wire \sum_reg_n_114_[36] ;
  wire \sum_reg_n_114_[37] ;
  wire \sum_reg_n_114_[38] ;
  wire \sum_reg_n_114_[3] ;
  wire \sum_reg_n_114_[41] ;
  wire \sum_reg_n_114_[42] ;
  wire \sum_reg_n_114_[43] ;
  wire \sum_reg_n_114_[46] ;
  wire \sum_reg_n_114_[47] ;
  wire \sum_reg_n_114_[48] ;
  wire \sum_reg_n_114_[6] ;
  wire \sum_reg_n_114_[7] ;
  wire \sum_reg_n_114_[8] ;
  wire \sum_reg_n_115_[11] ;
  wire \sum_reg_n_115_[12] ;
  wire \sum_reg_n_115_[13] ;
  wire \sum_reg_n_115_[16] ;
  wire \sum_reg_n_115_[17] ;
  wire \sum_reg_n_115_[18] ;
  wire \sum_reg_n_115_[1] ;
  wire \sum_reg_n_115_[21] ;
  wire \sum_reg_n_115_[22] ;
  wire \sum_reg_n_115_[23] ;
  wire \sum_reg_n_115_[24] ;
  wire \sum_reg_n_115_[25] ;
  wire \sum_reg_n_115_[26] ;
  wire \sum_reg_n_115_[27] ;
  wire \sum_reg_n_115_[28] ;
  wire \sum_reg_n_115_[2] ;
  wire \sum_reg_n_115_[31] ;
  wire \sum_reg_n_115_[32] ;
  wire \sum_reg_n_115_[33] ;
  wire \sum_reg_n_115_[36] ;
  wire \sum_reg_n_115_[37] ;
  wire \sum_reg_n_115_[38] ;
  wire \sum_reg_n_115_[3] ;
  wire \sum_reg_n_115_[41] ;
  wire \sum_reg_n_115_[42] ;
  wire \sum_reg_n_115_[43] ;
  wire \sum_reg_n_115_[46] ;
  wire \sum_reg_n_115_[47] ;
  wire \sum_reg_n_115_[48] ;
  wire \sum_reg_n_115_[6] ;
  wire \sum_reg_n_115_[7] ;
  wire \sum_reg_n_115_[8] ;
  wire \sum_reg_n_116_[11] ;
  wire \sum_reg_n_116_[12] ;
  wire \sum_reg_n_116_[13] ;
  wire \sum_reg_n_116_[16] ;
  wire \sum_reg_n_116_[17] ;
  wire \sum_reg_n_116_[18] ;
  wire \sum_reg_n_116_[1] ;
  wire \sum_reg_n_116_[21] ;
  wire \sum_reg_n_116_[22] ;
  wire \sum_reg_n_116_[23] ;
  wire \sum_reg_n_116_[24] ;
  wire \sum_reg_n_116_[25] ;
  wire \sum_reg_n_116_[26] ;
  wire \sum_reg_n_116_[27] ;
  wire \sum_reg_n_116_[28] ;
  wire \sum_reg_n_116_[2] ;
  wire \sum_reg_n_116_[31] ;
  wire \sum_reg_n_116_[32] ;
  wire \sum_reg_n_116_[33] ;
  wire \sum_reg_n_116_[36] ;
  wire \sum_reg_n_116_[37] ;
  wire \sum_reg_n_116_[38] ;
  wire \sum_reg_n_116_[3] ;
  wire \sum_reg_n_116_[41] ;
  wire \sum_reg_n_116_[42] ;
  wire \sum_reg_n_116_[43] ;
  wire \sum_reg_n_116_[46] ;
  wire \sum_reg_n_116_[47] ;
  wire \sum_reg_n_116_[48] ;
  wire \sum_reg_n_116_[6] ;
  wire \sum_reg_n_116_[7] ;
  wire \sum_reg_n_116_[8] ;
  wire \sum_reg_n_117_[11] ;
  wire \sum_reg_n_117_[12] ;
  wire \sum_reg_n_117_[13] ;
  wire \sum_reg_n_117_[16] ;
  wire \sum_reg_n_117_[17] ;
  wire \sum_reg_n_117_[18] ;
  wire \sum_reg_n_117_[1] ;
  wire \sum_reg_n_117_[21] ;
  wire \sum_reg_n_117_[22] ;
  wire \sum_reg_n_117_[23] ;
  wire \sum_reg_n_117_[24] ;
  wire \sum_reg_n_117_[25] ;
  wire \sum_reg_n_117_[26] ;
  wire \sum_reg_n_117_[27] ;
  wire \sum_reg_n_117_[28] ;
  wire \sum_reg_n_117_[2] ;
  wire \sum_reg_n_117_[31] ;
  wire \sum_reg_n_117_[32] ;
  wire \sum_reg_n_117_[33] ;
  wire \sum_reg_n_117_[36] ;
  wire \sum_reg_n_117_[37] ;
  wire \sum_reg_n_117_[38] ;
  wire \sum_reg_n_117_[3] ;
  wire \sum_reg_n_117_[41] ;
  wire \sum_reg_n_117_[42] ;
  wire \sum_reg_n_117_[43] ;
  wire \sum_reg_n_117_[46] ;
  wire \sum_reg_n_117_[47] ;
  wire \sum_reg_n_117_[48] ;
  wire \sum_reg_n_117_[6] ;
  wire \sum_reg_n_117_[7] ;
  wire \sum_reg_n_117_[8] ;
  wire \sum_reg_n_118_[11] ;
  wire \sum_reg_n_118_[12] ;
  wire \sum_reg_n_118_[13] ;
  wire \sum_reg_n_118_[16] ;
  wire \sum_reg_n_118_[17] ;
  wire \sum_reg_n_118_[18] ;
  wire \sum_reg_n_118_[1] ;
  wire \sum_reg_n_118_[21] ;
  wire \sum_reg_n_118_[22] ;
  wire \sum_reg_n_118_[23] ;
  wire \sum_reg_n_118_[24] ;
  wire \sum_reg_n_118_[25] ;
  wire \sum_reg_n_118_[26] ;
  wire \sum_reg_n_118_[27] ;
  wire \sum_reg_n_118_[28] ;
  wire \sum_reg_n_118_[2] ;
  wire \sum_reg_n_118_[31] ;
  wire \sum_reg_n_118_[32] ;
  wire \sum_reg_n_118_[33] ;
  wire \sum_reg_n_118_[36] ;
  wire \sum_reg_n_118_[37] ;
  wire \sum_reg_n_118_[38] ;
  wire \sum_reg_n_118_[3] ;
  wire \sum_reg_n_118_[41] ;
  wire \sum_reg_n_118_[42] ;
  wire \sum_reg_n_118_[43] ;
  wire \sum_reg_n_118_[46] ;
  wire \sum_reg_n_118_[47] ;
  wire \sum_reg_n_118_[48] ;
  wire \sum_reg_n_118_[6] ;
  wire \sum_reg_n_118_[7] ;
  wire \sum_reg_n_118_[8] ;
  wire \sum_reg_n_119_[11] ;
  wire \sum_reg_n_119_[12] ;
  wire \sum_reg_n_119_[13] ;
  wire \sum_reg_n_119_[16] ;
  wire \sum_reg_n_119_[17] ;
  wire \sum_reg_n_119_[18] ;
  wire \sum_reg_n_119_[1] ;
  wire \sum_reg_n_119_[21] ;
  wire \sum_reg_n_119_[22] ;
  wire \sum_reg_n_119_[23] ;
  wire \sum_reg_n_119_[24] ;
  wire \sum_reg_n_119_[25] ;
  wire \sum_reg_n_119_[26] ;
  wire \sum_reg_n_119_[27] ;
  wire \sum_reg_n_119_[28] ;
  wire \sum_reg_n_119_[2] ;
  wire \sum_reg_n_119_[31] ;
  wire \sum_reg_n_119_[32] ;
  wire \sum_reg_n_119_[33] ;
  wire \sum_reg_n_119_[36] ;
  wire \sum_reg_n_119_[37] ;
  wire \sum_reg_n_119_[38] ;
  wire \sum_reg_n_119_[3] ;
  wire \sum_reg_n_119_[41] ;
  wire \sum_reg_n_119_[42] ;
  wire \sum_reg_n_119_[43] ;
  wire \sum_reg_n_119_[46] ;
  wire \sum_reg_n_119_[47] ;
  wire \sum_reg_n_119_[48] ;
  wire \sum_reg_n_119_[6] ;
  wire \sum_reg_n_119_[7] ;
  wire \sum_reg_n_119_[8] ;
  wire \sum_reg_n_120_[11] ;
  wire \sum_reg_n_120_[12] ;
  wire \sum_reg_n_120_[13] ;
  wire \sum_reg_n_120_[16] ;
  wire \sum_reg_n_120_[17] ;
  wire \sum_reg_n_120_[18] ;
  wire \sum_reg_n_120_[1] ;
  wire \sum_reg_n_120_[21] ;
  wire \sum_reg_n_120_[22] ;
  wire \sum_reg_n_120_[23] ;
  wire \sum_reg_n_120_[24] ;
  wire \sum_reg_n_120_[25] ;
  wire \sum_reg_n_120_[26] ;
  wire \sum_reg_n_120_[27] ;
  wire \sum_reg_n_120_[28] ;
  wire \sum_reg_n_120_[2] ;
  wire \sum_reg_n_120_[31] ;
  wire \sum_reg_n_120_[32] ;
  wire \sum_reg_n_120_[33] ;
  wire \sum_reg_n_120_[36] ;
  wire \sum_reg_n_120_[37] ;
  wire \sum_reg_n_120_[38] ;
  wire \sum_reg_n_120_[3] ;
  wire \sum_reg_n_120_[41] ;
  wire \sum_reg_n_120_[42] ;
  wire \sum_reg_n_120_[43] ;
  wire \sum_reg_n_120_[46] ;
  wire \sum_reg_n_120_[47] ;
  wire \sum_reg_n_120_[48] ;
  wire \sum_reg_n_120_[6] ;
  wire \sum_reg_n_120_[7] ;
  wire \sum_reg_n_120_[8] ;
  wire \sum_reg_n_121_[11] ;
  wire \sum_reg_n_121_[12] ;
  wire \sum_reg_n_121_[13] ;
  wire \sum_reg_n_121_[16] ;
  wire \sum_reg_n_121_[17] ;
  wire \sum_reg_n_121_[18] ;
  wire \sum_reg_n_121_[1] ;
  wire \sum_reg_n_121_[21] ;
  wire \sum_reg_n_121_[22] ;
  wire \sum_reg_n_121_[23] ;
  wire \sum_reg_n_121_[24] ;
  wire \sum_reg_n_121_[25] ;
  wire \sum_reg_n_121_[26] ;
  wire \sum_reg_n_121_[27] ;
  wire \sum_reg_n_121_[28] ;
  wire \sum_reg_n_121_[2] ;
  wire \sum_reg_n_121_[31] ;
  wire \sum_reg_n_121_[32] ;
  wire \sum_reg_n_121_[33] ;
  wire \sum_reg_n_121_[36] ;
  wire \sum_reg_n_121_[37] ;
  wire \sum_reg_n_121_[38] ;
  wire \sum_reg_n_121_[3] ;
  wire \sum_reg_n_121_[41] ;
  wire \sum_reg_n_121_[42] ;
  wire \sum_reg_n_121_[43] ;
  wire \sum_reg_n_121_[46] ;
  wire \sum_reg_n_121_[47] ;
  wire \sum_reg_n_121_[48] ;
  wire \sum_reg_n_121_[6] ;
  wire \sum_reg_n_121_[7] ;
  wire \sum_reg_n_121_[8] ;
  wire \sum_reg_n_122_[11] ;
  wire \sum_reg_n_122_[12] ;
  wire \sum_reg_n_122_[13] ;
  wire \sum_reg_n_122_[16] ;
  wire \sum_reg_n_122_[17] ;
  wire \sum_reg_n_122_[18] ;
  wire \sum_reg_n_122_[1] ;
  wire \sum_reg_n_122_[21] ;
  wire \sum_reg_n_122_[22] ;
  wire \sum_reg_n_122_[23] ;
  wire \sum_reg_n_122_[24] ;
  wire \sum_reg_n_122_[25] ;
  wire \sum_reg_n_122_[26] ;
  wire \sum_reg_n_122_[27] ;
  wire \sum_reg_n_122_[28] ;
  wire \sum_reg_n_122_[2] ;
  wire \sum_reg_n_122_[31] ;
  wire \sum_reg_n_122_[32] ;
  wire \sum_reg_n_122_[33] ;
  wire \sum_reg_n_122_[36] ;
  wire \sum_reg_n_122_[37] ;
  wire \sum_reg_n_122_[38] ;
  wire \sum_reg_n_122_[3] ;
  wire \sum_reg_n_122_[41] ;
  wire \sum_reg_n_122_[42] ;
  wire \sum_reg_n_122_[43] ;
  wire \sum_reg_n_122_[46] ;
  wire \sum_reg_n_122_[47] ;
  wire \sum_reg_n_122_[48] ;
  wire \sum_reg_n_122_[6] ;
  wire \sum_reg_n_122_[7] ;
  wire \sum_reg_n_122_[8] ;
  wire \sum_reg_n_123_[11] ;
  wire \sum_reg_n_123_[12] ;
  wire \sum_reg_n_123_[13] ;
  wire \sum_reg_n_123_[16] ;
  wire \sum_reg_n_123_[17] ;
  wire \sum_reg_n_123_[18] ;
  wire \sum_reg_n_123_[1] ;
  wire \sum_reg_n_123_[21] ;
  wire \sum_reg_n_123_[22] ;
  wire \sum_reg_n_123_[23] ;
  wire \sum_reg_n_123_[24] ;
  wire \sum_reg_n_123_[25] ;
  wire \sum_reg_n_123_[26] ;
  wire \sum_reg_n_123_[27] ;
  wire \sum_reg_n_123_[28] ;
  wire \sum_reg_n_123_[2] ;
  wire \sum_reg_n_123_[31] ;
  wire \sum_reg_n_123_[32] ;
  wire \sum_reg_n_123_[33] ;
  wire \sum_reg_n_123_[36] ;
  wire \sum_reg_n_123_[37] ;
  wire \sum_reg_n_123_[38] ;
  wire \sum_reg_n_123_[3] ;
  wire \sum_reg_n_123_[41] ;
  wire \sum_reg_n_123_[42] ;
  wire \sum_reg_n_123_[43] ;
  wire \sum_reg_n_123_[46] ;
  wire \sum_reg_n_123_[47] ;
  wire \sum_reg_n_123_[48] ;
  wire \sum_reg_n_123_[6] ;
  wire \sum_reg_n_123_[7] ;
  wire \sum_reg_n_123_[8] ;
  wire \sum_reg_n_124_[11] ;
  wire \sum_reg_n_124_[12] ;
  wire \sum_reg_n_124_[13] ;
  wire \sum_reg_n_124_[16] ;
  wire \sum_reg_n_124_[17] ;
  wire \sum_reg_n_124_[18] ;
  wire \sum_reg_n_124_[1] ;
  wire \sum_reg_n_124_[21] ;
  wire \sum_reg_n_124_[22] ;
  wire \sum_reg_n_124_[23] ;
  wire \sum_reg_n_124_[24] ;
  wire \sum_reg_n_124_[25] ;
  wire \sum_reg_n_124_[26] ;
  wire \sum_reg_n_124_[27] ;
  wire \sum_reg_n_124_[28] ;
  wire \sum_reg_n_124_[2] ;
  wire \sum_reg_n_124_[31] ;
  wire \sum_reg_n_124_[32] ;
  wire \sum_reg_n_124_[33] ;
  wire \sum_reg_n_124_[36] ;
  wire \sum_reg_n_124_[37] ;
  wire \sum_reg_n_124_[38] ;
  wire \sum_reg_n_124_[3] ;
  wire \sum_reg_n_124_[41] ;
  wire \sum_reg_n_124_[42] ;
  wire \sum_reg_n_124_[43] ;
  wire \sum_reg_n_124_[46] ;
  wire \sum_reg_n_124_[47] ;
  wire \sum_reg_n_124_[48] ;
  wire \sum_reg_n_124_[6] ;
  wire \sum_reg_n_124_[7] ;
  wire \sum_reg_n_124_[8] ;
  wire \sum_reg_n_125_[11] ;
  wire \sum_reg_n_125_[12] ;
  wire \sum_reg_n_125_[13] ;
  wire \sum_reg_n_125_[16] ;
  wire \sum_reg_n_125_[17] ;
  wire \sum_reg_n_125_[18] ;
  wire \sum_reg_n_125_[1] ;
  wire \sum_reg_n_125_[21] ;
  wire \sum_reg_n_125_[22] ;
  wire \sum_reg_n_125_[23] ;
  wire \sum_reg_n_125_[24] ;
  wire \sum_reg_n_125_[25] ;
  wire \sum_reg_n_125_[26] ;
  wire \sum_reg_n_125_[27] ;
  wire \sum_reg_n_125_[28] ;
  wire \sum_reg_n_125_[2] ;
  wire \sum_reg_n_125_[31] ;
  wire \sum_reg_n_125_[32] ;
  wire \sum_reg_n_125_[33] ;
  wire \sum_reg_n_125_[36] ;
  wire \sum_reg_n_125_[37] ;
  wire \sum_reg_n_125_[38] ;
  wire \sum_reg_n_125_[3] ;
  wire \sum_reg_n_125_[41] ;
  wire \sum_reg_n_125_[42] ;
  wire \sum_reg_n_125_[43] ;
  wire \sum_reg_n_125_[46] ;
  wire \sum_reg_n_125_[47] ;
  wire \sum_reg_n_125_[48] ;
  wire \sum_reg_n_125_[6] ;
  wire \sum_reg_n_125_[7] ;
  wire \sum_reg_n_125_[8] ;
  wire \sum_reg_n_126_[11] ;
  wire \sum_reg_n_126_[12] ;
  wire \sum_reg_n_126_[13] ;
  wire \sum_reg_n_126_[16] ;
  wire \sum_reg_n_126_[17] ;
  wire \sum_reg_n_126_[18] ;
  wire \sum_reg_n_126_[1] ;
  wire \sum_reg_n_126_[21] ;
  wire \sum_reg_n_126_[22] ;
  wire \sum_reg_n_126_[23] ;
  wire \sum_reg_n_126_[24] ;
  wire \sum_reg_n_126_[25] ;
  wire \sum_reg_n_126_[26] ;
  wire \sum_reg_n_126_[27] ;
  wire \sum_reg_n_126_[28] ;
  wire \sum_reg_n_126_[2] ;
  wire \sum_reg_n_126_[31] ;
  wire \sum_reg_n_126_[32] ;
  wire \sum_reg_n_126_[33] ;
  wire \sum_reg_n_126_[36] ;
  wire \sum_reg_n_126_[37] ;
  wire \sum_reg_n_126_[38] ;
  wire \sum_reg_n_126_[3] ;
  wire \sum_reg_n_126_[41] ;
  wire \sum_reg_n_126_[42] ;
  wire \sum_reg_n_126_[43] ;
  wire \sum_reg_n_126_[46] ;
  wire \sum_reg_n_126_[47] ;
  wire \sum_reg_n_126_[48] ;
  wire \sum_reg_n_126_[6] ;
  wire \sum_reg_n_126_[7] ;
  wire \sum_reg_n_126_[8] ;
  wire \sum_reg_n_127_[11] ;
  wire \sum_reg_n_127_[12] ;
  wire \sum_reg_n_127_[13] ;
  wire \sum_reg_n_127_[16] ;
  wire \sum_reg_n_127_[17] ;
  wire \sum_reg_n_127_[18] ;
  wire \sum_reg_n_127_[1] ;
  wire \sum_reg_n_127_[21] ;
  wire \sum_reg_n_127_[22] ;
  wire \sum_reg_n_127_[23] ;
  wire \sum_reg_n_127_[24] ;
  wire \sum_reg_n_127_[25] ;
  wire \sum_reg_n_127_[26] ;
  wire \sum_reg_n_127_[27] ;
  wire \sum_reg_n_127_[28] ;
  wire \sum_reg_n_127_[2] ;
  wire \sum_reg_n_127_[31] ;
  wire \sum_reg_n_127_[32] ;
  wire \sum_reg_n_127_[33] ;
  wire \sum_reg_n_127_[36] ;
  wire \sum_reg_n_127_[37] ;
  wire \sum_reg_n_127_[38] ;
  wire \sum_reg_n_127_[3] ;
  wire \sum_reg_n_127_[41] ;
  wire \sum_reg_n_127_[42] ;
  wire \sum_reg_n_127_[43] ;
  wire \sum_reg_n_127_[46] ;
  wire \sum_reg_n_127_[47] ;
  wire \sum_reg_n_127_[48] ;
  wire \sum_reg_n_127_[6] ;
  wire \sum_reg_n_127_[7] ;
  wire \sum_reg_n_127_[8] ;
  wire \sum_reg_n_128_[11] ;
  wire \sum_reg_n_128_[12] ;
  wire \sum_reg_n_128_[13] ;
  wire \sum_reg_n_128_[16] ;
  wire \sum_reg_n_128_[17] ;
  wire \sum_reg_n_128_[18] ;
  wire \sum_reg_n_128_[1] ;
  wire \sum_reg_n_128_[21] ;
  wire \sum_reg_n_128_[22] ;
  wire \sum_reg_n_128_[23] ;
  wire \sum_reg_n_128_[24] ;
  wire \sum_reg_n_128_[25] ;
  wire \sum_reg_n_128_[26] ;
  wire \sum_reg_n_128_[27] ;
  wire \sum_reg_n_128_[28] ;
  wire \sum_reg_n_128_[2] ;
  wire \sum_reg_n_128_[31] ;
  wire \sum_reg_n_128_[32] ;
  wire \sum_reg_n_128_[33] ;
  wire \sum_reg_n_128_[36] ;
  wire \sum_reg_n_128_[37] ;
  wire \sum_reg_n_128_[38] ;
  wire \sum_reg_n_128_[3] ;
  wire \sum_reg_n_128_[41] ;
  wire \sum_reg_n_128_[42] ;
  wire \sum_reg_n_128_[43] ;
  wire \sum_reg_n_128_[46] ;
  wire \sum_reg_n_128_[47] ;
  wire \sum_reg_n_128_[48] ;
  wire \sum_reg_n_128_[6] ;
  wire \sum_reg_n_128_[7] ;
  wire \sum_reg_n_128_[8] ;
  wire \sum_reg_n_129_[11] ;
  wire \sum_reg_n_129_[12] ;
  wire \sum_reg_n_129_[13] ;
  wire \sum_reg_n_129_[16] ;
  wire \sum_reg_n_129_[17] ;
  wire \sum_reg_n_129_[18] ;
  wire \sum_reg_n_129_[1] ;
  wire \sum_reg_n_129_[21] ;
  wire \sum_reg_n_129_[22] ;
  wire \sum_reg_n_129_[23] ;
  wire \sum_reg_n_129_[24] ;
  wire \sum_reg_n_129_[25] ;
  wire \sum_reg_n_129_[26] ;
  wire \sum_reg_n_129_[27] ;
  wire \sum_reg_n_129_[28] ;
  wire \sum_reg_n_129_[2] ;
  wire \sum_reg_n_129_[31] ;
  wire \sum_reg_n_129_[32] ;
  wire \sum_reg_n_129_[33] ;
  wire \sum_reg_n_129_[36] ;
  wire \sum_reg_n_129_[37] ;
  wire \sum_reg_n_129_[38] ;
  wire \sum_reg_n_129_[3] ;
  wire \sum_reg_n_129_[41] ;
  wire \sum_reg_n_129_[42] ;
  wire \sum_reg_n_129_[43] ;
  wire \sum_reg_n_129_[46] ;
  wire \sum_reg_n_129_[47] ;
  wire \sum_reg_n_129_[48] ;
  wire \sum_reg_n_129_[6] ;
  wire \sum_reg_n_129_[7] ;
  wire \sum_reg_n_129_[8] ;
  wire \sum_reg_n_130_[11] ;
  wire \sum_reg_n_130_[12] ;
  wire \sum_reg_n_130_[13] ;
  wire \sum_reg_n_130_[16] ;
  wire \sum_reg_n_130_[17] ;
  wire \sum_reg_n_130_[18] ;
  wire \sum_reg_n_130_[1] ;
  wire \sum_reg_n_130_[21] ;
  wire \sum_reg_n_130_[22] ;
  wire \sum_reg_n_130_[23] ;
  wire \sum_reg_n_130_[24] ;
  wire \sum_reg_n_130_[25] ;
  wire \sum_reg_n_130_[26] ;
  wire \sum_reg_n_130_[27] ;
  wire \sum_reg_n_130_[28] ;
  wire \sum_reg_n_130_[2] ;
  wire \sum_reg_n_130_[31] ;
  wire \sum_reg_n_130_[32] ;
  wire \sum_reg_n_130_[33] ;
  wire \sum_reg_n_130_[36] ;
  wire \sum_reg_n_130_[37] ;
  wire \sum_reg_n_130_[38] ;
  wire \sum_reg_n_130_[3] ;
  wire \sum_reg_n_130_[41] ;
  wire \sum_reg_n_130_[42] ;
  wire \sum_reg_n_130_[43] ;
  wire \sum_reg_n_130_[46] ;
  wire \sum_reg_n_130_[47] ;
  wire \sum_reg_n_130_[48] ;
  wire \sum_reg_n_130_[6] ;
  wire \sum_reg_n_130_[7] ;
  wire \sum_reg_n_130_[8] ;
  wire \sum_reg_n_131_[11] ;
  wire \sum_reg_n_131_[12] ;
  wire \sum_reg_n_131_[13] ;
  wire \sum_reg_n_131_[16] ;
  wire \sum_reg_n_131_[17] ;
  wire \sum_reg_n_131_[18] ;
  wire \sum_reg_n_131_[1] ;
  wire \sum_reg_n_131_[21] ;
  wire \sum_reg_n_131_[22] ;
  wire \sum_reg_n_131_[23] ;
  wire \sum_reg_n_131_[24] ;
  wire \sum_reg_n_131_[25] ;
  wire \sum_reg_n_131_[26] ;
  wire \sum_reg_n_131_[27] ;
  wire \sum_reg_n_131_[28] ;
  wire \sum_reg_n_131_[2] ;
  wire \sum_reg_n_131_[31] ;
  wire \sum_reg_n_131_[32] ;
  wire \sum_reg_n_131_[33] ;
  wire \sum_reg_n_131_[36] ;
  wire \sum_reg_n_131_[37] ;
  wire \sum_reg_n_131_[38] ;
  wire \sum_reg_n_131_[3] ;
  wire \sum_reg_n_131_[41] ;
  wire \sum_reg_n_131_[42] ;
  wire \sum_reg_n_131_[43] ;
  wire \sum_reg_n_131_[46] ;
  wire \sum_reg_n_131_[47] ;
  wire \sum_reg_n_131_[48] ;
  wire \sum_reg_n_131_[6] ;
  wire \sum_reg_n_131_[7] ;
  wire \sum_reg_n_131_[8] ;
  wire \sum_reg_n_132_[11] ;
  wire \sum_reg_n_132_[12] ;
  wire \sum_reg_n_132_[13] ;
  wire \sum_reg_n_132_[16] ;
  wire \sum_reg_n_132_[17] ;
  wire \sum_reg_n_132_[18] ;
  wire \sum_reg_n_132_[1] ;
  wire \sum_reg_n_132_[21] ;
  wire \sum_reg_n_132_[22] ;
  wire \sum_reg_n_132_[23] ;
  wire \sum_reg_n_132_[24] ;
  wire \sum_reg_n_132_[25] ;
  wire \sum_reg_n_132_[26] ;
  wire \sum_reg_n_132_[27] ;
  wire \sum_reg_n_132_[28] ;
  wire \sum_reg_n_132_[2] ;
  wire \sum_reg_n_132_[31] ;
  wire \sum_reg_n_132_[32] ;
  wire \sum_reg_n_132_[33] ;
  wire \sum_reg_n_132_[36] ;
  wire \sum_reg_n_132_[37] ;
  wire \sum_reg_n_132_[38] ;
  wire \sum_reg_n_132_[3] ;
  wire \sum_reg_n_132_[41] ;
  wire \sum_reg_n_132_[42] ;
  wire \sum_reg_n_132_[43] ;
  wire \sum_reg_n_132_[46] ;
  wire \sum_reg_n_132_[47] ;
  wire \sum_reg_n_132_[48] ;
  wire \sum_reg_n_132_[6] ;
  wire \sum_reg_n_132_[7] ;
  wire \sum_reg_n_132_[8] ;
  wire \sum_reg_n_133_[11] ;
  wire \sum_reg_n_133_[12] ;
  wire \sum_reg_n_133_[13] ;
  wire \sum_reg_n_133_[16] ;
  wire \sum_reg_n_133_[17] ;
  wire \sum_reg_n_133_[18] ;
  wire \sum_reg_n_133_[1] ;
  wire \sum_reg_n_133_[21] ;
  wire \sum_reg_n_133_[22] ;
  wire \sum_reg_n_133_[23] ;
  wire \sum_reg_n_133_[24] ;
  wire \sum_reg_n_133_[25] ;
  wire \sum_reg_n_133_[26] ;
  wire \sum_reg_n_133_[27] ;
  wire \sum_reg_n_133_[28] ;
  wire \sum_reg_n_133_[2] ;
  wire \sum_reg_n_133_[31] ;
  wire \sum_reg_n_133_[32] ;
  wire \sum_reg_n_133_[33] ;
  wire \sum_reg_n_133_[36] ;
  wire \sum_reg_n_133_[37] ;
  wire \sum_reg_n_133_[38] ;
  wire \sum_reg_n_133_[3] ;
  wire \sum_reg_n_133_[41] ;
  wire \sum_reg_n_133_[42] ;
  wire \sum_reg_n_133_[43] ;
  wire \sum_reg_n_133_[46] ;
  wire \sum_reg_n_133_[47] ;
  wire \sum_reg_n_133_[48] ;
  wire \sum_reg_n_133_[6] ;
  wire \sum_reg_n_133_[7] ;
  wire \sum_reg_n_133_[8] ;
  wire \sum_reg_n_134_[11] ;
  wire \sum_reg_n_134_[12] ;
  wire \sum_reg_n_134_[13] ;
  wire \sum_reg_n_134_[16] ;
  wire \sum_reg_n_134_[17] ;
  wire \sum_reg_n_134_[18] ;
  wire \sum_reg_n_134_[1] ;
  wire \sum_reg_n_134_[21] ;
  wire \sum_reg_n_134_[22] ;
  wire \sum_reg_n_134_[23] ;
  wire \sum_reg_n_134_[24] ;
  wire \sum_reg_n_134_[25] ;
  wire \sum_reg_n_134_[26] ;
  wire \sum_reg_n_134_[27] ;
  wire \sum_reg_n_134_[28] ;
  wire \sum_reg_n_134_[2] ;
  wire \sum_reg_n_134_[31] ;
  wire \sum_reg_n_134_[32] ;
  wire \sum_reg_n_134_[33] ;
  wire \sum_reg_n_134_[36] ;
  wire \sum_reg_n_134_[37] ;
  wire \sum_reg_n_134_[38] ;
  wire \sum_reg_n_134_[3] ;
  wire \sum_reg_n_134_[41] ;
  wire \sum_reg_n_134_[42] ;
  wire \sum_reg_n_134_[43] ;
  wire \sum_reg_n_134_[46] ;
  wire \sum_reg_n_134_[47] ;
  wire \sum_reg_n_134_[48] ;
  wire \sum_reg_n_134_[6] ;
  wire \sum_reg_n_134_[7] ;
  wire \sum_reg_n_134_[8] ;
  wire \sum_reg_n_135_[11] ;
  wire \sum_reg_n_135_[12] ;
  wire \sum_reg_n_135_[13] ;
  wire \sum_reg_n_135_[16] ;
  wire \sum_reg_n_135_[17] ;
  wire \sum_reg_n_135_[18] ;
  wire \sum_reg_n_135_[1] ;
  wire \sum_reg_n_135_[21] ;
  wire \sum_reg_n_135_[22] ;
  wire \sum_reg_n_135_[23] ;
  wire \sum_reg_n_135_[24] ;
  wire \sum_reg_n_135_[25] ;
  wire \sum_reg_n_135_[26] ;
  wire \sum_reg_n_135_[27] ;
  wire \sum_reg_n_135_[28] ;
  wire \sum_reg_n_135_[2] ;
  wire \sum_reg_n_135_[31] ;
  wire \sum_reg_n_135_[32] ;
  wire \sum_reg_n_135_[33] ;
  wire \sum_reg_n_135_[36] ;
  wire \sum_reg_n_135_[37] ;
  wire \sum_reg_n_135_[38] ;
  wire \sum_reg_n_135_[3] ;
  wire \sum_reg_n_135_[41] ;
  wire \sum_reg_n_135_[42] ;
  wire \sum_reg_n_135_[43] ;
  wire \sum_reg_n_135_[46] ;
  wire \sum_reg_n_135_[47] ;
  wire \sum_reg_n_135_[48] ;
  wire \sum_reg_n_135_[6] ;
  wire \sum_reg_n_135_[7] ;
  wire \sum_reg_n_135_[8] ;
  wire \sum_reg_n_136_[11] ;
  wire \sum_reg_n_136_[12] ;
  wire \sum_reg_n_136_[13] ;
  wire \sum_reg_n_136_[16] ;
  wire \sum_reg_n_136_[17] ;
  wire \sum_reg_n_136_[18] ;
  wire \sum_reg_n_136_[1] ;
  wire \sum_reg_n_136_[21] ;
  wire \sum_reg_n_136_[22] ;
  wire \sum_reg_n_136_[23] ;
  wire \sum_reg_n_136_[24] ;
  wire \sum_reg_n_136_[25] ;
  wire \sum_reg_n_136_[26] ;
  wire \sum_reg_n_136_[27] ;
  wire \sum_reg_n_136_[28] ;
  wire \sum_reg_n_136_[2] ;
  wire \sum_reg_n_136_[31] ;
  wire \sum_reg_n_136_[32] ;
  wire \sum_reg_n_136_[33] ;
  wire \sum_reg_n_136_[36] ;
  wire \sum_reg_n_136_[37] ;
  wire \sum_reg_n_136_[38] ;
  wire \sum_reg_n_136_[3] ;
  wire \sum_reg_n_136_[41] ;
  wire \sum_reg_n_136_[42] ;
  wire \sum_reg_n_136_[43] ;
  wire \sum_reg_n_136_[46] ;
  wire \sum_reg_n_136_[47] ;
  wire \sum_reg_n_136_[48] ;
  wire \sum_reg_n_136_[6] ;
  wire \sum_reg_n_136_[7] ;
  wire \sum_reg_n_136_[8] ;
  wire \sum_reg_n_137_[11] ;
  wire \sum_reg_n_137_[12] ;
  wire \sum_reg_n_137_[13] ;
  wire \sum_reg_n_137_[16] ;
  wire \sum_reg_n_137_[17] ;
  wire \sum_reg_n_137_[18] ;
  wire \sum_reg_n_137_[1] ;
  wire \sum_reg_n_137_[21] ;
  wire \sum_reg_n_137_[22] ;
  wire \sum_reg_n_137_[23] ;
  wire \sum_reg_n_137_[24] ;
  wire \sum_reg_n_137_[25] ;
  wire \sum_reg_n_137_[26] ;
  wire \sum_reg_n_137_[27] ;
  wire \sum_reg_n_137_[28] ;
  wire \sum_reg_n_137_[2] ;
  wire \sum_reg_n_137_[31] ;
  wire \sum_reg_n_137_[32] ;
  wire \sum_reg_n_137_[33] ;
  wire \sum_reg_n_137_[36] ;
  wire \sum_reg_n_137_[37] ;
  wire \sum_reg_n_137_[38] ;
  wire \sum_reg_n_137_[3] ;
  wire \sum_reg_n_137_[41] ;
  wire \sum_reg_n_137_[42] ;
  wire \sum_reg_n_137_[43] ;
  wire \sum_reg_n_137_[46] ;
  wire \sum_reg_n_137_[47] ;
  wire \sum_reg_n_137_[48] ;
  wire \sum_reg_n_137_[6] ;
  wire \sum_reg_n_137_[7] ;
  wire \sum_reg_n_137_[8] ;
  wire \sum_reg_n_138_[11] ;
  wire \sum_reg_n_138_[12] ;
  wire \sum_reg_n_138_[13] ;
  wire \sum_reg_n_138_[16] ;
  wire \sum_reg_n_138_[17] ;
  wire \sum_reg_n_138_[18] ;
  wire \sum_reg_n_138_[1] ;
  wire \sum_reg_n_138_[21] ;
  wire \sum_reg_n_138_[22] ;
  wire \sum_reg_n_138_[23] ;
  wire \sum_reg_n_138_[24] ;
  wire \sum_reg_n_138_[25] ;
  wire \sum_reg_n_138_[26] ;
  wire \sum_reg_n_138_[27] ;
  wire \sum_reg_n_138_[28] ;
  wire \sum_reg_n_138_[2] ;
  wire \sum_reg_n_138_[31] ;
  wire \sum_reg_n_138_[32] ;
  wire \sum_reg_n_138_[33] ;
  wire \sum_reg_n_138_[36] ;
  wire \sum_reg_n_138_[37] ;
  wire \sum_reg_n_138_[38] ;
  wire \sum_reg_n_138_[3] ;
  wire \sum_reg_n_138_[41] ;
  wire \sum_reg_n_138_[42] ;
  wire \sum_reg_n_138_[43] ;
  wire \sum_reg_n_138_[46] ;
  wire \sum_reg_n_138_[47] ;
  wire \sum_reg_n_138_[48] ;
  wire \sum_reg_n_138_[6] ;
  wire \sum_reg_n_138_[7] ;
  wire \sum_reg_n_138_[8] ;
  wire \sum_reg_n_139_[11] ;
  wire \sum_reg_n_139_[12] ;
  wire \sum_reg_n_139_[13] ;
  wire \sum_reg_n_139_[16] ;
  wire \sum_reg_n_139_[17] ;
  wire \sum_reg_n_139_[18] ;
  wire \sum_reg_n_139_[1] ;
  wire \sum_reg_n_139_[21] ;
  wire \sum_reg_n_139_[22] ;
  wire \sum_reg_n_139_[23] ;
  wire \sum_reg_n_139_[24] ;
  wire \sum_reg_n_139_[25] ;
  wire \sum_reg_n_139_[26] ;
  wire \sum_reg_n_139_[27] ;
  wire \sum_reg_n_139_[28] ;
  wire \sum_reg_n_139_[2] ;
  wire \sum_reg_n_139_[31] ;
  wire \sum_reg_n_139_[32] ;
  wire \sum_reg_n_139_[33] ;
  wire \sum_reg_n_139_[36] ;
  wire \sum_reg_n_139_[37] ;
  wire \sum_reg_n_139_[38] ;
  wire \sum_reg_n_139_[3] ;
  wire \sum_reg_n_139_[41] ;
  wire \sum_reg_n_139_[42] ;
  wire \sum_reg_n_139_[43] ;
  wire \sum_reg_n_139_[46] ;
  wire \sum_reg_n_139_[47] ;
  wire \sum_reg_n_139_[48] ;
  wire \sum_reg_n_139_[6] ;
  wire \sum_reg_n_139_[7] ;
  wire \sum_reg_n_139_[8] ;
  wire \sum_reg_n_140_[11] ;
  wire \sum_reg_n_140_[12] ;
  wire \sum_reg_n_140_[13] ;
  wire \sum_reg_n_140_[16] ;
  wire \sum_reg_n_140_[17] ;
  wire \sum_reg_n_140_[18] ;
  wire \sum_reg_n_140_[1] ;
  wire \sum_reg_n_140_[21] ;
  wire \sum_reg_n_140_[22] ;
  wire \sum_reg_n_140_[23] ;
  wire \sum_reg_n_140_[24] ;
  wire \sum_reg_n_140_[25] ;
  wire \sum_reg_n_140_[26] ;
  wire \sum_reg_n_140_[27] ;
  wire \sum_reg_n_140_[28] ;
  wire \sum_reg_n_140_[2] ;
  wire \sum_reg_n_140_[31] ;
  wire \sum_reg_n_140_[32] ;
  wire \sum_reg_n_140_[33] ;
  wire \sum_reg_n_140_[36] ;
  wire \sum_reg_n_140_[37] ;
  wire \sum_reg_n_140_[38] ;
  wire \sum_reg_n_140_[3] ;
  wire \sum_reg_n_140_[41] ;
  wire \sum_reg_n_140_[42] ;
  wire \sum_reg_n_140_[43] ;
  wire \sum_reg_n_140_[46] ;
  wire \sum_reg_n_140_[47] ;
  wire \sum_reg_n_140_[48] ;
  wire \sum_reg_n_140_[6] ;
  wire \sum_reg_n_140_[7] ;
  wire \sum_reg_n_140_[8] ;
  wire \sum_reg_n_141_[11] ;
  wire \sum_reg_n_141_[12] ;
  wire \sum_reg_n_141_[13] ;
  wire \sum_reg_n_141_[16] ;
  wire \sum_reg_n_141_[17] ;
  wire \sum_reg_n_141_[18] ;
  wire \sum_reg_n_141_[1] ;
  wire \sum_reg_n_141_[21] ;
  wire \sum_reg_n_141_[22] ;
  wire \sum_reg_n_141_[23] ;
  wire \sum_reg_n_141_[24] ;
  wire \sum_reg_n_141_[25] ;
  wire \sum_reg_n_141_[26] ;
  wire \sum_reg_n_141_[27] ;
  wire \sum_reg_n_141_[28] ;
  wire \sum_reg_n_141_[2] ;
  wire \sum_reg_n_141_[31] ;
  wire \sum_reg_n_141_[32] ;
  wire \sum_reg_n_141_[33] ;
  wire \sum_reg_n_141_[36] ;
  wire \sum_reg_n_141_[37] ;
  wire \sum_reg_n_141_[38] ;
  wire \sum_reg_n_141_[3] ;
  wire \sum_reg_n_141_[41] ;
  wire \sum_reg_n_141_[42] ;
  wire \sum_reg_n_141_[43] ;
  wire \sum_reg_n_141_[46] ;
  wire \sum_reg_n_141_[47] ;
  wire \sum_reg_n_141_[48] ;
  wire \sum_reg_n_141_[6] ;
  wire \sum_reg_n_141_[7] ;
  wire \sum_reg_n_141_[8] ;
  wire \sum_reg_n_142_[11] ;
  wire \sum_reg_n_142_[12] ;
  wire \sum_reg_n_142_[13] ;
  wire \sum_reg_n_142_[16] ;
  wire \sum_reg_n_142_[17] ;
  wire \sum_reg_n_142_[18] ;
  wire \sum_reg_n_142_[1] ;
  wire \sum_reg_n_142_[21] ;
  wire \sum_reg_n_142_[22] ;
  wire \sum_reg_n_142_[23] ;
  wire \sum_reg_n_142_[24] ;
  wire \sum_reg_n_142_[25] ;
  wire \sum_reg_n_142_[26] ;
  wire \sum_reg_n_142_[27] ;
  wire \sum_reg_n_142_[28] ;
  wire \sum_reg_n_142_[2] ;
  wire \sum_reg_n_142_[31] ;
  wire \sum_reg_n_142_[32] ;
  wire \sum_reg_n_142_[33] ;
  wire \sum_reg_n_142_[36] ;
  wire \sum_reg_n_142_[37] ;
  wire \sum_reg_n_142_[38] ;
  wire \sum_reg_n_142_[3] ;
  wire \sum_reg_n_142_[41] ;
  wire \sum_reg_n_142_[42] ;
  wire \sum_reg_n_142_[43] ;
  wire \sum_reg_n_142_[46] ;
  wire \sum_reg_n_142_[47] ;
  wire \sum_reg_n_142_[48] ;
  wire \sum_reg_n_142_[6] ;
  wire \sum_reg_n_142_[7] ;
  wire \sum_reg_n_142_[8] ;
  wire \sum_reg_n_143_[11] ;
  wire \sum_reg_n_143_[12] ;
  wire \sum_reg_n_143_[13] ;
  wire \sum_reg_n_143_[16] ;
  wire \sum_reg_n_143_[17] ;
  wire \sum_reg_n_143_[18] ;
  wire \sum_reg_n_143_[1] ;
  wire \sum_reg_n_143_[21] ;
  wire \sum_reg_n_143_[22] ;
  wire \sum_reg_n_143_[23] ;
  wire \sum_reg_n_143_[24] ;
  wire \sum_reg_n_143_[25] ;
  wire \sum_reg_n_143_[26] ;
  wire \sum_reg_n_143_[27] ;
  wire \sum_reg_n_143_[28] ;
  wire \sum_reg_n_143_[2] ;
  wire \sum_reg_n_143_[31] ;
  wire \sum_reg_n_143_[32] ;
  wire \sum_reg_n_143_[33] ;
  wire \sum_reg_n_143_[36] ;
  wire \sum_reg_n_143_[37] ;
  wire \sum_reg_n_143_[38] ;
  wire \sum_reg_n_143_[3] ;
  wire \sum_reg_n_143_[41] ;
  wire \sum_reg_n_143_[42] ;
  wire \sum_reg_n_143_[43] ;
  wire \sum_reg_n_143_[46] ;
  wire \sum_reg_n_143_[47] ;
  wire \sum_reg_n_143_[48] ;
  wire \sum_reg_n_143_[6] ;
  wire \sum_reg_n_143_[7] ;
  wire \sum_reg_n_143_[8] ;
  wire \sum_reg_n_144_[11] ;
  wire \sum_reg_n_144_[12] ;
  wire \sum_reg_n_144_[13] ;
  wire \sum_reg_n_144_[16] ;
  wire \sum_reg_n_144_[17] ;
  wire \sum_reg_n_144_[18] ;
  wire \sum_reg_n_144_[1] ;
  wire \sum_reg_n_144_[21] ;
  wire \sum_reg_n_144_[22] ;
  wire \sum_reg_n_144_[23] ;
  wire \sum_reg_n_144_[24] ;
  wire \sum_reg_n_144_[25] ;
  wire \sum_reg_n_144_[26] ;
  wire \sum_reg_n_144_[27] ;
  wire \sum_reg_n_144_[28] ;
  wire \sum_reg_n_144_[2] ;
  wire \sum_reg_n_144_[31] ;
  wire \sum_reg_n_144_[32] ;
  wire \sum_reg_n_144_[33] ;
  wire \sum_reg_n_144_[36] ;
  wire \sum_reg_n_144_[37] ;
  wire \sum_reg_n_144_[38] ;
  wire \sum_reg_n_144_[3] ;
  wire \sum_reg_n_144_[41] ;
  wire \sum_reg_n_144_[42] ;
  wire \sum_reg_n_144_[43] ;
  wire \sum_reg_n_144_[46] ;
  wire \sum_reg_n_144_[47] ;
  wire \sum_reg_n_144_[48] ;
  wire \sum_reg_n_144_[6] ;
  wire \sum_reg_n_144_[7] ;
  wire \sum_reg_n_144_[8] ;
  wire \sum_reg_n_145_[11] ;
  wire \sum_reg_n_145_[12] ;
  wire \sum_reg_n_145_[13] ;
  wire \sum_reg_n_145_[16] ;
  wire \sum_reg_n_145_[17] ;
  wire \sum_reg_n_145_[18] ;
  wire \sum_reg_n_145_[1] ;
  wire \sum_reg_n_145_[21] ;
  wire \sum_reg_n_145_[22] ;
  wire \sum_reg_n_145_[23] ;
  wire \sum_reg_n_145_[24] ;
  wire \sum_reg_n_145_[25] ;
  wire \sum_reg_n_145_[26] ;
  wire \sum_reg_n_145_[27] ;
  wire \sum_reg_n_145_[28] ;
  wire \sum_reg_n_145_[2] ;
  wire \sum_reg_n_145_[31] ;
  wire \sum_reg_n_145_[32] ;
  wire \sum_reg_n_145_[33] ;
  wire \sum_reg_n_145_[36] ;
  wire \sum_reg_n_145_[37] ;
  wire \sum_reg_n_145_[38] ;
  wire \sum_reg_n_145_[3] ;
  wire \sum_reg_n_145_[41] ;
  wire \sum_reg_n_145_[42] ;
  wire \sum_reg_n_145_[43] ;
  wire \sum_reg_n_145_[46] ;
  wire \sum_reg_n_145_[47] ;
  wire \sum_reg_n_145_[48] ;
  wire \sum_reg_n_145_[6] ;
  wire \sum_reg_n_145_[7] ;
  wire \sum_reg_n_145_[8] ;
  wire \sum_reg_n_146_[11] ;
  wire \sum_reg_n_146_[12] ;
  wire \sum_reg_n_146_[13] ;
  wire \sum_reg_n_146_[16] ;
  wire \sum_reg_n_146_[17] ;
  wire \sum_reg_n_146_[18] ;
  wire \sum_reg_n_146_[1] ;
  wire \sum_reg_n_146_[21] ;
  wire \sum_reg_n_146_[22] ;
  wire \sum_reg_n_146_[23] ;
  wire \sum_reg_n_146_[24] ;
  wire \sum_reg_n_146_[25] ;
  wire \sum_reg_n_146_[26] ;
  wire \sum_reg_n_146_[27] ;
  wire \sum_reg_n_146_[28] ;
  wire \sum_reg_n_146_[2] ;
  wire \sum_reg_n_146_[31] ;
  wire \sum_reg_n_146_[32] ;
  wire \sum_reg_n_146_[33] ;
  wire \sum_reg_n_146_[36] ;
  wire \sum_reg_n_146_[37] ;
  wire \sum_reg_n_146_[38] ;
  wire \sum_reg_n_146_[3] ;
  wire \sum_reg_n_146_[41] ;
  wire \sum_reg_n_146_[42] ;
  wire \sum_reg_n_146_[43] ;
  wire \sum_reg_n_146_[46] ;
  wire \sum_reg_n_146_[47] ;
  wire \sum_reg_n_146_[48] ;
  wire \sum_reg_n_146_[6] ;
  wire \sum_reg_n_146_[7] ;
  wire \sum_reg_n_146_[8] ;
  wire \sum_reg_n_147_[11] ;
  wire \sum_reg_n_147_[12] ;
  wire \sum_reg_n_147_[13] ;
  wire \sum_reg_n_147_[16] ;
  wire \sum_reg_n_147_[17] ;
  wire \sum_reg_n_147_[18] ;
  wire \sum_reg_n_147_[1] ;
  wire \sum_reg_n_147_[21] ;
  wire \sum_reg_n_147_[22] ;
  wire \sum_reg_n_147_[23] ;
  wire \sum_reg_n_147_[24] ;
  wire \sum_reg_n_147_[25] ;
  wire \sum_reg_n_147_[26] ;
  wire \sum_reg_n_147_[27] ;
  wire \sum_reg_n_147_[28] ;
  wire \sum_reg_n_147_[2] ;
  wire \sum_reg_n_147_[31] ;
  wire \sum_reg_n_147_[32] ;
  wire \sum_reg_n_147_[33] ;
  wire \sum_reg_n_147_[36] ;
  wire \sum_reg_n_147_[37] ;
  wire \sum_reg_n_147_[38] ;
  wire \sum_reg_n_147_[3] ;
  wire \sum_reg_n_147_[41] ;
  wire \sum_reg_n_147_[42] ;
  wire \sum_reg_n_147_[43] ;
  wire \sum_reg_n_147_[46] ;
  wire \sum_reg_n_147_[47] ;
  wire \sum_reg_n_147_[48] ;
  wire \sum_reg_n_147_[6] ;
  wire \sum_reg_n_147_[7] ;
  wire \sum_reg_n_147_[8] ;
  wire \sum_reg_n_148_[11] ;
  wire \sum_reg_n_148_[12] ;
  wire \sum_reg_n_148_[13] ;
  wire \sum_reg_n_148_[16] ;
  wire \sum_reg_n_148_[17] ;
  wire \sum_reg_n_148_[18] ;
  wire \sum_reg_n_148_[1] ;
  wire \sum_reg_n_148_[21] ;
  wire \sum_reg_n_148_[22] ;
  wire \sum_reg_n_148_[23] ;
  wire \sum_reg_n_148_[24] ;
  wire \sum_reg_n_148_[25] ;
  wire \sum_reg_n_148_[26] ;
  wire \sum_reg_n_148_[27] ;
  wire \sum_reg_n_148_[28] ;
  wire \sum_reg_n_148_[2] ;
  wire \sum_reg_n_148_[31] ;
  wire \sum_reg_n_148_[32] ;
  wire \sum_reg_n_148_[33] ;
  wire \sum_reg_n_148_[36] ;
  wire \sum_reg_n_148_[37] ;
  wire \sum_reg_n_148_[38] ;
  wire \sum_reg_n_148_[3] ;
  wire \sum_reg_n_148_[41] ;
  wire \sum_reg_n_148_[42] ;
  wire \sum_reg_n_148_[43] ;
  wire \sum_reg_n_148_[46] ;
  wire \sum_reg_n_148_[47] ;
  wire \sum_reg_n_148_[48] ;
  wire \sum_reg_n_148_[6] ;
  wire \sum_reg_n_148_[7] ;
  wire \sum_reg_n_148_[8] ;
  wire \sum_reg_n_149_[11] ;
  wire \sum_reg_n_149_[12] ;
  wire \sum_reg_n_149_[13] ;
  wire \sum_reg_n_149_[16] ;
  wire \sum_reg_n_149_[17] ;
  wire \sum_reg_n_149_[18] ;
  wire \sum_reg_n_149_[1] ;
  wire \sum_reg_n_149_[21] ;
  wire \sum_reg_n_149_[22] ;
  wire \sum_reg_n_149_[23] ;
  wire \sum_reg_n_149_[24] ;
  wire \sum_reg_n_149_[25] ;
  wire \sum_reg_n_149_[26] ;
  wire \sum_reg_n_149_[27] ;
  wire \sum_reg_n_149_[28] ;
  wire \sum_reg_n_149_[2] ;
  wire \sum_reg_n_149_[31] ;
  wire \sum_reg_n_149_[32] ;
  wire \sum_reg_n_149_[33] ;
  wire \sum_reg_n_149_[36] ;
  wire \sum_reg_n_149_[37] ;
  wire \sum_reg_n_149_[38] ;
  wire \sum_reg_n_149_[3] ;
  wire \sum_reg_n_149_[41] ;
  wire \sum_reg_n_149_[42] ;
  wire \sum_reg_n_149_[43] ;
  wire \sum_reg_n_149_[46] ;
  wire \sum_reg_n_149_[47] ;
  wire \sum_reg_n_149_[48] ;
  wire \sum_reg_n_149_[6] ;
  wire \sum_reg_n_149_[7] ;
  wire \sum_reg_n_149_[8] ;
  wire \sum_reg_n_150_[11] ;
  wire \sum_reg_n_150_[12] ;
  wire \sum_reg_n_150_[13] ;
  wire \sum_reg_n_150_[16] ;
  wire \sum_reg_n_150_[17] ;
  wire \sum_reg_n_150_[18] ;
  wire \sum_reg_n_150_[1] ;
  wire \sum_reg_n_150_[21] ;
  wire \sum_reg_n_150_[22] ;
  wire \sum_reg_n_150_[23] ;
  wire \sum_reg_n_150_[24] ;
  wire \sum_reg_n_150_[25] ;
  wire \sum_reg_n_150_[26] ;
  wire \sum_reg_n_150_[27] ;
  wire \sum_reg_n_150_[28] ;
  wire \sum_reg_n_150_[2] ;
  wire \sum_reg_n_150_[31] ;
  wire \sum_reg_n_150_[32] ;
  wire \sum_reg_n_150_[33] ;
  wire \sum_reg_n_150_[36] ;
  wire \sum_reg_n_150_[37] ;
  wire \sum_reg_n_150_[38] ;
  wire \sum_reg_n_150_[3] ;
  wire \sum_reg_n_150_[41] ;
  wire \sum_reg_n_150_[42] ;
  wire \sum_reg_n_150_[43] ;
  wire \sum_reg_n_150_[46] ;
  wire \sum_reg_n_150_[47] ;
  wire \sum_reg_n_150_[48] ;
  wire \sum_reg_n_150_[6] ;
  wire \sum_reg_n_150_[7] ;
  wire \sum_reg_n_150_[8] ;
  wire \sum_reg_n_151_[11] ;
  wire \sum_reg_n_151_[12] ;
  wire \sum_reg_n_151_[13] ;
  wire \sum_reg_n_151_[16] ;
  wire \sum_reg_n_151_[17] ;
  wire \sum_reg_n_151_[18] ;
  wire \sum_reg_n_151_[1] ;
  wire \sum_reg_n_151_[21] ;
  wire \sum_reg_n_151_[22] ;
  wire \sum_reg_n_151_[23] ;
  wire \sum_reg_n_151_[24] ;
  wire \sum_reg_n_151_[25] ;
  wire \sum_reg_n_151_[26] ;
  wire \sum_reg_n_151_[27] ;
  wire \sum_reg_n_151_[28] ;
  wire \sum_reg_n_151_[2] ;
  wire \sum_reg_n_151_[31] ;
  wire \sum_reg_n_151_[32] ;
  wire \sum_reg_n_151_[33] ;
  wire \sum_reg_n_151_[36] ;
  wire \sum_reg_n_151_[37] ;
  wire \sum_reg_n_151_[38] ;
  wire \sum_reg_n_151_[3] ;
  wire \sum_reg_n_151_[41] ;
  wire \sum_reg_n_151_[42] ;
  wire \sum_reg_n_151_[43] ;
  wire \sum_reg_n_151_[46] ;
  wire \sum_reg_n_151_[47] ;
  wire \sum_reg_n_151_[48] ;
  wire \sum_reg_n_151_[6] ;
  wire \sum_reg_n_151_[7] ;
  wire \sum_reg_n_151_[8] ;
  wire \sum_reg_n_152_[11] ;
  wire \sum_reg_n_152_[12] ;
  wire \sum_reg_n_152_[13] ;
  wire \sum_reg_n_152_[16] ;
  wire \sum_reg_n_152_[17] ;
  wire \sum_reg_n_152_[18] ;
  wire \sum_reg_n_152_[1] ;
  wire \sum_reg_n_152_[21] ;
  wire \sum_reg_n_152_[22] ;
  wire \sum_reg_n_152_[23] ;
  wire \sum_reg_n_152_[24] ;
  wire \sum_reg_n_152_[25] ;
  wire \sum_reg_n_152_[26] ;
  wire \sum_reg_n_152_[27] ;
  wire \sum_reg_n_152_[28] ;
  wire \sum_reg_n_152_[2] ;
  wire \sum_reg_n_152_[31] ;
  wire \sum_reg_n_152_[32] ;
  wire \sum_reg_n_152_[33] ;
  wire \sum_reg_n_152_[36] ;
  wire \sum_reg_n_152_[37] ;
  wire \sum_reg_n_152_[38] ;
  wire \sum_reg_n_152_[3] ;
  wire \sum_reg_n_152_[41] ;
  wire \sum_reg_n_152_[42] ;
  wire \sum_reg_n_152_[43] ;
  wire \sum_reg_n_152_[46] ;
  wire \sum_reg_n_152_[47] ;
  wire \sum_reg_n_152_[48] ;
  wire \sum_reg_n_152_[6] ;
  wire \sum_reg_n_152_[7] ;
  wire \sum_reg_n_152_[8] ;
  wire \sum_reg_n_153_[11] ;
  wire \sum_reg_n_153_[12] ;
  wire \sum_reg_n_153_[13] ;
  wire \sum_reg_n_153_[16] ;
  wire \sum_reg_n_153_[17] ;
  wire \sum_reg_n_153_[18] ;
  wire \sum_reg_n_153_[1] ;
  wire \sum_reg_n_153_[21] ;
  wire \sum_reg_n_153_[22] ;
  wire \sum_reg_n_153_[23] ;
  wire \sum_reg_n_153_[24] ;
  wire \sum_reg_n_153_[25] ;
  wire \sum_reg_n_153_[26] ;
  wire \sum_reg_n_153_[27] ;
  wire \sum_reg_n_153_[28] ;
  wire \sum_reg_n_153_[2] ;
  wire \sum_reg_n_153_[31] ;
  wire \sum_reg_n_153_[32] ;
  wire \sum_reg_n_153_[33] ;
  wire \sum_reg_n_153_[36] ;
  wire \sum_reg_n_153_[37] ;
  wire \sum_reg_n_153_[38] ;
  wire \sum_reg_n_153_[3] ;
  wire \sum_reg_n_153_[41] ;
  wire \sum_reg_n_153_[42] ;
  wire \sum_reg_n_153_[43] ;
  wire \sum_reg_n_153_[46] ;
  wire \sum_reg_n_153_[47] ;
  wire \sum_reg_n_153_[48] ;
  wire \sum_reg_n_153_[6] ;
  wire \sum_reg_n_153_[7] ;
  wire \sum_reg_n_153_[8] ;
  wire \sum_reg_n_74_[0] ;
  wire \sum_reg_n_74_[10] ;
  wire \sum_reg_n_74_[11] ;
  wire \sum_reg_n_74_[12] ;
  wire \sum_reg_n_74_[15] ;
  wire \sum_reg_n_74_[16] ;
  wire \sum_reg_n_74_[17] ;
  wire \sum_reg_n_74_[1] ;
  wire \sum_reg_n_74_[20] ;
  wire \sum_reg_n_74_[21] ;
  wire \sum_reg_n_74_[22] ;
  wire \sum_reg_n_74_[23] ;
  wire \sum_reg_n_74_[24] ;
  wire \sum_reg_n_74_[25] ;
  wire \sum_reg_n_74_[26] ;
  wire \sum_reg_n_74_[27] ;
  wire \sum_reg_n_74_[2] ;
  wire \sum_reg_n_74_[30] ;
  wire \sum_reg_n_74_[31] ;
  wire \sum_reg_n_74_[32] ;
  wire \sum_reg_n_74_[35] ;
  wire \sum_reg_n_74_[36] ;
  wire \sum_reg_n_74_[37] ;
  wire \sum_reg_n_74_[40] ;
  wire \sum_reg_n_74_[41] ;
  wire \sum_reg_n_74_[42] ;
  wire \sum_reg_n_74_[45] ;
  wire \sum_reg_n_74_[46] ;
  wire \sum_reg_n_74_[47] ;
  wire \sum_reg_n_74_[48] ;
  wire \sum_reg_n_74_[5] ;
  wire \sum_reg_n_74_[6] ;
  wire \sum_reg_n_74_[7] ;
  wire \sum_reg_n_75_[0] ;
  wire \sum_reg_n_75_[10] ;
  wire \sum_reg_n_75_[11] ;
  wire \sum_reg_n_75_[12] ;
  wire \sum_reg_n_75_[15] ;
  wire \sum_reg_n_75_[16] ;
  wire \sum_reg_n_75_[17] ;
  wire \sum_reg_n_75_[1] ;
  wire \sum_reg_n_75_[20] ;
  wire \sum_reg_n_75_[21] ;
  wire \sum_reg_n_75_[22] ;
  wire \sum_reg_n_75_[23] ;
  wire \sum_reg_n_75_[24] ;
  wire \sum_reg_n_75_[25] ;
  wire \sum_reg_n_75_[26] ;
  wire \sum_reg_n_75_[27] ;
  wire \sum_reg_n_75_[2] ;
  wire \sum_reg_n_75_[30] ;
  wire \sum_reg_n_75_[31] ;
  wire \sum_reg_n_75_[32] ;
  wire \sum_reg_n_75_[35] ;
  wire \sum_reg_n_75_[36] ;
  wire \sum_reg_n_75_[37] ;
  wire \sum_reg_n_75_[40] ;
  wire \sum_reg_n_75_[41] ;
  wire \sum_reg_n_75_[42] ;
  wire \sum_reg_n_75_[45] ;
  wire \sum_reg_n_75_[46] ;
  wire \sum_reg_n_75_[47] ;
  wire \sum_reg_n_75_[48] ;
  wire \sum_reg_n_75_[5] ;
  wire \sum_reg_n_75_[6] ;
  wire \sum_reg_n_75_[7] ;
  wire \sum_reg_n_76_[0] ;
  wire \sum_reg_n_76_[10] ;
  wire \sum_reg_n_76_[11] ;
  wire \sum_reg_n_76_[12] ;
  wire \sum_reg_n_76_[15] ;
  wire \sum_reg_n_76_[16] ;
  wire \sum_reg_n_76_[17] ;
  wire \sum_reg_n_76_[1] ;
  wire \sum_reg_n_76_[20] ;
  wire \sum_reg_n_76_[21] ;
  wire \sum_reg_n_76_[22] ;
  wire \sum_reg_n_76_[23] ;
  wire \sum_reg_n_76_[24] ;
  wire \sum_reg_n_76_[25] ;
  wire \sum_reg_n_76_[26] ;
  wire \sum_reg_n_76_[27] ;
  wire \sum_reg_n_76_[2] ;
  wire \sum_reg_n_76_[30] ;
  wire \sum_reg_n_76_[31] ;
  wire \sum_reg_n_76_[32] ;
  wire \sum_reg_n_76_[35] ;
  wire \sum_reg_n_76_[36] ;
  wire \sum_reg_n_76_[37] ;
  wire \sum_reg_n_76_[40] ;
  wire \sum_reg_n_76_[41] ;
  wire \sum_reg_n_76_[42] ;
  wire \sum_reg_n_76_[45] ;
  wire \sum_reg_n_76_[46] ;
  wire \sum_reg_n_76_[47] ;
  wire \sum_reg_n_76_[48] ;
  wire \sum_reg_n_76_[5] ;
  wire \sum_reg_n_76_[6] ;
  wire \sum_reg_n_76_[7] ;
  wire \sum_reg_n_77_[0] ;
  wire \sum_reg_n_77_[10] ;
  wire \sum_reg_n_77_[11] ;
  wire \sum_reg_n_77_[12] ;
  wire \sum_reg_n_77_[15] ;
  wire \sum_reg_n_77_[16] ;
  wire \sum_reg_n_77_[17] ;
  wire \sum_reg_n_77_[1] ;
  wire \sum_reg_n_77_[20] ;
  wire \sum_reg_n_77_[21] ;
  wire \sum_reg_n_77_[22] ;
  wire \sum_reg_n_77_[23] ;
  wire \sum_reg_n_77_[24] ;
  wire \sum_reg_n_77_[25] ;
  wire \sum_reg_n_77_[26] ;
  wire \sum_reg_n_77_[27] ;
  wire \sum_reg_n_77_[2] ;
  wire \sum_reg_n_77_[30] ;
  wire \sum_reg_n_77_[31] ;
  wire \sum_reg_n_77_[32] ;
  wire \sum_reg_n_77_[35] ;
  wire \sum_reg_n_77_[36] ;
  wire \sum_reg_n_77_[37] ;
  wire \sum_reg_n_77_[40] ;
  wire \sum_reg_n_77_[41] ;
  wire \sum_reg_n_77_[42] ;
  wire \sum_reg_n_77_[45] ;
  wire \sum_reg_n_77_[46] ;
  wire \sum_reg_n_77_[47] ;
  wire \sum_reg_n_77_[48] ;
  wire \sum_reg_n_77_[5] ;
  wire \sum_reg_n_77_[6] ;
  wire \sum_reg_n_77_[7] ;
  wire \sum_reg_n_78_[0] ;
  wire \sum_reg_n_78_[10] ;
  wire \sum_reg_n_78_[11] ;
  wire \sum_reg_n_78_[12] ;
  wire \sum_reg_n_78_[15] ;
  wire \sum_reg_n_78_[16] ;
  wire \sum_reg_n_78_[17] ;
  wire \sum_reg_n_78_[1] ;
  wire \sum_reg_n_78_[20] ;
  wire \sum_reg_n_78_[21] ;
  wire \sum_reg_n_78_[22] ;
  wire \sum_reg_n_78_[23] ;
  wire \sum_reg_n_78_[24] ;
  wire \sum_reg_n_78_[25] ;
  wire \sum_reg_n_78_[26] ;
  wire \sum_reg_n_78_[27] ;
  wire \sum_reg_n_78_[2] ;
  wire \sum_reg_n_78_[30] ;
  wire \sum_reg_n_78_[31] ;
  wire \sum_reg_n_78_[32] ;
  wire \sum_reg_n_78_[35] ;
  wire \sum_reg_n_78_[36] ;
  wire \sum_reg_n_78_[37] ;
  wire \sum_reg_n_78_[40] ;
  wire \sum_reg_n_78_[41] ;
  wire \sum_reg_n_78_[42] ;
  wire \sum_reg_n_78_[45] ;
  wire \sum_reg_n_78_[46] ;
  wire \sum_reg_n_78_[47] ;
  wire \sum_reg_n_78_[48] ;
  wire \sum_reg_n_78_[5] ;
  wire \sum_reg_n_78_[6] ;
  wire \sum_reg_n_78_[7] ;
  wire \sum_reg_n_79_[0] ;
  wire \sum_reg_n_79_[10] ;
  wire \sum_reg_n_79_[11] ;
  wire \sum_reg_n_79_[12] ;
  wire \sum_reg_n_79_[15] ;
  wire \sum_reg_n_79_[16] ;
  wire \sum_reg_n_79_[17] ;
  wire \sum_reg_n_79_[1] ;
  wire \sum_reg_n_79_[20] ;
  wire \sum_reg_n_79_[21] ;
  wire \sum_reg_n_79_[22] ;
  wire \sum_reg_n_79_[23] ;
  wire \sum_reg_n_79_[24] ;
  wire \sum_reg_n_79_[25] ;
  wire \sum_reg_n_79_[26] ;
  wire \sum_reg_n_79_[27] ;
  wire \sum_reg_n_79_[2] ;
  wire \sum_reg_n_79_[30] ;
  wire \sum_reg_n_79_[31] ;
  wire \sum_reg_n_79_[32] ;
  wire \sum_reg_n_79_[35] ;
  wire \sum_reg_n_79_[36] ;
  wire \sum_reg_n_79_[37] ;
  wire \sum_reg_n_79_[40] ;
  wire \sum_reg_n_79_[41] ;
  wire \sum_reg_n_79_[42] ;
  wire \sum_reg_n_79_[45] ;
  wire \sum_reg_n_79_[46] ;
  wire \sum_reg_n_79_[47] ;
  wire \sum_reg_n_79_[48] ;
  wire \sum_reg_n_79_[5] ;
  wire \sum_reg_n_79_[6] ;
  wire \sum_reg_n_79_[7] ;
  wire \sum_reg_n_80_[0] ;
  wire \sum_reg_n_80_[10] ;
  wire \sum_reg_n_80_[11] ;
  wire \sum_reg_n_80_[12] ;
  wire \sum_reg_n_80_[15] ;
  wire \sum_reg_n_80_[16] ;
  wire \sum_reg_n_80_[17] ;
  wire \sum_reg_n_80_[1] ;
  wire \sum_reg_n_80_[20] ;
  wire \sum_reg_n_80_[21] ;
  wire \sum_reg_n_80_[22] ;
  wire \sum_reg_n_80_[23] ;
  wire \sum_reg_n_80_[24] ;
  wire \sum_reg_n_80_[25] ;
  wire \sum_reg_n_80_[26] ;
  wire \sum_reg_n_80_[27] ;
  wire \sum_reg_n_80_[2] ;
  wire \sum_reg_n_80_[30] ;
  wire \sum_reg_n_80_[31] ;
  wire \sum_reg_n_80_[32] ;
  wire \sum_reg_n_80_[35] ;
  wire \sum_reg_n_80_[36] ;
  wire \sum_reg_n_80_[37] ;
  wire \sum_reg_n_80_[40] ;
  wire \sum_reg_n_80_[41] ;
  wire \sum_reg_n_80_[42] ;
  wire \sum_reg_n_80_[45] ;
  wire \sum_reg_n_80_[46] ;
  wire \sum_reg_n_80_[47] ;
  wire \sum_reg_n_80_[48] ;
  wire \sum_reg_n_80_[5] ;
  wire \sum_reg_n_80_[6] ;
  wire \sum_reg_n_80_[7] ;
  wire \sum_reg_n_81_[0] ;
  wire \sum_reg_n_81_[10] ;
  wire \sum_reg_n_81_[11] ;
  wire \sum_reg_n_81_[12] ;
  wire \sum_reg_n_81_[15] ;
  wire \sum_reg_n_81_[16] ;
  wire \sum_reg_n_81_[17] ;
  wire \sum_reg_n_81_[1] ;
  wire \sum_reg_n_81_[20] ;
  wire \sum_reg_n_81_[21] ;
  wire \sum_reg_n_81_[22] ;
  wire \sum_reg_n_81_[23] ;
  wire \sum_reg_n_81_[24] ;
  wire \sum_reg_n_81_[25] ;
  wire \sum_reg_n_81_[26] ;
  wire \sum_reg_n_81_[27] ;
  wire \sum_reg_n_81_[2] ;
  wire \sum_reg_n_81_[30] ;
  wire \sum_reg_n_81_[31] ;
  wire \sum_reg_n_81_[32] ;
  wire \sum_reg_n_81_[35] ;
  wire \sum_reg_n_81_[36] ;
  wire \sum_reg_n_81_[37] ;
  wire \sum_reg_n_81_[40] ;
  wire \sum_reg_n_81_[41] ;
  wire \sum_reg_n_81_[42] ;
  wire \sum_reg_n_81_[45] ;
  wire \sum_reg_n_81_[46] ;
  wire \sum_reg_n_81_[47] ;
  wire \sum_reg_n_81_[48] ;
  wire \sum_reg_n_81_[5] ;
  wire \sum_reg_n_81_[6] ;
  wire \sum_reg_n_81_[7] ;
  wire \sum_reg_n_82_[0] ;
  wire \sum_reg_n_82_[10] ;
  wire \sum_reg_n_82_[11] ;
  wire \sum_reg_n_82_[12] ;
  wire \sum_reg_n_82_[15] ;
  wire \sum_reg_n_82_[16] ;
  wire \sum_reg_n_82_[17] ;
  wire \sum_reg_n_82_[1] ;
  wire \sum_reg_n_82_[20] ;
  wire \sum_reg_n_82_[21] ;
  wire \sum_reg_n_82_[22] ;
  wire \sum_reg_n_82_[23] ;
  wire \sum_reg_n_82_[24] ;
  wire \sum_reg_n_82_[25] ;
  wire \sum_reg_n_82_[26] ;
  wire \sum_reg_n_82_[27] ;
  wire \sum_reg_n_82_[2] ;
  wire \sum_reg_n_82_[30] ;
  wire \sum_reg_n_82_[31] ;
  wire \sum_reg_n_82_[32] ;
  wire \sum_reg_n_82_[35] ;
  wire \sum_reg_n_82_[36] ;
  wire \sum_reg_n_82_[37] ;
  wire \sum_reg_n_82_[40] ;
  wire \sum_reg_n_82_[41] ;
  wire \sum_reg_n_82_[42] ;
  wire \sum_reg_n_82_[45] ;
  wire \sum_reg_n_82_[46] ;
  wire \sum_reg_n_82_[47] ;
  wire \sum_reg_n_82_[48] ;
  wire \sum_reg_n_82_[5] ;
  wire \sum_reg_n_82_[6] ;
  wire \sum_reg_n_82_[7] ;
  wire \sum_reg_n_83_[0] ;
  wire \sum_reg_n_83_[10] ;
  wire \sum_reg_n_83_[11] ;
  wire \sum_reg_n_83_[12] ;
  wire \sum_reg_n_83_[15] ;
  wire \sum_reg_n_83_[16] ;
  wire \sum_reg_n_83_[17] ;
  wire \sum_reg_n_83_[1] ;
  wire \sum_reg_n_83_[20] ;
  wire \sum_reg_n_83_[21] ;
  wire \sum_reg_n_83_[22] ;
  wire \sum_reg_n_83_[23] ;
  wire \sum_reg_n_83_[24] ;
  wire \sum_reg_n_83_[25] ;
  wire \sum_reg_n_83_[26] ;
  wire \sum_reg_n_83_[27] ;
  wire \sum_reg_n_83_[2] ;
  wire \sum_reg_n_83_[30] ;
  wire \sum_reg_n_83_[31] ;
  wire \sum_reg_n_83_[32] ;
  wire \sum_reg_n_83_[35] ;
  wire \sum_reg_n_83_[36] ;
  wire \sum_reg_n_83_[37] ;
  wire \sum_reg_n_83_[40] ;
  wire \sum_reg_n_83_[41] ;
  wire \sum_reg_n_83_[42] ;
  wire \sum_reg_n_83_[45] ;
  wire \sum_reg_n_83_[46] ;
  wire \sum_reg_n_83_[47] ;
  wire \sum_reg_n_83_[48] ;
  wire \sum_reg_n_83_[5] ;
  wire \sum_reg_n_83_[6] ;
  wire \sum_reg_n_83_[7] ;
  wire \sum_reg_n_84_[0] ;
  wire \sum_reg_n_84_[10] ;
  wire \sum_reg_n_84_[11] ;
  wire \sum_reg_n_84_[12] ;
  wire \sum_reg_n_84_[15] ;
  wire \sum_reg_n_84_[16] ;
  wire \sum_reg_n_84_[17] ;
  wire \sum_reg_n_84_[1] ;
  wire \sum_reg_n_84_[20] ;
  wire \sum_reg_n_84_[21] ;
  wire \sum_reg_n_84_[22] ;
  wire \sum_reg_n_84_[23] ;
  wire \sum_reg_n_84_[24] ;
  wire \sum_reg_n_84_[25] ;
  wire \sum_reg_n_84_[26] ;
  wire \sum_reg_n_84_[27] ;
  wire \sum_reg_n_84_[2] ;
  wire \sum_reg_n_84_[30] ;
  wire \sum_reg_n_84_[31] ;
  wire \sum_reg_n_84_[32] ;
  wire \sum_reg_n_84_[35] ;
  wire \sum_reg_n_84_[36] ;
  wire \sum_reg_n_84_[37] ;
  wire \sum_reg_n_84_[40] ;
  wire \sum_reg_n_84_[41] ;
  wire \sum_reg_n_84_[42] ;
  wire \sum_reg_n_84_[45] ;
  wire \sum_reg_n_84_[46] ;
  wire \sum_reg_n_84_[47] ;
  wire \sum_reg_n_84_[48] ;
  wire \sum_reg_n_84_[5] ;
  wire \sum_reg_n_84_[6] ;
  wire \sum_reg_n_84_[7] ;
  wire \sum_reg_n_85_[0] ;
  wire \sum_reg_n_85_[10] ;
  wire \sum_reg_n_85_[11] ;
  wire \sum_reg_n_85_[12] ;
  wire \sum_reg_n_85_[15] ;
  wire \sum_reg_n_85_[16] ;
  wire \sum_reg_n_85_[17] ;
  wire \sum_reg_n_85_[1] ;
  wire \sum_reg_n_85_[20] ;
  wire \sum_reg_n_85_[21] ;
  wire \sum_reg_n_85_[22] ;
  wire \sum_reg_n_85_[23] ;
  wire \sum_reg_n_85_[24] ;
  wire \sum_reg_n_85_[25] ;
  wire \sum_reg_n_85_[26] ;
  wire \sum_reg_n_85_[27] ;
  wire \sum_reg_n_85_[2] ;
  wire \sum_reg_n_85_[30] ;
  wire \sum_reg_n_85_[31] ;
  wire \sum_reg_n_85_[32] ;
  wire \sum_reg_n_85_[35] ;
  wire \sum_reg_n_85_[36] ;
  wire \sum_reg_n_85_[37] ;
  wire \sum_reg_n_85_[40] ;
  wire \sum_reg_n_85_[41] ;
  wire \sum_reg_n_85_[42] ;
  wire \sum_reg_n_85_[45] ;
  wire \sum_reg_n_85_[46] ;
  wire \sum_reg_n_85_[47] ;
  wire \sum_reg_n_85_[48] ;
  wire \sum_reg_n_85_[5] ;
  wire \sum_reg_n_85_[6] ;
  wire \sum_reg_n_85_[7] ;
  wire \sum_reg_n_86_[0] ;
  wire \sum_reg_n_86_[10] ;
  wire \sum_reg_n_86_[11] ;
  wire \sum_reg_n_86_[12] ;
  wire \sum_reg_n_86_[15] ;
  wire \sum_reg_n_86_[16] ;
  wire \sum_reg_n_86_[17] ;
  wire \sum_reg_n_86_[1] ;
  wire \sum_reg_n_86_[20] ;
  wire \sum_reg_n_86_[21] ;
  wire \sum_reg_n_86_[22] ;
  wire \sum_reg_n_86_[23] ;
  wire \sum_reg_n_86_[24] ;
  wire \sum_reg_n_86_[25] ;
  wire \sum_reg_n_86_[26] ;
  wire \sum_reg_n_86_[27] ;
  wire \sum_reg_n_86_[2] ;
  wire \sum_reg_n_86_[30] ;
  wire \sum_reg_n_86_[31] ;
  wire \sum_reg_n_86_[32] ;
  wire \sum_reg_n_86_[35] ;
  wire \sum_reg_n_86_[36] ;
  wire \sum_reg_n_86_[37] ;
  wire \sum_reg_n_86_[40] ;
  wire \sum_reg_n_86_[41] ;
  wire \sum_reg_n_86_[42] ;
  wire \sum_reg_n_86_[45] ;
  wire \sum_reg_n_86_[46] ;
  wire \sum_reg_n_86_[47] ;
  wire \sum_reg_n_86_[48] ;
  wire \sum_reg_n_86_[5] ;
  wire \sum_reg_n_86_[6] ;
  wire \sum_reg_n_86_[7] ;
  wire \sum_reg_n_87_[0] ;
  wire \sum_reg_n_87_[10] ;
  wire \sum_reg_n_87_[11] ;
  wire \sum_reg_n_87_[12] ;
  wire \sum_reg_n_87_[15] ;
  wire \sum_reg_n_87_[16] ;
  wire \sum_reg_n_87_[17] ;
  wire \sum_reg_n_87_[1] ;
  wire \sum_reg_n_87_[20] ;
  wire \sum_reg_n_87_[21] ;
  wire \sum_reg_n_87_[22] ;
  wire \sum_reg_n_87_[23] ;
  wire \sum_reg_n_87_[24] ;
  wire \sum_reg_n_87_[25] ;
  wire \sum_reg_n_87_[26] ;
  wire \sum_reg_n_87_[27] ;
  wire \sum_reg_n_87_[2] ;
  wire \sum_reg_n_87_[30] ;
  wire \sum_reg_n_87_[31] ;
  wire \sum_reg_n_87_[32] ;
  wire \sum_reg_n_87_[35] ;
  wire \sum_reg_n_87_[36] ;
  wire \sum_reg_n_87_[37] ;
  wire \sum_reg_n_87_[40] ;
  wire \sum_reg_n_87_[41] ;
  wire \sum_reg_n_87_[42] ;
  wire \sum_reg_n_87_[45] ;
  wire \sum_reg_n_87_[46] ;
  wire \sum_reg_n_87_[47] ;
  wire \sum_reg_n_87_[48] ;
  wire \sum_reg_n_87_[5] ;
  wire \sum_reg_n_87_[6] ;
  wire \sum_reg_n_87_[7] ;
  wire \sum_reg_n_88_[0] ;
  wire \sum_reg_n_88_[10] ;
  wire \sum_reg_n_88_[11] ;
  wire \sum_reg_n_88_[12] ;
  wire \sum_reg_n_88_[15] ;
  wire \sum_reg_n_88_[16] ;
  wire \sum_reg_n_88_[17] ;
  wire \sum_reg_n_88_[1] ;
  wire \sum_reg_n_88_[20] ;
  wire \sum_reg_n_88_[21] ;
  wire \sum_reg_n_88_[22] ;
  wire \sum_reg_n_88_[23] ;
  wire \sum_reg_n_88_[24] ;
  wire \sum_reg_n_88_[25] ;
  wire \sum_reg_n_88_[26] ;
  wire \sum_reg_n_88_[27] ;
  wire \sum_reg_n_88_[2] ;
  wire \sum_reg_n_88_[30] ;
  wire \sum_reg_n_88_[31] ;
  wire \sum_reg_n_88_[32] ;
  wire \sum_reg_n_88_[35] ;
  wire \sum_reg_n_88_[36] ;
  wire \sum_reg_n_88_[37] ;
  wire \sum_reg_n_88_[40] ;
  wire \sum_reg_n_88_[41] ;
  wire \sum_reg_n_88_[42] ;
  wire \sum_reg_n_88_[45] ;
  wire \sum_reg_n_88_[46] ;
  wire \sum_reg_n_88_[47] ;
  wire \sum_reg_n_88_[48] ;
  wire \sum_reg_n_88_[5] ;
  wire \sum_reg_n_88_[6] ;
  wire \sum_reg_n_88_[7] ;
  wire \sum_reg_n_89_[0] ;
  wire \sum_reg_n_89_[10] ;
  wire \sum_reg_n_89_[11] ;
  wire \sum_reg_n_89_[12] ;
  wire \sum_reg_n_89_[15] ;
  wire \sum_reg_n_89_[16] ;
  wire \sum_reg_n_89_[17] ;
  wire \sum_reg_n_89_[1] ;
  wire \sum_reg_n_89_[20] ;
  wire \sum_reg_n_89_[21] ;
  wire \sum_reg_n_89_[22] ;
  wire \sum_reg_n_89_[23] ;
  wire \sum_reg_n_89_[24] ;
  wire \sum_reg_n_89_[25] ;
  wire \sum_reg_n_89_[26] ;
  wire \sum_reg_n_89_[27] ;
  wire \sum_reg_n_89_[2] ;
  wire \sum_reg_n_89_[30] ;
  wire \sum_reg_n_89_[31] ;
  wire \sum_reg_n_89_[32] ;
  wire \sum_reg_n_89_[35] ;
  wire \sum_reg_n_89_[36] ;
  wire \sum_reg_n_89_[37] ;
  wire \sum_reg_n_89_[40] ;
  wire \sum_reg_n_89_[41] ;
  wire \sum_reg_n_89_[42] ;
  wire \sum_reg_n_89_[45] ;
  wire \sum_reg_n_89_[46] ;
  wire \sum_reg_n_89_[47] ;
  wire \sum_reg_n_89_[48] ;
  wire \sum_reg_n_89_[5] ;
  wire \sum_reg_n_89_[6] ;
  wire \sum_reg_n_89_[7] ;
  wire \sum_reg_n_90_[0] ;
  wire \sum_reg_n_90_[10] ;
  wire \sum_reg_n_90_[11] ;
  wire \sum_reg_n_90_[12] ;
  wire \sum_reg_n_90_[15] ;
  wire \sum_reg_n_90_[16] ;
  wire \sum_reg_n_90_[17] ;
  wire \sum_reg_n_90_[1] ;
  wire \sum_reg_n_90_[20] ;
  wire \sum_reg_n_90_[21] ;
  wire \sum_reg_n_90_[22] ;
  wire \sum_reg_n_90_[23] ;
  wire \sum_reg_n_90_[24] ;
  wire \sum_reg_n_90_[25] ;
  wire \sum_reg_n_90_[26] ;
  wire \sum_reg_n_90_[27] ;
  wire \sum_reg_n_90_[2] ;
  wire \sum_reg_n_90_[30] ;
  wire \sum_reg_n_90_[31] ;
  wire \sum_reg_n_90_[32] ;
  wire \sum_reg_n_90_[35] ;
  wire \sum_reg_n_90_[36] ;
  wire \sum_reg_n_90_[37] ;
  wire \sum_reg_n_90_[40] ;
  wire \sum_reg_n_90_[41] ;
  wire \sum_reg_n_90_[42] ;
  wire \sum_reg_n_90_[45] ;
  wire \sum_reg_n_90_[46] ;
  wire \sum_reg_n_90_[47] ;
  wire \sum_reg_n_90_[48] ;
  wire \sum_reg_n_90_[5] ;
  wire \sum_reg_n_90_[6] ;
  wire \sum_reg_n_90_[7] ;
  wire \sum_reg_n_91_[0] ;
  wire \sum_reg_n_91_[10] ;
  wire \sum_reg_n_91_[11] ;
  wire \sum_reg_n_91_[12] ;
  wire \sum_reg_n_91_[15] ;
  wire \sum_reg_n_91_[16] ;
  wire \sum_reg_n_91_[17] ;
  wire \sum_reg_n_91_[1] ;
  wire \sum_reg_n_91_[20] ;
  wire \sum_reg_n_91_[21] ;
  wire \sum_reg_n_91_[22] ;
  wire \sum_reg_n_91_[23] ;
  wire \sum_reg_n_91_[24] ;
  wire \sum_reg_n_91_[25] ;
  wire \sum_reg_n_91_[26] ;
  wire \sum_reg_n_91_[27] ;
  wire \sum_reg_n_91_[2] ;
  wire \sum_reg_n_91_[30] ;
  wire \sum_reg_n_91_[31] ;
  wire \sum_reg_n_91_[32] ;
  wire \sum_reg_n_91_[35] ;
  wire \sum_reg_n_91_[36] ;
  wire \sum_reg_n_91_[37] ;
  wire \sum_reg_n_91_[40] ;
  wire \sum_reg_n_91_[41] ;
  wire \sum_reg_n_91_[42] ;
  wire \sum_reg_n_91_[45] ;
  wire \sum_reg_n_91_[46] ;
  wire \sum_reg_n_91_[47] ;
  wire \sum_reg_n_91_[48] ;
  wire \sum_reg_n_91_[5] ;
  wire \sum_reg_n_91_[6] ;
  wire \sum_reg_n_91_[7] ;
  wire \sum_reg_n_92_[0] ;
  wire \sum_reg_n_92_[10] ;
  wire \sum_reg_n_92_[11] ;
  wire \sum_reg_n_92_[12] ;
  wire \sum_reg_n_92_[15] ;
  wire \sum_reg_n_92_[16] ;
  wire \sum_reg_n_92_[17] ;
  wire \sum_reg_n_92_[1] ;
  wire \sum_reg_n_92_[20] ;
  wire \sum_reg_n_92_[21] ;
  wire \sum_reg_n_92_[22] ;
  wire \sum_reg_n_92_[23] ;
  wire \sum_reg_n_92_[24] ;
  wire \sum_reg_n_92_[25] ;
  wire \sum_reg_n_92_[26] ;
  wire \sum_reg_n_92_[27] ;
  wire \sum_reg_n_92_[2] ;
  wire \sum_reg_n_92_[30] ;
  wire \sum_reg_n_92_[31] ;
  wire \sum_reg_n_92_[32] ;
  wire \sum_reg_n_92_[35] ;
  wire \sum_reg_n_92_[36] ;
  wire \sum_reg_n_92_[37] ;
  wire \sum_reg_n_92_[40] ;
  wire \sum_reg_n_92_[41] ;
  wire \sum_reg_n_92_[42] ;
  wire \sum_reg_n_92_[45] ;
  wire \sum_reg_n_92_[46] ;
  wire \sum_reg_n_92_[47] ;
  wire \sum_reg_n_92_[48] ;
  wire \sum_reg_n_92_[5] ;
  wire \sum_reg_n_92_[6] ;
  wire \sum_reg_n_92_[7] ;
  wire \sum_reg_n_93_[0] ;
  wire \sum_reg_n_93_[10] ;
  wire \sum_reg_n_93_[11] ;
  wire \sum_reg_n_93_[12] ;
  wire \sum_reg_n_93_[15] ;
  wire \sum_reg_n_93_[16] ;
  wire \sum_reg_n_93_[17] ;
  wire \sum_reg_n_93_[1] ;
  wire \sum_reg_n_93_[20] ;
  wire \sum_reg_n_93_[21] ;
  wire \sum_reg_n_93_[22] ;
  wire \sum_reg_n_93_[23] ;
  wire \sum_reg_n_93_[24] ;
  wire \sum_reg_n_93_[25] ;
  wire \sum_reg_n_93_[26] ;
  wire \sum_reg_n_93_[27] ;
  wire \sum_reg_n_93_[2] ;
  wire \sum_reg_n_93_[30] ;
  wire \sum_reg_n_93_[31] ;
  wire \sum_reg_n_93_[32] ;
  wire \sum_reg_n_93_[35] ;
  wire \sum_reg_n_93_[36] ;
  wire \sum_reg_n_93_[37] ;
  wire \sum_reg_n_93_[40] ;
  wire \sum_reg_n_93_[41] ;
  wire \sum_reg_n_93_[42] ;
  wire \sum_reg_n_93_[45] ;
  wire \sum_reg_n_93_[46] ;
  wire \sum_reg_n_93_[47] ;
  wire \sum_reg_n_93_[48] ;
  wire \sum_reg_n_93_[5] ;
  wire \sum_reg_n_93_[6] ;
  wire \sum_reg_n_93_[7] ;
  wire \sum_reg_n_94_[0] ;
  wire \sum_reg_n_94_[10] ;
  wire \sum_reg_n_94_[11] ;
  wire \sum_reg_n_94_[12] ;
  wire \sum_reg_n_94_[15] ;
  wire \sum_reg_n_94_[16] ;
  wire \sum_reg_n_94_[17] ;
  wire \sum_reg_n_94_[1] ;
  wire \sum_reg_n_94_[20] ;
  wire \sum_reg_n_94_[21] ;
  wire \sum_reg_n_94_[22] ;
  wire \sum_reg_n_94_[23] ;
  wire \sum_reg_n_94_[24] ;
  wire \sum_reg_n_94_[25] ;
  wire \sum_reg_n_94_[26] ;
  wire \sum_reg_n_94_[27] ;
  wire \sum_reg_n_94_[2] ;
  wire \sum_reg_n_94_[30] ;
  wire \sum_reg_n_94_[31] ;
  wire \sum_reg_n_94_[32] ;
  wire \sum_reg_n_94_[35] ;
  wire \sum_reg_n_94_[36] ;
  wire \sum_reg_n_94_[37] ;
  wire \sum_reg_n_94_[40] ;
  wire \sum_reg_n_94_[41] ;
  wire \sum_reg_n_94_[42] ;
  wire \sum_reg_n_94_[45] ;
  wire \sum_reg_n_94_[46] ;
  wire \sum_reg_n_94_[47] ;
  wire \sum_reg_n_94_[48] ;
  wire \sum_reg_n_94_[5] ;
  wire \sum_reg_n_94_[6] ;
  wire \sum_reg_n_94_[7] ;
  wire \sum_reg_n_95_[0] ;
  wire \sum_reg_n_95_[10] ;
  wire \sum_reg_n_95_[11] ;
  wire \sum_reg_n_95_[12] ;
  wire \sum_reg_n_95_[15] ;
  wire \sum_reg_n_95_[16] ;
  wire \sum_reg_n_95_[17] ;
  wire \sum_reg_n_95_[1] ;
  wire \sum_reg_n_95_[20] ;
  wire \sum_reg_n_95_[21] ;
  wire \sum_reg_n_95_[22] ;
  wire \sum_reg_n_95_[23] ;
  wire \sum_reg_n_95_[24] ;
  wire \sum_reg_n_95_[25] ;
  wire \sum_reg_n_95_[26] ;
  wire \sum_reg_n_95_[27] ;
  wire \sum_reg_n_95_[2] ;
  wire \sum_reg_n_95_[30] ;
  wire \sum_reg_n_95_[31] ;
  wire \sum_reg_n_95_[32] ;
  wire \sum_reg_n_95_[35] ;
  wire \sum_reg_n_95_[36] ;
  wire \sum_reg_n_95_[37] ;
  wire \sum_reg_n_95_[40] ;
  wire \sum_reg_n_95_[41] ;
  wire \sum_reg_n_95_[42] ;
  wire \sum_reg_n_95_[45] ;
  wire \sum_reg_n_95_[46] ;
  wire \sum_reg_n_95_[47] ;
  wire \sum_reg_n_95_[48] ;
  wire \sum_reg_n_95_[5] ;
  wire \sum_reg_n_95_[6] ;
  wire \sum_reg_n_95_[7] ;
  wire \sum_reg_n_96_[0] ;
  wire \sum_reg_n_96_[10] ;
  wire \sum_reg_n_96_[11] ;
  wire \sum_reg_n_96_[12] ;
  wire \sum_reg_n_96_[15] ;
  wire \sum_reg_n_96_[16] ;
  wire \sum_reg_n_96_[17] ;
  wire \sum_reg_n_96_[1] ;
  wire \sum_reg_n_96_[20] ;
  wire \sum_reg_n_96_[21] ;
  wire \sum_reg_n_96_[22] ;
  wire \sum_reg_n_96_[23] ;
  wire \sum_reg_n_96_[24] ;
  wire \sum_reg_n_96_[25] ;
  wire \sum_reg_n_96_[26] ;
  wire \sum_reg_n_96_[27] ;
  wire \sum_reg_n_96_[2] ;
  wire \sum_reg_n_96_[30] ;
  wire \sum_reg_n_96_[31] ;
  wire \sum_reg_n_96_[32] ;
  wire \sum_reg_n_96_[35] ;
  wire \sum_reg_n_96_[36] ;
  wire \sum_reg_n_96_[37] ;
  wire \sum_reg_n_96_[40] ;
  wire \sum_reg_n_96_[41] ;
  wire \sum_reg_n_96_[42] ;
  wire \sum_reg_n_96_[45] ;
  wire \sum_reg_n_96_[46] ;
  wire \sum_reg_n_96_[47] ;
  wire \sum_reg_n_96_[48] ;
  wire \sum_reg_n_96_[5] ;
  wire \sum_reg_n_96_[6] ;
  wire \sum_reg_n_96_[7] ;
  wire \sum_reg_n_97_[0] ;
  wire \sum_reg_n_97_[10] ;
  wire \sum_reg_n_97_[11] ;
  wire \sum_reg_n_97_[12] ;
  wire \sum_reg_n_97_[15] ;
  wire \sum_reg_n_97_[16] ;
  wire \sum_reg_n_97_[17] ;
  wire \sum_reg_n_97_[1] ;
  wire \sum_reg_n_97_[20] ;
  wire \sum_reg_n_97_[21] ;
  wire \sum_reg_n_97_[22] ;
  wire \sum_reg_n_97_[23] ;
  wire \sum_reg_n_97_[24] ;
  wire \sum_reg_n_97_[25] ;
  wire \sum_reg_n_97_[26] ;
  wire \sum_reg_n_97_[27] ;
  wire \sum_reg_n_97_[2] ;
  wire \sum_reg_n_97_[30] ;
  wire \sum_reg_n_97_[31] ;
  wire \sum_reg_n_97_[32] ;
  wire \sum_reg_n_97_[35] ;
  wire \sum_reg_n_97_[36] ;
  wire \sum_reg_n_97_[37] ;
  wire \sum_reg_n_97_[40] ;
  wire \sum_reg_n_97_[41] ;
  wire \sum_reg_n_97_[42] ;
  wire \sum_reg_n_97_[45] ;
  wire \sum_reg_n_97_[46] ;
  wire \sum_reg_n_97_[47] ;
  wire \sum_reg_n_97_[48] ;
  wire \sum_reg_n_97_[5] ;
  wire \sum_reg_n_97_[6] ;
  wire \sum_reg_n_97_[7] ;
  wire \sum_reg_n_98_[0] ;
  wire \sum_reg_n_98_[10] ;
  wire \sum_reg_n_98_[11] ;
  wire \sum_reg_n_98_[12] ;
  wire \sum_reg_n_98_[15] ;
  wire \sum_reg_n_98_[16] ;
  wire \sum_reg_n_98_[17] ;
  wire \sum_reg_n_98_[1] ;
  wire \sum_reg_n_98_[20] ;
  wire \sum_reg_n_98_[21] ;
  wire \sum_reg_n_98_[22] ;
  wire \sum_reg_n_98_[23] ;
  wire \sum_reg_n_98_[24] ;
  wire \sum_reg_n_98_[25] ;
  wire \sum_reg_n_98_[26] ;
  wire \sum_reg_n_98_[27] ;
  wire \sum_reg_n_98_[2] ;
  wire \sum_reg_n_98_[30] ;
  wire \sum_reg_n_98_[31] ;
  wire \sum_reg_n_98_[32] ;
  wire \sum_reg_n_98_[35] ;
  wire \sum_reg_n_98_[36] ;
  wire \sum_reg_n_98_[37] ;
  wire \sum_reg_n_98_[40] ;
  wire \sum_reg_n_98_[41] ;
  wire \sum_reg_n_98_[42] ;
  wire \sum_reg_n_98_[45] ;
  wire \sum_reg_n_98_[46] ;
  wire \sum_reg_n_98_[47] ;
  wire \sum_reg_n_98_[48] ;
  wire \sum_reg_n_98_[5] ;
  wire \sum_reg_n_98_[6] ;
  wire \sum_reg_n_98_[7] ;
  wire \sum_reg_n_99_[0] ;
  wire \sum_reg_n_99_[10] ;
  wire \sum_reg_n_99_[11] ;
  wire \sum_reg_n_99_[12] ;
  wire \sum_reg_n_99_[15] ;
  wire \sum_reg_n_99_[16] ;
  wire \sum_reg_n_99_[17] ;
  wire \sum_reg_n_99_[1] ;
  wire \sum_reg_n_99_[20] ;
  wire \sum_reg_n_99_[21] ;
  wire \sum_reg_n_99_[22] ;
  wire \sum_reg_n_99_[23] ;
  wire \sum_reg_n_99_[24] ;
  wire \sum_reg_n_99_[25] ;
  wire \sum_reg_n_99_[26] ;
  wire \sum_reg_n_99_[27] ;
  wire \sum_reg_n_99_[2] ;
  wire \sum_reg_n_99_[30] ;
  wire \sum_reg_n_99_[31] ;
  wire \sum_reg_n_99_[32] ;
  wire \sum_reg_n_99_[35] ;
  wire \sum_reg_n_99_[36] ;
  wire \sum_reg_n_99_[37] ;
  wire \sum_reg_n_99_[40] ;
  wire \sum_reg_n_99_[41] ;
  wire \sum_reg_n_99_[42] ;
  wire \sum_reg_n_99_[45] ;
  wire \sum_reg_n_99_[46] ;
  wire \sum_reg_n_99_[47] ;
  wire \sum_reg_n_99_[48] ;
  wire \sum_reg_n_99_[5] ;
  wire \sum_reg_n_99_[6] ;
  wire \sum_reg_n_99_[7] ;
  wire \NLW_sum_reg[0]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[0]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[0]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[0]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[0]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[0]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[0]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[0]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[0]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[0]_P_UNCONNECTED ;
  wire [47:0]\NLW_sum_reg[0]_PCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[10]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[10]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[10]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[10]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[10]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[10]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[10]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[10]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[10]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[10]_P_UNCONNECTED ;
  wire [47:0]\NLW_sum_reg[10]_PCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[11]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[11]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[11]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[11]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[11]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[11]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[11]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[11]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[11]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[11]_P_UNCONNECTED ;
  wire \NLW_sum_reg[12]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[12]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[12]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[12]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[12]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[12]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[12]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[12]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[12]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[12]_P_UNCONNECTED ;
  wire \NLW_sum_reg[13]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[13]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[13]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[13]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[13]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[13]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[13]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[13]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[13]_CARRYOUT_UNCONNECTED ;
  wire [47:0]\NLW_sum_reg[13]_P_UNCONNECTED ;
  wire \NLW_sum_reg[15]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[15]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[15]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[15]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[15]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[15]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[15]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[15]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[15]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[15]_P_UNCONNECTED ;
  wire [47:0]\NLW_sum_reg[15]_PCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[16]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[16]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[16]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[16]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[16]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[16]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[16]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[16]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[16]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[16]_P_UNCONNECTED ;
  wire \NLW_sum_reg[17]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[17]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[17]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[17]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[17]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[17]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[17]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[17]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[17]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[17]_P_UNCONNECTED ;
  wire \NLW_sum_reg[18]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[18]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[18]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[18]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[18]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[18]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[18]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[18]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[18]_CARRYOUT_UNCONNECTED ;
  wire [47:0]\NLW_sum_reg[18]_P_UNCONNECTED ;
  wire \NLW_sum_reg[1]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[1]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[1]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[1]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[1]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[1]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[1]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[1]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[1]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[1]_P_UNCONNECTED ;
  wire \NLW_sum_reg[20]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[20]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[20]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[20]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[20]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[20]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[20]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[20]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[20]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[20]_P_UNCONNECTED ;
  wire [47:0]\NLW_sum_reg[20]_PCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[21]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[21]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[21]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[21]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[21]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[21]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[21]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[21]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[21]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[21]_P_UNCONNECTED ;
  wire \NLW_sum_reg[22]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[22]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[22]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[22]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[22]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[22]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[22]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[22]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[22]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[22]_P_UNCONNECTED ;
  wire \NLW_sum_reg[23]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[23]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[23]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[23]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[23]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[23]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[23]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[23]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[23]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[23]_P_UNCONNECTED ;
  wire \NLW_sum_reg[24]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[24]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[24]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[24]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[24]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[24]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[24]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[24]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[24]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[24]_P_UNCONNECTED ;
  wire \NLW_sum_reg[25]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[25]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[25]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[25]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[25]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[25]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[25]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[25]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[25]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[25]_P_UNCONNECTED ;
  wire \NLW_sum_reg[26]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[26]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[26]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[26]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[26]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[26]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[26]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[26]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[26]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[26]_P_UNCONNECTED ;
  wire \NLW_sum_reg[27]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[27]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[27]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[27]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[27]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[27]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[27]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[27]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[27]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[27]_P_UNCONNECTED ;
  wire \NLW_sum_reg[28]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[28]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[28]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[28]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[28]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[28]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[28]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[28]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[28]_CARRYOUT_UNCONNECTED ;
  wire [47:0]\NLW_sum_reg[28]_P_UNCONNECTED ;
  wire \NLW_sum_reg[2]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[2]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[2]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[2]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[2]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[2]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[2]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[2]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[2]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[2]_P_UNCONNECTED ;
  wire \NLW_sum_reg[30]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[30]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[30]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[30]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[30]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[30]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[30]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[30]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[30]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[30]_P_UNCONNECTED ;
  wire [47:0]\NLW_sum_reg[30]_PCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[31]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[31]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[31]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[31]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[31]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[31]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[31]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[31]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[31]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[31]_P_UNCONNECTED ;
  wire \NLW_sum_reg[32]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[32]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[32]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[32]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[32]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[32]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[32]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[32]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[32]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[32]_P_UNCONNECTED ;
  wire \NLW_sum_reg[33]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[33]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[33]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[33]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[33]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[33]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[33]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[33]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[33]_CARRYOUT_UNCONNECTED ;
  wire [47:0]\NLW_sum_reg[33]_P_UNCONNECTED ;
  wire \NLW_sum_reg[35]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[35]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[35]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[35]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[35]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[35]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[35]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[35]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[35]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[35]_P_UNCONNECTED ;
  wire [47:0]\NLW_sum_reg[35]_PCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[36]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[36]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[36]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[36]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[36]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[36]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[36]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[36]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[36]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[36]_P_UNCONNECTED ;
  wire \NLW_sum_reg[37]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[37]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[37]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[37]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[37]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[37]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[37]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[37]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[37]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[37]_P_UNCONNECTED ;
  wire \NLW_sum_reg[38]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[38]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[38]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[38]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[38]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[38]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[38]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[38]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[38]_CARRYOUT_UNCONNECTED ;
  wire [47:0]\NLW_sum_reg[38]_P_UNCONNECTED ;
  wire \NLW_sum_reg[3]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[3]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[3]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[3]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[3]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[3]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[3]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[3]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[3]_CARRYOUT_UNCONNECTED ;
  wire [47:0]\NLW_sum_reg[3]_P_UNCONNECTED ;
  wire \NLW_sum_reg[40]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[40]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[40]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[40]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[40]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[40]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[40]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[40]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[40]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[40]_P_UNCONNECTED ;
  wire [47:0]\NLW_sum_reg[40]_PCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[41]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[41]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[41]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[41]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[41]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[41]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[41]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[41]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[41]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[41]_P_UNCONNECTED ;
  wire \NLW_sum_reg[42]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[42]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[42]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[42]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[42]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[42]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[42]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[42]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[42]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[42]_P_UNCONNECTED ;
  wire \NLW_sum_reg[43]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[43]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[43]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[43]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[43]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[43]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[43]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[43]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[43]_CARRYOUT_UNCONNECTED ;
  wire [47:0]\NLW_sum_reg[43]_P_UNCONNECTED ;
  wire \NLW_sum_reg[45]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[45]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[45]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[45]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[45]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[45]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[45]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[45]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[45]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[45]_P_UNCONNECTED ;
  wire [47:0]\NLW_sum_reg[45]_PCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[46]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[46]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[46]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[46]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[46]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[46]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[46]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[46]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[46]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[46]_P_UNCONNECTED ;
  wire \NLW_sum_reg[47]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[47]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[47]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[47]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[47]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[47]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[47]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[47]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[47]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[47]_P_UNCONNECTED ;
  wire \NLW_sum_reg[48]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[48]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[48]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[48]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[48]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[48]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[48]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[48]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[48]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[48]_P_UNCONNECTED ;
  wire \NLW_sum_reg[5]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[5]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[5]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[5]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[5]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[5]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[5]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[5]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[5]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[5]_P_UNCONNECTED ;
  wire [47:0]\NLW_sum_reg[5]_PCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[6]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[6]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[6]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[6]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[6]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[6]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[6]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[6]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[6]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[6]_P_UNCONNECTED ;
  wire \NLW_sum_reg[7]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[7]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[7]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[7]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[7]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[7]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[7]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[7]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[7]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[7]_P_UNCONNECTED ;
  wire \NLW_sum_reg[8]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[8]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[8]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[8]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[8]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[8]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[8]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[8]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[8]_CARRYOUT_UNCONNECTED ;
  wire [47:0]\NLW_sum_reg[8]_P_UNCONNECTED ;

  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[0]_INST_0 
       (.I0(\sum_reg_n_89_[0] ),
        .I1(en),
        .I2(data_in[0]),
        .O(data_out[0]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[10]_INST_0 
       (.I0(\sum_reg_n_79_[0] ),
        .I1(en),
        .I2(data_in[10]),
        .O(data_out[10]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[11]_INST_0 
       (.I0(\sum_reg_n_78_[0] ),
        .I1(en),
        .I2(data_in[11]),
        .O(data_out[11]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[12]_INST_0 
       (.I0(\sum_reg_n_77_[0] ),
        .I1(en),
        .I2(data_in[12]),
        .O(data_out[12]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[13]_INST_0 
       (.I0(\sum_reg_n_76_[0] ),
        .I1(en),
        .I2(data_in[13]),
        .O(data_out[13]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[14]_INST_0 
       (.I0(\sum_reg_n_75_[0] ),
        .I1(en),
        .I2(data_in[14]),
        .O(data_out[14]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[15]_INST_0 
       (.I0(\sum_reg_n_74_[0] ),
        .I1(en),
        .I2(data_in[15]),
        .O(data_out[15]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[1]_INST_0 
       (.I0(\sum_reg_n_88_[0] ),
        .I1(en),
        .I2(data_in[1]),
        .O(data_out[1]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[2]_INST_0 
       (.I0(\sum_reg_n_87_[0] ),
        .I1(en),
        .I2(data_in[2]),
        .O(data_out[2]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[3]_INST_0 
       (.I0(\sum_reg_n_86_[0] ),
        .I1(en),
        .I2(data_in[3]),
        .O(data_out[3]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[4]_INST_0 
       (.I0(\sum_reg_n_85_[0] ),
        .I1(en),
        .I2(data_in[4]),
        .O(data_out[4]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[5]_INST_0 
       (.I0(\sum_reg_n_84_[0] ),
        .I1(en),
        .I2(data_in[5]),
        .O(data_out[5]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[6]_INST_0 
       (.I0(\sum_reg_n_83_[0] ),
        .I1(en),
        .I2(data_in[6]),
        .O(data_out[6]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[7]_INST_0 
       (.I0(\sum_reg_n_82_[0] ),
        .I1(en),
        .I2(data_in[7]),
        .O(data_out[7]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[8]_INST_0 
       (.I0(\sum_reg_n_81_[0] ),
        .I1(en),
        .I2(data_in[8]),
        .O(data_out[8]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[9]_INST_0 
       (.I0(\sum_reg_n_80_[0] ),
        .I1(en),
        .I2(data_in[9]),
        .O(data_out[9]));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[0] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[0]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[0]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[0]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[0]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[5]_i_1_n_0 ),
        .CEP(\sum_reg[5]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[0]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[0]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[0]_P_UNCONNECTED [47:32],\sum_reg_n_74_[0] ,\sum_reg_n_75_[0] ,\sum_reg_n_76_[0] ,\sum_reg_n_77_[0] ,\sum_reg_n_78_[0] ,\sum_reg_n_79_[0] ,\sum_reg_n_80_[0] ,\sum_reg_n_81_[0] ,\sum_reg_n_82_[0] ,\sum_reg_n_83_[0] ,\sum_reg_n_84_[0] ,\sum_reg_n_85_[0] ,\sum_reg_n_86_[0] ,\sum_reg_n_87_[0] ,\sum_reg_n_88_[0] ,\sum_reg_n_89_[0] ,\sum_reg_n_90_[0] ,\sum_reg_n_91_[0] ,\sum_reg_n_92_[0] ,\sum_reg_n_93_[0] ,\sum_reg_n_94_[0] ,\sum_reg_n_95_[0] ,\sum_reg_n_96_[0] ,\sum_reg_n_97_[0] ,\sum_reg_n_98_[0] ,\sum_reg_n_99_[0] ,\sum_reg_n_100_[0] ,\sum_reg_n_101_[0] ,\sum_reg_n_102_[0] ,\sum_reg_n_103_[0] ,\sum_reg_n_104_[0] ,\sum_reg_n_105_[0] }),
        .PATTERNBDETECT(\NLW_sum_reg[0]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[0]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[1] ,\sum_reg_n_107_[1] ,\sum_reg_n_108_[1] ,\sum_reg_n_109_[1] ,\sum_reg_n_110_[1] ,\sum_reg_n_111_[1] ,\sum_reg_n_112_[1] ,\sum_reg_n_113_[1] ,\sum_reg_n_114_[1] ,\sum_reg_n_115_[1] ,\sum_reg_n_116_[1] ,\sum_reg_n_117_[1] ,\sum_reg_n_118_[1] ,\sum_reg_n_119_[1] ,\sum_reg_n_120_[1] ,\sum_reg_n_121_[1] ,\sum_reg_n_122_[1] ,\sum_reg_n_123_[1] ,\sum_reg_n_124_[1] ,\sum_reg_n_125_[1] ,\sum_reg_n_126_[1] ,\sum_reg_n_127_[1] ,\sum_reg_n_128_[1] ,\sum_reg_n_129_[1] ,\sum_reg_n_130_[1] ,\sum_reg_n_131_[1] ,\sum_reg_n_132_[1] ,\sum_reg_n_133_[1] ,\sum_reg_n_134_[1] ,\sum_reg_n_135_[1] ,\sum_reg_n_136_[1] ,\sum_reg_n_137_[1] ,\sum_reg_n_138_[1] ,\sum_reg_n_139_[1] ,\sum_reg_n_140_[1] ,\sum_reg_n_141_[1] ,\sum_reg_n_142_[1] ,\sum_reg_n_143_[1] ,\sum_reg_n_144_[1] ,\sum_reg_n_145_[1] ,\sum_reg_n_146_[1] ,\sum_reg_n_147_[1] ,\sum_reg_n_148_[1] ,\sum_reg_n_149_[1] ,\sum_reg_n_150_[1] ,\sum_reg_n_151_[1] ,\sum_reg_n_152_[1] ,\sum_reg_n_153_[1] }),
        .PCOUT(\NLW_sum_reg[0]_PCOUT_UNCONNECTED [47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[0]_UNDERFLOW_UNCONNECTED ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[10] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[10]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b1,1'b1,1'b0,1'b0,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[10]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[10]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[10]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[10]_i_1_n_0 ),
        .CEP(\sum_reg[10]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[10]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[10]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[10]_P_UNCONNECTED [47:32],\sum_reg_n_74_[10] ,\sum_reg_n_75_[10] ,\sum_reg_n_76_[10] ,\sum_reg_n_77_[10] ,\sum_reg_n_78_[10] ,\sum_reg_n_79_[10] ,\sum_reg_n_80_[10] ,\sum_reg_n_81_[10] ,\sum_reg_n_82_[10] ,\sum_reg_n_83_[10] ,\sum_reg_n_84_[10] ,\sum_reg_n_85_[10] ,\sum_reg_n_86_[10] ,\sum_reg_n_87_[10] ,\sum_reg_n_88_[10] ,\sum_reg_n_89_[10] ,\sum_reg_n_90_[10] ,\sum_reg_n_91_[10] ,\sum_reg_n_92_[10] ,\sum_reg_n_93_[10] ,\sum_reg_n_94_[10] ,\sum_reg_n_95_[10] ,\sum_reg_n_96_[10] ,\sum_reg_n_97_[10] ,\sum_reg_n_98_[10] ,\sum_reg_n_99_[10] ,\sum_reg_n_100_[10] ,\sum_reg_n_101_[10] ,\sum_reg_n_102_[10] ,\sum_reg_n_103_[10] ,\sum_reg_n_104_[10] ,\sum_reg_n_105_[10] }),
        .PATTERNBDETECT(\NLW_sum_reg[10]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[10]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[11] ,\sum_reg_n_107_[11] ,\sum_reg_n_108_[11] ,\sum_reg_n_109_[11] ,\sum_reg_n_110_[11] ,\sum_reg_n_111_[11] ,\sum_reg_n_112_[11] ,\sum_reg_n_113_[11] ,\sum_reg_n_114_[11] ,\sum_reg_n_115_[11] ,\sum_reg_n_116_[11] ,\sum_reg_n_117_[11] ,\sum_reg_n_118_[11] ,\sum_reg_n_119_[11] ,\sum_reg_n_120_[11] ,\sum_reg_n_121_[11] ,\sum_reg_n_122_[11] ,\sum_reg_n_123_[11] ,\sum_reg_n_124_[11] ,\sum_reg_n_125_[11] ,\sum_reg_n_126_[11] ,\sum_reg_n_127_[11] ,\sum_reg_n_128_[11] ,\sum_reg_n_129_[11] ,\sum_reg_n_130_[11] ,\sum_reg_n_131_[11] ,\sum_reg_n_132_[11] ,\sum_reg_n_133_[11] ,\sum_reg_n_134_[11] ,\sum_reg_n_135_[11] ,\sum_reg_n_136_[11] ,\sum_reg_n_137_[11] ,\sum_reg_n_138_[11] ,\sum_reg_n_139_[11] ,\sum_reg_n_140_[11] ,\sum_reg_n_141_[11] ,\sum_reg_n_142_[11] ,\sum_reg_n_143_[11] ,\sum_reg_n_144_[11] ,\sum_reg_n_145_[11] ,\sum_reg_n_146_[11] ,\sum_reg_n_147_[11] ,\sum_reg_n_148_[11] ,\sum_reg_n_149_[11] ,\sum_reg_n_150_[11] ,\sum_reg_n_151_[11] ,\sum_reg_n_152_[11] ,\sum_reg_n_153_[11] }),
        .PCOUT(\NLW_sum_reg[10]_PCOUT_UNCONNECTED [47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[10]_UNDERFLOW_UNCONNECTED ));
  LUT2 #(
    .INIT(4'h2)) 
    \sum_reg[10]_i_1 
       (.I0(din_rdy),
        .I1(din_rdy_d),
        .O(\sum_reg[10]_i_1_n_0 ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[11] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[11]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b1,1'b0,1'b1,1'b1,1'b0,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[11]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[11]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[11]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[16]_i_1_n_0 ),
        .CEP(\sum_reg[16]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[11]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[11]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[11]_P_UNCONNECTED [47:32],\sum_reg_n_74_[11] ,\sum_reg_n_75_[11] ,\sum_reg_n_76_[11] ,\sum_reg_n_77_[11] ,\sum_reg_n_78_[11] ,\sum_reg_n_79_[11] ,\sum_reg_n_80_[11] ,\sum_reg_n_81_[11] ,\sum_reg_n_82_[11] ,\sum_reg_n_83_[11] ,\sum_reg_n_84_[11] ,\sum_reg_n_85_[11] ,\sum_reg_n_86_[11] ,\sum_reg_n_87_[11] ,\sum_reg_n_88_[11] ,\sum_reg_n_89_[11] ,\sum_reg_n_90_[11] ,\sum_reg_n_91_[11] ,\sum_reg_n_92_[11] ,\sum_reg_n_93_[11] ,\sum_reg_n_94_[11] ,\sum_reg_n_95_[11] ,\sum_reg_n_96_[11] ,\sum_reg_n_97_[11] ,\sum_reg_n_98_[11] ,\sum_reg_n_99_[11] ,\sum_reg_n_100_[11] ,\sum_reg_n_101_[11] ,\sum_reg_n_102_[11] ,\sum_reg_n_103_[11] ,\sum_reg_n_104_[11] ,\sum_reg_n_105_[11] }),
        .PATTERNBDETECT(\NLW_sum_reg[11]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[11]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[12] ,\sum_reg_n_107_[12] ,\sum_reg_n_108_[12] ,\sum_reg_n_109_[12] ,\sum_reg_n_110_[12] ,\sum_reg_n_111_[12] ,\sum_reg_n_112_[12] ,\sum_reg_n_113_[12] ,\sum_reg_n_114_[12] ,\sum_reg_n_115_[12] ,\sum_reg_n_116_[12] ,\sum_reg_n_117_[12] ,\sum_reg_n_118_[12] ,\sum_reg_n_119_[12] ,\sum_reg_n_120_[12] ,\sum_reg_n_121_[12] ,\sum_reg_n_122_[12] ,\sum_reg_n_123_[12] ,\sum_reg_n_124_[12] ,\sum_reg_n_125_[12] ,\sum_reg_n_126_[12] ,\sum_reg_n_127_[12] ,\sum_reg_n_128_[12] ,\sum_reg_n_129_[12] ,\sum_reg_n_130_[12] ,\sum_reg_n_131_[12] ,\sum_reg_n_132_[12] ,\sum_reg_n_133_[12] ,\sum_reg_n_134_[12] ,\sum_reg_n_135_[12] ,\sum_reg_n_136_[12] ,\sum_reg_n_137_[12] ,\sum_reg_n_138_[12] ,\sum_reg_n_139_[12] ,\sum_reg_n_140_[12] ,\sum_reg_n_141_[12] ,\sum_reg_n_142_[12] ,\sum_reg_n_143_[12] ,\sum_reg_n_144_[12] ,\sum_reg_n_145_[12] ,\sum_reg_n_146_[12] ,\sum_reg_n_147_[12] ,\sum_reg_n_148_[12] ,\sum_reg_n_149_[12] ,\sum_reg_n_150_[12] ,\sum_reg_n_151_[12] ,\sum_reg_n_152_[12] ,\sum_reg_n_153_[12] }),
        .PCOUT({\sum_reg_n_106_[11] ,\sum_reg_n_107_[11] ,\sum_reg_n_108_[11] ,\sum_reg_n_109_[11] ,\sum_reg_n_110_[11] ,\sum_reg_n_111_[11] ,\sum_reg_n_112_[11] ,\sum_reg_n_113_[11] ,\sum_reg_n_114_[11] ,\sum_reg_n_115_[11] ,\sum_reg_n_116_[11] ,\sum_reg_n_117_[11] ,\sum_reg_n_118_[11] ,\sum_reg_n_119_[11] ,\sum_reg_n_120_[11] ,\sum_reg_n_121_[11] ,\sum_reg_n_122_[11] ,\sum_reg_n_123_[11] ,\sum_reg_n_124_[11] ,\sum_reg_n_125_[11] ,\sum_reg_n_126_[11] ,\sum_reg_n_127_[11] ,\sum_reg_n_128_[11] ,\sum_reg_n_129_[11] ,\sum_reg_n_130_[11] ,\sum_reg_n_131_[11] ,\sum_reg_n_132_[11] ,\sum_reg_n_133_[11] ,\sum_reg_n_134_[11] ,\sum_reg_n_135_[11] ,\sum_reg_n_136_[11] ,\sum_reg_n_137_[11] ,\sum_reg_n_138_[11] ,\sum_reg_n_139_[11] ,\sum_reg_n_140_[11] ,\sum_reg_n_141_[11] ,\sum_reg_n_142_[11] ,\sum_reg_n_143_[11] ,\sum_reg_n_144_[11] ,\sum_reg_n_145_[11] ,\sum_reg_n_146_[11] ,\sum_reg_n_147_[11] ,\sum_reg_n_148_[11] ,\sum_reg_n_149_[11] ,\sum_reg_n_150_[11] ,\sum_reg_n_151_[11] ,\sum_reg_n_152_[11] ,\sum_reg_n_153_[11] }),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[11]_UNDERFLOW_UNCONNECTED ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[12] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[12]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[12]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[12]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[12]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[16]_i_1_n_0 ),
        .CEP(\sum_reg[16]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[12]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[12]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[12]_P_UNCONNECTED [47:32],\sum_reg_n_74_[12] ,\sum_reg_n_75_[12] ,\sum_reg_n_76_[12] ,\sum_reg_n_77_[12] ,\sum_reg_n_78_[12] ,\sum_reg_n_79_[12] ,\sum_reg_n_80_[12] ,\sum_reg_n_81_[12] ,\sum_reg_n_82_[12] ,\sum_reg_n_83_[12] ,\sum_reg_n_84_[12] ,\sum_reg_n_85_[12] ,\sum_reg_n_86_[12] ,\sum_reg_n_87_[12] ,\sum_reg_n_88_[12] ,\sum_reg_n_89_[12] ,\sum_reg_n_90_[12] ,\sum_reg_n_91_[12] ,\sum_reg_n_92_[12] ,\sum_reg_n_93_[12] ,\sum_reg_n_94_[12] ,\sum_reg_n_95_[12] ,\sum_reg_n_96_[12] ,\sum_reg_n_97_[12] ,\sum_reg_n_98_[12] ,\sum_reg_n_99_[12] ,\sum_reg_n_100_[12] ,\sum_reg_n_101_[12] ,\sum_reg_n_102_[12] ,\sum_reg_n_103_[12] ,\sum_reg_n_104_[12] ,\sum_reg_n_105_[12] }),
        .PATTERNBDETECT(\NLW_sum_reg[12]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[12]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[13] ,\sum_reg_n_107_[13] ,\sum_reg_n_108_[13] ,\sum_reg_n_109_[13] ,\sum_reg_n_110_[13] ,\sum_reg_n_111_[13] ,\sum_reg_n_112_[13] ,\sum_reg_n_113_[13] ,\sum_reg_n_114_[13] ,\sum_reg_n_115_[13] ,\sum_reg_n_116_[13] ,\sum_reg_n_117_[13] ,\sum_reg_n_118_[13] ,\sum_reg_n_119_[13] ,\sum_reg_n_120_[13] ,\sum_reg_n_121_[13] ,\sum_reg_n_122_[13] ,\sum_reg_n_123_[13] ,\sum_reg_n_124_[13] ,\sum_reg_n_125_[13] ,\sum_reg_n_126_[13] ,\sum_reg_n_127_[13] ,\sum_reg_n_128_[13] ,\sum_reg_n_129_[13] ,\sum_reg_n_130_[13] ,\sum_reg_n_131_[13] ,\sum_reg_n_132_[13] ,\sum_reg_n_133_[13] ,\sum_reg_n_134_[13] ,\sum_reg_n_135_[13] ,\sum_reg_n_136_[13] ,\sum_reg_n_137_[13] ,\sum_reg_n_138_[13] ,\sum_reg_n_139_[13] ,\sum_reg_n_140_[13] ,\sum_reg_n_141_[13] ,\sum_reg_n_142_[13] ,\sum_reg_n_143_[13] ,\sum_reg_n_144_[13] ,\sum_reg_n_145_[13] ,\sum_reg_n_146_[13] ,\sum_reg_n_147_[13] ,\sum_reg_n_148_[13] ,\sum_reg_n_149_[13] ,\sum_reg_n_150_[13] ,\sum_reg_n_151_[13] ,\sum_reg_n_152_[13] ,\sum_reg_n_153_[13] }),
        .PCOUT({\sum_reg_n_106_[12] ,\sum_reg_n_107_[12] ,\sum_reg_n_108_[12] ,\sum_reg_n_109_[12] ,\sum_reg_n_110_[12] ,\sum_reg_n_111_[12] ,\sum_reg_n_112_[12] ,\sum_reg_n_113_[12] ,\sum_reg_n_114_[12] ,\sum_reg_n_115_[12] ,\sum_reg_n_116_[12] ,\sum_reg_n_117_[12] ,\sum_reg_n_118_[12] ,\sum_reg_n_119_[12] ,\sum_reg_n_120_[12] ,\sum_reg_n_121_[12] ,\sum_reg_n_122_[12] ,\sum_reg_n_123_[12] ,\sum_reg_n_124_[12] ,\sum_reg_n_125_[12] ,\sum_reg_n_126_[12] ,\sum_reg_n_127_[12] ,\sum_reg_n_128_[12] ,\sum_reg_n_129_[12] ,\sum_reg_n_130_[12] ,\sum_reg_n_131_[12] ,\sum_reg_n_132_[12] ,\sum_reg_n_133_[12] ,\sum_reg_n_134_[12] ,\sum_reg_n_135_[12] ,\sum_reg_n_136_[12] ,\sum_reg_n_137_[12] ,\sum_reg_n_138_[12] ,\sum_reg_n_139_[12] ,\sum_reg_n_140_[12] ,\sum_reg_n_141_[12] ,\sum_reg_n_142_[12] ,\sum_reg_n_143_[12] ,\sum_reg_n_144_[12] ,\sum_reg_n_145_[12] ,\sum_reg_n_146_[12] ,\sum_reg_n_147_[12] ,\sum_reg_n_148_[12] ,\sum_reg_n_149_[12] ,\sum_reg_n_150_[12] ,\sum_reg_n_151_[12] ,\sum_reg_n_152_[12] ,\sum_reg_n_153_[12] }),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[12]_UNDERFLOW_UNCONNECTED ));
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[13] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[13]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b0,1'b1,1'b1,1'b1,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[13]_BCOUT_UNCONNECTED [17:0]),
        .C({\sum_reg_n_74_[15] ,\sum_reg_n_74_[15] ,\sum_reg_n_74_[15] ,\sum_reg_n_74_[15] ,\sum_reg_n_74_[15] ,\sum_reg_n_74_[15] ,\sum_reg_n_74_[15] ,\sum_reg_n_74_[15] ,\sum_reg_n_74_[15] ,\sum_reg_n_74_[15] ,\sum_reg_n_74_[15] ,\sum_reg_n_74_[15] ,\sum_reg_n_74_[15] ,\sum_reg_n_74_[15] ,\sum_reg_n_74_[15] ,\sum_reg_n_74_[15] ,\sum_reg_n_74_[15] ,\sum_reg_n_75_[15] ,\sum_reg_n_76_[15] ,\sum_reg_n_77_[15] ,\sum_reg_n_78_[15] ,\sum_reg_n_79_[15] ,\sum_reg_n_80_[15] ,\sum_reg_n_81_[15] ,\sum_reg_n_82_[15] ,\sum_reg_n_83_[15] ,\sum_reg_n_84_[15] ,\sum_reg_n_85_[15] ,\sum_reg_n_86_[15] ,\sum_reg_n_87_[15] ,\sum_reg_n_88_[15] ,\sum_reg_n_89_[15] ,\sum_reg_n_90_[15] ,\sum_reg_n_91_[15] ,\sum_reg_n_92_[15] ,\sum_reg_n_93_[15] ,\sum_reg_n_94_[15] ,\sum_reg_n_95_[15] ,\sum_reg_n_96_[15] ,\sum_reg_n_97_[15] ,\sum_reg_n_98_[15] ,\sum_reg_n_99_[15] ,\sum_reg_n_100_[15] ,\sum_reg_n_101_[15] ,\sum_reg_n_102_[15] ,\sum_reg_n_103_[15] ,\sum_reg_n_104_[15] ,\sum_reg_n_105_[15] }),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[13]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[13]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(\sum_reg[16]_i_1_n_0 ),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[16]_i_1_n_0 ),
        .CEP(\sum_reg[16]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[13]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[13]_OVERFLOW_UNCONNECTED ),
        .P(\NLW_sum_reg[13]_P_UNCONNECTED [47:0]),
        .PATTERNBDETECT(\NLW_sum_reg[13]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[13]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT({\sum_reg_n_106_[13] ,\sum_reg_n_107_[13] ,\sum_reg_n_108_[13] ,\sum_reg_n_109_[13] ,\sum_reg_n_110_[13] ,\sum_reg_n_111_[13] ,\sum_reg_n_112_[13] ,\sum_reg_n_113_[13] ,\sum_reg_n_114_[13] ,\sum_reg_n_115_[13] ,\sum_reg_n_116_[13] ,\sum_reg_n_117_[13] ,\sum_reg_n_118_[13] ,\sum_reg_n_119_[13] ,\sum_reg_n_120_[13] ,\sum_reg_n_121_[13] ,\sum_reg_n_122_[13] ,\sum_reg_n_123_[13] ,\sum_reg_n_124_[13] ,\sum_reg_n_125_[13] ,\sum_reg_n_126_[13] ,\sum_reg_n_127_[13] ,\sum_reg_n_128_[13] ,\sum_reg_n_129_[13] ,\sum_reg_n_130_[13] ,\sum_reg_n_131_[13] ,\sum_reg_n_132_[13] ,\sum_reg_n_133_[13] ,\sum_reg_n_134_[13] ,\sum_reg_n_135_[13] ,\sum_reg_n_136_[13] ,\sum_reg_n_137_[13] ,\sum_reg_n_138_[13] ,\sum_reg_n_139_[13] ,\sum_reg_n_140_[13] ,\sum_reg_n_141_[13] ,\sum_reg_n_142_[13] ,\sum_reg_n_143_[13] ,\sum_reg_n_144_[13] ,\sum_reg_n_145_[13] ,\sum_reg_n_146_[13] ,\sum_reg_n_147_[13] ,\sum_reg_n_148_[13] ,\sum_reg_n_149_[13] ,\sum_reg_n_150_[13] ,\sum_reg_n_151_[13] ,\sum_reg_n_152_[13] ,\sum_reg_n_153_[13] }),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(RSTM),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[13]_UNDERFLOW_UNCONNECTED ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[15] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[15]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1,1'b0,1'b0,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[15]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[15]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[15]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[16]_i_1_n_0 ),
        .CEP(\sum_reg[16]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[15]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[15]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[15]_P_UNCONNECTED [47:32],\sum_reg_n_74_[15] ,\sum_reg_n_75_[15] ,\sum_reg_n_76_[15] ,\sum_reg_n_77_[15] ,\sum_reg_n_78_[15] ,\sum_reg_n_79_[15] ,\sum_reg_n_80_[15] ,\sum_reg_n_81_[15] ,\sum_reg_n_82_[15] ,\sum_reg_n_83_[15] ,\sum_reg_n_84_[15] ,\sum_reg_n_85_[15] ,\sum_reg_n_86_[15] ,\sum_reg_n_87_[15] ,\sum_reg_n_88_[15] ,\sum_reg_n_89_[15] ,\sum_reg_n_90_[15] ,\sum_reg_n_91_[15] ,\sum_reg_n_92_[15] ,\sum_reg_n_93_[15] ,\sum_reg_n_94_[15] ,\sum_reg_n_95_[15] ,\sum_reg_n_96_[15] ,\sum_reg_n_97_[15] ,\sum_reg_n_98_[15] ,\sum_reg_n_99_[15] ,\sum_reg_n_100_[15] ,\sum_reg_n_101_[15] ,\sum_reg_n_102_[15] ,\sum_reg_n_103_[15] ,\sum_reg_n_104_[15] ,\sum_reg_n_105_[15] }),
        .PATTERNBDETECT(\NLW_sum_reg[15]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[15]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[16] ,\sum_reg_n_107_[16] ,\sum_reg_n_108_[16] ,\sum_reg_n_109_[16] ,\sum_reg_n_110_[16] ,\sum_reg_n_111_[16] ,\sum_reg_n_112_[16] ,\sum_reg_n_113_[16] ,\sum_reg_n_114_[16] ,\sum_reg_n_115_[16] ,\sum_reg_n_116_[16] ,\sum_reg_n_117_[16] ,\sum_reg_n_118_[16] ,\sum_reg_n_119_[16] ,\sum_reg_n_120_[16] ,\sum_reg_n_121_[16] ,\sum_reg_n_122_[16] ,\sum_reg_n_123_[16] ,\sum_reg_n_124_[16] ,\sum_reg_n_125_[16] ,\sum_reg_n_126_[16] ,\sum_reg_n_127_[16] ,\sum_reg_n_128_[16] ,\sum_reg_n_129_[16] ,\sum_reg_n_130_[16] ,\sum_reg_n_131_[16] ,\sum_reg_n_132_[16] ,\sum_reg_n_133_[16] ,\sum_reg_n_134_[16] ,\sum_reg_n_135_[16] ,\sum_reg_n_136_[16] ,\sum_reg_n_137_[16] ,\sum_reg_n_138_[16] ,\sum_reg_n_139_[16] ,\sum_reg_n_140_[16] ,\sum_reg_n_141_[16] ,\sum_reg_n_142_[16] ,\sum_reg_n_143_[16] ,\sum_reg_n_144_[16] ,\sum_reg_n_145_[16] ,\sum_reg_n_146_[16] ,\sum_reg_n_147_[16] ,\sum_reg_n_148_[16] ,\sum_reg_n_149_[16] ,\sum_reg_n_150_[16] ,\sum_reg_n_151_[16] ,\sum_reg_n_152_[16] ,\sum_reg_n_153_[16] }),
        .PCOUT(\NLW_sum_reg[15]_PCOUT_UNCONNECTED [47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[15]_UNDERFLOW_UNCONNECTED ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[16] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[16]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[16]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[16]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[16]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[16]_i_1_n_0 ),
        .CEP(\sum_reg[21]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[16]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[16]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[16]_P_UNCONNECTED [47:32],\sum_reg_n_74_[16] ,\sum_reg_n_75_[16] ,\sum_reg_n_76_[16] ,\sum_reg_n_77_[16] ,\sum_reg_n_78_[16] ,\sum_reg_n_79_[16] ,\sum_reg_n_80_[16] ,\sum_reg_n_81_[16] ,\sum_reg_n_82_[16] ,\sum_reg_n_83_[16] ,\sum_reg_n_84_[16] ,\sum_reg_n_85_[16] ,\sum_reg_n_86_[16] ,\sum_reg_n_87_[16] ,\sum_reg_n_88_[16] ,\sum_reg_n_89_[16] ,\sum_reg_n_90_[16] ,\sum_reg_n_91_[16] ,\sum_reg_n_92_[16] ,\sum_reg_n_93_[16] ,\sum_reg_n_94_[16] ,\sum_reg_n_95_[16] ,\sum_reg_n_96_[16] ,\sum_reg_n_97_[16] ,\sum_reg_n_98_[16] ,\sum_reg_n_99_[16] ,\sum_reg_n_100_[16] ,\sum_reg_n_101_[16] ,\sum_reg_n_102_[16] ,\sum_reg_n_103_[16] ,\sum_reg_n_104_[16] ,\sum_reg_n_105_[16] }),
        .PATTERNBDETECT(\NLW_sum_reg[16]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[16]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[17] ,\sum_reg_n_107_[17] ,\sum_reg_n_108_[17] ,\sum_reg_n_109_[17] ,\sum_reg_n_110_[17] ,\sum_reg_n_111_[17] ,\sum_reg_n_112_[17] ,\sum_reg_n_113_[17] ,\sum_reg_n_114_[17] ,\sum_reg_n_115_[17] ,\sum_reg_n_116_[17] ,\sum_reg_n_117_[17] ,\sum_reg_n_118_[17] ,\sum_reg_n_119_[17] ,\sum_reg_n_120_[17] ,\sum_reg_n_121_[17] ,\sum_reg_n_122_[17] ,\sum_reg_n_123_[17] ,\sum_reg_n_124_[17] ,\sum_reg_n_125_[17] ,\sum_reg_n_126_[17] ,\sum_reg_n_127_[17] ,\sum_reg_n_128_[17] ,\sum_reg_n_129_[17] ,\sum_reg_n_130_[17] ,\sum_reg_n_131_[17] ,\sum_reg_n_132_[17] ,\sum_reg_n_133_[17] ,\sum_reg_n_134_[17] ,\sum_reg_n_135_[17] ,\sum_reg_n_136_[17] ,\sum_reg_n_137_[17] ,\sum_reg_n_138_[17] ,\sum_reg_n_139_[17] ,\sum_reg_n_140_[17] ,\sum_reg_n_141_[17] ,\sum_reg_n_142_[17] ,\sum_reg_n_143_[17] ,\sum_reg_n_144_[17] ,\sum_reg_n_145_[17] ,\sum_reg_n_146_[17] ,\sum_reg_n_147_[17] ,\sum_reg_n_148_[17] ,\sum_reg_n_149_[17] ,\sum_reg_n_150_[17] ,\sum_reg_n_151_[17] ,\sum_reg_n_152_[17] ,\sum_reg_n_153_[17] }),
        .PCOUT({\sum_reg_n_106_[16] ,\sum_reg_n_107_[16] ,\sum_reg_n_108_[16] ,\sum_reg_n_109_[16] ,\sum_reg_n_110_[16] ,\sum_reg_n_111_[16] ,\sum_reg_n_112_[16] ,\sum_reg_n_113_[16] ,\sum_reg_n_114_[16] ,\sum_reg_n_115_[16] ,\sum_reg_n_116_[16] ,\sum_reg_n_117_[16] ,\sum_reg_n_118_[16] ,\sum_reg_n_119_[16] ,\sum_reg_n_120_[16] ,\sum_reg_n_121_[16] ,\sum_reg_n_122_[16] ,\sum_reg_n_123_[16] ,\sum_reg_n_124_[16] ,\sum_reg_n_125_[16] ,\sum_reg_n_126_[16] ,\sum_reg_n_127_[16] ,\sum_reg_n_128_[16] ,\sum_reg_n_129_[16] ,\sum_reg_n_130_[16] ,\sum_reg_n_131_[16] ,\sum_reg_n_132_[16] ,\sum_reg_n_133_[16] ,\sum_reg_n_134_[16] ,\sum_reg_n_135_[16] ,\sum_reg_n_136_[16] ,\sum_reg_n_137_[16] ,\sum_reg_n_138_[16] ,\sum_reg_n_139_[16] ,\sum_reg_n_140_[16] ,\sum_reg_n_141_[16] ,\sum_reg_n_142_[16] ,\sum_reg_n_143_[16] ,\sum_reg_n_144_[16] ,\sum_reg_n_145_[16] ,\sum_reg_n_146_[16] ,\sum_reg_n_147_[16] ,\sum_reg_n_148_[16] ,\sum_reg_n_149_[16] ,\sum_reg_n_150_[16] ,\sum_reg_n_151_[16] ,\sum_reg_n_152_[16] ,\sum_reg_n_153_[16] }),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[16]_UNDERFLOW_UNCONNECTED ));
  LUT2 #(
    .INIT(4'h2)) 
    \sum_reg[16]_i_1 
       (.I0(din_rdy),
        .I1(din_rdy_d),
        .O(\sum_reg[16]_i_1_n_0 ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[17] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[17]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1,1'b0,1'b1,1'b1,1'b1,1'b1,1'b0,1'b0,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[17]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[17]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[17]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[21]_i_1_n_0 ),
        .CEP(\sum_reg[21]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[17]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[17]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[17]_P_UNCONNECTED [47:32],\sum_reg_n_74_[17] ,\sum_reg_n_75_[17] ,\sum_reg_n_76_[17] ,\sum_reg_n_77_[17] ,\sum_reg_n_78_[17] ,\sum_reg_n_79_[17] ,\sum_reg_n_80_[17] ,\sum_reg_n_81_[17] ,\sum_reg_n_82_[17] ,\sum_reg_n_83_[17] ,\sum_reg_n_84_[17] ,\sum_reg_n_85_[17] ,\sum_reg_n_86_[17] ,\sum_reg_n_87_[17] ,\sum_reg_n_88_[17] ,\sum_reg_n_89_[17] ,\sum_reg_n_90_[17] ,\sum_reg_n_91_[17] ,\sum_reg_n_92_[17] ,\sum_reg_n_93_[17] ,\sum_reg_n_94_[17] ,\sum_reg_n_95_[17] ,\sum_reg_n_96_[17] ,\sum_reg_n_97_[17] ,\sum_reg_n_98_[17] ,\sum_reg_n_99_[17] ,\sum_reg_n_100_[17] ,\sum_reg_n_101_[17] ,\sum_reg_n_102_[17] ,\sum_reg_n_103_[17] ,\sum_reg_n_104_[17] ,\sum_reg_n_105_[17] }),
        .PATTERNBDETECT(\NLW_sum_reg[17]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[17]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[18] ,\sum_reg_n_107_[18] ,\sum_reg_n_108_[18] ,\sum_reg_n_109_[18] ,\sum_reg_n_110_[18] ,\sum_reg_n_111_[18] ,\sum_reg_n_112_[18] ,\sum_reg_n_113_[18] ,\sum_reg_n_114_[18] ,\sum_reg_n_115_[18] ,\sum_reg_n_116_[18] ,\sum_reg_n_117_[18] ,\sum_reg_n_118_[18] ,\sum_reg_n_119_[18] ,\sum_reg_n_120_[18] ,\sum_reg_n_121_[18] ,\sum_reg_n_122_[18] ,\sum_reg_n_123_[18] ,\sum_reg_n_124_[18] ,\sum_reg_n_125_[18] ,\sum_reg_n_126_[18] ,\sum_reg_n_127_[18] ,\sum_reg_n_128_[18] ,\sum_reg_n_129_[18] ,\sum_reg_n_130_[18] ,\sum_reg_n_131_[18] ,\sum_reg_n_132_[18] ,\sum_reg_n_133_[18] ,\sum_reg_n_134_[18] ,\sum_reg_n_135_[18] ,\sum_reg_n_136_[18] ,\sum_reg_n_137_[18] ,\sum_reg_n_138_[18] ,\sum_reg_n_139_[18] ,\sum_reg_n_140_[18] ,\sum_reg_n_141_[18] ,\sum_reg_n_142_[18] ,\sum_reg_n_143_[18] ,\sum_reg_n_144_[18] ,\sum_reg_n_145_[18] ,\sum_reg_n_146_[18] ,\sum_reg_n_147_[18] ,\sum_reg_n_148_[18] ,\sum_reg_n_149_[18] ,\sum_reg_n_150_[18] ,\sum_reg_n_151_[18] ,\sum_reg_n_152_[18] ,\sum_reg_n_153_[18] }),
        .PCOUT({\sum_reg_n_106_[17] ,\sum_reg_n_107_[17] ,\sum_reg_n_108_[17] ,\sum_reg_n_109_[17] ,\sum_reg_n_110_[17] ,\sum_reg_n_111_[17] ,\sum_reg_n_112_[17] ,\sum_reg_n_113_[17] ,\sum_reg_n_114_[17] ,\sum_reg_n_115_[17] ,\sum_reg_n_116_[17] ,\sum_reg_n_117_[17] ,\sum_reg_n_118_[17] ,\sum_reg_n_119_[17] ,\sum_reg_n_120_[17] ,\sum_reg_n_121_[17] ,\sum_reg_n_122_[17] ,\sum_reg_n_123_[17] ,\sum_reg_n_124_[17] ,\sum_reg_n_125_[17] ,\sum_reg_n_126_[17] ,\sum_reg_n_127_[17] ,\sum_reg_n_128_[17] ,\sum_reg_n_129_[17] ,\sum_reg_n_130_[17] ,\sum_reg_n_131_[17] ,\sum_reg_n_132_[17] ,\sum_reg_n_133_[17] ,\sum_reg_n_134_[17] ,\sum_reg_n_135_[17] ,\sum_reg_n_136_[17] ,\sum_reg_n_137_[17] ,\sum_reg_n_138_[17] ,\sum_reg_n_139_[17] ,\sum_reg_n_140_[17] ,\sum_reg_n_141_[17] ,\sum_reg_n_142_[17] ,\sum_reg_n_143_[17] ,\sum_reg_n_144_[17] ,\sum_reg_n_145_[17] ,\sum_reg_n_146_[17] ,\sum_reg_n_147_[17] ,\sum_reg_n_148_[17] ,\sum_reg_n_149_[17] ,\sum_reg_n_150_[17] ,\sum_reg_n_151_[17] ,\sum_reg_n_152_[17] ,\sum_reg_n_153_[17] }),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[17]_UNDERFLOW_UNCONNECTED ));
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[18] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[18]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b1,1'b1,1'b1,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[18]_BCOUT_UNCONNECTED [17:0]),
        .C({\sum_reg_n_74_[20] ,\sum_reg_n_74_[20] ,\sum_reg_n_74_[20] ,\sum_reg_n_74_[20] ,\sum_reg_n_74_[20] ,\sum_reg_n_74_[20] ,\sum_reg_n_74_[20] ,\sum_reg_n_74_[20] ,\sum_reg_n_74_[20] ,\sum_reg_n_74_[20] ,\sum_reg_n_74_[20] ,\sum_reg_n_74_[20] ,\sum_reg_n_74_[20] ,\sum_reg_n_74_[20] ,\sum_reg_n_74_[20] ,\sum_reg_n_74_[20] ,\sum_reg_n_74_[20] ,\sum_reg_n_75_[20] ,\sum_reg_n_76_[20] ,\sum_reg_n_77_[20] ,\sum_reg_n_78_[20] ,\sum_reg_n_79_[20] ,\sum_reg_n_80_[20] ,\sum_reg_n_81_[20] ,\sum_reg_n_82_[20] ,\sum_reg_n_83_[20] ,\sum_reg_n_84_[20] ,\sum_reg_n_85_[20] ,\sum_reg_n_86_[20] ,\sum_reg_n_87_[20] ,\sum_reg_n_88_[20] ,\sum_reg_n_89_[20] ,\sum_reg_n_90_[20] ,\sum_reg_n_91_[20] ,\sum_reg_n_92_[20] ,\sum_reg_n_93_[20] ,\sum_reg_n_94_[20] ,\sum_reg_n_95_[20] ,\sum_reg_n_96_[20] ,\sum_reg_n_97_[20] ,\sum_reg_n_98_[20] ,\sum_reg_n_99_[20] ,\sum_reg_n_100_[20] ,\sum_reg_n_101_[20] ,\sum_reg_n_102_[20] ,\sum_reg_n_103_[20] ,\sum_reg_n_104_[20] ,\sum_reg_n_105_[20] }),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[18]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[18]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(\sum_reg[21]_i_1_n_0 ),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[21]_i_1_n_0 ),
        .CEP(\sum_reg[21]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[18]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[18]_OVERFLOW_UNCONNECTED ),
        .P(\NLW_sum_reg[18]_P_UNCONNECTED [47:0]),
        .PATTERNBDETECT(\NLW_sum_reg[18]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[18]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT({\sum_reg_n_106_[18] ,\sum_reg_n_107_[18] ,\sum_reg_n_108_[18] ,\sum_reg_n_109_[18] ,\sum_reg_n_110_[18] ,\sum_reg_n_111_[18] ,\sum_reg_n_112_[18] ,\sum_reg_n_113_[18] ,\sum_reg_n_114_[18] ,\sum_reg_n_115_[18] ,\sum_reg_n_116_[18] ,\sum_reg_n_117_[18] ,\sum_reg_n_118_[18] ,\sum_reg_n_119_[18] ,\sum_reg_n_120_[18] ,\sum_reg_n_121_[18] ,\sum_reg_n_122_[18] ,\sum_reg_n_123_[18] ,\sum_reg_n_124_[18] ,\sum_reg_n_125_[18] ,\sum_reg_n_126_[18] ,\sum_reg_n_127_[18] ,\sum_reg_n_128_[18] ,\sum_reg_n_129_[18] ,\sum_reg_n_130_[18] ,\sum_reg_n_131_[18] ,\sum_reg_n_132_[18] ,\sum_reg_n_133_[18] ,\sum_reg_n_134_[18] ,\sum_reg_n_135_[18] ,\sum_reg_n_136_[18] ,\sum_reg_n_137_[18] ,\sum_reg_n_138_[18] ,\sum_reg_n_139_[18] ,\sum_reg_n_140_[18] ,\sum_reg_n_141_[18] ,\sum_reg_n_142_[18] ,\sum_reg_n_143_[18] ,\sum_reg_n_144_[18] ,\sum_reg_n_145_[18] ,\sum_reg_n_146_[18] ,\sum_reg_n_147_[18] ,\sum_reg_n_148_[18] ,\sum_reg_n_149_[18] ,\sum_reg_n_150_[18] ,\sum_reg_n_151_[18] ,\sum_reg_n_152_[18] ,\sum_reg_n_153_[18] }),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(RSTM),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[18]_UNDERFLOW_UNCONNECTED ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[1] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[1]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b0,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[1]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[1]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[1]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[5]_i_1_n_0 ),
        .CEP(\sum_reg[5]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[1]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[1]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[1]_P_UNCONNECTED [47:32],\sum_reg_n_74_[1] ,\sum_reg_n_75_[1] ,\sum_reg_n_76_[1] ,\sum_reg_n_77_[1] ,\sum_reg_n_78_[1] ,\sum_reg_n_79_[1] ,\sum_reg_n_80_[1] ,\sum_reg_n_81_[1] ,\sum_reg_n_82_[1] ,\sum_reg_n_83_[1] ,\sum_reg_n_84_[1] ,\sum_reg_n_85_[1] ,\sum_reg_n_86_[1] ,\sum_reg_n_87_[1] ,\sum_reg_n_88_[1] ,\sum_reg_n_89_[1] ,\sum_reg_n_90_[1] ,\sum_reg_n_91_[1] ,\sum_reg_n_92_[1] ,\sum_reg_n_93_[1] ,\sum_reg_n_94_[1] ,\sum_reg_n_95_[1] ,\sum_reg_n_96_[1] ,\sum_reg_n_97_[1] ,\sum_reg_n_98_[1] ,\sum_reg_n_99_[1] ,\sum_reg_n_100_[1] ,\sum_reg_n_101_[1] ,\sum_reg_n_102_[1] ,\sum_reg_n_103_[1] ,\sum_reg_n_104_[1] ,\sum_reg_n_105_[1] }),
        .PATTERNBDETECT(\NLW_sum_reg[1]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[1]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[2] ,\sum_reg_n_107_[2] ,\sum_reg_n_108_[2] ,\sum_reg_n_109_[2] ,\sum_reg_n_110_[2] ,\sum_reg_n_111_[2] ,\sum_reg_n_112_[2] ,\sum_reg_n_113_[2] ,\sum_reg_n_114_[2] ,\sum_reg_n_115_[2] ,\sum_reg_n_116_[2] ,\sum_reg_n_117_[2] ,\sum_reg_n_118_[2] ,\sum_reg_n_119_[2] ,\sum_reg_n_120_[2] ,\sum_reg_n_121_[2] ,\sum_reg_n_122_[2] ,\sum_reg_n_123_[2] ,\sum_reg_n_124_[2] ,\sum_reg_n_125_[2] ,\sum_reg_n_126_[2] ,\sum_reg_n_127_[2] ,\sum_reg_n_128_[2] ,\sum_reg_n_129_[2] ,\sum_reg_n_130_[2] ,\sum_reg_n_131_[2] ,\sum_reg_n_132_[2] ,\sum_reg_n_133_[2] ,\sum_reg_n_134_[2] ,\sum_reg_n_135_[2] ,\sum_reg_n_136_[2] ,\sum_reg_n_137_[2] ,\sum_reg_n_138_[2] ,\sum_reg_n_139_[2] ,\sum_reg_n_140_[2] ,\sum_reg_n_141_[2] ,\sum_reg_n_142_[2] ,\sum_reg_n_143_[2] ,\sum_reg_n_144_[2] ,\sum_reg_n_145_[2] ,\sum_reg_n_146_[2] ,\sum_reg_n_147_[2] ,\sum_reg_n_148_[2] ,\sum_reg_n_149_[2] ,\sum_reg_n_150_[2] ,\sum_reg_n_151_[2] ,\sum_reg_n_152_[2] ,\sum_reg_n_153_[2] }),
        .PCOUT({\sum_reg_n_106_[1] ,\sum_reg_n_107_[1] ,\sum_reg_n_108_[1] ,\sum_reg_n_109_[1] ,\sum_reg_n_110_[1] ,\sum_reg_n_111_[1] ,\sum_reg_n_112_[1] ,\sum_reg_n_113_[1] ,\sum_reg_n_114_[1] ,\sum_reg_n_115_[1] ,\sum_reg_n_116_[1] ,\sum_reg_n_117_[1] ,\sum_reg_n_118_[1] ,\sum_reg_n_119_[1] ,\sum_reg_n_120_[1] ,\sum_reg_n_121_[1] ,\sum_reg_n_122_[1] ,\sum_reg_n_123_[1] ,\sum_reg_n_124_[1] ,\sum_reg_n_125_[1] ,\sum_reg_n_126_[1] ,\sum_reg_n_127_[1] ,\sum_reg_n_128_[1] ,\sum_reg_n_129_[1] ,\sum_reg_n_130_[1] ,\sum_reg_n_131_[1] ,\sum_reg_n_132_[1] ,\sum_reg_n_133_[1] ,\sum_reg_n_134_[1] ,\sum_reg_n_135_[1] ,\sum_reg_n_136_[1] ,\sum_reg_n_137_[1] ,\sum_reg_n_138_[1] ,\sum_reg_n_139_[1] ,\sum_reg_n_140_[1] ,\sum_reg_n_141_[1] ,\sum_reg_n_142_[1] ,\sum_reg_n_143_[1] ,\sum_reg_n_144_[1] ,\sum_reg_n_145_[1] ,\sum_reg_n_146_[1] ,\sum_reg_n_147_[1] ,\sum_reg_n_148_[1] ,\sum_reg_n_149_[1] ,\sum_reg_n_150_[1] ,\sum_reg_n_151_[1] ,\sum_reg_n_152_[1] ,\sum_reg_n_153_[1] }),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[1]_UNDERFLOW_UNCONNECTED ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[20] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[20]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b1,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[20]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[20]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[20]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[21]_i_1_n_0 ),
        .CEP(\sum_reg[21]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[20]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[20]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[20]_P_UNCONNECTED [47:32],\sum_reg_n_74_[20] ,\sum_reg_n_75_[20] ,\sum_reg_n_76_[20] ,\sum_reg_n_77_[20] ,\sum_reg_n_78_[20] ,\sum_reg_n_79_[20] ,\sum_reg_n_80_[20] ,\sum_reg_n_81_[20] ,\sum_reg_n_82_[20] ,\sum_reg_n_83_[20] ,\sum_reg_n_84_[20] ,\sum_reg_n_85_[20] ,\sum_reg_n_86_[20] ,\sum_reg_n_87_[20] ,\sum_reg_n_88_[20] ,\sum_reg_n_89_[20] ,\sum_reg_n_90_[20] ,\sum_reg_n_91_[20] ,\sum_reg_n_92_[20] ,\sum_reg_n_93_[20] ,\sum_reg_n_94_[20] ,\sum_reg_n_95_[20] ,\sum_reg_n_96_[20] ,\sum_reg_n_97_[20] ,\sum_reg_n_98_[20] ,\sum_reg_n_99_[20] ,\sum_reg_n_100_[20] ,\sum_reg_n_101_[20] ,\sum_reg_n_102_[20] ,\sum_reg_n_103_[20] ,\sum_reg_n_104_[20] ,\sum_reg_n_105_[20] }),
        .PATTERNBDETECT(\NLW_sum_reg[20]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[20]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[21] ,\sum_reg_n_107_[21] ,\sum_reg_n_108_[21] ,\sum_reg_n_109_[21] ,\sum_reg_n_110_[21] ,\sum_reg_n_111_[21] ,\sum_reg_n_112_[21] ,\sum_reg_n_113_[21] ,\sum_reg_n_114_[21] ,\sum_reg_n_115_[21] ,\sum_reg_n_116_[21] ,\sum_reg_n_117_[21] ,\sum_reg_n_118_[21] ,\sum_reg_n_119_[21] ,\sum_reg_n_120_[21] ,\sum_reg_n_121_[21] ,\sum_reg_n_122_[21] ,\sum_reg_n_123_[21] ,\sum_reg_n_124_[21] ,\sum_reg_n_125_[21] ,\sum_reg_n_126_[21] ,\sum_reg_n_127_[21] ,\sum_reg_n_128_[21] ,\sum_reg_n_129_[21] ,\sum_reg_n_130_[21] ,\sum_reg_n_131_[21] ,\sum_reg_n_132_[21] ,\sum_reg_n_133_[21] ,\sum_reg_n_134_[21] ,\sum_reg_n_135_[21] ,\sum_reg_n_136_[21] ,\sum_reg_n_137_[21] ,\sum_reg_n_138_[21] ,\sum_reg_n_139_[21] ,\sum_reg_n_140_[21] ,\sum_reg_n_141_[21] ,\sum_reg_n_142_[21] ,\sum_reg_n_143_[21] ,\sum_reg_n_144_[21] ,\sum_reg_n_145_[21] ,\sum_reg_n_146_[21] ,\sum_reg_n_147_[21] ,\sum_reg_n_148_[21] ,\sum_reg_n_149_[21] ,\sum_reg_n_150_[21] ,\sum_reg_n_151_[21] ,\sum_reg_n_152_[21] ,\sum_reg_n_153_[21] }),
        .PCOUT(\NLW_sum_reg[20]_PCOUT_UNCONNECTED [47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[20]_UNDERFLOW_UNCONNECTED ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[21] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[21]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1,1'b0,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1,1'b1,1'b1,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[21]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[21]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[21]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[21]_i_1_n_0 ),
        .CEP(\sum_reg[21]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[21]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[21]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[21]_P_UNCONNECTED [47:32],\sum_reg_n_74_[21] ,\sum_reg_n_75_[21] ,\sum_reg_n_76_[21] ,\sum_reg_n_77_[21] ,\sum_reg_n_78_[21] ,\sum_reg_n_79_[21] ,\sum_reg_n_80_[21] ,\sum_reg_n_81_[21] ,\sum_reg_n_82_[21] ,\sum_reg_n_83_[21] ,\sum_reg_n_84_[21] ,\sum_reg_n_85_[21] ,\sum_reg_n_86_[21] ,\sum_reg_n_87_[21] ,\sum_reg_n_88_[21] ,\sum_reg_n_89_[21] ,\sum_reg_n_90_[21] ,\sum_reg_n_91_[21] ,\sum_reg_n_92_[21] ,\sum_reg_n_93_[21] ,\sum_reg_n_94_[21] ,\sum_reg_n_95_[21] ,\sum_reg_n_96_[21] ,\sum_reg_n_97_[21] ,\sum_reg_n_98_[21] ,\sum_reg_n_99_[21] ,\sum_reg_n_100_[21] ,\sum_reg_n_101_[21] ,\sum_reg_n_102_[21] ,\sum_reg_n_103_[21] ,\sum_reg_n_104_[21] ,\sum_reg_n_105_[21] }),
        .PATTERNBDETECT(\NLW_sum_reg[21]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[21]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[22] ,\sum_reg_n_107_[22] ,\sum_reg_n_108_[22] ,\sum_reg_n_109_[22] ,\sum_reg_n_110_[22] ,\sum_reg_n_111_[22] ,\sum_reg_n_112_[22] ,\sum_reg_n_113_[22] ,\sum_reg_n_114_[22] ,\sum_reg_n_115_[22] ,\sum_reg_n_116_[22] ,\sum_reg_n_117_[22] ,\sum_reg_n_118_[22] ,\sum_reg_n_119_[22] ,\sum_reg_n_120_[22] ,\sum_reg_n_121_[22] ,\sum_reg_n_122_[22] ,\sum_reg_n_123_[22] ,\sum_reg_n_124_[22] ,\sum_reg_n_125_[22] ,\sum_reg_n_126_[22] ,\sum_reg_n_127_[22] ,\sum_reg_n_128_[22] ,\sum_reg_n_129_[22] ,\sum_reg_n_130_[22] ,\sum_reg_n_131_[22] ,\sum_reg_n_132_[22] ,\sum_reg_n_133_[22] ,\sum_reg_n_134_[22] ,\sum_reg_n_135_[22] ,\sum_reg_n_136_[22] ,\sum_reg_n_137_[22] ,\sum_reg_n_138_[22] ,\sum_reg_n_139_[22] ,\sum_reg_n_140_[22] ,\sum_reg_n_141_[22] ,\sum_reg_n_142_[22] ,\sum_reg_n_143_[22] ,\sum_reg_n_144_[22] ,\sum_reg_n_145_[22] ,\sum_reg_n_146_[22] ,\sum_reg_n_147_[22] ,\sum_reg_n_148_[22] ,\sum_reg_n_149_[22] ,\sum_reg_n_150_[22] ,\sum_reg_n_151_[22] ,\sum_reg_n_152_[22] ,\sum_reg_n_153_[22] }),
        .PCOUT({\sum_reg_n_106_[21] ,\sum_reg_n_107_[21] ,\sum_reg_n_108_[21] ,\sum_reg_n_109_[21] ,\sum_reg_n_110_[21] ,\sum_reg_n_111_[21] ,\sum_reg_n_112_[21] ,\sum_reg_n_113_[21] ,\sum_reg_n_114_[21] ,\sum_reg_n_115_[21] ,\sum_reg_n_116_[21] ,\sum_reg_n_117_[21] ,\sum_reg_n_118_[21] ,\sum_reg_n_119_[21] ,\sum_reg_n_120_[21] ,\sum_reg_n_121_[21] ,\sum_reg_n_122_[21] ,\sum_reg_n_123_[21] ,\sum_reg_n_124_[21] ,\sum_reg_n_125_[21] ,\sum_reg_n_126_[21] ,\sum_reg_n_127_[21] ,\sum_reg_n_128_[21] ,\sum_reg_n_129_[21] ,\sum_reg_n_130_[21] ,\sum_reg_n_131_[21] ,\sum_reg_n_132_[21] ,\sum_reg_n_133_[21] ,\sum_reg_n_134_[21] ,\sum_reg_n_135_[21] ,\sum_reg_n_136_[21] ,\sum_reg_n_137_[21] ,\sum_reg_n_138_[21] ,\sum_reg_n_139_[21] ,\sum_reg_n_140_[21] ,\sum_reg_n_141_[21] ,\sum_reg_n_142_[21] ,\sum_reg_n_143_[21] ,\sum_reg_n_144_[21] ,\sum_reg_n_145_[21] ,\sum_reg_n_146_[21] ,\sum_reg_n_147_[21] ,\sum_reg_n_148_[21] ,\sum_reg_n_149_[21] ,\sum_reg_n_150_[21] ,\sum_reg_n_151_[21] ,\sum_reg_n_152_[21] ,\sum_reg_n_153_[21] }),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[21]_UNDERFLOW_UNCONNECTED ));
  LUT2 #(
    .INIT(4'h2)) 
    \sum_reg[21]_i_1 
       (.I0(din_rdy),
        .I1(din_rdy_d),
        .O(\sum_reg[21]_i_1_n_0 ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[22] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[22]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[22]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[22]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[22]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[26]_i_1_n_0 ),
        .CEP(\sum_reg[26]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[22]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[22]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[22]_P_UNCONNECTED [47:32],\sum_reg_n_74_[22] ,\sum_reg_n_75_[22] ,\sum_reg_n_76_[22] ,\sum_reg_n_77_[22] ,\sum_reg_n_78_[22] ,\sum_reg_n_79_[22] ,\sum_reg_n_80_[22] ,\sum_reg_n_81_[22] ,\sum_reg_n_82_[22] ,\sum_reg_n_83_[22] ,\sum_reg_n_84_[22] ,\sum_reg_n_85_[22] ,\sum_reg_n_86_[22] ,\sum_reg_n_87_[22] ,\sum_reg_n_88_[22] ,\sum_reg_n_89_[22] ,\sum_reg_n_90_[22] ,\sum_reg_n_91_[22] ,\sum_reg_n_92_[22] ,\sum_reg_n_93_[22] ,\sum_reg_n_94_[22] ,\sum_reg_n_95_[22] ,\sum_reg_n_96_[22] ,\sum_reg_n_97_[22] ,\sum_reg_n_98_[22] ,\sum_reg_n_99_[22] ,\sum_reg_n_100_[22] ,\sum_reg_n_101_[22] ,\sum_reg_n_102_[22] ,\sum_reg_n_103_[22] ,\sum_reg_n_104_[22] ,\sum_reg_n_105_[22] }),
        .PATTERNBDETECT(\NLW_sum_reg[22]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[22]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[23] ,\sum_reg_n_107_[23] ,\sum_reg_n_108_[23] ,\sum_reg_n_109_[23] ,\sum_reg_n_110_[23] ,\sum_reg_n_111_[23] ,\sum_reg_n_112_[23] ,\sum_reg_n_113_[23] ,\sum_reg_n_114_[23] ,\sum_reg_n_115_[23] ,\sum_reg_n_116_[23] ,\sum_reg_n_117_[23] ,\sum_reg_n_118_[23] ,\sum_reg_n_119_[23] ,\sum_reg_n_120_[23] ,\sum_reg_n_121_[23] ,\sum_reg_n_122_[23] ,\sum_reg_n_123_[23] ,\sum_reg_n_124_[23] ,\sum_reg_n_125_[23] ,\sum_reg_n_126_[23] ,\sum_reg_n_127_[23] ,\sum_reg_n_128_[23] ,\sum_reg_n_129_[23] ,\sum_reg_n_130_[23] ,\sum_reg_n_131_[23] ,\sum_reg_n_132_[23] ,\sum_reg_n_133_[23] ,\sum_reg_n_134_[23] ,\sum_reg_n_135_[23] ,\sum_reg_n_136_[23] ,\sum_reg_n_137_[23] ,\sum_reg_n_138_[23] ,\sum_reg_n_139_[23] ,\sum_reg_n_140_[23] ,\sum_reg_n_141_[23] ,\sum_reg_n_142_[23] ,\sum_reg_n_143_[23] ,\sum_reg_n_144_[23] ,\sum_reg_n_145_[23] ,\sum_reg_n_146_[23] ,\sum_reg_n_147_[23] ,\sum_reg_n_148_[23] ,\sum_reg_n_149_[23] ,\sum_reg_n_150_[23] ,\sum_reg_n_151_[23] ,\sum_reg_n_152_[23] ,\sum_reg_n_153_[23] }),
        .PCOUT({\sum_reg_n_106_[22] ,\sum_reg_n_107_[22] ,\sum_reg_n_108_[22] ,\sum_reg_n_109_[22] ,\sum_reg_n_110_[22] ,\sum_reg_n_111_[22] ,\sum_reg_n_112_[22] ,\sum_reg_n_113_[22] ,\sum_reg_n_114_[22] ,\sum_reg_n_115_[22] ,\sum_reg_n_116_[22] ,\sum_reg_n_117_[22] ,\sum_reg_n_118_[22] ,\sum_reg_n_119_[22] ,\sum_reg_n_120_[22] ,\sum_reg_n_121_[22] ,\sum_reg_n_122_[22] ,\sum_reg_n_123_[22] ,\sum_reg_n_124_[22] ,\sum_reg_n_125_[22] ,\sum_reg_n_126_[22] ,\sum_reg_n_127_[22] ,\sum_reg_n_128_[22] ,\sum_reg_n_129_[22] ,\sum_reg_n_130_[22] ,\sum_reg_n_131_[22] ,\sum_reg_n_132_[22] ,\sum_reg_n_133_[22] ,\sum_reg_n_134_[22] ,\sum_reg_n_135_[22] ,\sum_reg_n_136_[22] ,\sum_reg_n_137_[22] ,\sum_reg_n_138_[22] ,\sum_reg_n_139_[22] ,\sum_reg_n_140_[22] ,\sum_reg_n_141_[22] ,\sum_reg_n_142_[22] ,\sum_reg_n_143_[22] ,\sum_reg_n_144_[22] ,\sum_reg_n_145_[22] ,\sum_reg_n_146_[22] ,\sum_reg_n_147_[22] ,\sum_reg_n_148_[22] ,\sum_reg_n_149_[22] ,\sum_reg_n_150_[22] ,\sum_reg_n_151_[22] ,\sum_reg_n_152_[22] ,\sum_reg_n_153_[22] }),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[22]_UNDERFLOW_UNCONNECTED ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[23] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[23]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b0,1'b1,1'b0,1'b1,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[23]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[23]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[23]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[26]_i_1_n_0 ),
        .CEP(\sum_reg[26]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[23]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[23]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[23]_P_UNCONNECTED [47:32],\sum_reg_n_74_[23] ,\sum_reg_n_75_[23] ,\sum_reg_n_76_[23] ,\sum_reg_n_77_[23] ,\sum_reg_n_78_[23] ,\sum_reg_n_79_[23] ,\sum_reg_n_80_[23] ,\sum_reg_n_81_[23] ,\sum_reg_n_82_[23] ,\sum_reg_n_83_[23] ,\sum_reg_n_84_[23] ,\sum_reg_n_85_[23] ,\sum_reg_n_86_[23] ,\sum_reg_n_87_[23] ,\sum_reg_n_88_[23] ,\sum_reg_n_89_[23] ,\sum_reg_n_90_[23] ,\sum_reg_n_91_[23] ,\sum_reg_n_92_[23] ,\sum_reg_n_93_[23] ,\sum_reg_n_94_[23] ,\sum_reg_n_95_[23] ,\sum_reg_n_96_[23] ,\sum_reg_n_97_[23] ,\sum_reg_n_98_[23] ,\sum_reg_n_99_[23] ,\sum_reg_n_100_[23] ,\sum_reg_n_101_[23] ,\sum_reg_n_102_[23] ,\sum_reg_n_103_[23] ,\sum_reg_n_104_[23] ,\sum_reg_n_105_[23] }),
        .PATTERNBDETECT(\NLW_sum_reg[23]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[23]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[24] ,\sum_reg_n_107_[24] ,\sum_reg_n_108_[24] ,\sum_reg_n_109_[24] ,\sum_reg_n_110_[24] ,\sum_reg_n_111_[24] ,\sum_reg_n_112_[24] ,\sum_reg_n_113_[24] ,\sum_reg_n_114_[24] ,\sum_reg_n_115_[24] ,\sum_reg_n_116_[24] ,\sum_reg_n_117_[24] ,\sum_reg_n_118_[24] ,\sum_reg_n_119_[24] ,\sum_reg_n_120_[24] ,\sum_reg_n_121_[24] ,\sum_reg_n_122_[24] ,\sum_reg_n_123_[24] ,\sum_reg_n_124_[24] ,\sum_reg_n_125_[24] ,\sum_reg_n_126_[24] ,\sum_reg_n_127_[24] ,\sum_reg_n_128_[24] ,\sum_reg_n_129_[24] ,\sum_reg_n_130_[24] ,\sum_reg_n_131_[24] ,\sum_reg_n_132_[24] ,\sum_reg_n_133_[24] ,\sum_reg_n_134_[24] ,\sum_reg_n_135_[24] ,\sum_reg_n_136_[24] ,\sum_reg_n_137_[24] ,\sum_reg_n_138_[24] ,\sum_reg_n_139_[24] ,\sum_reg_n_140_[24] ,\sum_reg_n_141_[24] ,\sum_reg_n_142_[24] ,\sum_reg_n_143_[24] ,\sum_reg_n_144_[24] ,\sum_reg_n_145_[24] ,\sum_reg_n_146_[24] ,\sum_reg_n_147_[24] ,\sum_reg_n_148_[24] ,\sum_reg_n_149_[24] ,\sum_reg_n_150_[24] ,\sum_reg_n_151_[24] ,\sum_reg_n_152_[24] ,\sum_reg_n_153_[24] }),
        .PCOUT({\sum_reg_n_106_[23] ,\sum_reg_n_107_[23] ,\sum_reg_n_108_[23] ,\sum_reg_n_109_[23] ,\sum_reg_n_110_[23] ,\sum_reg_n_111_[23] ,\sum_reg_n_112_[23] ,\sum_reg_n_113_[23] ,\sum_reg_n_114_[23] ,\sum_reg_n_115_[23] ,\sum_reg_n_116_[23] ,\sum_reg_n_117_[23] ,\sum_reg_n_118_[23] ,\sum_reg_n_119_[23] ,\sum_reg_n_120_[23] ,\sum_reg_n_121_[23] ,\sum_reg_n_122_[23] ,\sum_reg_n_123_[23] ,\sum_reg_n_124_[23] ,\sum_reg_n_125_[23] ,\sum_reg_n_126_[23] ,\sum_reg_n_127_[23] ,\sum_reg_n_128_[23] ,\sum_reg_n_129_[23] ,\sum_reg_n_130_[23] ,\sum_reg_n_131_[23] ,\sum_reg_n_132_[23] ,\sum_reg_n_133_[23] ,\sum_reg_n_134_[23] ,\sum_reg_n_135_[23] ,\sum_reg_n_136_[23] ,\sum_reg_n_137_[23] ,\sum_reg_n_138_[23] ,\sum_reg_n_139_[23] ,\sum_reg_n_140_[23] ,\sum_reg_n_141_[23] ,\sum_reg_n_142_[23] ,\sum_reg_n_143_[23] ,\sum_reg_n_144_[23] ,\sum_reg_n_145_[23] ,\sum_reg_n_146_[23] ,\sum_reg_n_147_[23] ,\sum_reg_n_148_[23] ,\sum_reg_n_149_[23] ,\sum_reg_n_150_[23] ,\sum_reg_n_151_[23] ,\sum_reg_n_152_[23] ,\sum_reg_n_153_[23] }),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[23]_UNDERFLOW_UNCONNECTED ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[24] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[24]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1,1'b0,1'b0,1'b1,1'b1,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[24]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[24]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[24]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[26]_i_1_n_0 ),
        .CEP(\sum_reg[26]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[24]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[24]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[24]_P_UNCONNECTED [47:32],\sum_reg_n_74_[24] ,\sum_reg_n_75_[24] ,\sum_reg_n_76_[24] ,\sum_reg_n_77_[24] ,\sum_reg_n_78_[24] ,\sum_reg_n_79_[24] ,\sum_reg_n_80_[24] ,\sum_reg_n_81_[24] ,\sum_reg_n_82_[24] ,\sum_reg_n_83_[24] ,\sum_reg_n_84_[24] ,\sum_reg_n_85_[24] ,\sum_reg_n_86_[24] ,\sum_reg_n_87_[24] ,\sum_reg_n_88_[24] ,\sum_reg_n_89_[24] ,\sum_reg_n_90_[24] ,\sum_reg_n_91_[24] ,\sum_reg_n_92_[24] ,\sum_reg_n_93_[24] ,\sum_reg_n_94_[24] ,\sum_reg_n_95_[24] ,\sum_reg_n_96_[24] ,\sum_reg_n_97_[24] ,\sum_reg_n_98_[24] ,\sum_reg_n_99_[24] ,\sum_reg_n_100_[24] ,\sum_reg_n_101_[24] ,\sum_reg_n_102_[24] ,\sum_reg_n_103_[24] ,\sum_reg_n_104_[24] ,\sum_reg_n_105_[24] }),
        .PATTERNBDETECT(\NLW_sum_reg[24]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[24]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[25] ,\sum_reg_n_107_[25] ,\sum_reg_n_108_[25] ,\sum_reg_n_109_[25] ,\sum_reg_n_110_[25] ,\sum_reg_n_111_[25] ,\sum_reg_n_112_[25] ,\sum_reg_n_113_[25] ,\sum_reg_n_114_[25] ,\sum_reg_n_115_[25] ,\sum_reg_n_116_[25] ,\sum_reg_n_117_[25] ,\sum_reg_n_118_[25] ,\sum_reg_n_119_[25] ,\sum_reg_n_120_[25] ,\sum_reg_n_121_[25] ,\sum_reg_n_122_[25] ,\sum_reg_n_123_[25] ,\sum_reg_n_124_[25] ,\sum_reg_n_125_[25] ,\sum_reg_n_126_[25] ,\sum_reg_n_127_[25] ,\sum_reg_n_128_[25] ,\sum_reg_n_129_[25] ,\sum_reg_n_130_[25] ,\sum_reg_n_131_[25] ,\sum_reg_n_132_[25] ,\sum_reg_n_133_[25] ,\sum_reg_n_134_[25] ,\sum_reg_n_135_[25] ,\sum_reg_n_136_[25] ,\sum_reg_n_137_[25] ,\sum_reg_n_138_[25] ,\sum_reg_n_139_[25] ,\sum_reg_n_140_[25] ,\sum_reg_n_141_[25] ,\sum_reg_n_142_[25] ,\sum_reg_n_143_[25] ,\sum_reg_n_144_[25] ,\sum_reg_n_145_[25] ,\sum_reg_n_146_[25] ,\sum_reg_n_147_[25] ,\sum_reg_n_148_[25] ,\sum_reg_n_149_[25] ,\sum_reg_n_150_[25] ,\sum_reg_n_151_[25] ,\sum_reg_n_152_[25] ,\sum_reg_n_153_[25] }),
        .PCOUT({\sum_reg_n_106_[24] ,\sum_reg_n_107_[24] ,\sum_reg_n_108_[24] ,\sum_reg_n_109_[24] ,\sum_reg_n_110_[24] ,\sum_reg_n_111_[24] ,\sum_reg_n_112_[24] ,\sum_reg_n_113_[24] ,\sum_reg_n_114_[24] ,\sum_reg_n_115_[24] ,\sum_reg_n_116_[24] ,\sum_reg_n_117_[24] ,\sum_reg_n_118_[24] ,\sum_reg_n_119_[24] ,\sum_reg_n_120_[24] ,\sum_reg_n_121_[24] ,\sum_reg_n_122_[24] ,\sum_reg_n_123_[24] ,\sum_reg_n_124_[24] ,\sum_reg_n_125_[24] ,\sum_reg_n_126_[24] ,\sum_reg_n_127_[24] ,\sum_reg_n_128_[24] ,\sum_reg_n_129_[24] ,\sum_reg_n_130_[24] ,\sum_reg_n_131_[24] ,\sum_reg_n_132_[24] ,\sum_reg_n_133_[24] ,\sum_reg_n_134_[24] ,\sum_reg_n_135_[24] ,\sum_reg_n_136_[24] ,\sum_reg_n_137_[24] ,\sum_reg_n_138_[24] ,\sum_reg_n_139_[24] ,\sum_reg_n_140_[24] ,\sum_reg_n_141_[24] ,\sum_reg_n_142_[24] ,\sum_reg_n_143_[24] ,\sum_reg_n_144_[24] ,\sum_reg_n_145_[24] ,\sum_reg_n_146_[24] ,\sum_reg_n_147_[24] ,\sum_reg_n_148_[24] ,\sum_reg_n_149_[24] ,\sum_reg_n_150_[24] ,\sum_reg_n_151_[24] ,\sum_reg_n_152_[24] ,\sum_reg_n_153_[24] }),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[24]_UNDERFLOW_UNCONNECTED ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[25] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[25]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b0,1'b1,1'b0,1'b1,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[25]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[25]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[25]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[26]_i_1_n_0 ),
        .CEP(\sum_reg[26]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[25]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[25]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[25]_P_UNCONNECTED [47:32],\sum_reg_n_74_[25] ,\sum_reg_n_75_[25] ,\sum_reg_n_76_[25] ,\sum_reg_n_77_[25] ,\sum_reg_n_78_[25] ,\sum_reg_n_79_[25] ,\sum_reg_n_80_[25] ,\sum_reg_n_81_[25] ,\sum_reg_n_82_[25] ,\sum_reg_n_83_[25] ,\sum_reg_n_84_[25] ,\sum_reg_n_85_[25] ,\sum_reg_n_86_[25] ,\sum_reg_n_87_[25] ,\sum_reg_n_88_[25] ,\sum_reg_n_89_[25] ,\sum_reg_n_90_[25] ,\sum_reg_n_91_[25] ,\sum_reg_n_92_[25] ,\sum_reg_n_93_[25] ,\sum_reg_n_94_[25] ,\sum_reg_n_95_[25] ,\sum_reg_n_96_[25] ,\sum_reg_n_97_[25] ,\sum_reg_n_98_[25] ,\sum_reg_n_99_[25] ,\sum_reg_n_100_[25] ,\sum_reg_n_101_[25] ,\sum_reg_n_102_[25] ,\sum_reg_n_103_[25] ,\sum_reg_n_104_[25] ,\sum_reg_n_105_[25] }),
        .PATTERNBDETECT(\NLW_sum_reg[25]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[25]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[26] ,\sum_reg_n_107_[26] ,\sum_reg_n_108_[26] ,\sum_reg_n_109_[26] ,\sum_reg_n_110_[26] ,\sum_reg_n_111_[26] ,\sum_reg_n_112_[26] ,\sum_reg_n_113_[26] ,\sum_reg_n_114_[26] ,\sum_reg_n_115_[26] ,\sum_reg_n_116_[26] ,\sum_reg_n_117_[26] ,\sum_reg_n_118_[26] ,\sum_reg_n_119_[26] ,\sum_reg_n_120_[26] ,\sum_reg_n_121_[26] ,\sum_reg_n_122_[26] ,\sum_reg_n_123_[26] ,\sum_reg_n_124_[26] ,\sum_reg_n_125_[26] ,\sum_reg_n_126_[26] ,\sum_reg_n_127_[26] ,\sum_reg_n_128_[26] ,\sum_reg_n_129_[26] ,\sum_reg_n_130_[26] ,\sum_reg_n_131_[26] ,\sum_reg_n_132_[26] ,\sum_reg_n_133_[26] ,\sum_reg_n_134_[26] ,\sum_reg_n_135_[26] ,\sum_reg_n_136_[26] ,\sum_reg_n_137_[26] ,\sum_reg_n_138_[26] ,\sum_reg_n_139_[26] ,\sum_reg_n_140_[26] ,\sum_reg_n_141_[26] ,\sum_reg_n_142_[26] ,\sum_reg_n_143_[26] ,\sum_reg_n_144_[26] ,\sum_reg_n_145_[26] ,\sum_reg_n_146_[26] ,\sum_reg_n_147_[26] ,\sum_reg_n_148_[26] ,\sum_reg_n_149_[26] ,\sum_reg_n_150_[26] ,\sum_reg_n_151_[26] ,\sum_reg_n_152_[26] ,\sum_reg_n_153_[26] }),
        .PCOUT({\sum_reg_n_106_[25] ,\sum_reg_n_107_[25] ,\sum_reg_n_108_[25] ,\sum_reg_n_109_[25] ,\sum_reg_n_110_[25] ,\sum_reg_n_111_[25] ,\sum_reg_n_112_[25] ,\sum_reg_n_113_[25] ,\sum_reg_n_114_[25] ,\sum_reg_n_115_[25] ,\sum_reg_n_116_[25] ,\sum_reg_n_117_[25] ,\sum_reg_n_118_[25] ,\sum_reg_n_119_[25] ,\sum_reg_n_120_[25] ,\sum_reg_n_121_[25] ,\sum_reg_n_122_[25] ,\sum_reg_n_123_[25] ,\sum_reg_n_124_[25] ,\sum_reg_n_125_[25] ,\sum_reg_n_126_[25] ,\sum_reg_n_127_[25] ,\sum_reg_n_128_[25] ,\sum_reg_n_129_[25] ,\sum_reg_n_130_[25] ,\sum_reg_n_131_[25] ,\sum_reg_n_132_[25] ,\sum_reg_n_133_[25] ,\sum_reg_n_134_[25] ,\sum_reg_n_135_[25] ,\sum_reg_n_136_[25] ,\sum_reg_n_137_[25] ,\sum_reg_n_138_[25] ,\sum_reg_n_139_[25] ,\sum_reg_n_140_[25] ,\sum_reg_n_141_[25] ,\sum_reg_n_142_[25] ,\sum_reg_n_143_[25] ,\sum_reg_n_144_[25] ,\sum_reg_n_145_[25] ,\sum_reg_n_146_[25] ,\sum_reg_n_147_[25] ,\sum_reg_n_148_[25] ,\sum_reg_n_149_[25] ,\sum_reg_n_150_[25] ,\sum_reg_n_151_[25] ,\sum_reg_n_152_[25] ,\sum_reg_n_153_[25] }),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[25]_UNDERFLOW_UNCONNECTED ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[26] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[26]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[26]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[26]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[26]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[26]_i_1_n_0 ),
        .CEP(\sum_reg[26]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[26]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[26]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[26]_P_UNCONNECTED [47:32],\sum_reg_n_74_[26] ,\sum_reg_n_75_[26] ,\sum_reg_n_76_[26] ,\sum_reg_n_77_[26] ,\sum_reg_n_78_[26] ,\sum_reg_n_79_[26] ,\sum_reg_n_80_[26] ,\sum_reg_n_81_[26] ,\sum_reg_n_82_[26] ,\sum_reg_n_83_[26] ,\sum_reg_n_84_[26] ,\sum_reg_n_85_[26] ,\sum_reg_n_86_[26] ,\sum_reg_n_87_[26] ,\sum_reg_n_88_[26] ,\sum_reg_n_89_[26] ,\sum_reg_n_90_[26] ,\sum_reg_n_91_[26] ,\sum_reg_n_92_[26] ,\sum_reg_n_93_[26] ,\sum_reg_n_94_[26] ,\sum_reg_n_95_[26] ,\sum_reg_n_96_[26] ,\sum_reg_n_97_[26] ,\sum_reg_n_98_[26] ,\sum_reg_n_99_[26] ,\sum_reg_n_100_[26] ,\sum_reg_n_101_[26] ,\sum_reg_n_102_[26] ,\sum_reg_n_103_[26] ,\sum_reg_n_104_[26] ,\sum_reg_n_105_[26] }),
        .PATTERNBDETECT(\NLW_sum_reg[26]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[26]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[27] ,\sum_reg_n_107_[27] ,\sum_reg_n_108_[27] ,\sum_reg_n_109_[27] ,\sum_reg_n_110_[27] ,\sum_reg_n_111_[27] ,\sum_reg_n_112_[27] ,\sum_reg_n_113_[27] ,\sum_reg_n_114_[27] ,\sum_reg_n_115_[27] ,\sum_reg_n_116_[27] ,\sum_reg_n_117_[27] ,\sum_reg_n_118_[27] ,\sum_reg_n_119_[27] ,\sum_reg_n_120_[27] ,\sum_reg_n_121_[27] ,\sum_reg_n_122_[27] ,\sum_reg_n_123_[27] ,\sum_reg_n_124_[27] ,\sum_reg_n_125_[27] ,\sum_reg_n_126_[27] ,\sum_reg_n_127_[27] ,\sum_reg_n_128_[27] ,\sum_reg_n_129_[27] ,\sum_reg_n_130_[27] ,\sum_reg_n_131_[27] ,\sum_reg_n_132_[27] ,\sum_reg_n_133_[27] ,\sum_reg_n_134_[27] ,\sum_reg_n_135_[27] ,\sum_reg_n_136_[27] ,\sum_reg_n_137_[27] ,\sum_reg_n_138_[27] ,\sum_reg_n_139_[27] ,\sum_reg_n_140_[27] ,\sum_reg_n_141_[27] ,\sum_reg_n_142_[27] ,\sum_reg_n_143_[27] ,\sum_reg_n_144_[27] ,\sum_reg_n_145_[27] ,\sum_reg_n_146_[27] ,\sum_reg_n_147_[27] ,\sum_reg_n_148_[27] ,\sum_reg_n_149_[27] ,\sum_reg_n_150_[27] ,\sum_reg_n_151_[27] ,\sum_reg_n_152_[27] ,\sum_reg_n_153_[27] }),
        .PCOUT({\sum_reg_n_106_[26] ,\sum_reg_n_107_[26] ,\sum_reg_n_108_[26] ,\sum_reg_n_109_[26] ,\sum_reg_n_110_[26] ,\sum_reg_n_111_[26] ,\sum_reg_n_112_[26] ,\sum_reg_n_113_[26] ,\sum_reg_n_114_[26] ,\sum_reg_n_115_[26] ,\sum_reg_n_116_[26] ,\sum_reg_n_117_[26] ,\sum_reg_n_118_[26] ,\sum_reg_n_119_[26] ,\sum_reg_n_120_[26] ,\sum_reg_n_121_[26] ,\sum_reg_n_122_[26] ,\sum_reg_n_123_[26] ,\sum_reg_n_124_[26] ,\sum_reg_n_125_[26] ,\sum_reg_n_126_[26] ,\sum_reg_n_127_[26] ,\sum_reg_n_128_[26] ,\sum_reg_n_129_[26] ,\sum_reg_n_130_[26] ,\sum_reg_n_131_[26] ,\sum_reg_n_132_[26] ,\sum_reg_n_133_[26] ,\sum_reg_n_134_[26] ,\sum_reg_n_135_[26] ,\sum_reg_n_136_[26] ,\sum_reg_n_137_[26] ,\sum_reg_n_138_[26] ,\sum_reg_n_139_[26] ,\sum_reg_n_140_[26] ,\sum_reg_n_141_[26] ,\sum_reg_n_142_[26] ,\sum_reg_n_143_[26] ,\sum_reg_n_144_[26] ,\sum_reg_n_145_[26] ,\sum_reg_n_146_[26] ,\sum_reg_n_147_[26] ,\sum_reg_n_148_[26] ,\sum_reg_n_149_[26] ,\sum_reg_n_150_[26] ,\sum_reg_n_151_[26] ,\sum_reg_n_152_[26] ,\sum_reg_n_153_[26] }),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[26]_UNDERFLOW_UNCONNECTED ));
  LUT2 #(
    .INIT(4'h2)) 
    \sum_reg[26]_i_1 
       (.I0(din_rdy),
        .I1(din_rdy_d),
        .O(\sum_reg[26]_i_1_n_0 ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[27] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[27]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1,1'b0,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1,1'b1,1'b1,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[27]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[27]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[27]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[32]_i_1_n_0 ),
        .CEP(\sum_reg[32]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[27]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[27]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[27]_P_UNCONNECTED [47:32],\sum_reg_n_74_[27] ,\sum_reg_n_75_[27] ,\sum_reg_n_76_[27] ,\sum_reg_n_77_[27] ,\sum_reg_n_78_[27] ,\sum_reg_n_79_[27] ,\sum_reg_n_80_[27] ,\sum_reg_n_81_[27] ,\sum_reg_n_82_[27] ,\sum_reg_n_83_[27] ,\sum_reg_n_84_[27] ,\sum_reg_n_85_[27] ,\sum_reg_n_86_[27] ,\sum_reg_n_87_[27] ,\sum_reg_n_88_[27] ,\sum_reg_n_89_[27] ,\sum_reg_n_90_[27] ,\sum_reg_n_91_[27] ,\sum_reg_n_92_[27] ,\sum_reg_n_93_[27] ,\sum_reg_n_94_[27] ,\sum_reg_n_95_[27] ,\sum_reg_n_96_[27] ,\sum_reg_n_97_[27] ,\sum_reg_n_98_[27] ,\sum_reg_n_99_[27] ,\sum_reg_n_100_[27] ,\sum_reg_n_101_[27] ,\sum_reg_n_102_[27] ,\sum_reg_n_103_[27] ,\sum_reg_n_104_[27] ,\sum_reg_n_105_[27] }),
        .PATTERNBDETECT(\NLW_sum_reg[27]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[27]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[28] ,\sum_reg_n_107_[28] ,\sum_reg_n_108_[28] ,\sum_reg_n_109_[28] ,\sum_reg_n_110_[28] ,\sum_reg_n_111_[28] ,\sum_reg_n_112_[28] ,\sum_reg_n_113_[28] ,\sum_reg_n_114_[28] ,\sum_reg_n_115_[28] ,\sum_reg_n_116_[28] ,\sum_reg_n_117_[28] ,\sum_reg_n_118_[28] ,\sum_reg_n_119_[28] ,\sum_reg_n_120_[28] ,\sum_reg_n_121_[28] ,\sum_reg_n_122_[28] ,\sum_reg_n_123_[28] ,\sum_reg_n_124_[28] ,\sum_reg_n_125_[28] ,\sum_reg_n_126_[28] ,\sum_reg_n_127_[28] ,\sum_reg_n_128_[28] ,\sum_reg_n_129_[28] ,\sum_reg_n_130_[28] ,\sum_reg_n_131_[28] ,\sum_reg_n_132_[28] ,\sum_reg_n_133_[28] ,\sum_reg_n_134_[28] ,\sum_reg_n_135_[28] ,\sum_reg_n_136_[28] ,\sum_reg_n_137_[28] ,\sum_reg_n_138_[28] ,\sum_reg_n_139_[28] ,\sum_reg_n_140_[28] ,\sum_reg_n_141_[28] ,\sum_reg_n_142_[28] ,\sum_reg_n_143_[28] ,\sum_reg_n_144_[28] ,\sum_reg_n_145_[28] ,\sum_reg_n_146_[28] ,\sum_reg_n_147_[28] ,\sum_reg_n_148_[28] ,\sum_reg_n_149_[28] ,\sum_reg_n_150_[28] ,\sum_reg_n_151_[28] ,\sum_reg_n_152_[28] ,\sum_reg_n_153_[28] }),
        .PCOUT({\sum_reg_n_106_[27] ,\sum_reg_n_107_[27] ,\sum_reg_n_108_[27] ,\sum_reg_n_109_[27] ,\sum_reg_n_110_[27] ,\sum_reg_n_111_[27] ,\sum_reg_n_112_[27] ,\sum_reg_n_113_[27] ,\sum_reg_n_114_[27] ,\sum_reg_n_115_[27] ,\sum_reg_n_116_[27] ,\sum_reg_n_117_[27] ,\sum_reg_n_118_[27] ,\sum_reg_n_119_[27] ,\sum_reg_n_120_[27] ,\sum_reg_n_121_[27] ,\sum_reg_n_122_[27] ,\sum_reg_n_123_[27] ,\sum_reg_n_124_[27] ,\sum_reg_n_125_[27] ,\sum_reg_n_126_[27] ,\sum_reg_n_127_[27] ,\sum_reg_n_128_[27] ,\sum_reg_n_129_[27] ,\sum_reg_n_130_[27] ,\sum_reg_n_131_[27] ,\sum_reg_n_132_[27] ,\sum_reg_n_133_[27] ,\sum_reg_n_134_[27] ,\sum_reg_n_135_[27] ,\sum_reg_n_136_[27] ,\sum_reg_n_137_[27] ,\sum_reg_n_138_[27] ,\sum_reg_n_139_[27] ,\sum_reg_n_140_[27] ,\sum_reg_n_141_[27] ,\sum_reg_n_142_[27] ,\sum_reg_n_143_[27] ,\sum_reg_n_144_[27] ,\sum_reg_n_145_[27] ,\sum_reg_n_146_[27] ,\sum_reg_n_147_[27] ,\sum_reg_n_148_[27] ,\sum_reg_n_149_[27] ,\sum_reg_n_150_[27] ,\sum_reg_n_151_[27] ,\sum_reg_n_152_[27] ,\sum_reg_n_153_[27] }),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[27]_UNDERFLOW_UNCONNECTED ));
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[28] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[28]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b1,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[28]_BCOUT_UNCONNECTED [17:0]),
        .C({\sum_reg_n_74_[30] ,\sum_reg_n_74_[30] ,\sum_reg_n_74_[30] ,\sum_reg_n_74_[30] ,\sum_reg_n_74_[30] ,\sum_reg_n_74_[30] ,\sum_reg_n_74_[30] ,\sum_reg_n_74_[30] ,\sum_reg_n_74_[30] ,\sum_reg_n_74_[30] ,\sum_reg_n_74_[30] ,\sum_reg_n_74_[30] ,\sum_reg_n_74_[30] ,\sum_reg_n_74_[30] ,\sum_reg_n_74_[30] ,\sum_reg_n_74_[30] ,\sum_reg_n_74_[30] ,\sum_reg_n_75_[30] ,\sum_reg_n_76_[30] ,\sum_reg_n_77_[30] ,\sum_reg_n_78_[30] ,\sum_reg_n_79_[30] ,\sum_reg_n_80_[30] ,\sum_reg_n_81_[30] ,\sum_reg_n_82_[30] ,\sum_reg_n_83_[30] ,\sum_reg_n_84_[30] ,\sum_reg_n_85_[30] ,\sum_reg_n_86_[30] ,\sum_reg_n_87_[30] ,\sum_reg_n_88_[30] ,\sum_reg_n_89_[30] ,\sum_reg_n_90_[30] ,\sum_reg_n_91_[30] ,\sum_reg_n_92_[30] ,\sum_reg_n_93_[30] ,\sum_reg_n_94_[30] ,\sum_reg_n_95_[30] ,\sum_reg_n_96_[30] ,\sum_reg_n_97_[30] ,\sum_reg_n_98_[30] ,\sum_reg_n_99_[30] ,\sum_reg_n_100_[30] ,\sum_reg_n_101_[30] ,\sum_reg_n_102_[30] ,\sum_reg_n_103_[30] ,\sum_reg_n_104_[30] ,\sum_reg_n_105_[30] }),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[28]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[28]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(\sum_reg[32]_i_1_n_0 ),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[32]_i_1_n_0 ),
        .CEP(\sum_reg[32]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[28]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[28]_OVERFLOW_UNCONNECTED ),
        .P(\NLW_sum_reg[28]_P_UNCONNECTED [47:0]),
        .PATTERNBDETECT(\NLW_sum_reg[28]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[28]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT({\sum_reg_n_106_[28] ,\sum_reg_n_107_[28] ,\sum_reg_n_108_[28] ,\sum_reg_n_109_[28] ,\sum_reg_n_110_[28] ,\sum_reg_n_111_[28] ,\sum_reg_n_112_[28] ,\sum_reg_n_113_[28] ,\sum_reg_n_114_[28] ,\sum_reg_n_115_[28] ,\sum_reg_n_116_[28] ,\sum_reg_n_117_[28] ,\sum_reg_n_118_[28] ,\sum_reg_n_119_[28] ,\sum_reg_n_120_[28] ,\sum_reg_n_121_[28] ,\sum_reg_n_122_[28] ,\sum_reg_n_123_[28] ,\sum_reg_n_124_[28] ,\sum_reg_n_125_[28] ,\sum_reg_n_126_[28] ,\sum_reg_n_127_[28] ,\sum_reg_n_128_[28] ,\sum_reg_n_129_[28] ,\sum_reg_n_130_[28] ,\sum_reg_n_131_[28] ,\sum_reg_n_132_[28] ,\sum_reg_n_133_[28] ,\sum_reg_n_134_[28] ,\sum_reg_n_135_[28] ,\sum_reg_n_136_[28] ,\sum_reg_n_137_[28] ,\sum_reg_n_138_[28] ,\sum_reg_n_139_[28] ,\sum_reg_n_140_[28] ,\sum_reg_n_141_[28] ,\sum_reg_n_142_[28] ,\sum_reg_n_143_[28] ,\sum_reg_n_144_[28] ,\sum_reg_n_145_[28] ,\sum_reg_n_146_[28] ,\sum_reg_n_147_[28] ,\sum_reg_n_148_[28] ,\sum_reg_n_149_[28] ,\sum_reg_n_150_[28] ,\sum_reg_n_151_[28] ,\sum_reg_n_152_[28] ,\sum_reg_n_153_[28] }),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(RSTM),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[28]_UNDERFLOW_UNCONNECTED ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[2] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[2]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[2]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[2]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[2]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[5]_i_1_n_0 ),
        .CEP(\sum_reg[5]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[2]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[2]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[2]_P_UNCONNECTED [47:32],\sum_reg_n_74_[2] ,\sum_reg_n_75_[2] ,\sum_reg_n_76_[2] ,\sum_reg_n_77_[2] ,\sum_reg_n_78_[2] ,\sum_reg_n_79_[2] ,\sum_reg_n_80_[2] ,\sum_reg_n_81_[2] ,\sum_reg_n_82_[2] ,\sum_reg_n_83_[2] ,\sum_reg_n_84_[2] ,\sum_reg_n_85_[2] ,\sum_reg_n_86_[2] ,\sum_reg_n_87_[2] ,\sum_reg_n_88_[2] ,\sum_reg_n_89_[2] ,\sum_reg_n_90_[2] ,\sum_reg_n_91_[2] ,\sum_reg_n_92_[2] ,\sum_reg_n_93_[2] ,\sum_reg_n_94_[2] ,\sum_reg_n_95_[2] ,\sum_reg_n_96_[2] ,\sum_reg_n_97_[2] ,\sum_reg_n_98_[2] ,\sum_reg_n_99_[2] ,\sum_reg_n_100_[2] ,\sum_reg_n_101_[2] ,\sum_reg_n_102_[2] ,\sum_reg_n_103_[2] ,\sum_reg_n_104_[2] ,\sum_reg_n_105_[2] }),
        .PATTERNBDETECT(\NLW_sum_reg[2]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[2]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[3] ,\sum_reg_n_107_[3] ,\sum_reg_n_108_[3] ,\sum_reg_n_109_[3] ,\sum_reg_n_110_[3] ,\sum_reg_n_111_[3] ,\sum_reg_n_112_[3] ,\sum_reg_n_113_[3] ,\sum_reg_n_114_[3] ,\sum_reg_n_115_[3] ,\sum_reg_n_116_[3] ,\sum_reg_n_117_[3] ,\sum_reg_n_118_[3] ,\sum_reg_n_119_[3] ,\sum_reg_n_120_[3] ,\sum_reg_n_121_[3] ,\sum_reg_n_122_[3] ,\sum_reg_n_123_[3] ,\sum_reg_n_124_[3] ,\sum_reg_n_125_[3] ,\sum_reg_n_126_[3] ,\sum_reg_n_127_[3] ,\sum_reg_n_128_[3] ,\sum_reg_n_129_[3] ,\sum_reg_n_130_[3] ,\sum_reg_n_131_[3] ,\sum_reg_n_132_[3] ,\sum_reg_n_133_[3] ,\sum_reg_n_134_[3] ,\sum_reg_n_135_[3] ,\sum_reg_n_136_[3] ,\sum_reg_n_137_[3] ,\sum_reg_n_138_[3] ,\sum_reg_n_139_[3] ,\sum_reg_n_140_[3] ,\sum_reg_n_141_[3] ,\sum_reg_n_142_[3] ,\sum_reg_n_143_[3] ,\sum_reg_n_144_[3] ,\sum_reg_n_145_[3] ,\sum_reg_n_146_[3] ,\sum_reg_n_147_[3] ,\sum_reg_n_148_[3] ,\sum_reg_n_149_[3] ,\sum_reg_n_150_[3] ,\sum_reg_n_151_[3] ,\sum_reg_n_152_[3] ,\sum_reg_n_153_[3] }),
        .PCOUT({\sum_reg_n_106_[2] ,\sum_reg_n_107_[2] ,\sum_reg_n_108_[2] ,\sum_reg_n_109_[2] ,\sum_reg_n_110_[2] ,\sum_reg_n_111_[2] ,\sum_reg_n_112_[2] ,\sum_reg_n_113_[2] ,\sum_reg_n_114_[2] ,\sum_reg_n_115_[2] ,\sum_reg_n_116_[2] ,\sum_reg_n_117_[2] ,\sum_reg_n_118_[2] ,\sum_reg_n_119_[2] ,\sum_reg_n_120_[2] ,\sum_reg_n_121_[2] ,\sum_reg_n_122_[2] ,\sum_reg_n_123_[2] ,\sum_reg_n_124_[2] ,\sum_reg_n_125_[2] ,\sum_reg_n_126_[2] ,\sum_reg_n_127_[2] ,\sum_reg_n_128_[2] ,\sum_reg_n_129_[2] ,\sum_reg_n_130_[2] ,\sum_reg_n_131_[2] ,\sum_reg_n_132_[2] ,\sum_reg_n_133_[2] ,\sum_reg_n_134_[2] ,\sum_reg_n_135_[2] ,\sum_reg_n_136_[2] ,\sum_reg_n_137_[2] ,\sum_reg_n_138_[2] ,\sum_reg_n_139_[2] ,\sum_reg_n_140_[2] ,\sum_reg_n_141_[2] ,\sum_reg_n_142_[2] ,\sum_reg_n_143_[2] ,\sum_reg_n_144_[2] ,\sum_reg_n_145_[2] ,\sum_reg_n_146_[2] ,\sum_reg_n_147_[2] ,\sum_reg_n_148_[2] ,\sum_reg_n_149_[2] ,\sum_reg_n_150_[2] ,\sum_reg_n_151_[2] ,\sum_reg_n_152_[2] ,\sum_reg_n_153_[2] }),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[2]_UNDERFLOW_UNCONNECTED ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[30] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[30]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b1,1'b1,1'b1,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[30]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[30]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[30]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[32]_i_1_n_0 ),
        .CEP(\sum_reg[32]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[30]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[30]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[30]_P_UNCONNECTED [47:32],\sum_reg_n_74_[30] ,\sum_reg_n_75_[30] ,\sum_reg_n_76_[30] ,\sum_reg_n_77_[30] ,\sum_reg_n_78_[30] ,\sum_reg_n_79_[30] ,\sum_reg_n_80_[30] ,\sum_reg_n_81_[30] ,\sum_reg_n_82_[30] ,\sum_reg_n_83_[30] ,\sum_reg_n_84_[30] ,\sum_reg_n_85_[30] ,\sum_reg_n_86_[30] ,\sum_reg_n_87_[30] ,\sum_reg_n_88_[30] ,\sum_reg_n_89_[30] ,\sum_reg_n_90_[30] ,\sum_reg_n_91_[30] ,\sum_reg_n_92_[30] ,\sum_reg_n_93_[30] ,\sum_reg_n_94_[30] ,\sum_reg_n_95_[30] ,\sum_reg_n_96_[30] ,\sum_reg_n_97_[30] ,\sum_reg_n_98_[30] ,\sum_reg_n_99_[30] ,\sum_reg_n_100_[30] ,\sum_reg_n_101_[30] ,\sum_reg_n_102_[30] ,\sum_reg_n_103_[30] ,\sum_reg_n_104_[30] ,\sum_reg_n_105_[30] }),
        .PATTERNBDETECT(\NLW_sum_reg[30]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[30]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[31] ,\sum_reg_n_107_[31] ,\sum_reg_n_108_[31] ,\sum_reg_n_109_[31] ,\sum_reg_n_110_[31] ,\sum_reg_n_111_[31] ,\sum_reg_n_112_[31] ,\sum_reg_n_113_[31] ,\sum_reg_n_114_[31] ,\sum_reg_n_115_[31] ,\sum_reg_n_116_[31] ,\sum_reg_n_117_[31] ,\sum_reg_n_118_[31] ,\sum_reg_n_119_[31] ,\sum_reg_n_120_[31] ,\sum_reg_n_121_[31] ,\sum_reg_n_122_[31] ,\sum_reg_n_123_[31] ,\sum_reg_n_124_[31] ,\sum_reg_n_125_[31] ,\sum_reg_n_126_[31] ,\sum_reg_n_127_[31] ,\sum_reg_n_128_[31] ,\sum_reg_n_129_[31] ,\sum_reg_n_130_[31] ,\sum_reg_n_131_[31] ,\sum_reg_n_132_[31] ,\sum_reg_n_133_[31] ,\sum_reg_n_134_[31] ,\sum_reg_n_135_[31] ,\sum_reg_n_136_[31] ,\sum_reg_n_137_[31] ,\sum_reg_n_138_[31] ,\sum_reg_n_139_[31] ,\sum_reg_n_140_[31] ,\sum_reg_n_141_[31] ,\sum_reg_n_142_[31] ,\sum_reg_n_143_[31] ,\sum_reg_n_144_[31] ,\sum_reg_n_145_[31] ,\sum_reg_n_146_[31] ,\sum_reg_n_147_[31] ,\sum_reg_n_148_[31] ,\sum_reg_n_149_[31] ,\sum_reg_n_150_[31] ,\sum_reg_n_151_[31] ,\sum_reg_n_152_[31] ,\sum_reg_n_153_[31] }),
        .PCOUT(\NLW_sum_reg[30]_PCOUT_UNCONNECTED [47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[30]_UNDERFLOW_UNCONNECTED ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[31] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[31]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1,1'b0,1'b1,1'b1,1'b1,1'b1,1'b0,1'b0,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[31]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[31]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[31]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[32]_i_1_n_0 ),
        .CEP(\sum_reg[32]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[31]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[31]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[31]_P_UNCONNECTED [47:32],\sum_reg_n_74_[31] ,\sum_reg_n_75_[31] ,\sum_reg_n_76_[31] ,\sum_reg_n_77_[31] ,\sum_reg_n_78_[31] ,\sum_reg_n_79_[31] ,\sum_reg_n_80_[31] ,\sum_reg_n_81_[31] ,\sum_reg_n_82_[31] ,\sum_reg_n_83_[31] ,\sum_reg_n_84_[31] ,\sum_reg_n_85_[31] ,\sum_reg_n_86_[31] ,\sum_reg_n_87_[31] ,\sum_reg_n_88_[31] ,\sum_reg_n_89_[31] ,\sum_reg_n_90_[31] ,\sum_reg_n_91_[31] ,\sum_reg_n_92_[31] ,\sum_reg_n_93_[31] ,\sum_reg_n_94_[31] ,\sum_reg_n_95_[31] ,\sum_reg_n_96_[31] ,\sum_reg_n_97_[31] ,\sum_reg_n_98_[31] ,\sum_reg_n_99_[31] ,\sum_reg_n_100_[31] ,\sum_reg_n_101_[31] ,\sum_reg_n_102_[31] ,\sum_reg_n_103_[31] ,\sum_reg_n_104_[31] ,\sum_reg_n_105_[31] }),
        .PATTERNBDETECT(\NLW_sum_reg[31]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[31]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[32] ,\sum_reg_n_107_[32] ,\sum_reg_n_108_[32] ,\sum_reg_n_109_[32] ,\sum_reg_n_110_[32] ,\sum_reg_n_111_[32] ,\sum_reg_n_112_[32] ,\sum_reg_n_113_[32] ,\sum_reg_n_114_[32] ,\sum_reg_n_115_[32] ,\sum_reg_n_116_[32] ,\sum_reg_n_117_[32] ,\sum_reg_n_118_[32] ,\sum_reg_n_119_[32] ,\sum_reg_n_120_[32] ,\sum_reg_n_121_[32] ,\sum_reg_n_122_[32] ,\sum_reg_n_123_[32] ,\sum_reg_n_124_[32] ,\sum_reg_n_125_[32] ,\sum_reg_n_126_[32] ,\sum_reg_n_127_[32] ,\sum_reg_n_128_[32] ,\sum_reg_n_129_[32] ,\sum_reg_n_130_[32] ,\sum_reg_n_131_[32] ,\sum_reg_n_132_[32] ,\sum_reg_n_133_[32] ,\sum_reg_n_134_[32] ,\sum_reg_n_135_[32] ,\sum_reg_n_136_[32] ,\sum_reg_n_137_[32] ,\sum_reg_n_138_[32] ,\sum_reg_n_139_[32] ,\sum_reg_n_140_[32] ,\sum_reg_n_141_[32] ,\sum_reg_n_142_[32] ,\sum_reg_n_143_[32] ,\sum_reg_n_144_[32] ,\sum_reg_n_145_[32] ,\sum_reg_n_146_[32] ,\sum_reg_n_147_[32] ,\sum_reg_n_148_[32] ,\sum_reg_n_149_[32] ,\sum_reg_n_150_[32] ,\sum_reg_n_151_[32] ,\sum_reg_n_152_[32] ,\sum_reg_n_153_[32] }),
        .PCOUT({\sum_reg_n_106_[31] ,\sum_reg_n_107_[31] ,\sum_reg_n_108_[31] ,\sum_reg_n_109_[31] ,\sum_reg_n_110_[31] ,\sum_reg_n_111_[31] ,\sum_reg_n_112_[31] ,\sum_reg_n_113_[31] ,\sum_reg_n_114_[31] ,\sum_reg_n_115_[31] ,\sum_reg_n_116_[31] ,\sum_reg_n_117_[31] ,\sum_reg_n_118_[31] ,\sum_reg_n_119_[31] ,\sum_reg_n_120_[31] ,\sum_reg_n_121_[31] ,\sum_reg_n_122_[31] ,\sum_reg_n_123_[31] ,\sum_reg_n_124_[31] ,\sum_reg_n_125_[31] ,\sum_reg_n_126_[31] ,\sum_reg_n_127_[31] ,\sum_reg_n_128_[31] ,\sum_reg_n_129_[31] ,\sum_reg_n_130_[31] ,\sum_reg_n_131_[31] ,\sum_reg_n_132_[31] ,\sum_reg_n_133_[31] ,\sum_reg_n_134_[31] ,\sum_reg_n_135_[31] ,\sum_reg_n_136_[31] ,\sum_reg_n_137_[31] ,\sum_reg_n_138_[31] ,\sum_reg_n_139_[31] ,\sum_reg_n_140_[31] ,\sum_reg_n_141_[31] ,\sum_reg_n_142_[31] ,\sum_reg_n_143_[31] ,\sum_reg_n_144_[31] ,\sum_reg_n_145_[31] ,\sum_reg_n_146_[31] ,\sum_reg_n_147_[31] ,\sum_reg_n_148_[31] ,\sum_reg_n_149_[31] ,\sum_reg_n_150_[31] ,\sum_reg_n_151_[31] ,\sum_reg_n_152_[31] ,\sum_reg_n_153_[31] }),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[31]_UNDERFLOW_UNCONNECTED ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[32] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[32]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[32]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[32]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[32]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[32]_i_1_n_0 ),
        .CEP(\sum_reg[37]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[32]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[32]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[32]_P_UNCONNECTED [47:32],\sum_reg_n_74_[32] ,\sum_reg_n_75_[32] ,\sum_reg_n_76_[32] ,\sum_reg_n_77_[32] ,\sum_reg_n_78_[32] ,\sum_reg_n_79_[32] ,\sum_reg_n_80_[32] ,\sum_reg_n_81_[32] ,\sum_reg_n_82_[32] ,\sum_reg_n_83_[32] ,\sum_reg_n_84_[32] ,\sum_reg_n_85_[32] ,\sum_reg_n_86_[32] ,\sum_reg_n_87_[32] ,\sum_reg_n_88_[32] ,\sum_reg_n_89_[32] ,\sum_reg_n_90_[32] ,\sum_reg_n_91_[32] ,\sum_reg_n_92_[32] ,\sum_reg_n_93_[32] ,\sum_reg_n_94_[32] ,\sum_reg_n_95_[32] ,\sum_reg_n_96_[32] ,\sum_reg_n_97_[32] ,\sum_reg_n_98_[32] ,\sum_reg_n_99_[32] ,\sum_reg_n_100_[32] ,\sum_reg_n_101_[32] ,\sum_reg_n_102_[32] ,\sum_reg_n_103_[32] ,\sum_reg_n_104_[32] ,\sum_reg_n_105_[32] }),
        .PATTERNBDETECT(\NLW_sum_reg[32]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[32]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[33] ,\sum_reg_n_107_[33] ,\sum_reg_n_108_[33] ,\sum_reg_n_109_[33] ,\sum_reg_n_110_[33] ,\sum_reg_n_111_[33] ,\sum_reg_n_112_[33] ,\sum_reg_n_113_[33] ,\sum_reg_n_114_[33] ,\sum_reg_n_115_[33] ,\sum_reg_n_116_[33] ,\sum_reg_n_117_[33] ,\sum_reg_n_118_[33] ,\sum_reg_n_119_[33] ,\sum_reg_n_120_[33] ,\sum_reg_n_121_[33] ,\sum_reg_n_122_[33] ,\sum_reg_n_123_[33] ,\sum_reg_n_124_[33] ,\sum_reg_n_125_[33] ,\sum_reg_n_126_[33] ,\sum_reg_n_127_[33] ,\sum_reg_n_128_[33] ,\sum_reg_n_129_[33] ,\sum_reg_n_130_[33] ,\sum_reg_n_131_[33] ,\sum_reg_n_132_[33] ,\sum_reg_n_133_[33] ,\sum_reg_n_134_[33] ,\sum_reg_n_135_[33] ,\sum_reg_n_136_[33] ,\sum_reg_n_137_[33] ,\sum_reg_n_138_[33] ,\sum_reg_n_139_[33] ,\sum_reg_n_140_[33] ,\sum_reg_n_141_[33] ,\sum_reg_n_142_[33] ,\sum_reg_n_143_[33] ,\sum_reg_n_144_[33] ,\sum_reg_n_145_[33] ,\sum_reg_n_146_[33] ,\sum_reg_n_147_[33] ,\sum_reg_n_148_[33] ,\sum_reg_n_149_[33] ,\sum_reg_n_150_[33] ,\sum_reg_n_151_[33] ,\sum_reg_n_152_[33] ,\sum_reg_n_153_[33] }),
        .PCOUT({\sum_reg_n_106_[32] ,\sum_reg_n_107_[32] ,\sum_reg_n_108_[32] ,\sum_reg_n_109_[32] ,\sum_reg_n_110_[32] ,\sum_reg_n_111_[32] ,\sum_reg_n_112_[32] ,\sum_reg_n_113_[32] ,\sum_reg_n_114_[32] ,\sum_reg_n_115_[32] ,\sum_reg_n_116_[32] ,\sum_reg_n_117_[32] ,\sum_reg_n_118_[32] ,\sum_reg_n_119_[32] ,\sum_reg_n_120_[32] ,\sum_reg_n_121_[32] ,\sum_reg_n_122_[32] ,\sum_reg_n_123_[32] ,\sum_reg_n_124_[32] ,\sum_reg_n_125_[32] ,\sum_reg_n_126_[32] ,\sum_reg_n_127_[32] ,\sum_reg_n_128_[32] ,\sum_reg_n_129_[32] ,\sum_reg_n_130_[32] ,\sum_reg_n_131_[32] ,\sum_reg_n_132_[32] ,\sum_reg_n_133_[32] ,\sum_reg_n_134_[32] ,\sum_reg_n_135_[32] ,\sum_reg_n_136_[32] ,\sum_reg_n_137_[32] ,\sum_reg_n_138_[32] ,\sum_reg_n_139_[32] ,\sum_reg_n_140_[32] ,\sum_reg_n_141_[32] ,\sum_reg_n_142_[32] ,\sum_reg_n_143_[32] ,\sum_reg_n_144_[32] ,\sum_reg_n_145_[32] ,\sum_reg_n_146_[32] ,\sum_reg_n_147_[32] ,\sum_reg_n_148_[32] ,\sum_reg_n_149_[32] ,\sum_reg_n_150_[32] ,\sum_reg_n_151_[32] ,\sum_reg_n_152_[32] ,\sum_reg_n_153_[32] }),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[32]_UNDERFLOW_UNCONNECTED ));
  LUT2 #(
    .INIT(4'h2)) 
    \sum_reg[32]_i_1 
       (.I0(din_rdy),
        .I1(din_rdy_d),
        .O(\sum_reg[32]_i_1_n_0 ));
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[33] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[33]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1,1'b0,1'b0,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[33]_BCOUT_UNCONNECTED [17:0]),
        .C({\sum_reg_n_74_[35] ,\sum_reg_n_74_[35] ,\sum_reg_n_74_[35] ,\sum_reg_n_74_[35] ,\sum_reg_n_74_[35] ,\sum_reg_n_74_[35] ,\sum_reg_n_74_[35] ,\sum_reg_n_74_[35] ,\sum_reg_n_74_[35] ,\sum_reg_n_74_[35] ,\sum_reg_n_74_[35] ,\sum_reg_n_74_[35] ,\sum_reg_n_74_[35] ,\sum_reg_n_74_[35] ,\sum_reg_n_74_[35] ,\sum_reg_n_74_[35] ,\sum_reg_n_74_[35] ,\sum_reg_n_75_[35] ,\sum_reg_n_76_[35] ,\sum_reg_n_77_[35] ,\sum_reg_n_78_[35] ,\sum_reg_n_79_[35] ,\sum_reg_n_80_[35] ,\sum_reg_n_81_[35] ,\sum_reg_n_82_[35] ,\sum_reg_n_83_[35] ,\sum_reg_n_84_[35] ,\sum_reg_n_85_[35] ,\sum_reg_n_86_[35] ,\sum_reg_n_87_[35] ,\sum_reg_n_88_[35] ,\sum_reg_n_89_[35] ,\sum_reg_n_90_[35] ,\sum_reg_n_91_[35] ,\sum_reg_n_92_[35] ,\sum_reg_n_93_[35] ,\sum_reg_n_94_[35] ,\sum_reg_n_95_[35] ,\sum_reg_n_96_[35] ,\sum_reg_n_97_[35] ,\sum_reg_n_98_[35] ,\sum_reg_n_99_[35] ,\sum_reg_n_100_[35] ,\sum_reg_n_101_[35] ,\sum_reg_n_102_[35] ,\sum_reg_n_103_[35] ,\sum_reg_n_104_[35] ,\sum_reg_n_105_[35] }),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[33]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[33]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(\sum_reg[37]_i_1_n_0 ),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[37]_i_1_n_0 ),
        .CEP(\sum_reg[37]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[33]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[33]_OVERFLOW_UNCONNECTED ),
        .P(\NLW_sum_reg[33]_P_UNCONNECTED [47:0]),
        .PATTERNBDETECT(\NLW_sum_reg[33]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[33]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT({\sum_reg_n_106_[33] ,\sum_reg_n_107_[33] ,\sum_reg_n_108_[33] ,\sum_reg_n_109_[33] ,\sum_reg_n_110_[33] ,\sum_reg_n_111_[33] ,\sum_reg_n_112_[33] ,\sum_reg_n_113_[33] ,\sum_reg_n_114_[33] ,\sum_reg_n_115_[33] ,\sum_reg_n_116_[33] ,\sum_reg_n_117_[33] ,\sum_reg_n_118_[33] ,\sum_reg_n_119_[33] ,\sum_reg_n_120_[33] ,\sum_reg_n_121_[33] ,\sum_reg_n_122_[33] ,\sum_reg_n_123_[33] ,\sum_reg_n_124_[33] ,\sum_reg_n_125_[33] ,\sum_reg_n_126_[33] ,\sum_reg_n_127_[33] ,\sum_reg_n_128_[33] ,\sum_reg_n_129_[33] ,\sum_reg_n_130_[33] ,\sum_reg_n_131_[33] ,\sum_reg_n_132_[33] ,\sum_reg_n_133_[33] ,\sum_reg_n_134_[33] ,\sum_reg_n_135_[33] ,\sum_reg_n_136_[33] ,\sum_reg_n_137_[33] ,\sum_reg_n_138_[33] ,\sum_reg_n_139_[33] ,\sum_reg_n_140_[33] ,\sum_reg_n_141_[33] ,\sum_reg_n_142_[33] ,\sum_reg_n_143_[33] ,\sum_reg_n_144_[33] ,\sum_reg_n_145_[33] ,\sum_reg_n_146_[33] ,\sum_reg_n_147_[33] ,\sum_reg_n_148_[33] ,\sum_reg_n_149_[33] ,\sum_reg_n_150_[33] ,\sum_reg_n_151_[33] ,\sum_reg_n_152_[33] ,\sum_reg_n_153_[33] }),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(RSTM),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[33]_UNDERFLOW_UNCONNECTED ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[35] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[35]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b0,1'b1,1'b1,1'b1,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[35]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[35]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[35]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[37]_i_1_n_0 ),
        .CEP(\sum_reg[37]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[35]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[35]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[35]_P_UNCONNECTED [47:32],\sum_reg_n_74_[35] ,\sum_reg_n_75_[35] ,\sum_reg_n_76_[35] ,\sum_reg_n_77_[35] ,\sum_reg_n_78_[35] ,\sum_reg_n_79_[35] ,\sum_reg_n_80_[35] ,\sum_reg_n_81_[35] ,\sum_reg_n_82_[35] ,\sum_reg_n_83_[35] ,\sum_reg_n_84_[35] ,\sum_reg_n_85_[35] ,\sum_reg_n_86_[35] ,\sum_reg_n_87_[35] ,\sum_reg_n_88_[35] ,\sum_reg_n_89_[35] ,\sum_reg_n_90_[35] ,\sum_reg_n_91_[35] ,\sum_reg_n_92_[35] ,\sum_reg_n_93_[35] ,\sum_reg_n_94_[35] ,\sum_reg_n_95_[35] ,\sum_reg_n_96_[35] ,\sum_reg_n_97_[35] ,\sum_reg_n_98_[35] ,\sum_reg_n_99_[35] ,\sum_reg_n_100_[35] ,\sum_reg_n_101_[35] ,\sum_reg_n_102_[35] ,\sum_reg_n_103_[35] ,\sum_reg_n_104_[35] ,\sum_reg_n_105_[35] }),
        .PATTERNBDETECT(\NLW_sum_reg[35]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[35]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[36] ,\sum_reg_n_107_[36] ,\sum_reg_n_108_[36] ,\sum_reg_n_109_[36] ,\sum_reg_n_110_[36] ,\sum_reg_n_111_[36] ,\sum_reg_n_112_[36] ,\sum_reg_n_113_[36] ,\sum_reg_n_114_[36] ,\sum_reg_n_115_[36] ,\sum_reg_n_116_[36] ,\sum_reg_n_117_[36] ,\sum_reg_n_118_[36] ,\sum_reg_n_119_[36] ,\sum_reg_n_120_[36] ,\sum_reg_n_121_[36] ,\sum_reg_n_122_[36] ,\sum_reg_n_123_[36] ,\sum_reg_n_124_[36] ,\sum_reg_n_125_[36] ,\sum_reg_n_126_[36] ,\sum_reg_n_127_[36] ,\sum_reg_n_128_[36] ,\sum_reg_n_129_[36] ,\sum_reg_n_130_[36] ,\sum_reg_n_131_[36] ,\sum_reg_n_132_[36] ,\sum_reg_n_133_[36] ,\sum_reg_n_134_[36] ,\sum_reg_n_135_[36] ,\sum_reg_n_136_[36] ,\sum_reg_n_137_[36] ,\sum_reg_n_138_[36] ,\sum_reg_n_139_[36] ,\sum_reg_n_140_[36] ,\sum_reg_n_141_[36] ,\sum_reg_n_142_[36] ,\sum_reg_n_143_[36] ,\sum_reg_n_144_[36] ,\sum_reg_n_145_[36] ,\sum_reg_n_146_[36] ,\sum_reg_n_147_[36] ,\sum_reg_n_148_[36] ,\sum_reg_n_149_[36] ,\sum_reg_n_150_[36] ,\sum_reg_n_151_[36] ,\sum_reg_n_152_[36] ,\sum_reg_n_153_[36] }),
        .PCOUT(\NLW_sum_reg[35]_PCOUT_UNCONNECTED [47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[35]_UNDERFLOW_UNCONNECTED ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[36] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[36]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[36]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[36]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[36]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[37]_i_1_n_0 ),
        .CEP(\sum_reg[37]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[36]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[36]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[36]_P_UNCONNECTED [47:32],\sum_reg_n_74_[36] ,\sum_reg_n_75_[36] ,\sum_reg_n_76_[36] ,\sum_reg_n_77_[36] ,\sum_reg_n_78_[36] ,\sum_reg_n_79_[36] ,\sum_reg_n_80_[36] ,\sum_reg_n_81_[36] ,\sum_reg_n_82_[36] ,\sum_reg_n_83_[36] ,\sum_reg_n_84_[36] ,\sum_reg_n_85_[36] ,\sum_reg_n_86_[36] ,\sum_reg_n_87_[36] ,\sum_reg_n_88_[36] ,\sum_reg_n_89_[36] ,\sum_reg_n_90_[36] ,\sum_reg_n_91_[36] ,\sum_reg_n_92_[36] ,\sum_reg_n_93_[36] ,\sum_reg_n_94_[36] ,\sum_reg_n_95_[36] ,\sum_reg_n_96_[36] ,\sum_reg_n_97_[36] ,\sum_reg_n_98_[36] ,\sum_reg_n_99_[36] ,\sum_reg_n_100_[36] ,\sum_reg_n_101_[36] ,\sum_reg_n_102_[36] ,\sum_reg_n_103_[36] ,\sum_reg_n_104_[36] ,\sum_reg_n_105_[36] }),
        .PATTERNBDETECT(\NLW_sum_reg[36]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[36]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[37] ,\sum_reg_n_107_[37] ,\sum_reg_n_108_[37] ,\sum_reg_n_109_[37] ,\sum_reg_n_110_[37] ,\sum_reg_n_111_[37] ,\sum_reg_n_112_[37] ,\sum_reg_n_113_[37] ,\sum_reg_n_114_[37] ,\sum_reg_n_115_[37] ,\sum_reg_n_116_[37] ,\sum_reg_n_117_[37] ,\sum_reg_n_118_[37] ,\sum_reg_n_119_[37] ,\sum_reg_n_120_[37] ,\sum_reg_n_121_[37] ,\sum_reg_n_122_[37] ,\sum_reg_n_123_[37] ,\sum_reg_n_124_[37] ,\sum_reg_n_125_[37] ,\sum_reg_n_126_[37] ,\sum_reg_n_127_[37] ,\sum_reg_n_128_[37] ,\sum_reg_n_129_[37] ,\sum_reg_n_130_[37] ,\sum_reg_n_131_[37] ,\sum_reg_n_132_[37] ,\sum_reg_n_133_[37] ,\sum_reg_n_134_[37] ,\sum_reg_n_135_[37] ,\sum_reg_n_136_[37] ,\sum_reg_n_137_[37] ,\sum_reg_n_138_[37] ,\sum_reg_n_139_[37] ,\sum_reg_n_140_[37] ,\sum_reg_n_141_[37] ,\sum_reg_n_142_[37] ,\sum_reg_n_143_[37] ,\sum_reg_n_144_[37] ,\sum_reg_n_145_[37] ,\sum_reg_n_146_[37] ,\sum_reg_n_147_[37] ,\sum_reg_n_148_[37] ,\sum_reg_n_149_[37] ,\sum_reg_n_150_[37] ,\sum_reg_n_151_[37] ,\sum_reg_n_152_[37] ,\sum_reg_n_153_[37] }),
        .PCOUT({\sum_reg_n_106_[36] ,\sum_reg_n_107_[36] ,\sum_reg_n_108_[36] ,\sum_reg_n_109_[36] ,\sum_reg_n_110_[36] ,\sum_reg_n_111_[36] ,\sum_reg_n_112_[36] ,\sum_reg_n_113_[36] ,\sum_reg_n_114_[36] ,\sum_reg_n_115_[36] ,\sum_reg_n_116_[36] ,\sum_reg_n_117_[36] ,\sum_reg_n_118_[36] ,\sum_reg_n_119_[36] ,\sum_reg_n_120_[36] ,\sum_reg_n_121_[36] ,\sum_reg_n_122_[36] ,\sum_reg_n_123_[36] ,\sum_reg_n_124_[36] ,\sum_reg_n_125_[36] ,\sum_reg_n_126_[36] ,\sum_reg_n_127_[36] ,\sum_reg_n_128_[36] ,\sum_reg_n_129_[36] ,\sum_reg_n_130_[36] ,\sum_reg_n_131_[36] ,\sum_reg_n_132_[36] ,\sum_reg_n_133_[36] ,\sum_reg_n_134_[36] ,\sum_reg_n_135_[36] ,\sum_reg_n_136_[36] ,\sum_reg_n_137_[36] ,\sum_reg_n_138_[36] ,\sum_reg_n_139_[36] ,\sum_reg_n_140_[36] ,\sum_reg_n_141_[36] ,\sum_reg_n_142_[36] ,\sum_reg_n_143_[36] ,\sum_reg_n_144_[36] ,\sum_reg_n_145_[36] ,\sum_reg_n_146_[36] ,\sum_reg_n_147_[36] ,\sum_reg_n_148_[36] ,\sum_reg_n_149_[36] ,\sum_reg_n_150_[36] ,\sum_reg_n_151_[36] ,\sum_reg_n_152_[36] ,\sum_reg_n_153_[36] }),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[36]_UNDERFLOW_UNCONNECTED ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[37] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[37]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b1,1'b0,1'b1,1'b1,1'b0,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[37]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[37]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[37]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[37]_i_1_n_0 ),
        .CEP(\sum_reg[37]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[37]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[37]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[37]_P_UNCONNECTED [47:32],\sum_reg_n_74_[37] ,\sum_reg_n_75_[37] ,\sum_reg_n_76_[37] ,\sum_reg_n_77_[37] ,\sum_reg_n_78_[37] ,\sum_reg_n_79_[37] ,\sum_reg_n_80_[37] ,\sum_reg_n_81_[37] ,\sum_reg_n_82_[37] ,\sum_reg_n_83_[37] ,\sum_reg_n_84_[37] ,\sum_reg_n_85_[37] ,\sum_reg_n_86_[37] ,\sum_reg_n_87_[37] ,\sum_reg_n_88_[37] ,\sum_reg_n_89_[37] ,\sum_reg_n_90_[37] ,\sum_reg_n_91_[37] ,\sum_reg_n_92_[37] ,\sum_reg_n_93_[37] ,\sum_reg_n_94_[37] ,\sum_reg_n_95_[37] ,\sum_reg_n_96_[37] ,\sum_reg_n_97_[37] ,\sum_reg_n_98_[37] ,\sum_reg_n_99_[37] ,\sum_reg_n_100_[37] ,\sum_reg_n_101_[37] ,\sum_reg_n_102_[37] ,\sum_reg_n_103_[37] ,\sum_reg_n_104_[37] ,\sum_reg_n_105_[37] }),
        .PATTERNBDETECT(\NLW_sum_reg[37]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[37]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[38] ,\sum_reg_n_107_[38] ,\sum_reg_n_108_[38] ,\sum_reg_n_109_[38] ,\sum_reg_n_110_[38] ,\sum_reg_n_111_[38] ,\sum_reg_n_112_[38] ,\sum_reg_n_113_[38] ,\sum_reg_n_114_[38] ,\sum_reg_n_115_[38] ,\sum_reg_n_116_[38] ,\sum_reg_n_117_[38] ,\sum_reg_n_118_[38] ,\sum_reg_n_119_[38] ,\sum_reg_n_120_[38] ,\sum_reg_n_121_[38] ,\sum_reg_n_122_[38] ,\sum_reg_n_123_[38] ,\sum_reg_n_124_[38] ,\sum_reg_n_125_[38] ,\sum_reg_n_126_[38] ,\sum_reg_n_127_[38] ,\sum_reg_n_128_[38] ,\sum_reg_n_129_[38] ,\sum_reg_n_130_[38] ,\sum_reg_n_131_[38] ,\sum_reg_n_132_[38] ,\sum_reg_n_133_[38] ,\sum_reg_n_134_[38] ,\sum_reg_n_135_[38] ,\sum_reg_n_136_[38] ,\sum_reg_n_137_[38] ,\sum_reg_n_138_[38] ,\sum_reg_n_139_[38] ,\sum_reg_n_140_[38] ,\sum_reg_n_141_[38] ,\sum_reg_n_142_[38] ,\sum_reg_n_143_[38] ,\sum_reg_n_144_[38] ,\sum_reg_n_145_[38] ,\sum_reg_n_146_[38] ,\sum_reg_n_147_[38] ,\sum_reg_n_148_[38] ,\sum_reg_n_149_[38] ,\sum_reg_n_150_[38] ,\sum_reg_n_151_[38] ,\sum_reg_n_152_[38] ,\sum_reg_n_153_[38] }),
        .PCOUT({\sum_reg_n_106_[37] ,\sum_reg_n_107_[37] ,\sum_reg_n_108_[37] ,\sum_reg_n_109_[37] ,\sum_reg_n_110_[37] ,\sum_reg_n_111_[37] ,\sum_reg_n_112_[37] ,\sum_reg_n_113_[37] ,\sum_reg_n_114_[37] ,\sum_reg_n_115_[37] ,\sum_reg_n_116_[37] ,\sum_reg_n_117_[37] ,\sum_reg_n_118_[37] ,\sum_reg_n_119_[37] ,\sum_reg_n_120_[37] ,\sum_reg_n_121_[37] ,\sum_reg_n_122_[37] ,\sum_reg_n_123_[37] ,\sum_reg_n_124_[37] ,\sum_reg_n_125_[37] ,\sum_reg_n_126_[37] ,\sum_reg_n_127_[37] ,\sum_reg_n_128_[37] ,\sum_reg_n_129_[37] ,\sum_reg_n_130_[37] ,\sum_reg_n_131_[37] ,\sum_reg_n_132_[37] ,\sum_reg_n_133_[37] ,\sum_reg_n_134_[37] ,\sum_reg_n_135_[37] ,\sum_reg_n_136_[37] ,\sum_reg_n_137_[37] ,\sum_reg_n_138_[37] ,\sum_reg_n_139_[37] ,\sum_reg_n_140_[37] ,\sum_reg_n_141_[37] ,\sum_reg_n_142_[37] ,\sum_reg_n_143_[37] ,\sum_reg_n_144_[37] ,\sum_reg_n_145_[37] ,\sum_reg_n_146_[37] ,\sum_reg_n_147_[37] ,\sum_reg_n_148_[37] ,\sum_reg_n_149_[37] ,\sum_reg_n_150_[37] ,\sum_reg_n_151_[37] ,\sum_reg_n_152_[37] ,\sum_reg_n_153_[37] }),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[37]_UNDERFLOW_UNCONNECTED ));
  LUT2 #(
    .INIT(4'h2)) 
    \sum_reg[37]_i_1 
       (.I0(din_rdy),
        .I1(din_rdy_d),
        .O(\sum_reg[37]_i_1_n_0 ));
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[38] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[38]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b1,1'b1,1'b0,1'b0,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[38]_BCOUT_UNCONNECTED [17:0]),
        .C({\sum_reg_n_74_[40] ,\sum_reg_n_74_[40] ,\sum_reg_n_74_[40] ,\sum_reg_n_74_[40] ,\sum_reg_n_74_[40] ,\sum_reg_n_74_[40] ,\sum_reg_n_74_[40] ,\sum_reg_n_74_[40] ,\sum_reg_n_74_[40] ,\sum_reg_n_74_[40] ,\sum_reg_n_74_[40] ,\sum_reg_n_74_[40] ,\sum_reg_n_74_[40] ,\sum_reg_n_74_[40] ,\sum_reg_n_74_[40] ,\sum_reg_n_74_[40] ,\sum_reg_n_74_[40] ,\sum_reg_n_75_[40] ,\sum_reg_n_76_[40] ,\sum_reg_n_77_[40] ,\sum_reg_n_78_[40] ,\sum_reg_n_79_[40] ,\sum_reg_n_80_[40] ,\sum_reg_n_81_[40] ,\sum_reg_n_82_[40] ,\sum_reg_n_83_[40] ,\sum_reg_n_84_[40] ,\sum_reg_n_85_[40] ,\sum_reg_n_86_[40] ,\sum_reg_n_87_[40] ,\sum_reg_n_88_[40] ,\sum_reg_n_89_[40] ,\sum_reg_n_90_[40] ,\sum_reg_n_91_[40] ,\sum_reg_n_92_[40] ,\sum_reg_n_93_[40] ,\sum_reg_n_94_[40] ,\sum_reg_n_95_[40] ,\sum_reg_n_96_[40] ,\sum_reg_n_97_[40] ,\sum_reg_n_98_[40] ,\sum_reg_n_99_[40] ,\sum_reg_n_100_[40] ,\sum_reg_n_101_[40] ,\sum_reg_n_102_[40] ,\sum_reg_n_103_[40] ,\sum_reg_n_104_[40] ,\sum_reg_n_105_[40] }),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[38]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[38]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(\sum_reg[43]_i_1_n_0 ),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[43]_i_1_n_0 ),
        .CEP(\sum_reg[43]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[38]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[38]_OVERFLOW_UNCONNECTED ),
        .P(\NLW_sum_reg[38]_P_UNCONNECTED [47:0]),
        .PATTERNBDETECT(\NLW_sum_reg[38]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[38]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT({\sum_reg_n_106_[38] ,\sum_reg_n_107_[38] ,\sum_reg_n_108_[38] ,\sum_reg_n_109_[38] ,\sum_reg_n_110_[38] ,\sum_reg_n_111_[38] ,\sum_reg_n_112_[38] ,\sum_reg_n_113_[38] ,\sum_reg_n_114_[38] ,\sum_reg_n_115_[38] ,\sum_reg_n_116_[38] ,\sum_reg_n_117_[38] ,\sum_reg_n_118_[38] ,\sum_reg_n_119_[38] ,\sum_reg_n_120_[38] ,\sum_reg_n_121_[38] ,\sum_reg_n_122_[38] ,\sum_reg_n_123_[38] ,\sum_reg_n_124_[38] ,\sum_reg_n_125_[38] ,\sum_reg_n_126_[38] ,\sum_reg_n_127_[38] ,\sum_reg_n_128_[38] ,\sum_reg_n_129_[38] ,\sum_reg_n_130_[38] ,\sum_reg_n_131_[38] ,\sum_reg_n_132_[38] ,\sum_reg_n_133_[38] ,\sum_reg_n_134_[38] ,\sum_reg_n_135_[38] ,\sum_reg_n_136_[38] ,\sum_reg_n_137_[38] ,\sum_reg_n_138_[38] ,\sum_reg_n_139_[38] ,\sum_reg_n_140_[38] ,\sum_reg_n_141_[38] ,\sum_reg_n_142_[38] ,\sum_reg_n_143_[38] ,\sum_reg_n_144_[38] ,\sum_reg_n_145_[38] ,\sum_reg_n_146_[38] ,\sum_reg_n_147_[38] ,\sum_reg_n_148_[38] ,\sum_reg_n_149_[38] ,\sum_reg_n_150_[38] ,\sum_reg_n_151_[38] ,\sum_reg_n_152_[38] ,\sum_reg_n_153_[38] }),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(RSTM),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[38]_UNDERFLOW_UNCONNECTED ));
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[3] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[3]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b0,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[3]_BCOUT_UNCONNECTED [17:0]),
        .C({\sum_reg_n_74_[5] ,\sum_reg_n_74_[5] ,\sum_reg_n_74_[5] ,\sum_reg_n_74_[5] ,\sum_reg_n_74_[5] ,\sum_reg_n_74_[5] ,\sum_reg_n_74_[5] ,\sum_reg_n_74_[5] ,\sum_reg_n_74_[5] ,\sum_reg_n_74_[5] ,\sum_reg_n_74_[5] ,\sum_reg_n_74_[5] ,\sum_reg_n_74_[5] ,\sum_reg_n_74_[5] ,\sum_reg_n_74_[5] ,\sum_reg_n_74_[5] ,\sum_reg_n_74_[5] ,\sum_reg_n_75_[5] ,\sum_reg_n_76_[5] ,\sum_reg_n_77_[5] ,\sum_reg_n_78_[5] ,\sum_reg_n_79_[5] ,\sum_reg_n_80_[5] ,\sum_reg_n_81_[5] ,\sum_reg_n_82_[5] ,\sum_reg_n_83_[5] ,\sum_reg_n_84_[5] ,\sum_reg_n_85_[5] ,\sum_reg_n_86_[5] ,\sum_reg_n_87_[5] ,\sum_reg_n_88_[5] ,\sum_reg_n_89_[5] ,\sum_reg_n_90_[5] ,\sum_reg_n_91_[5] ,\sum_reg_n_92_[5] ,\sum_reg_n_93_[5] ,\sum_reg_n_94_[5] ,\sum_reg_n_95_[5] ,\sum_reg_n_96_[5] ,\sum_reg_n_97_[5] ,\sum_reg_n_98_[5] ,\sum_reg_n_99_[5] ,\sum_reg_n_100_[5] ,\sum_reg_n_101_[5] ,\sum_reg_n_102_[5] ,\sum_reg_n_103_[5] ,\sum_reg_n_104_[5] ,\sum_reg_n_105_[5] }),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[3]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[3]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(\sum_reg[5]_i_1_n_0 ),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[5]_i_1_n_0 ),
        .CEP(\sum_reg[5]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[3]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[3]_OVERFLOW_UNCONNECTED ),
        .P(\NLW_sum_reg[3]_P_UNCONNECTED [47:0]),
        .PATTERNBDETECT(\NLW_sum_reg[3]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[3]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT({\sum_reg_n_106_[3] ,\sum_reg_n_107_[3] ,\sum_reg_n_108_[3] ,\sum_reg_n_109_[3] ,\sum_reg_n_110_[3] ,\sum_reg_n_111_[3] ,\sum_reg_n_112_[3] ,\sum_reg_n_113_[3] ,\sum_reg_n_114_[3] ,\sum_reg_n_115_[3] ,\sum_reg_n_116_[3] ,\sum_reg_n_117_[3] ,\sum_reg_n_118_[3] ,\sum_reg_n_119_[3] ,\sum_reg_n_120_[3] ,\sum_reg_n_121_[3] ,\sum_reg_n_122_[3] ,\sum_reg_n_123_[3] ,\sum_reg_n_124_[3] ,\sum_reg_n_125_[3] ,\sum_reg_n_126_[3] ,\sum_reg_n_127_[3] ,\sum_reg_n_128_[3] ,\sum_reg_n_129_[3] ,\sum_reg_n_130_[3] ,\sum_reg_n_131_[3] ,\sum_reg_n_132_[3] ,\sum_reg_n_133_[3] ,\sum_reg_n_134_[3] ,\sum_reg_n_135_[3] ,\sum_reg_n_136_[3] ,\sum_reg_n_137_[3] ,\sum_reg_n_138_[3] ,\sum_reg_n_139_[3] ,\sum_reg_n_140_[3] ,\sum_reg_n_141_[3] ,\sum_reg_n_142_[3] ,\sum_reg_n_143_[3] ,\sum_reg_n_144_[3] ,\sum_reg_n_145_[3] ,\sum_reg_n_146_[3] ,\sum_reg_n_147_[3] ,\sum_reg_n_148_[3] ,\sum_reg_n_149_[3] ,\sum_reg_n_150_[3] ,\sum_reg_n_151_[3] ,\sum_reg_n_152_[3] ,\sum_reg_n_153_[3] }),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(RSTM),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[3]_UNDERFLOW_UNCONNECTED ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[40] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[40]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[40]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[40]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[40]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[43]_i_1_n_0 ),
        .CEP(\sum_reg[43]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[40]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[40]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[40]_P_UNCONNECTED [47:32],\sum_reg_n_74_[40] ,\sum_reg_n_75_[40] ,\sum_reg_n_76_[40] ,\sum_reg_n_77_[40] ,\sum_reg_n_78_[40] ,\sum_reg_n_79_[40] ,\sum_reg_n_80_[40] ,\sum_reg_n_81_[40] ,\sum_reg_n_82_[40] ,\sum_reg_n_83_[40] ,\sum_reg_n_84_[40] ,\sum_reg_n_85_[40] ,\sum_reg_n_86_[40] ,\sum_reg_n_87_[40] ,\sum_reg_n_88_[40] ,\sum_reg_n_89_[40] ,\sum_reg_n_90_[40] ,\sum_reg_n_91_[40] ,\sum_reg_n_92_[40] ,\sum_reg_n_93_[40] ,\sum_reg_n_94_[40] ,\sum_reg_n_95_[40] ,\sum_reg_n_96_[40] ,\sum_reg_n_97_[40] ,\sum_reg_n_98_[40] ,\sum_reg_n_99_[40] ,\sum_reg_n_100_[40] ,\sum_reg_n_101_[40] ,\sum_reg_n_102_[40] ,\sum_reg_n_103_[40] ,\sum_reg_n_104_[40] ,\sum_reg_n_105_[40] }),
        .PATTERNBDETECT(\NLW_sum_reg[40]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[40]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[41] ,\sum_reg_n_107_[41] ,\sum_reg_n_108_[41] ,\sum_reg_n_109_[41] ,\sum_reg_n_110_[41] ,\sum_reg_n_111_[41] ,\sum_reg_n_112_[41] ,\sum_reg_n_113_[41] ,\sum_reg_n_114_[41] ,\sum_reg_n_115_[41] ,\sum_reg_n_116_[41] ,\sum_reg_n_117_[41] ,\sum_reg_n_118_[41] ,\sum_reg_n_119_[41] ,\sum_reg_n_120_[41] ,\sum_reg_n_121_[41] ,\sum_reg_n_122_[41] ,\sum_reg_n_123_[41] ,\sum_reg_n_124_[41] ,\sum_reg_n_125_[41] ,\sum_reg_n_126_[41] ,\sum_reg_n_127_[41] ,\sum_reg_n_128_[41] ,\sum_reg_n_129_[41] ,\sum_reg_n_130_[41] ,\sum_reg_n_131_[41] ,\sum_reg_n_132_[41] ,\sum_reg_n_133_[41] ,\sum_reg_n_134_[41] ,\sum_reg_n_135_[41] ,\sum_reg_n_136_[41] ,\sum_reg_n_137_[41] ,\sum_reg_n_138_[41] ,\sum_reg_n_139_[41] ,\sum_reg_n_140_[41] ,\sum_reg_n_141_[41] ,\sum_reg_n_142_[41] ,\sum_reg_n_143_[41] ,\sum_reg_n_144_[41] ,\sum_reg_n_145_[41] ,\sum_reg_n_146_[41] ,\sum_reg_n_147_[41] ,\sum_reg_n_148_[41] ,\sum_reg_n_149_[41] ,\sum_reg_n_150_[41] ,\sum_reg_n_151_[41] ,\sum_reg_n_152_[41] ,\sum_reg_n_153_[41] }),
        .PCOUT(\NLW_sum_reg[40]_PCOUT_UNCONNECTED [47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[40]_UNDERFLOW_UNCONNECTED ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[41] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[41]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b0,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[41]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[41]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[41]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[43]_i_1_n_0 ),
        .CEP(\sum_reg[43]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[41]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[41]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[41]_P_UNCONNECTED [47:32],\sum_reg_n_74_[41] ,\sum_reg_n_75_[41] ,\sum_reg_n_76_[41] ,\sum_reg_n_77_[41] ,\sum_reg_n_78_[41] ,\sum_reg_n_79_[41] ,\sum_reg_n_80_[41] ,\sum_reg_n_81_[41] ,\sum_reg_n_82_[41] ,\sum_reg_n_83_[41] ,\sum_reg_n_84_[41] ,\sum_reg_n_85_[41] ,\sum_reg_n_86_[41] ,\sum_reg_n_87_[41] ,\sum_reg_n_88_[41] ,\sum_reg_n_89_[41] ,\sum_reg_n_90_[41] ,\sum_reg_n_91_[41] ,\sum_reg_n_92_[41] ,\sum_reg_n_93_[41] ,\sum_reg_n_94_[41] ,\sum_reg_n_95_[41] ,\sum_reg_n_96_[41] ,\sum_reg_n_97_[41] ,\sum_reg_n_98_[41] ,\sum_reg_n_99_[41] ,\sum_reg_n_100_[41] ,\sum_reg_n_101_[41] ,\sum_reg_n_102_[41] ,\sum_reg_n_103_[41] ,\sum_reg_n_104_[41] ,\sum_reg_n_105_[41] }),
        .PATTERNBDETECT(\NLW_sum_reg[41]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[41]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[42] ,\sum_reg_n_107_[42] ,\sum_reg_n_108_[42] ,\sum_reg_n_109_[42] ,\sum_reg_n_110_[42] ,\sum_reg_n_111_[42] ,\sum_reg_n_112_[42] ,\sum_reg_n_113_[42] ,\sum_reg_n_114_[42] ,\sum_reg_n_115_[42] ,\sum_reg_n_116_[42] ,\sum_reg_n_117_[42] ,\sum_reg_n_118_[42] ,\sum_reg_n_119_[42] ,\sum_reg_n_120_[42] ,\sum_reg_n_121_[42] ,\sum_reg_n_122_[42] ,\sum_reg_n_123_[42] ,\sum_reg_n_124_[42] ,\sum_reg_n_125_[42] ,\sum_reg_n_126_[42] ,\sum_reg_n_127_[42] ,\sum_reg_n_128_[42] ,\sum_reg_n_129_[42] ,\sum_reg_n_130_[42] ,\sum_reg_n_131_[42] ,\sum_reg_n_132_[42] ,\sum_reg_n_133_[42] ,\sum_reg_n_134_[42] ,\sum_reg_n_135_[42] ,\sum_reg_n_136_[42] ,\sum_reg_n_137_[42] ,\sum_reg_n_138_[42] ,\sum_reg_n_139_[42] ,\sum_reg_n_140_[42] ,\sum_reg_n_141_[42] ,\sum_reg_n_142_[42] ,\sum_reg_n_143_[42] ,\sum_reg_n_144_[42] ,\sum_reg_n_145_[42] ,\sum_reg_n_146_[42] ,\sum_reg_n_147_[42] ,\sum_reg_n_148_[42] ,\sum_reg_n_149_[42] ,\sum_reg_n_150_[42] ,\sum_reg_n_151_[42] ,\sum_reg_n_152_[42] ,\sum_reg_n_153_[42] }),
        .PCOUT({\sum_reg_n_106_[41] ,\sum_reg_n_107_[41] ,\sum_reg_n_108_[41] ,\sum_reg_n_109_[41] ,\sum_reg_n_110_[41] ,\sum_reg_n_111_[41] ,\sum_reg_n_112_[41] ,\sum_reg_n_113_[41] ,\sum_reg_n_114_[41] ,\sum_reg_n_115_[41] ,\sum_reg_n_116_[41] ,\sum_reg_n_117_[41] ,\sum_reg_n_118_[41] ,\sum_reg_n_119_[41] ,\sum_reg_n_120_[41] ,\sum_reg_n_121_[41] ,\sum_reg_n_122_[41] ,\sum_reg_n_123_[41] ,\sum_reg_n_124_[41] ,\sum_reg_n_125_[41] ,\sum_reg_n_126_[41] ,\sum_reg_n_127_[41] ,\sum_reg_n_128_[41] ,\sum_reg_n_129_[41] ,\sum_reg_n_130_[41] ,\sum_reg_n_131_[41] ,\sum_reg_n_132_[41] ,\sum_reg_n_133_[41] ,\sum_reg_n_134_[41] ,\sum_reg_n_135_[41] ,\sum_reg_n_136_[41] ,\sum_reg_n_137_[41] ,\sum_reg_n_138_[41] ,\sum_reg_n_139_[41] ,\sum_reg_n_140_[41] ,\sum_reg_n_141_[41] ,\sum_reg_n_142_[41] ,\sum_reg_n_143_[41] ,\sum_reg_n_144_[41] ,\sum_reg_n_145_[41] ,\sum_reg_n_146_[41] ,\sum_reg_n_147_[41] ,\sum_reg_n_148_[41] ,\sum_reg_n_149_[41] ,\sum_reg_n_150_[41] ,\sum_reg_n_151_[41] ,\sum_reg_n_152_[41] ,\sum_reg_n_153_[41] }),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[41]_UNDERFLOW_UNCONNECTED ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[42] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[42]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[42]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[42]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[42]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[43]_i_1_n_0 ),
        .CEP(\sum_reg[43]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[42]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[42]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[42]_P_UNCONNECTED [47:32],\sum_reg_n_74_[42] ,\sum_reg_n_75_[42] ,\sum_reg_n_76_[42] ,\sum_reg_n_77_[42] ,\sum_reg_n_78_[42] ,\sum_reg_n_79_[42] ,\sum_reg_n_80_[42] ,\sum_reg_n_81_[42] ,\sum_reg_n_82_[42] ,\sum_reg_n_83_[42] ,\sum_reg_n_84_[42] ,\sum_reg_n_85_[42] ,\sum_reg_n_86_[42] ,\sum_reg_n_87_[42] ,\sum_reg_n_88_[42] ,\sum_reg_n_89_[42] ,\sum_reg_n_90_[42] ,\sum_reg_n_91_[42] ,\sum_reg_n_92_[42] ,\sum_reg_n_93_[42] ,\sum_reg_n_94_[42] ,\sum_reg_n_95_[42] ,\sum_reg_n_96_[42] ,\sum_reg_n_97_[42] ,\sum_reg_n_98_[42] ,\sum_reg_n_99_[42] ,\sum_reg_n_100_[42] ,\sum_reg_n_101_[42] ,\sum_reg_n_102_[42] ,\sum_reg_n_103_[42] ,\sum_reg_n_104_[42] ,\sum_reg_n_105_[42] }),
        .PATTERNBDETECT(\NLW_sum_reg[42]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[42]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[43] ,\sum_reg_n_107_[43] ,\sum_reg_n_108_[43] ,\sum_reg_n_109_[43] ,\sum_reg_n_110_[43] ,\sum_reg_n_111_[43] ,\sum_reg_n_112_[43] ,\sum_reg_n_113_[43] ,\sum_reg_n_114_[43] ,\sum_reg_n_115_[43] ,\sum_reg_n_116_[43] ,\sum_reg_n_117_[43] ,\sum_reg_n_118_[43] ,\sum_reg_n_119_[43] ,\sum_reg_n_120_[43] ,\sum_reg_n_121_[43] ,\sum_reg_n_122_[43] ,\sum_reg_n_123_[43] ,\sum_reg_n_124_[43] ,\sum_reg_n_125_[43] ,\sum_reg_n_126_[43] ,\sum_reg_n_127_[43] ,\sum_reg_n_128_[43] ,\sum_reg_n_129_[43] ,\sum_reg_n_130_[43] ,\sum_reg_n_131_[43] ,\sum_reg_n_132_[43] ,\sum_reg_n_133_[43] ,\sum_reg_n_134_[43] ,\sum_reg_n_135_[43] ,\sum_reg_n_136_[43] ,\sum_reg_n_137_[43] ,\sum_reg_n_138_[43] ,\sum_reg_n_139_[43] ,\sum_reg_n_140_[43] ,\sum_reg_n_141_[43] ,\sum_reg_n_142_[43] ,\sum_reg_n_143_[43] ,\sum_reg_n_144_[43] ,\sum_reg_n_145_[43] ,\sum_reg_n_146_[43] ,\sum_reg_n_147_[43] ,\sum_reg_n_148_[43] ,\sum_reg_n_149_[43] ,\sum_reg_n_150_[43] ,\sum_reg_n_151_[43] ,\sum_reg_n_152_[43] ,\sum_reg_n_153_[43] }),
        .PCOUT({\sum_reg_n_106_[42] ,\sum_reg_n_107_[42] ,\sum_reg_n_108_[42] ,\sum_reg_n_109_[42] ,\sum_reg_n_110_[42] ,\sum_reg_n_111_[42] ,\sum_reg_n_112_[42] ,\sum_reg_n_113_[42] ,\sum_reg_n_114_[42] ,\sum_reg_n_115_[42] ,\sum_reg_n_116_[42] ,\sum_reg_n_117_[42] ,\sum_reg_n_118_[42] ,\sum_reg_n_119_[42] ,\sum_reg_n_120_[42] ,\sum_reg_n_121_[42] ,\sum_reg_n_122_[42] ,\sum_reg_n_123_[42] ,\sum_reg_n_124_[42] ,\sum_reg_n_125_[42] ,\sum_reg_n_126_[42] ,\sum_reg_n_127_[42] ,\sum_reg_n_128_[42] ,\sum_reg_n_129_[42] ,\sum_reg_n_130_[42] ,\sum_reg_n_131_[42] ,\sum_reg_n_132_[42] ,\sum_reg_n_133_[42] ,\sum_reg_n_134_[42] ,\sum_reg_n_135_[42] ,\sum_reg_n_136_[42] ,\sum_reg_n_137_[42] ,\sum_reg_n_138_[42] ,\sum_reg_n_139_[42] ,\sum_reg_n_140_[42] ,\sum_reg_n_141_[42] ,\sum_reg_n_142_[42] ,\sum_reg_n_143_[42] ,\sum_reg_n_144_[42] ,\sum_reg_n_145_[42] ,\sum_reg_n_146_[42] ,\sum_reg_n_147_[42] ,\sum_reg_n_148_[42] ,\sum_reg_n_149_[42] ,\sum_reg_n_150_[42] ,\sum_reg_n_151_[42] ,\sum_reg_n_152_[42] ,\sum_reg_n_153_[42] }),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[42]_UNDERFLOW_UNCONNECTED ));
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[43] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[43]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[43]_BCOUT_UNCONNECTED [17:0]),
        .C({\sum_reg_n_74_[45] ,\sum_reg_n_74_[45] ,\sum_reg_n_74_[45] ,\sum_reg_n_74_[45] ,\sum_reg_n_74_[45] ,\sum_reg_n_74_[45] ,\sum_reg_n_74_[45] ,\sum_reg_n_74_[45] ,\sum_reg_n_74_[45] ,\sum_reg_n_74_[45] ,\sum_reg_n_74_[45] ,\sum_reg_n_74_[45] ,\sum_reg_n_74_[45] ,\sum_reg_n_74_[45] ,\sum_reg_n_74_[45] ,\sum_reg_n_74_[45] ,\sum_reg_n_74_[45] ,\sum_reg_n_75_[45] ,\sum_reg_n_76_[45] ,\sum_reg_n_77_[45] ,\sum_reg_n_78_[45] ,\sum_reg_n_79_[45] ,\sum_reg_n_80_[45] ,\sum_reg_n_81_[45] ,\sum_reg_n_82_[45] ,\sum_reg_n_83_[45] ,\sum_reg_n_84_[45] ,\sum_reg_n_85_[45] ,\sum_reg_n_86_[45] ,\sum_reg_n_87_[45] ,\sum_reg_n_88_[45] ,\sum_reg_n_89_[45] ,\sum_reg_n_90_[45] ,\sum_reg_n_91_[45] ,\sum_reg_n_92_[45] ,\sum_reg_n_93_[45] ,\sum_reg_n_94_[45] ,\sum_reg_n_95_[45] ,\sum_reg_n_96_[45] ,\sum_reg_n_97_[45] ,\sum_reg_n_98_[45] ,\sum_reg_n_99_[45] ,\sum_reg_n_100_[45] ,\sum_reg_n_101_[45] ,\sum_reg_n_102_[45] ,\sum_reg_n_103_[45] ,\sum_reg_n_104_[45] ,\sum_reg_n_105_[45] }),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[43]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[43]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(\sum_reg[43]_i_1_n_0 ),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[48]_i_1_n_0 ),
        .CEP(\sum_reg[48]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[43]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[43]_OVERFLOW_UNCONNECTED ),
        .P(\NLW_sum_reg[43]_P_UNCONNECTED [47:0]),
        .PATTERNBDETECT(\NLW_sum_reg[43]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[43]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT({\sum_reg_n_106_[43] ,\sum_reg_n_107_[43] ,\sum_reg_n_108_[43] ,\sum_reg_n_109_[43] ,\sum_reg_n_110_[43] ,\sum_reg_n_111_[43] ,\sum_reg_n_112_[43] ,\sum_reg_n_113_[43] ,\sum_reg_n_114_[43] ,\sum_reg_n_115_[43] ,\sum_reg_n_116_[43] ,\sum_reg_n_117_[43] ,\sum_reg_n_118_[43] ,\sum_reg_n_119_[43] ,\sum_reg_n_120_[43] ,\sum_reg_n_121_[43] ,\sum_reg_n_122_[43] ,\sum_reg_n_123_[43] ,\sum_reg_n_124_[43] ,\sum_reg_n_125_[43] ,\sum_reg_n_126_[43] ,\sum_reg_n_127_[43] ,\sum_reg_n_128_[43] ,\sum_reg_n_129_[43] ,\sum_reg_n_130_[43] ,\sum_reg_n_131_[43] ,\sum_reg_n_132_[43] ,\sum_reg_n_133_[43] ,\sum_reg_n_134_[43] ,\sum_reg_n_135_[43] ,\sum_reg_n_136_[43] ,\sum_reg_n_137_[43] ,\sum_reg_n_138_[43] ,\sum_reg_n_139_[43] ,\sum_reg_n_140_[43] ,\sum_reg_n_141_[43] ,\sum_reg_n_142_[43] ,\sum_reg_n_143_[43] ,\sum_reg_n_144_[43] ,\sum_reg_n_145_[43] ,\sum_reg_n_146_[43] ,\sum_reg_n_147_[43] ,\sum_reg_n_148_[43] ,\sum_reg_n_149_[43] ,\sum_reg_n_150_[43] ,\sum_reg_n_151_[43] ,\sum_reg_n_152_[43] ,\sum_reg_n_153_[43] }),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(RSTM),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[43]_UNDERFLOW_UNCONNECTED ));
  LUT2 #(
    .INIT(4'h2)) 
    \sum_reg[43]_i_1 
       (.I0(din_rdy),
        .I1(din_rdy_d),
        .O(\sum_reg[43]_i_1_n_0 ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[45] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[45]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b0,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[45]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[45]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[45]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[48]_i_1_n_0 ),
        .CEP(\sum_reg[48]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[45]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[45]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[45]_P_UNCONNECTED [47:32],\sum_reg_n_74_[45] ,\sum_reg_n_75_[45] ,\sum_reg_n_76_[45] ,\sum_reg_n_77_[45] ,\sum_reg_n_78_[45] ,\sum_reg_n_79_[45] ,\sum_reg_n_80_[45] ,\sum_reg_n_81_[45] ,\sum_reg_n_82_[45] ,\sum_reg_n_83_[45] ,\sum_reg_n_84_[45] ,\sum_reg_n_85_[45] ,\sum_reg_n_86_[45] ,\sum_reg_n_87_[45] ,\sum_reg_n_88_[45] ,\sum_reg_n_89_[45] ,\sum_reg_n_90_[45] ,\sum_reg_n_91_[45] ,\sum_reg_n_92_[45] ,\sum_reg_n_93_[45] ,\sum_reg_n_94_[45] ,\sum_reg_n_95_[45] ,\sum_reg_n_96_[45] ,\sum_reg_n_97_[45] ,\sum_reg_n_98_[45] ,\sum_reg_n_99_[45] ,\sum_reg_n_100_[45] ,\sum_reg_n_101_[45] ,\sum_reg_n_102_[45] ,\sum_reg_n_103_[45] ,\sum_reg_n_104_[45] ,\sum_reg_n_105_[45] }),
        .PATTERNBDETECT(\NLW_sum_reg[45]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[45]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[46] ,\sum_reg_n_107_[46] ,\sum_reg_n_108_[46] ,\sum_reg_n_109_[46] ,\sum_reg_n_110_[46] ,\sum_reg_n_111_[46] ,\sum_reg_n_112_[46] ,\sum_reg_n_113_[46] ,\sum_reg_n_114_[46] ,\sum_reg_n_115_[46] ,\sum_reg_n_116_[46] ,\sum_reg_n_117_[46] ,\sum_reg_n_118_[46] ,\sum_reg_n_119_[46] ,\sum_reg_n_120_[46] ,\sum_reg_n_121_[46] ,\sum_reg_n_122_[46] ,\sum_reg_n_123_[46] ,\sum_reg_n_124_[46] ,\sum_reg_n_125_[46] ,\sum_reg_n_126_[46] ,\sum_reg_n_127_[46] ,\sum_reg_n_128_[46] ,\sum_reg_n_129_[46] ,\sum_reg_n_130_[46] ,\sum_reg_n_131_[46] ,\sum_reg_n_132_[46] ,\sum_reg_n_133_[46] ,\sum_reg_n_134_[46] ,\sum_reg_n_135_[46] ,\sum_reg_n_136_[46] ,\sum_reg_n_137_[46] ,\sum_reg_n_138_[46] ,\sum_reg_n_139_[46] ,\sum_reg_n_140_[46] ,\sum_reg_n_141_[46] ,\sum_reg_n_142_[46] ,\sum_reg_n_143_[46] ,\sum_reg_n_144_[46] ,\sum_reg_n_145_[46] ,\sum_reg_n_146_[46] ,\sum_reg_n_147_[46] ,\sum_reg_n_148_[46] ,\sum_reg_n_149_[46] ,\sum_reg_n_150_[46] ,\sum_reg_n_151_[46] ,\sum_reg_n_152_[46] ,\sum_reg_n_153_[46] }),
        .PCOUT(\NLW_sum_reg[45]_PCOUT_UNCONNECTED [47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[45]_UNDERFLOW_UNCONNECTED ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[46] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[46]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[46]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[46]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[46]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[48]_i_1_n_0 ),
        .CEP(\sum_reg[48]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[46]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[46]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[46]_P_UNCONNECTED [47:32],\sum_reg_n_74_[46] ,\sum_reg_n_75_[46] ,\sum_reg_n_76_[46] ,\sum_reg_n_77_[46] ,\sum_reg_n_78_[46] ,\sum_reg_n_79_[46] ,\sum_reg_n_80_[46] ,\sum_reg_n_81_[46] ,\sum_reg_n_82_[46] ,\sum_reg_n_83_[46] ,\sum_reg_n_84_[46] ,\sum_reg_n_85_[46] ,\sum_reg_n_86_[46] ,\sum_reg_n_87_[46] ,\sum_reg_n_88_[46] ,\sum_reg_n_89_[46] ,\sum_reg_n_90_[46] ,\sum_reg_n_91_[46] ,\sum_reg_n_92_[46] ,\sum_reg_n_93_[46] ,\sum_reg_n_94_[46] ,\sum_reg_n_95_[46] ,\sum_reg_n_96_[46] ,\sum_reg_n_97_[46] ,\sum_reg_n_98_[46] ,\sum_reg_n_99_[46] ,\sum_reg_n_100_[46] ,\sum_reg_n_101_[46] ,\sum_reg_n_102_[46] ,\sum_reg_n_103_[46] ,\sum_reg_n_104_[46] ,\sum_reg_n_105_[46] }),
        .PATTERNBDETECT(\NLW_sum_reg[46]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[46]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[47] ,\sum_reg_n_107_[47] ,\sum_reg_n_108_[47] ,\sum_reg_n_109_[47] ,\sum_reg_n_110_[47] ,\sum_reg_n_111_[47] ,\sum_reg_n_112_[47] ,\sum_reg_n_113_[47] ,\sum_reg_n_114_[47] ,\sum_reg_n_115_[47] ,\sum_reg_n_116_[47] ,\sum_reg_n_117_[47] ,\sum_reg_n_118_[47] ,\sum_reg_n_119_[47] ,\sum_reg_n_120_[47] ,\sum_reg_n_121_[47] ,\sum_reg_n_122_[47] ,\sum_reg_n_123_[47] ,\sum_reg_n_124_[47] ,\sum_reg_n_125_[47] ,\sum_reg_n_126_[47] ,\sum_reg_n_127_[47] ,\sum_reg_n_128_[47] ,\sum_reg_n_129_[47] ,\sum_reg_n_130_[47] ,\sum_reg_n_131_[47] ,\sum_reg_n_132_[47] ,\sum_reg_n_133_[47] ,\sum_reg_n_134_[47] ,\sum_reg_n_135_[47] ,\sum_reg_n_136_[47] ,\sum_reg_n_137_[47] ,\sum_reg_n_138_[47] ,\sum_reg_n_139_[47] ,\sum_reg_n_140_[47] ,\sum_reg_n_141_[47] ,\sum_reg_n_142_[47] ,\sum_reg_n_143_[47] ,\sum_reg_n_144_[47] ,\sum_reg_n_145_[47] ,\sum_reg_n_146_[47] ,\sum_reg_n_147_[47] ,\sum_reg_n_148_[47] ,\sum_reg_n_149_[47] ,\sum_reg_n_150_[47] ,\sum_reg_n_151_[47] ,\sum_reg_n_152_[47] ,\sum_reg_n_153_[47] }),
        .PCOUT({\sum_reg_n_106_[46] ,\sum_reg_n_107_[46] ,\sum_reg_n_108_[46] ,\sum_reg_n_109_[46] ,\sum_reg_n_110_[46] ,\sum_reg_n_111_[46] ,\sum_reg_n_112_[46] ,\sum_reg_n_113_[46] ,\sum_reg_n_114_[46] ,\sum_reg_n_115_[46] ,\sum_reg_n_116_[46] ,\sum_reg_n_117_[46] ,\sum_reg_n_118_[46] ,\sum_reg_n_119_[46] ,\sum_reg_n_120_[46] ,\sum_reg_n_121_[46] ,\sum_reg_n_122_[46] ,\sum_reg_n_123_[46] ,\sum_reg_n_124_[46] ,\sum_reg_n_125_[46] ,\sum_reg_n_126_[46] ,\sum_reg_n_127_[46] ,\sum_reg_n_128_[46] ,\sum_reg_n_129_[46] ,\sum_reg_n_130_[46] ,\sum_reg_n_131_[46] ,\sum_reg_n_132_[46] ,\sum_reg_n_133_[46] ,\sum_reg_n_134_[46] ,\sum_reg_n_135_[46] ,\sum_reg_n_136_[46] ,\sum_reg_n_137_[46] ,\sum_reg_n_138_[46] ,\sum_reg_n_139_[46] ,\sum_reg_n_140_[46] ,\sum_reg_n_141_[46] ,\sum_reg_n_142_[46] ,\sum_reg_n_143_[46] ,\sum_reg_n_144_[46] ,\sum_reg_n_145_[46] ,\sum_reg_n_146_[46] ,\sum_reg_n_147_[46] ,\sum_reg_n_148_[46] ,\sum_reg_n_149_[46] ,\sum_reg_n_150_[46] ,\sum_reg_n_151_[46] ,\sum_reg_n_152_[46] ,\sum_reg_n_153_[46] }),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[46]_UNDERFLOW_UNCONNECTED ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[47] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[47]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b0,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[47]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[47]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[47]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[48]_i_1_n_0 ),
        .CEP(\sum_reg[48]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[47]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[47]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[47]_P_UNCONNECTED [47:32],\sum_reg_n_74_[47] ,\sum_reg_n_75_[47] ,\sum_reg_n_76_[47] ,\sum_reg_n_77_[47] ,\sum_reg_n_78_[47] ,\sum_reg_n_79_[47] ,\sum_reg_n_80_[47] ,\sum_reg_n_81_[47] ,\sum_reg_n_82_[47] ,\sum_reg_n_83_[47] ,\sum_reg_n_84_[47] ,\sum_reg_n_85_[47] ,\sum_reg_n_86_[47] ,\sum_reg_n_87_[47] ,\sum_reg_n_88_[47] ,\sum_reg_n_89_[47] ,\sum_reg_n_90_[47] ,\sum_reg_n_91_[47] ,\sum_reg_n_92_[47] ,\sum_reg_n_93_[47] ,\sum_reg_n_94_[47] ,\sum_reg_n_95_[47] ,\sum_reg_n_96_[47] ,\sum_reg_n_97_[47] ,\sum_reg_n_98_[47] ,\sum_reg_n_99_[47] ,\sum_reg_n_100_[47] ,\sum_reg_n_101_[47] ,\sum_reg_n_102_[47] ,\sum_reg_n_103_[47] ,\sum_reg_n_104_[47] ,\sum_reg_n_105_[47] }),
        .PATTERNBDETECT(\NLW_sum_reg[47]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[47]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[48] ,\sum_reg_n_107_[48] ,\sum_reg_n_108_[48] ,\sum_reg_n_109_[48] ,\sum_reg_n_110_[48] ,\sum_reg_n_111_[48] ,\sum_reg_n_112_[48] ,\sum_reg_n_113_[48] ,\sum_reg_n_114_[48] ,\sum_reg_n_115_[48] ,\sum_reg_n_116_[48] ,\sum_reg_n_117_[48] ,\sum_reg_n_118_[48] ,\sum_reg_n_119_[48] ,\sum_reg_n_120_[48] ,\sum_reg_n_121_[48] ,\sum_reg_n_122_[48] ,\sum_reg_n_123_[48] ,\sum_reg_n_124_[48] ,\sum_reg_n_125_[48] ,\sum_reg_n_126_[48] ,\sum_reg_n_127_[48] ,\sum_reg_n_128_[48] ,\sum_reg_n_129_[48] ,\sum_reg_n_130_[48] ,\sum_reg_n_131_[48] ,\sum_reg_n_132_[48] ,\sum_reg_n_133_[48] ,\sum_reg_n_134_[48] ,\sum_reg_n_135_[48] ,\sum_reg_n_136_[48] ,\sum_reg_n_137_[48] ,\sum_reg_n_138_[48] ,\sum_reg_n_139_[48] ,\sum_reg_n_140_[48] ,\sum_reg_n_141_[48] ,\sum_reg_n_142_[48] ,\sum_reg_n_143_[48] ,\sum_reg_n_144_[48] ,\sum_reg_n_145_[48] ,\sum_reg_n_146_[48] ,\sum_reg_n_147_[48] ,\sum_reg_n_148_[48] ,\sum_reg_n_149_[48] ,\sum_reg_n_150_[48] ,\sum_reg_n_151_[48] ,\sum_reg_n_152_[48] ,\sum_reg_n_153_[48] }),
        .PCOUT({\sum_reg_n_106_[47] ,\sum_reg_n_107_[47] ,\sum_reg_n_108_[47] ,\sum_reg_n_109_[47] ,\sum_reg_n_110_[47] ,\sum_reg_n_111_[47] ,\sum_reg_n_112_[47] ,\sum_reg_n_113_[47] ,\sum_reg_n_114_[47] ,\sum_reg_n_115_[47] ,\sum_reg_n_116_[47] ,\sum_reg_n_117_[47] ,\sum_reg_n_118_[47] ,\sum_reg_n_119_[47] ,\sum_reg_n_120_[47] ,\sum_reg_n_121_[47] ,\sum_reg_n_122_[47] ,\sum_reg_n_123_[47] ,\sum_reg_n_124_[47] ,\sum_reg_n_125_[47] ,\sum_reg_n_126_[47] ,\sum_reg_n_127_[47] ,\sum_reg_n_128_[47] ,\sum_reg_n_129_[47] ,\sum_reg_n_130_[47] ,\sum_reg_n_131_[47] ,\sum_reg_n_132_[47] ,\sum_reg_n_133_[47] ,\sum_reg_n_134_[47] ,\sum_reg_n_135_[47] ,\sum_reg_n_136_[47] ,\sum_reg_n_137_[47] ,\sum_reg_n_138_[47] ,\sum_reg_n_139_[47] ,\sum_reg_n_140_[47] ,\sum_reg_n_141_[47] ,\sum_reg_n_142_[47] ,\sum_reg_n_143_[47] ,\sum_reg_n_144_[47] ,\sum_reg_n_145_[47] ,\sum_reg_n_146_[47] ,\sum_reg_n_147_[47] ,\sum_reg_n_148_[47] ,\sum_reg_n_149_[47] ,\sum_reg_n_150_[47] ,\sum_reg_n_151_[47] ,\sum_reg_n_152_[47] ,\sum_reg_n_153_[47] }),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[47]_UNDERFLOW_UNCONNECTED ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(0),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[48] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[48]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[48]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[48]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[48]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[48]_i_1_n_0 ),
        .CEP(\sum_reg[48]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[48]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[48]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[48]_P_UNCONNECTED [47:32],\sum_reg_n_74_[48] ,\sum_reg_n_75_[48] ,\sum_reg_n_76_[48] ,\sum_reg_n_77_[48] ,\sum_reg_n_78_[48] ,\sum_reg_n_79_[48] ,\sum_reg_n_80_[48] ,\sum_reg_n_81_[48] ,\sum_reg_n_82_[48] ,\sum_reg_n_83_[48] ,\sum_reg_n_84_[48] ,\sum_reg_n_85_[48] ,\sum_reg_n_86_[48] ,\sum_reg_n_87_[48] ,\sum_reg_n_88_[48] ,\sum_reg_n_89_[48] ,\sum_reg_n_90_[48] ,\sum_reg_n_91_[48] ,\sum_reg_n_92_[48] ,\sum_reg_n_93_[48] ,\sum_reg_n_94_[48] ,\sum_reg_n_95_[48] ,\sum_reg_n_96_[48] ,\sum_reg_n_97_[48] ,\sum_reg_n_98_[48] ,\sum_reg_n_99_[48] ,\sum_reg_n_100_[48] ,\sum_reg_n_101_[48] ,\sum_reg_n_102_[48] ,\sum_reg_n_103_[48] ,\sum_reg_n_104_[48] ,\sum_reg_n_105_[48] }),
        .PATTERNBDETECT(\NLW_sum_reg[48]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[48]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT({\sum_reg_n_106_[48] ,\sum_reg_n_107_[48] ,\sum_reg_n_108_[48] ,\sum_reg_n_109_[48] ,\sum_reg_n_110_[48] ,\sum_reg_n_111_[48] ,\sum_reg_n_112_[48] ,\sum_reg_n_113_[48] ,\sum_reg_n_114_[48] ,\sum_reg_n_115_[48] ,\sum_reg_n_116_[48] ,\sum_reg_n_117_[48] ,\sum_reg_n_118_[48] ,\sum_reg_n_119_[48] ,\sum_reg_n_120_[48] ,\sum_reg_n_121_[48] ,\sum_reg_n_122_[48] ,\sum_reg_n_123_[48] ,\sum_reg_n_124_[48] ,\sum_reg_n_125_[48] ,\sum_reg_n_126_[48] ,\sum_reg_n_127_[48] ,\sum_reg_n_128_[48] ,\sum_reg_n_129_[48] ,\sum_reg_n_130_[48] ,\sum_reg_n_131_[48] ,\sum_reg_n_132_[48] ,\sum_reg_n_133_[48] ,\sum_reg_n_134_[48] ,\sum_reg_n_135_[48] ,\sum_reg_n_136_[48] ,\sum_reg_n_137_[48] ,\sum_reg_n_138_[48] ,\sum_reg_n_139_[48] ,\sum_reg_n_140_[48] ,\sum_reg_n_141_[48] ,\sum_reg_n_142_[48] ,\sum_reg_n_143_[48] ,\sum_reg_n_144_[48] ,\sum_reg_n_145_[48] ,\sum_reg_n_146_[48] ,\sum_reg_n_147_[48] ,\sum_reg_n_148_[48] ,\sum_reg_n_149_[48] ,\sum_reg_n_150_[48] ,\sum_reg_n_151_[48] ,\sum_reg_n_152_[48] ,\sum_reg_n_153_[48] }),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[48]_UNDERFLOW_UNCONNECTED ));
  LUT2 #(
    .INIT(4'h2)) 
    \sum_reg[48]_i_1 
       (.I0(din_rdy),
        .I1(din_rdy_d),
        .O(\sum_reg[48]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \sum_reg[48]_i_2 
       (.I0(reset_n),
        .O(RSTM));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[5] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[5]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[5]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[5]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[5]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[5]_i_1_n_0 ),
        .CEP(\sum_reg[10]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[5]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[5]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[5]_P_UNCONNECTED [47:32],\sum_reg_n_74_[5] ,\sum_reg_n_75_[5] ,\sum_reg_n_76_[5] ,\sum_reg_n_77_[5] ,\sum_reg_n_78_[5] ,\sum_reg_n_79_[5] ,\sum_reg_n_80_[5] ,\sum_reg_n_81_[5] ,\sum_reg_n_82_[5] ,\sum_reg_n_83_[5] ,\sum_reg_n_84_[5] ,\sum_reg_n_85_[5] ,\sum_reg_n_86_[5] ,\sum_reg_n_87_[5] ,\sum_reg_n_88_[5] ,\sum_reg_n_89_[5] ,\sum_reg_n_90_[5] ,\sum_reg_n_91_[5] ,\sum_reg_n_92_[5] ,\sum_reg_n_93_[5] ,\sum_reg_n_94_[5] ,\sum_reg_n_95_[5] ,\sum_reg_n_96_[5] ,\sum_reg_n_97_[5] ,\sum_reg_n_98_[5] ,\sum_reg_n_99_[5] ,\sum_reg_n_100_[5] ,\sum_reg_n_101_[5] ,\sum_reg_n_102_[5] ,\sum_reg_n_103_[5] ,\sum_reg_n_104_[5] ,\sum_reg_n_105_[5] }),
        .PATTERNBDETECT(\NLW_sum_reg[5]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[5]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[6] ,\sum_reg_n_107_[6] ,\sum_reg_n_108_[6] ,\sum_reg_n_109_[6] ,\sum_reg_n_110_[6] ,\sum_reg_n_111_[6] ,\sum_reg_n_112_[6] ,\sum_reg_n_113_[6] ,\sum_reg_n_114_[6] ,\sum_reg_n_115_[6] ,\sum_reg_n_116_[6] ,\sum_reg_n_117_[6] ,\sum_reg_n_118_[6] ,\sum_reg_n_119_[6] ,\sum_reg_n_120_[6] ,\sum_reg_n_121_[6] ,\sum_reg_n_122_[6] ,\sum_reg_n_123_[6] ,\sum_reg_n_124_[6] ,\sum_reg_n_125_[6] ,\sum_reg_n_126_[6] ,\sum_reg_n_127_[6] ,\sum_reg_n_128_[6] ,\sum_reg_n_129_[6] ,\sum_reg_n_130_[6] ,\sum_reg_n_131_[6] ,\sum_reg_n_132_[6] ,\sum_reg_n_133_[6] ,\sum_reg_n_134_[6] ,\sum_reg_n_135_[6] ,\sum_reg_n_136_[6] ,\sum_reg_n_137_[6] ,\sum_reg_n_138_[6] ,\sum_reg_n_139_[6] ,\sum_reg_n_140_[6] ,\sum_reg_n_141_[6] ,\sum_reg_n_142_[6] ,\sum_reg_n_143_[6] ,\sum_reg_n_144_[6] ,\sum_reg_n_145_[6] ,\sum_reg_n_146_[6] ,\sum_reg_n_147_[6] ,\sum_reg_n_148_[6] ,\sum_reg_n_149_[6] ,\sum_reg_n_150_[6] ,\sum_reg_n_151_[6] ,\sum_reg_n_152_[6] ,\sum_reg_n_153_[6] }),
        .PCOUT(\NLW_sum_reg[5]_PCOUT_UNCONNECTED [47:0]),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[5]_UNDERFLOW_UNCONNECTED ));
  LUT2 #(
    .INIT(4'h2)) 
    \sum_reg[5]_i_1 
       (.I0(din_rdy),
        .I1(din_rdy_d),
        .O(\sum_reg[5]_i_1_n_0 ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[6] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[6]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[6]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[6]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[6]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[10]_i_1_n_0 ),
        .CEP(\sum_reg[10]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[6]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[6]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[6]_P_UNCONNECTED [47:32],\sum_reg_n_74_[6] ,\sum_reg_n_75_[6] ,\sum_reg_n_76_[6] ,\sum_reg_n_77_[6] ,\sum_reg_n_78_[6] ,\sum_reg_n_79_[6] ,\sum_reg_n_80_[6] ,\sum_reg_n_81_[6] ,\sum_reg_n_82_[6] ,\sum_reg_n_83_[6] ,\sum_reg_n_84_[6] ,\sum_reg_n_85_[6] ,\sum_reg_n_86_[6] ,\sum_reg_n_87_[6] ,\sum_reg_n_88_[6] ,\sum_reg_n_89_[6] ,\sum_reg_n_90_[6] ,\sum_reg_n_91_[6] ,\sum_reg_n_92_[6] ,\sum_reg_n_93_[6] ,\sum_reg_n_94_[6] ,\sum_reg_n_95_[6] ,\sum_reg_n_96_[6] ,\sum_reg_n_97_[6] ,\sum_reg_n_98_[6] ,\sum_reg_n_99_[6] ,\sum_reg_n_100_[6] ,\sum_reg_n_101_[6] ,\sum_reg_n_102_[6] ,\sum_reg_n_103_[6] ,\sum_reg_n_104_[6] ,\sum_reg_n_105_[6] }),
        .PATTERNBDETECT(\NLW_sum_reg[6]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[6]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[7] ,\sum_reg_n_107_[7] ,\sum_reg_n_108_[7] ,\sum_reg_n_109_[7] ,\sum_reg_n_110_[7] ,\sum_reg_n_111_[7] ,\sum_reg_n_112_[7] ,\sum_reg_n_113_[7] ,\sum_reg_n_114_[7] ,\sum_reg_n_115_[7] ,\sum_reg_n_116_[7] ,\sum_reg_n_117_[7] ,\sum_reg_n_118_[7] ,\sum_reg_n_119_[7] ,\sum_reg_n_120_[7] ,\sum_reg_n_121_[7] ,\sum_reg_n_122_[7] ,\sum_reg_n_123_[7] ,\sum_reg_n_124_[7] ,\sum_reg_n_125_[7] ,\sum_reg_n_126_[7] ,\sum_reg_n_127_[7] ,\sum_reg_n_128_[7] ,\sum_reg_n_129_[7] ,\sum_reg_n_130_[7] ,\sum_reg_n_131_[7] ,\sum_reg_n_132_[7] ,\sum_reg_n_133_[7] ,\sum_reg_n_134_[7] ,\sum_reg_n_135_[7] ,\sum_reg_n_136_[7] ,\sum_reg_n_137_[7] ,\sum_reg_n_138_[7] ,\sum_reg_n_139_[7] ,\sum_reg_n_140_[7] ,\sum_reg_n_141_[7] ,\sum_reg_n_142_[7] ,\sum_reg_n_143_[7] ,\sum_reg_n_144_[7] ,\sum_reg_n_145_[7] ,\sum_reg_n_146_[7] ,\sum_reg_n_147_[7] ,\sum_reg_n_148_[7] ,\sum_reg_n_149_[7] ,\sum_reg_n_150_[7] ,\sum_reg_n_151_[7] ,\sum_reg_n_152_[7] ,\sum_reg_n_153_[7] }),
        .PCOUT({\sum_reg_n_106_[6] ,\sum_reg_n_107_[6] ,\sum_reg_n_108_[6] ,\sum_reg_n_109_[6] ,\sum_reg_n_110_[6] ,\sum_reg_n_111_[6] ,\sum_reg_n_112_[6] ,\sum_reg_n_113_[6] ,\sum_reg_n_114_[6] ,\sum_reg_n_115_[6] ,\sum_reg_n_116_[6] ,\sum_reg_n_117_[6] ,\sum_reg_n_118_[6] ,\sum_reg_n_119_[6] ,\sum_reg_n_120_[6] ,\sum_reg_n_121_[6] ,\sum_reg_n_122_[6] ,\sum_reg_n_123_[6] ,\sum_reg_n_124_[6] ,\sum_reg_n_125_[6] ,\sum_reg_n_126_[6] ,\sum_reg_n_127_[6] ,\sum_reg_n_128_[6] ,\sum_reg_n_129_[6] ,\sum_reg_n_130_[6] ,\sum_reg_n_131_[6] ,\sum_reg_n_132_[6] ,\sum_reg_n_133_[6] ,\sum_reg_n_134_[6] ,\sum_reg_n_135_[6] ,\sum_reg_n_136_[6] ,\sum_reg_n_137_[6] ,\sum_reg_n_138_[6] ,\sum_reg_n_139_[6] ,\sum_reg_n_140_[6] ,\sum_reg_n_141_[6] ,\sum_reg_n_142_[6] ,\sum_reg_n_143_[6] ,\sum_reg_n_144_[6] ,\sum_reg_n_145_[6] ,\sum_reg_n_146_[6] ,\sum_reg_n_147_[6] ,\sum_reg_n_148_[6] ,\sum_reg_n_149_[6] ,\sum_reg_n_150_[6] ,\sum_reg_n_151_[6] ,\sum_reg_n_152_[6] ,\sum_reg_n_153_[6] }),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[6]_UNDERFLOW_UNCONNECTED ));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-12 {cell *THIS*}}" *) 
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[7] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[7]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b0,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[7]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[7]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[7]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[10]_i_1_n_0 ),
        .CEP(\sum_reg[10]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[7]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[7]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[7]_P_UNCONNECTED [47:32],\sum_reg_n_74_[7] ,\sum_reg_n_75_[7] ,\sum_reg_n_76_[7] ,\sum_reg_n_77_[7] ,\sum_reg_n_78_[7] ,\sum_reg_n_79_[7] ,\sum_reg_n_80_[7] ,\sum_reg_n_81_[7] ,\sum_reg_n_82_[7] ,\sum_reg_n_83_[7] ,\sum_reg_n_84_[7] ,\sum_reg_n_85_[7] ,\sum_reg_n_86_[7] ,\sum_reg_n_87_[7] ,\sum_reg_n_88_[7] ,\sum_reg_n_89_[7] ,\sum_reg_n_90_[7] ,\sum_reg_n_91_[7] ,\sum_reg_n_92_[7] ,\sum_reg_n_93_[7] ,\sum_reg_n_94_[7] ,\sum_reg_n_95_[7] ,\sum_reg_n_96_[7] ,\sum_reg_n_97_[7] ,\sum_reg_n_98_[7] ,\sum_reg_n_99_[7] ,\sum_reg_n_100_[7] ,\sum_reg_n_101_[7] ,\sum_reg_n_102_[7] ,\sum_reg_n_103_[7] ,\sum_reg_n_104_[7] ,\sum_reg_n_105_[7] }),
        .PATTERNBDETECT(\NLW_sum_reg[7]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[7]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[8] ,\sum_reg_n_107_[8] ,\sum_reg_n_108_[8] ,\sum_reg_n_109_[8] ,\sum_reg_n_110_[8] ,\sum_reg_n_111_[8] ,\sum_reg_n_112_[8] ,\sum_reg_n_113_[8] ,\sum_reg_n_114_[8] ,\sum_reg_n_115_[8] ,\sum_reg_n_116_[8] ,\sum_reg_n_117_[8] ,\sum_reg_n_118_[8] ,\sum_reg_n_119_[8] ,\sum_reg_n_120_[8] ,\sum_reg_n_121_[8] ,\sum_reg_n_122_[8] ,\sum_reg_n_123_[8] ,\sum_reg_n_124_[8] ,\sum_reg_n_125_[8] ,\sum_reg_n_126_[8] ,\sum_reg_n_127_[8] ,\sum_reg_n_128_[8] ,\sum_reg_n_129_[8] ,\sum_reg_n_130_[8] ,\sum_reg_n_131_[8] ,\sum_reg_n_132_[8] ,\sum_reg_n_133_[8] ,\sum_reg_n_134_[8] ,\sum_reg_n_135_[8] ,\sum_reg_n_136_[8] ,\sum_reg_n_137_[8] ,\sum_reg_n_138_[8] ,\sum_reg_n_139_[8] ,\sum_reg_n_140_[8] ,\sum_reg_n_141_[8] ,\sum_reg_n_142_[8] ,\sum_reg_n_143_[8] ,\sum_reg_n_144_[8] ,\sum_reg_n_145_[8] ,\sum_reg_n_146_[8] ,\sum_reg_n_147_[8] ,\sum_reg_n_148_[8] ,\sum_reg_n_149_[8] ,\sum_reg_n_150_[8] ,\sum_reg_n_151_[8] ,\sum_reg_n_152_[8] ,\sum_reg_n_153_[8] }),
        .PCOUT({\sum_reg_n_106_[7] ,\sum_reg_n_107_[7] ,\sum_reg_n_108_[7] ,\sum_reg_n_109_[7] ,\sum_reg_n_110_[7] ,\sum_reg_n_111_[7] ,\sum_reg_n_112_[7] ,\sum_reg_n_113_[7] ,\sum_reg_n_114_[7] ,\sum_reg_n_115_[7] ,\sum_reg_n_116_[7] ,\sum_reg_n_117_[7] ,\sum_reg_n_118_[7] ,\sum_reg_n_119_[7] ,\sum_reg_n_120_[7] ,\sum_reg_n_121_[7] ,\sum_reg_n_122_[7] ,\sum_reg_n_123_[7] ,\sum_reg_n_124_[7] ,\sum_reg_n_125_[7] ,\sum_reg_n_126_[7] ,\sum_reg_n_127_[7] ,\sum_reg_n_128_[7] ,\sum_reg_n_129_[7] ,\sum_reg_n_130_[7] ,\sum_reg_n_131_[7] ,\sum_reg_n_132_[7] ,\sum_reg_n_133_[7] ,\sum_reg_n_134_[7] ,\sum_reg_n_135_[7] ,\sum_reg_n_136_[7] ,\sum_reg_n_137_[7] ,\sum_reg_n_138_[7] ,\sum_reg_n_139_[7] ,\sum_reg_n_140_[7] ,\sum_reg_n_141_[7] ,\sum_reg_n_142_[7] ,\sum_reg_n_143_[7] ,\sum_reg_n_144_[7] ,\sum_reg_n_145_[7] ,\sum_reg_n_146_[7] ,\sum_reg_n_147_[7] ,\sum_reg_n_148_[7] ,\sum_reg_n_149_[7] ,\sum_reg_n_150_[7] ,\sum_reg_n_151_[7] ,\sum_reg_n_152_[7] ,\sum_reg_n_153_[7] }),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(1'b0),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[7]_UNDERFLOW_UNCONNECTED ));
  DSP48E1 #(
    .ACASCREG(0),
    .ADREG(1),
    .ALUMODEREG(0),
    .AREG(0),
    .AUTORESET_PATDET("NO_RESET"),
    .A_INPUT("DIRECT"),
    .BCASCREG(0),
    .BREG(0),
    .B_INPUT("DIRECT"),
    .CARRYINREG(0),
    .CARRYINSELREG(0),
    .CREG(1),
    .DREG(1),
    .INMODEREG(0),
    .MASK(48'h3FFFFFFFFFFF),
    .MREG(1),
    .OPMODEREG(0),
    .PATTERN(48'h000000000000),
    .PREG(1),
    .SEL_MASK("MASK"),
    .SEL_PATTERN("PATTERN"),
    .USE_DPORT("FALSE"),
    .USE_MULT("MULTIPLY"),
    .USE_PATTERN_DETECT("NO_PATDET"),
    .USE_SIMD("ONE48")) 
    \sum_reg[8] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[8]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[8]_BCOUT_UNCONNECTED [17:0]),
        .C({\sum_reg_n_74_[10] ,\sum_reg_n_74_[10] ,\sum_reg_n_74_[10] ,\sum_reg_n_74_[10] ,\sum_reg_n_74_[10] ,\sum_reg_n_74_[10] ,\sum_reg_n_74_[10] ,\sum_reg_n_74_[10] ,\sum_reg_n_74_[10] ,\sum_reg_n_74_[10] ,\sum_reg_n_74_[10] ,\sum_reg_n_74_[10] ,\sum_reg_n_74_[10] ,\sum_reg_n_74_[10] ,\sum_reg_n_74_[10] ,\sum_reg_n_74_[10] ,\sum_reg_n_74_[10] ,\sum_reg_n_75_[10] ,\sum_reg_n_76_[10] ,\sum_reg_n_77_[10] ,\sum_reg_n_78_[10] ,\sum_reg_n_79_[10] ,\sum_reg_n_80_[10] ,\sum_reg_n_81_[10] ,\sum_reg_n_82_[10] ,\sum_reg_n_83_[10] ,\sum_reg_n_84_[10] ,\sum_reg_n_85_[10] ,\sum_reg_n_86_[10] ,\sum_reg_n_87_[10] ,\sum_reg_n_88_[10] ,\sum_reg_n_89_[10] ,\sum_reg_n_90_[10] ,\sum_reg_n_91_[10] ,\sum_reg_n_92_[10] ,\sum_reg_n_93_[10] ,\sum_reg_n_94_[10] ,\sum_reg_n_95_[10] ,\sum_reg_n_96_[10] ,\sum_reg_n_97_[10] ,\sum_reg_n_98_[10] ,\sum_reg_n_99_[10] ,\sum_reg_n_100_[10] ,\sum_reg_n_101_[10] ,\sum_reg_n_102_[10] ,\sum_reg_n_103_[10] ,\sum_reg_n_104_[10] ,\sum_reg_n_105_[10] }),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[8]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[8]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(\sum_reg[10]_i_1_n_0 ),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[10]_i_1_n_0 ),
        .CEP(\sum_reg[10]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[8]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[8]_OVERFLOW_UNCONNECTED ),
        .P(\NLW_sum_reg[8]_P_UNCONNECTED [47:0]),
        .PATTERNBDETECT(\NLW_sum_reg[8]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[8]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT({\sum_reg_n_106_[8] ,\sum_reg_n_107_[8] ,\sum_reg_n_108_[8] ,\sum_reg_n_109_[8] ,\sum_reg_n_110_[8] ,\sum_reg_n_111_[8] ,\sum_reg_n_112_[8] ,\sum_reg_n_113_[8] ,\sum_reg_n_114_[8] ,\sum_reg_n_115_[8] ,\sum_reg_n_116_[8] ,\sum_reg_n_117_[8] ,\sum_reg_n_118_[8] ,\sum_reg_n_119_[8] ,\sum_reg_n_120_[8] ,\sum_reg_n_121_[8] ,\sum_reg_n_122_[8] ,\sum_reg_n_123_[8] ,\sum_reg_n_124_[8] ,\sum_reg_n_125_[8] ,\sum_reg_n_126_[8] ,\sum_reg_n_127_[8] ,\sum_reg_n_128_[8] ,\sum_reg_n_129_[8] ,\sum_reg_n_130_[8] ,\sum_reg_n_131_[8] ,\sum_reg_n_132_[8] ,\sum_reg_n_133_[8] ,\sum_reg_n_134_[8] ,\sum_reg_n_135_[8] ,\sum_reg_n_136_[8] ,\sum_reg_n_137_[8] ,\sum_reg_n_138_[8] ,\sum_reg_n_139_[8] ,\sum_reg_n_140_[8] ,\sum_reg_n_141_[8] ,\sum_reg_n_142_[8] ,\sum_reg_n_143_[8] ,\sum_reg_n_144_[8] ,\sum_reg_n_145_[8] ,\sum_reg_n_146_[8] ,\sum_reg_n_147_[8] ,\sum_reg_n_148_[8] ,\sum_reg_n_149_[8] ,\sum_reg_n_150_[8] ,\sum_reg_n_151_[8] ,\sum_reg_n_152_[8] ,\sum_reg_n_153_[8] }),
        .RSTA(1'b0),
        .RSTALLCARRYIN(1'b0),
        .RSTALUMODE(1'b0),
        .RSTB(1'b0),
        .RSTC(RSTM),
        .RSTCTRL(1'b0),
        .RSTD(1'b0),
        .RSTINMODE(1'b0),
        .RSTM(RSTM),
        .RSTP(RSTM),
        .UNDERFLOW(\NLW_sum_reg[8]_UNDERFLOW_UNCONNECTED ));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
