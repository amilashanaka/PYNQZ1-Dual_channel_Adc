// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.1.2 (win64) Build 5164865 Thu Sep  5 14:37:11 MDT 2024
// Date        : Mon Jan 13 14:04:32 2025
// Host        : DonGun running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ adcv3_Decim4_0_0_sim_netlist.v
// Design      : adcv3_Decim4_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z007sclg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_Decim4
   (dout_rdy,
    data_out,
    din_rdy,
    en,
    data_in,
    clk,
    reset_n);
  output dout_rdy;
  output [15:0]data_out;
  input din_rdy;
  input en;
  input [15:0]data_in;
  input clk;
  input reset_n;

  wire RSTM;
  wire clk;
  wire [15:0]data_in;
  wire [15:0]data_out;
  wire din_rdy;
  wire din_rdy_d;
  wire dout_rdy;
  wire dout_rdy_flg_i_1_n_0;
  wire dout_rdy_flg_reg_n_0;
  wire en;
  wire reset_n;
  wire [1:0]sample_count;
  wire \sample_count[0]_i_1_n_0 ;
  wire \sample_count[1]_i_1_n_0 ;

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
    .INIT(64'hFDDD000020000000)) 
    dout_rdy_flg_i_1
       (.I0(din_rdy),
        .I1(din_rdy_d),
        .I2(sample_count[1]),
        .I3(sample_count[0]),
        .I4(en),
        .I5(dout_rdy_flg_reg_n_0),
        .O(dout_rdy_flg_i_1_n_0));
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
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'hDF20)) 
    \sample_count[0]_i_1 
       (.I0(din_rdy),
        .I1(din_rdy_d),
        .I2(en),
        .I3(sample_count[0]),
        .O(\sample_count[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'hDFFF2000)) 
    \sample_count[1]_i_1 
       (.I0(din_rdy),
        .I1(din_rdy_d),
        .I2(sample_count[0]),
        .I3(en),
        .I4(sample_count[1]),
        .O(\sample_count[1]_i_1_n_0 ));
  FDCE \sample_count_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(RSTM),
        .D(\sample_count[0]_i_1_n_0 ),
        .Q(sample_count[0]));
  FDCE \sample_count_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(RSTM),
        .D(\sample_count[1]_i_1_n_0 ),
        .Q(sample_count[1]));
endmodule

(* CHECK_LICENSE_TYPE = "adcv3_Decim4_0_0,Decim4,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* X_CORE_INFO = "Decim4,Vivado 2024.1.2" *) 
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

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_Decim4 inst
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
    din_rdy,
    din_rdy_d,
    en,
    reset_n);
  output RSTM;
  output [15:0]data_out;
  input clk;
  input [15:0]data_in;
  input din_rdy;
  input din_rdy_d;
  input en;
  input reset_n;

  wire RSTM;
  wire clk;
  wire [15:0]data_in;
  wire [15:0]data_out;
  wire din_rdy;
  wire din_rdy_d;
  wire din_rdy_posedge;
  wire en;
  wire [31:8]p_0_out;
  wire reset_n;
  wire [25:8]\samples_reg[7] ;
  wire \sum[7][11]_i_2_n_0 ;
  wire \sum[7][11]_i_3_n_0 ;
  wire \sum[7][11]_i_4_n_0 ;
  wire \sum[7][11]_i_5_n_0 ;
  wire \sum[7][15]_i_2_n_0 ;
  wire \sum[7][15]_i_3_n_0 ;
  wire \sum[7][15]_i_4_n_0 ;
  wire \sum[7][15]_i_5_n_0 ;
  wire \sum[7][19]_i_2_n_0 ;
  wire \sum[7][19]_i_3_n_0 ;
  wire \sum[7][19]_i_4_n_0 ;
  wire \sum[7][19]_i_5_n_0 ;
  wire \sum[7][23]_i_2_n_0 ;
  wire \sum[7][23]_i_3_n_0 ;
  wire \sum[7][23]_i_4_n_0 ;
  wire \sum[7][23]_i_5_n_0 ;
  wire \sum[7][27]_i_2_n_0 ;
  wire \sum[7][27]_i_3_n_0 ;
  wire \sum[7][27]_i_4_n_0 ;
  wire \sum[7][27]_i_5_n_0 ;
  wire \sum[7][27]_i_6_n_0 ;
  wire \sum[7][31]_i_2_n_0 ;
  wire \sum[7][31]_i_3_n_0 ;
  wire \sum[7][31]_i_4_n_0 ;
  wire \sum[7][31]_i_5_n_0 ;
  wire \sum_reg[12]_i_1_n_0 ;
  wire \sum_reg[17]_i_1_n_0 ;
  wire \sum_reg[23]_i_1_n_0 ;
  wire \sum_reg[28]_i_10_n_0 ;
  wire \sum_reg[28]_i_11_n_0 ;
  wire \sum_reg[28]_i_12_n_0 ;
  wire \sum_reg[28]_i_13_n_0 ;
  wire \sum_reg[28]_i_14_n_0 ;
  wire \sum_reg[28]_i_15_n_0 ;
  wire \sum_reg[28]_i_16_n_0 ;
  wire \sum_reg[28]_i_17_n_0 ;
  wire \sum_reg[28]_i_18_n_0 ;
  wire \sum_reg[28]_i_19_n_0 ;
  wire \sum_reg[28]_i_1_n_0 ;
  wire \sum_reg[28]_i_20_n_0 ;
  wire \sum_reg[28]_i_21_n_0 ;
  wire \sum_reg[28]_i_22_n_0 ;
  wire \sum_reg[28]_i_23_n_0 ;
  wire \sum_reg[28]_i_24_n_0 ;
  wire \sum_reg[28]_i_25_n_0 ;
  wire \sum_reg[28]_i_26_n_0 ;
  wire \sum_reg[28]_i_27_n_0 ;
  wire \sum_reg[28]_i_28_n_0 ;
  wire \sum_reg[28]_i_29_n_0 ;
  wire \sum_reg[28]_i_2_n_1 ;
  wire \sum_reg[28]_i_2_n_2 ;
  wire \sum_reg[28]_i_2_n_3 ;
  wire \sum_reg[28]_i_2_n_4 ;
  wire \sum_reg[28]_i_2_n_5 ;
  wire \sum_reg[28]_i_2_n_6 ;
  wire \sum_reg[28]_i_2_n_7 ;
  wire \sum_reg[28]_i_30_n_0 ;
  wire \sum_reg[28]_i_31_n_0 ;
  wire \sum_reg[28]_i_32_n_0 ;
  wire \sum_reg[28]_i_3_n_0 ;
  wire \sum_reg[28]_i_3_n_1 ;
  wire \sum_reg[28]_i_3_n_2 ;
  wire \sum_reg[28]_i_3_n_3 ;
  wire \sum_reg[28]_i_3_n_4 ;
  wire \sum_reg[28]_i_3_n_5 ;
  wire \sum_reg[28]_i_3_n_6 ;
  wire \sum_reg[28]_i_3_n_7 ;
  wire \sum_reg[28]_i_4_n_0 ;
  wire \sum_reg[28]_i_4_n_1 ;
  wire \sum_reg[28]_i_4_n_2 ;
  wire \sum_reg[28]_i_4_n_3 ;
  wire \sum_reg[28]_i_4_n_4 ;
  wire \sum_reg[28]_i_4_n_5 ;
  wire \sum_reg[28]_i_4_n_6 ;
  wire \sum_reg[28]_i_4_n_7 ;
  wire \sum_reg[28]_i_5_n_0 ;
  wire \sum_reg[28]_i_5_n_1 ;
  wire \sum_reg[28]_i_5_n_2 ;
  wire \sum_reg[28]_i_5_n_3 ;
  wire \sum_reg[28]_i_5_n_4 ;
  wire \sum_reg[28]_i_5_n_5 ;
  wire \sum_reg[28]_i_5_n_6 ;
  wire \sum_reg[28]_i_5_n_7 ;
  wire \sum_reg[28]_i_6_n_0 ;
  wire \sum_reg[28]_i_6_n_1 ;
  wire \sum_reg[28]_i_6_n_2 ;
  wire \sum_reg[28]_i_6_n_3 ;
  wire \sum_reg[28]_i_6_n_4 ;
  wire \sum_reg[28]_i_6_n_5 ;
  wire \sum_reg[28]_i_6_n_6 ;
  wire \sum_reg[28]_i_6_n_7 ;
  wire \sum_reg[28]_i_7_n_0 ;
  wire \sum_reg[28]_i_7_n_1 ;
  wire \sum_reg[28]_i_7_n_2 ;
  wire \sum_reg[28]_i_7_n_3 ;
  wire \sum_reg[28]_i_7_n_4 ;
  wire \sum_reg[28]_i_7_n_5 ;
  wire \sum_reg[28]_i_7_n_6 ;
  wire \sum_reg[28]_i_7_n_7 ;
  wire \sum_reg[28]_i_8_n_0 ;
  wire \sum_reg[28]_i_9_n_0 ;
  wire \sum_reg[35]_i_1_n_0 ;
  wire \sum_reg[36]_i_1_n_0 ;
  wire \sum_reg[5]_i_1_n_0 ;
  wire [31:0]\sum_reg[7] ;
  wire \sum_reg[7][11]_i_1_n_0 ;
  wire \sum_reg[7][11]_i_1_n_1 ;
  wire \sum_reg[7][11]_i_1_n_2 ;
  wire \sum_reg[7][11]_i_1_n_3 ;
  wire \sum_reg[7][15]_i_1_n_0 ;
  wire \sum_reg[7][15]_i_1_n_1 ;
  wire \sum_reg[7][15]_i_1_n_2 ;
  wire \sum_reg[7][15]_i_1_n_3 ;
  wire \sum_reg[7][19]_i_1_n_0 ;
  wire \sum_reg[7][19]_i_1_n_1 ;
  wire \sum_reg[7][19]_i_1_n_2 ;
  wire \sum_reg[7][19]_i_1_n_3 ;
  wire \sum_reg[7][23]_i_1_n_0 ;
  wire \sum_reg[7][23]_i_1_n_1 ;
  wire \sum_reg[7][23]_i_1_n_2 ;
  wire \sum_reg[7][23]_i_1_n_3 ;
  wire \sum_reg[7][27]_i_1_n_0 ;
  wire \sum_reg[7][27]_i_1_n_1 ;
  wire \sum_reg[7][27]_i_1_n_2 ;
  wire \sum_reg[7][27]_i_1_n_3 ;
  wire \sum_reg[7][31]_i_1_n_1 ;
  wire \sum_reg[7][31]_i_1_n_2 ;
  wire \sum_reg[7][31]_i_1_n_3 ;
  wire \sum_reg_n_0_[30][0] ;
  wire \sum_reg_n_0_[30][10] ;
  wire \sum_reg_n_0_[30][11] ;
  wire \sum_reg_n_0_[30][12] ;
  wire \sum_reg_n_0_[30][13] ;
  wire \sum_reg_n_0_[30][14] ;
  wire \sum_reg_n_0_[30][15] ;
  wire \sum_reg_n_0_[30][16] ;
  wire \sum_reg_n_0_[30][17] ;
  wire \sum_reg_n_0_[30][18] ;
  wire \sum_reg_n_0_[30][19] ;
  wire \sum_reg_n_0_[30][1] ;
  wire \sum_reg_n_0_[30][20] ;
  wire \sum_reg_n_0_[30][21] ;
  wire \sum_reg_n_0_[30][22] ;
  wire \sum_reg_n_0_[30][23] ;
  wire \sum_reg_n_0_[30][24] ;
  wire \sum_reg_n_0_[30][25] ;
  wire \sum_reg_n_0_[30][26] ;
  wire \sum_reg_n_0_[30][27] ;
  wire \sum_reg_n_0_[30][28] ;
  wire \sum_reg_n_0_[30][29] ;
  wire \sum_reg_n_0_[30][2] ;
  wire \sum_reg_n_0_[30][30] ;
  wire \sum_reg_n_0_[30][31] ;
  wire \sum_reg_n_0_[30][3] ;
  wire \sum_reg_n_0_[30][4] ;
  wire \sum_reg_n_0_[30][5] ;
  wire \sum_reg_n_0_[30][6] ;
  wire \sum_reg_n_0_[30][7] ;
  wire \sum_reg_n_0_[30][8] ;
  wire \sum_reg_n_0_[30][9] ;
  wire \sum_reg_n_100_[0] ;
  wire \sum_reg_n_100_[11] ;
  wire \sum_reg_n_100_[12] ;
  wire \sum_reg_n_100_[15] ;
  wire \sum_reg_n_100_[16] ;
  wire \sum_reg_n_100_[17] ;
  wire \sum_reg_n_100_[18] ;
  wire \sum_reg_n_100_[19] ;
  wire \sum_reg_n_100_[20] ;
  wire \sum_reg_n_100_[23] ;
  wire \sum_reg_n_100_[24] ;
  wire \sum_reg_n_100_[27] ;
  wire \sum_reg_n_100_[31] ;
  wire \sum_reg_n_100_[32] ;
  wire \sum_reg_n_100_[35] ;
  wire \sum_reg_n_100_[3] ;
  wire \sum_reg_n_100_[4] ;
  wire \sum_reg_n_100_[8] ;
  wire \sum_reg_n_101_[0] ;
  wire \sum_reg_n_101_[11] ;
  wire \sum_reg_n_101_[12] ;
  wire \sum_reg_n_101_[15] ;
  wire \sum_reg_n_101_[16] ;
  wire \sum_reg_n_101_[17] ;
  wire \sum_reg_n_101_[18] ;
  wire \sum_reg_n_101_[19] ;
  wire \sum_reg_n_101_[20] ;
  wire \sum_reg_n_101_[23] ;
  wire \sum_reg_n_101_[24] ;
  wire \sum_reg_n_101_[27] ;
  wire \sum_reg_n_101_[31] ;
  wire \sum_reg_n_101_[32] ;
  wire \sum_reg_n_101_[35] ;
  wire \sum_reg_n_101_[3] ;
  wire \sum_reg_n_101_[4] ;
  wire \sum_reg_n_101_[8] ;
  wire \sum_reg_n_102_[0] ;
  wire \sum_reg_n_102_[11] ;
  wire \sum_reg_n_102_[12] ;
  wire \sum_reg_n_102_[15] ;
  wire \sum_reg_n_102_[16] ;
  wire \sum_reg_n_102_[17] ;
  wire \sum_reg_n_102_[18] ;
  wire \sum_reg_n_102_[19] ;
  wire \sum_reg_n_102_[20] ;
  wire \sum_reg_n_102_[23] ;
  wire \sum_reg_n_102_[24] ;
  wire \sum_reg_n_102_[27] ;
  wire \sum_reg_n_102_[31] ;
  wire \sum_reg_n_102_[32] ;
  wire \sum_reg_n_102_[35] ;
  wire \sum_reg_n_102_[3] ;
  wire \sum_reg_n_102_[4] ;
  wire \sum_reg_n_102_[8] ;
  wire \sum_reg_n_103_[0] ;
  wire \sum_reg_n_103_[11] ;
  wire \sum_reg_n_103_[12] ;
  wire \sum_reg_n_103_[15] ;
  wire \sum_reg_n_103_[16] ;
  wire \sum_reg_n_103_[17] ;
  wire \sum_reg_n_103_[18] ;
  wire \sum_reg_n_103_[19] ;
  wire \sum_reg_n_103_[20] ;
  wire \sum_reg_n_103_[23] ;
  wire \sum_reg_n_103_[24] ;
  wire \sum_reg_n_103_[27] ;
  wire \sum_reg_n_103_[31] ;
  wire \sum_reg_n_103_[32] ;
  wire \sum_reg_n_103_[35] ;
  wire \sum_reg_n_103_[3] ;
  wire \sum_reg_n_103_[4] ;
  wire \sum_reg_n_103_[8] ;
  wire \sum_reg_n_104_[0] ;
  wire \sum_reg_n_104_[11] ;
  wire \sum_reg_n_104_[12] ;
  wire \sum_reg_n_104_[15] ;
  wire \sum_reg_n_104_[16] ;
  wire \sum_reg_n_104_[17] ;
  wire \sum_reg_n_104_[18] ;
  wire \sum_reg_n_104_[19] ;
  wire \sum_reg_n_104_[20] ;
  wire \sum_reg_n_104_[23] ;
  wire \sum_reg_n_104_[24] ;
  wire \sum_reg_n_104_[27] ;
  wire \sum_reg_n_104_[31] ;
  wire \sum_reg_n_104_[32] ;
  wire \sum_reg_n_104_[35] ;
  wire \sum_reg_n_104_[3] ;
  wire \sum_reg_n_104_[4] ;
  wire \sum_reg_n_104_[8] ;
  wire \sum_reg_n_105_[0] ;
  wire \sum_reg_n_105_[11] ;
  wire \sum_reg_n_105_[12] ;
  wire \sum_reg_n_105_[15] ;
  wire \sum_reg_n_105_[16] ;
  wire \sum_reg_n_105_[17] ;
  wire \sum_reg_n_105_[18] ;
  wire \sum_reg_n_105_[19] ;
  wire \sum_reg_n_105_[20] ;
  wire \sum_reg_n_105_[23] ;
  wire \sum_reg_n_105_[24] ;
  wire \sum_reg_n_105_[27] ;
  wire \sum_reg_n_105_[31] ;
  wire \sum_reg_n_105_[32] ;
  wire \sum_reg_n_105_[35] ;
  wire \sum_reg_n_105_[3] ;
  wire \sum_reg_n_105_[4] ;
  wire \sum_reg_n_105_[8] ;
  wire \sum_reg_n_106_[12] ;
  wire \sum_reg_n_106_[13] ;
  wire \sum_reg_n_106_[16] ;
  wire \sum_reg_n_106_[17] ;
  wire \sum_reg_n_106_[18] ;
  wire \sum_reg_n_106_[19] ;
  wire \sum_reg_n_106_[1] ;
  wire \sum_reg_n_106_[20] ;
  wire \sum_reg_n_106_[21] ;
  wire \sum_reg_n_106_[24] ;
  wire \sum_reg_n_106_[25] ;
  wire \sum_reg_n_106_[28] ;
  wire \sum_reg_n_106_[32] ;
  wire \sum_reg_n_106_[33] ;
  wire \sum_reg_n_106_[36] ;
  wire \sum_reg_n_106_[4] ;
  wire \sum_reg_n_106_[5] ;
  wire \sum_reg_n_106_[9] ;
  wire \sum_reg_n_107_[12] ;
  wire \sum_reg_n_107_[13] ;
  wire \sum_reg_n_107_[16] ;
  wire \sum_reg_n_107_[17] ;
  wire \sum_reg_n_107_[18] ;
  wire \sum_reg_n_107_[19] ;
  wire \sum_reg_n_107_[1] ;
  wire \sum_reg_n_107_[20] ;
  wire \sum_reg_n_107_[21] ;
  wire \sum_reg_n_107_[24] ;
  wire \sum_reg_n_107_[25] ;
  wire \sum_reg_n_107_[28] ;
  wire \sum_reg_n_107_[32] ;
  wire \sum_reg_n_107_[33] ;
  wire \sum_reg_n_107_[36] ;
  wire \sum_reg_n_107_[4] ;
  wire \sum_reg_n_107_[5] ;
  wire \sum_reg_n_107_[9] ;
  wire \sum_reg_n_108_[12] ;
  wire \sum_reg_n_108_[13] ;
  wire \sum_reg_n_108_[16] ;
  wire \sum_reg_n_108_[17] ;
  wire \sum_reg_n_108_[18] ;
  wire \sum_reg_n_108_[19] ;
  wire \sum_reg_n_108_[1] ;
  wire \sum_reg_n_108_[20] ;
  wire \sum_reg_n_108_[21] ;
  wire \sum_reg_n_108_[24] ;
  wire \sum_reg_n_108_[25] ;
  wire \sum_reg_n_108_[28] ;
  wire \sum_reg_n_108_[32] ;
  wire \sum_reg_n_108_[33] ;
  wire \sum_reg_n_108_[36] ;
  wire \sum_reg_n_108_[4] ;
  wire \sum_reg_n_108_[5] ;
  wire \sum_reg_n_108_[9] ;
  wire \sum_reg_n_109_[12] ;
  wire \sum_reg_n_109_[13] ;
  wire \sum_reg_n_109_[16] ;
  wire \sum_reg_n_109_[17] ;
  wire \sum_reg_n_109_[18] ;
  wire \sum_reg_n_109_[19] ;
  wire \sum_reg_n_109_[1] ;
  wire \sum_reg_n_109_[20] ;
  wire \sum_reg_n_109_[21] ;
  wire \sum_reg_n_109_[24] ;
  wire \sum_reg_n_109_[25] ;
  wire \sum_reg_n_109_[28] ;
  wire \sum_reg_n_109_[32] ;
  wire \sum_reg_n_109_[33] ;
  wire \sum_reg_n_109_[36] ;
  wire \sum_reg_n_109_[4] ;
  wire \sum_reg_n_109_[5] ;
  wire \sum_reg_n_109_[9] ;
  wire \sum_reg_n_110_[12] ;
  wire \sum_reg_n_110_[13] ;
  wire \sum_reg_n_110_[16] ;
  wire \sum_reg_n_110_[17] ;
  wire \sum_reg_n_110_[18] ;
  wire \sum_reg_n_110_[19] ;
  wire \sum_reg_n_110_[1] ;
  wire \sum_reg_n_110_[20] ;
  wire \sum_reg_n_110_[21] ;
  wire \sum_reg_n_110_[24] ;
  wire \sum_reg_n_110_[25] ;
  wire \sum_reg_n_110_[28] ;
  wire \sum_reg_n_110_[32] ;
  wire \sum_reg_n_110_[33] ;
  wire \sum_reg_n_110_[36] ;
  wire \sum_reg_n_110_[4] ;
  wire \sum_reg_n_110_[5] ;
  wire \sum_reg_n_110_[9] ;
  wire \sum_reg_n_111_[12] ;
  wire \sum_reg_n_111_[13] ;
  wire \sum_reg_n_111_[16] ;
  wire \sum_reg_n_111_[17] ;
  wire \sum_reg_n_111_[18] ;
  wire \sum_reg_n_111_[19] ;
  wire \sum_reg_n_111_[1] ;
  wire \sum_reg_n_111_[20] ;
  wire \sum_reg_n_111_[21] ;
  wire \sum_reg_n_111_[24] ;
  wire \sum_reg_n_111_[25] ;
  wire \sum_reg_n_111_[28] ;
  wire \sum_reg_n_111_[32] ;
  wire \sum_reg_n_111_[33] ;
  wire \sum_reg_n_111_[36] ;
  wire \sum_reg_n_111_[4] ;
  wire \sum_reg_n_111_[5] ;
  wire \sum_reg_n_111_[9] ;
  wire \sum_reg_n_112_[12] ;
  wire \sum_reg_n_112_[13] ;
  wire \sum_reg_n_112_[16] ;
  wire \sum_reg_n_112_[17] ;
  wire \sum_reg_n_112_[18] ;
  wire \sum_reg_n_112_[19] ;
  wire \sum_reg_n_112_[1] ;
  wire \sum_reg_n_112_[20] ;
  wire \sum_reg_n_112_[21] ;
  wire \sum_reg_n_112_[24] ;
  wire \sum_reg_n_112_[25] ;
  wire \sum_reg_n_112_[28] ;
  wire \sum_reg_n_112_[32] ;
  wire \sum_reg_n_112_[33] ;
  wire \sum_reg_n_112_[36] ;
  wire \sum_reg_n_112_[4] ;
  wire \sum_reg_n_112_[5] ;
  wire \sum_reg_n_112_[9] ;
  wire \sum_reg_n_113_[12] ;
  wire \sum_reg_n_113_[13] ;
  wire \sum_reg_n_113_[16] ;
  wire \sum_reg_n_113_[17] ;
  wire \sum_reg_n_113_[18] ;
  wire \sum_reg_n_113_[19] ;
  wire \sum_reg_n_113_[1] ;
  wire \sum_reg_n_113_[20] ;
  wire \sum_reg_n_113_[21] ;
  wire \sum_reg_n_113_[24] ;
  wire \sum_reg_n_113_[25] ;
  wire \sum_reg_n_113_[28] ;
  wire \sum_reg_n_113_[32] ;
  wire \sum_reg_n_113_[33] ;
  wire \sum_reg_n_113_[36] ;
  wire \sum_reg_n_113_[4] ;
  wire \sum_reg_n_113_[5] ;
  wire \sum_reg_n_113_[9] ;
  wire \sum_reg_n_114_[12] ;
  wire \sum_reg_n_114_[13] ;
  wire \sum_reg_n_114_[16] ;
  wire \sum_reg_n_114_[17] ;
  wire \sum_reg_n_114_[18] ;
  wire \sum_reg_n_114_[19] ;
  wire \sum_reg_n_114_[1] ;
  wire \sum_reg_n_114_[20] ;
  wire \sum_reg_n_114_[21] ;
  wire \sum_reg_n_114_[24] ;
  wire \sum_reg_n_114_[25] ;
  wire \sum_reg_n_114_[28] ;
  wire \sum_reg_n_114_[32] ;
  wire \sum_reg_n_114_[33] ;
  wire \sum_reg_n_114_[36] ;
  wire \sum_reg_n_114_[4] ;
  wire \sum_reg_n_114_[5] ;
  wire \sum_reg_n_114_[9] ;
  wire \sum_reg_n_115_[12] ;
  wire \sum_reg_n_115_[13] ;
  wire \sum_reg_n_115_[16] ;
  wire \sum_reg_n_115_[17] ;
  wire \sum_reg_n_115_[18] ;
  wire \sum_reg_n_115_[19] ;
  wire \sum_reg_n_115_[1] ;
  wire \sum_reg_n_115_[20] ;
  wire \sum_reg_n_115_[21] ;
  wire \sum_reg_n_115_[24] ;
  wire \sum_reg_n_115_[25] ;
  wire \sum_reg_n_115_[28] ;
  wire \sum_reg_n_115_[32] ;
  wire \sum_reg_n_115_[33] ;
  wire \sum_reg_n_115_[36] ;
  wire \sum_reg_n_115_[4] ;
  wire \sum_reg_n_115_[5] ;
  wire \sum_reg_n_115_[9] ;
  wire \sum_reg_n_116_[12] ;
  wire \sum_reg_n_116_[13] ;
  wire \sum_reg_n_116_[16] ;
  wire \sum_reg_n_116_[17] ;
  wire \sum_reg_n_116_[18] ;
  wire \sum_reg_n_116_[19] ;
  wire \sum_reg_n_116_[1] ;
  wire \sum_reg_n_116_[20] ;
  wire \sum_reg_n_116_[21] ;
  wire \sum_reg_n_116_[24] ;
  wire \sum_reg_n_116_[25] ;
  wire \sum_reg_n_116_[28] ;
  wire \sum_reg_n_116_[32] ;
  wire \sum_reg_n_116_[33] ;
  wire \sum_reg_n_116_[36] ;
  wire \sum_reg_n_116_[4] ;
  wire \sum_reg_n_116_[5] ;
  wire \sum_reg_n_116_[9] ;
  wire \sum_reg_n_117_[12] ;
  wire \sum_reg_n_117_[13] ;
  wire \sum_reg_n_117_[16] ;
  wire \sum_reg_n_117_[17] ;
  wire \sum_reg_n_117_[18] ;
  wire \sum_reg_n_117_[19] ;
  wire \sum_reg_n_117_[1] ;
  wire \sum_reg_n_117_[20] ;
  wire \sum_reg_n_117_[21] ;
  wire \sum_reg_n_117_[24] ;
  wire \sum_reg_n_117_[25] ;
  wire \sum_reg_n_117_[28] ;
  wire \sum_reg_n_117_[32] ;
  wire \sum_reg_n_117_[33] ;
  wire \sum_reg_n_117_[36] ;
  wire \sum_reg_n_117_[4] ;
  wire \sum_reg_n_117_[5] ;
  wire \sum_reg_n_117_[9] ;
  wire \sum_reg_n_118_[12] ;
  wire \sum_reg_n_118_[13] ;
  wire \sum_reg_n_118_[16] ;
  wire \sum_reg_n_118_[17] ;
  wire \sum_reg_n_118_[18] ;
  wire \sum_reg_n_118_[19] ;
  wire \sum_reg_n_118_[1] ;
  wire \sum_reg_n_118_[20] ;
  wire \sum_reg_n_118_[21] ;
  wire \sum_reg_n_118_[24] ;
  wire \sum_reg_n_118_[25] ;
  wire \sum_reg_n_118_[28] ;
  wire \sum_reg_n_118_[32] ;
  wire \sum_reg_n_118_[33] ;
  wire \sum_reg_n_118_[36] ;
  wire \sum_reg_n_118_[4] ;
  wire \sum_reg_n_118_[5] ;
  wire \sum_reg_n_118_[9] ;
  wire \sum_reg_n_119_[12] ;
  wire \sum_reg_n_119_[13] ;
  wire \sum_reg_n_119_[16] ;
  wire \sum_reg_n_119_[17] ;
  wire \sum_reg_n_119_[18] ;
  wire \sum_reg_n_119_[19] ;
  wire \sum_reg_n_119_[1] ;
  wire \sum_reg_n_119_[20] ;
  wire \sum_reg_n_119_[21] ;
  wire \sum_reg_n_119_[24] ;
  wire \sum_reg_n_119_[25] ;
  wire \sum_reg_n_119_[28] ;
  wire \sum_reg_n_119_[32] ;
  wire \sum_reg_n_119_[33] ;
  wire \sum_reg_n_119_[36] ;
  wire \sum_reg_n_119_[4] ;
  wire \sum_reg_n_119_[5] ;
  wire \sum_reg_n_119_[9] ;
  wire \sum_reg_n_120_[12] ;
  wire \sum_reg_n_120_[13] ;
  wire \sum_reg_n_120_[16] ;
  wire \sum_reg_n_120_[17] ;
  wire \sum_reg_n_120_[18] ;
  wire \sum_reg_n_120_[19] ;
  wire \sum_reg_n_120_[1] ;
  wire \sum_reg_n_120_[20] ;
  wire \sum_reg_n_120_[21] ;
  wire \sum_reg_n_120_[24] ;
  wire \sum_reg_n_120_[25] ;
  wire \sum_reg_n_120_[28] ;
  wire \sum_reg_n_120_[32] ;
  wire \sum_reg_n_120_[33] ;
  wire \sum_reg_n_120_[36] ;
  wire \sum_reg_n_120_[4] ;
  wire \sum_reg_n_120_[5] ;
  wire \sum_reg_n_120_[9] ;
  wire \sum_reg_n_121_[12] ;
  wire \sum_reg_n_121_[13] ;
  wire \sum_reg_n_121_[16] ;
  wire \sum_reg_n_121_[17] ;
  wire \sum_reg_n_121_[18] ;
  wire \sum_reg_n_121_[19] ;
  wire \sum_reg_n_121_[1] ;
  wire \sum_reg_n_121_[20] ;
  wire \sum_reg_n_121_[21] ;
  wire \sum_reg_n_121_[24] ;
  wire \sum_reg_n_121_[25] ;
  wire \sum_reg_n_121_[28] ;
  wire \sum_reg_n_121_[32] ;
  wire \sum_reg_n_121_[33] ;
  wire \sum_reg_n_121_[36] ;
  wire \sum_reg_n_121_[4] ;
  wire \sum_reg_n_121_[5] ;
  wire \sum_reg_n_121_[9] ;
  wire \sum_reg_n_122_[12] ;
  wire \sum_reg_n_122_[13] ;
  wire \sum_reg_n_122_[16] ;
  wire \sum_reg_n_122_[17] ;
  wire \sum_reg_n_122_[18] ;
  wire \sum_reg_n_122_[19] ;
  wire \sum_reg_n_122_[1] ;
  wire \sum_reg_n_122_[20] ;
  wire \sum_reg_n_122_[21] ;
  wire \sum_reg_n_122_[24] ;
  wire \sum_reg_n_122_[25] ;
  wire \sum_reg_n_122_[28] ;
  wire \sum_reg_n_122_[32] ;
  wire \sum_reg_n_122_[33] ;
  wire \sum_reg_n_122_[36] ;
  wire \sum_reg_n_122_[4] ;
  wire \sum_reg_n_122_[5] ;
  wire \sum_reg_n_122_[9] ;
  wire \sum_reg_n_123_[12] ;
  wire \sum_reg_n_123_[13] ;
  wire \sum_reg_n_123_[16] ;
  wire \sum_reg_n_123_[17] ;
  wire \sum_reg_n_123_[18] ;
  wire \sum_reg_n_123_[19] ;
  wire \sum_reg_n_123_[1] ;
  wire \sum_reg_n_123_[20] ;
  wire \sum_reg_n_123_[21] ;
  wire \sum_reg_n_123_[24] ;
  wire \sum_reg_n_123_[25] ;
  wire \sum_reg_n_123_[28] ;
  wire \sum_reg_n_123_[32] ;
  wire \sum_reg_n_123_[33] ;
  wire \sum_reg_n_123_[36] ;
  wire \sum_reg_n_123_[4] ;
  wire \sum_reg_n_123_[5] ;
  wire \sum_reg_n_123_[9] ;
  wire \sum_reg_n_124_[12] ;
  wire \sum_reg_n_124_[13] ;
  wire \sum_reg_n_124_[16] ;
  wire \sum_reg_n_124_[17] ;
  wire \sum_reg_n_124_[18] ;
  wire \sum_reg_n_124_[19] ;
  wire \sum_reg_n_124_[1] ;
  wire \sum_reg_n_124_[20] ;
  wire \sum_reg_n_124_[21] ;
  wire \sum_reg_n_124_[24] ;
  wire \sum_reg_n_124_[25] ;
  wire \sum_reg_n_124_[28] ;
  wire \sum_reg_n_124_[32] ;
  wire \sum_reg_n_124_[33] ;
  wire \sum_reg_n_124_[36] ;
  wire \sum_reg_n_124_[4] ;
  wire \sum_reg_n_124_[5] ;
  wire \sum_reg_n_124_[9] ;
  wire \sum_reg_n_125_[12] ;
  wire \sum_reg_n_125_[13] ;
  wire \sum_reg_n_125_[16] ;
  wire \sum_reg_n_125_[17] ;
  wire \sum_reg_n_125_[18] ;
  wire \sum_reg_n_125_[19] ;
  wire \sum_reg_n_125_[1] ;
  wire \sum_reg_n_125_[20] ;
  wire \sum_reg_n_125_[21] ;
  wire \sum_reg_n_125_[24] ;
  wire \sum_reg_n_125_[25] ;
  wire \sum_reg_n_125_[28] ;
  wire \sum_reg_n_125_[32] ;
  wire \sum_reg_n_125_[33] ;
  wire \sum_reg_n_125_[36] ;
  wire \sum_reg_n_125_[4] ;
  wire \sum_reg_n_125_[5] ;
  wire \sum_reg_n_125_[9] ;
  wire \sum_reg_n_126_[12] ;
  wire \sum_reg_n_126_[13] ;
  wire \sum_reg_n_126_[16] ;
  wire \sum_reg_n_126_[17] ;
  wire \sum_reg_n_126_[18] ;
  wire \sum_reg_n_126_[19] ;
  wire \sum_reg_n_126_[1] ;
  wire \sum_reg_n_126_[20] ;
  wire \sum_reg_n_126_[21] ;
  wire \sum_reg_n_126_[24] ;
  wire \sum_reg_n_126_[25] ;
  wire \sum_reg_n_126_[28] ;
  wire \sum_reg_n_126_[32] ;
  wire \sum_reg_n_126_[33] ;
  wire \sum_reg_n_126_[36] ;
  wire \sum_reg_n_126_[4] ;
  wire \sum_reg_n_126_[5] ;
  wire \sum_reg_n_126_[9] ;
  wire \sum_reg_n_127_[12] ;
  wire \sum_reg_n_127_[13] ;
  wire \sum_reg_n_127_[16] ;
  wire \sum_reg_n_127_[17] ;
  wire \sum_reg_n_127_[18] ;
  wire \sum_reg_n_127_[19] ;
  wire \sum_reg_n_127_[1] ;
  wire \sum_reg_n_127_[20] ;
  wire \sum_reg_n_127_[21] ;
  wire \sum_reg_n_127_[24] ;
  wire \sum_reg_n_127_[25] ;
  wire \sum_reg_n_127_[28] ;
  wire \sum_reg_n_127_[32] ;
  wire \sum_reg_n_127_[33] ;
  wire \sum_reg_n_127_[36] ;
  wire \sum_reg_n_127_[4] ;
  wire \sum_reg_n_127_[5] ;
  wire \sum_reg_n_127_[9] ;
  wire \sum_reg_n_128_[12] ;
  wire \sum_reg_n_128_[13] ;
  wire \sum_reg_n_128_[16] ;
  wire \sum_reg_n_128_[17] ;
  wire \sum_reg_n_128_[18] ;
  wire \sum_reg_n_128_[19] ;
  wire \sum_reg_n_128_[1] ;
  wire \sum_reg_n_128_[20] ;
  wire \sum_reg_n_128_[21] ;
  wire \sum_reg_n_128_[24] ;
  wire \sum_reg_n_128_[25] ;
  wire \sum_reg_n_128_[28] ;
  wire \sum_reg_n_128_[32] ;
  wire \sum_reg_n_128_[33] ;
  wire \sum_reg_n_128_[36] ;
  wire \sum_reg_n_128_[4] ;
  wire \sum_reg_n_128_[5] ;
  wire \sum_reg_n_128_[9] ;
  wire \sum_reg_n_129_[12] ;
  wire \sum_reg_n_129_[13] ;
  wire \sum_reg_n_129_[16] ;
  wire \sum_reg_n_129_[17] ;
  wire \sum_reg_n_129_[18] ;
  wire \sum_reg_n_129_[19] ;
  wire \sum_reg_n_129_[1] ;
  wire \sum_reg_n_129_[20] ;
  wire \sum_reg_n_129_[21] ;
  wire \sum_reg_n_129_[24] ;
  wire \sum_reg_n_129_[25] ;
  wire \sum_reg_n_129_[28] ;
  wire \sum_reg_n_129_[32] ;
  wire \sum_reg_n_129_[33] ;
  wire \sum_reg_n_129_[36] ;
  wire \sum_reg_n_129_[4] ;
  wire \sum_reg_n_129_[5] ;
  wire \sum_reg_n_129_[9] ;
  wire \sum_reg_n_130_[12] ;
  wire \sum_reg_n_130_[13] ;
  wire \sum_reg_n_130_[16] ;
  wire \sum_reg_n_130_[17] ;
  wire \sum_reg_n_130_[18] ;
  wire \sum_reg_n_130_[19] ;
  wire \sum_reg_n_130_[1] ;
  wire \sum_reg_n_130_[20] ;
  wire \sum_reg_n_130_[21] ;
  wire \sum_reg_n_130_[24] ;
  wire \sum_reg_n_130_[25] ;
  wire \sum_reg_n_130_[28] ;
  wire \sum_reg_n_130_[32] ;
  wire \sum_reg_n_130_[33] ;
  wire \sum_reg_n_130_[36] ;
  wire \sum_reg_n_130_[4] ;
  wire \sum_reg_n_130_[5] ;
  wire \sum_reg_n_130_[9] ;
  wire \sum_reg_n_131_[12] ;
  wire \sum_reg_n_131_[13] ;
  wire \sum_reg_n_131_[16] ;
  wire \sum_reg_n_131_[17] ;
  wire \sum_reg_n_131_[18] ;
  wire \sum_reg_n_131_[19] ;
  wire \sum_reg_n_131_[1] ;
  wire \sum_reg_n_131_[20] ;
  wire \sum_reg_n_131_[21] ;
  wire \sum_reg_n_131_[24] ;
  wire \sum_reg_n_131_[25] ;
  wire \sum_reg_n_131_[28] ;
  wire \sum_reg_n_131_[32] ;
  wire \sum_reg_n_131_[33] ;
  wire \sum_reg_n_131_[36] ;
  wire \sum_reg_n_131_[4] ;
  wire \sum_reg_n_131_[5] ;
  wire \sum_reg_n_131_[9] ;
  wire \sum_reg_n_132_[12] ;
  wire \sum_reg_n_132_[13] ;
  wire \sum_reg_n_132_[16] ;
  wire \sum_reg_n_132_[17] ;
  wire \sum_reg_n_132_[18] ;
  wire \sum_reg_n_132_[19] ;
  wire \sum_reg_n_132_[1] ;
  wire \sum_reg_n_132_[20] ;
  wire \sum_reg_n_132_[21] ;
  wire \sum_reg_n_132_[24] ;
  wire \sum_reg_n_132_[25] ;
  wire \sum_reg_n_132_[28] ;
  wire \sum_reg_n_132_[32] ;
  wire \sum_reg_n_132_[33] ;
  wire \sum_reg_n_132_[36] ;
  wire \sum_reg_n_132_[4] ;
  wire \sum_reg_n_132_[5] ;
  wire \sum_reg_n_132_[9] ;
  wire \sum_reg_n_133_[12] ;
  wire \sum_reg_n_133_[13] ;
  wire \sum_reg_n_133_[16] ;
  wire \sum_reg_n_133_[17] ;
  wire \sum_reg_n_133_[18] ;
  wire \sum_reg_n_133_[19] ;
  wire \sum_reg_n_133_[1] ;
  wire \sum_reg_n_133_[20] ;
  wire \sum_reg_n_133_[21] ;
  wire \sum_reg_n_133_[24] ;
  wire \sum_reg_n_133_[25] ;
  wire \sum_reg_n_133_[28] ;
  wire \sum_reg_n_133_[32] ;
  wire \sum_reg_n_133_[33] ;
  wire \sum_reg_n_133_[36] ;
  wire \sum_reg_n_133_[4] ;
  wire \sum_reg_n_133_[5] ;
  wire \sum_reg_n_133_[9] ;
  wire \sum_reg_n_134_[12] ;
  wire \sum_reg_n_134_[13] ;
  wire \sum_reg_n_134_[16] ;
  wire \sum_reg_n_134_[17] ;
  wire \sum_reg_n_134_[18] ;
  wire \sum_reg_n_134_[19] ;
  wire \sum_reg_n_134_[1] ;
  wire \sum_reg_n_134_[20] ;
  wire \sum_reg_n_134_[21] ;
  wire \sum_reg_n_134_[24] ;
  wire \sum_reg_n_134_[25] ;
  wire \sum_reg_n_134_[28] ;
  wire \sum_reg_n_134_[32] ;
  wire \sum_reg_n_134_[33] ;
  wire \sum_reg_n_134_[36] ;
  wire \sum_reg_n_134_[4] ;
  wire \sum_reg_n_134_[5] ;
  wire \sum_reg_n_134_[9] ;
  wire \sum_reg_n_135_[12] ;
  wire \sum_reg_n_135_[13] ;
  wire \sum_reg_n_135_[16] ;
  wire \sum_reg_n_135_[17] ;
  wire \sum_reg_n_135_[18] ;
  wire \sum_reg_n_135_[19] ;
  wire \sum_reg_n_135_[1] ;
  wire \sum_reg_n_135_[20] ;
  wire \sum_reg_n_135_[21] ;
  wire \sum_reg_n_135_[24] ;
  wire \sum_reg_n_135_[25] ;
  wire \sum_reg_n_135_[28] ;
  wire \sum_reg_n_135_[32] ;
  wire \sum_reg_n_135_[33] ;
  wire \sum_reg_n_135_[36] ;
  wire \sum_reg_n_135_[4] ;
  wire \sum_reg_n_135_[5] ;
  wire \sum_reg_n_135_[9] ;
  wire \sum_reg_n_136_[12] ;
  wire \sum_reg_n_136_[13] ;
  wire \sum_reg_n_136_[16] ;
  wire \sum_reg_n_136_[17] ;
  wire \sum_reg_n_136_[18] ;
  wire \sum_reg_n_136_[19] ;
  wire \sum_reg_n_136_[1] ;
  wire \sum_reg_n_136_[20] ;
  wire \sum_reg_n_136_[21] ;
  wire \sum_reg_n_136_[24] ;
  wire \sum_reg_n_136_[25] ;
  wire \sum_reg_n_136_[28] ;
  wire \sum_reg_n_136_[32] ;
  wire \sum_reg_n_136_[33] ;
  wire \sum_reg_n_136_[36] ;
  wire \sum_reg_n_136_[4] ;
  wire \sum_reg_n_136_[5] ;
  wire \sum_reg_n_136_[9] ;
  wire \sum_reg_n_137_[12] ;
  wire \sum_reg_n_137_[13] ;
  wire \sum_reg_n_137_[16] ;
  wire \sum_reg_n_137_[17] ;
  wire \sum_reg_n_137_[18] ;
  wire \sum_reg_n_137_[19] ;
  wire \sum_reg_n_137_[1] ;
  wire \sum_reg_n_137_[20] ;
  wire \sum_reg_n_137_[21] ;
  wire \sum_reg_n_137_[24] ;
  wire \sum_reg_n_137_[25] ;
  wire \sum_reg_n_137_[28] ;
  wire \sum_reg_n_137_[32] ;
  wire \sum_reg_n_137_[33] ;
  wire \sum_reg_n_137_[36] ;
  wire \sum_reg_n_137_[4] ;
  wire \sum_reg_n_137_[5] ;
  wire \sum_reg_n_137_[9] ;
  wire \sum_reg_n_138_[12] ;
  wire \sum_reg_n_138_[13] ;
  wire \sum_reg_n_138_[16] ;
  wire \sum_reg_n_138_[17] ;
  wire \sum_reg_n_138_[18] ;
  wire \sum_reg_n_138_[19] ;
  wire \sum_reg_n_138_[1] ;
  wire \sum_reg_n_138_[20] ;
  wire \sum_reg_n_138_[21] ;
  wire \sum_reg_n_138_[24] ;
  wire \sum_reg_n_138_[25] ;
  wire \sum_reg_n_138_[28] ;
  wire \sum_reg_n_138_[32] ;
  wire \sum_reg_n_138_[33] ;
  wire \sum_reg_n_138_[36] ;
  wire \sum_reg_n_138_[4] ;
  wire \sum_reg_n_138_[5] ;
  wire \sum_reg_n_138_[9] ;
  wire \sum_reg_n_139_[12] ;
  wire \sum_reg_n_139_[13] ;
  wire \sum_reg_n_139_[16] ;
  wire \sum_reg_n_139_[17] ;
  wire \sum_reg_n_139_[18] ;
  wire \sum_reg_n_139_[19] ;
  wire \sum_reg_n_139_[1] ;
  wire \sum_reg_n_139_[20] ;
  wire \sum_reg_n_139_[21] ;
  wire \sum_reg_n_139_[24] ;
  wire \sum_reg_n_139_[25] ;
  wire \sum_reg_n_139_[28] ;
  wire \sum_reg_n_139_[32] ;
  wire \sum_reg_n_139_[33] ;
  wire \sum_reg_n_139_[36] ;
  wire \sum_reg_n_139_[4] ;
  wire \sum_reg_n_139_[5] ;
  wire \sum_reg_n_139_[9] ;
  wire \sum_reg_n_140_[12] ;
  wire \sum_reg_n_140_[13] ;
  wire \sum_reg_n_140_[16] ;
  wire \sum_reg_n_140_[17] ;
  wire \sum_reg_n_140_[18] ;
  wire \sum_reg_n_140_[19] ;
  wire \sum_reg_n_140_[1] ;
  wire \sum_reg_n_140_[20] ;
  wire \sum_reg_n_140_[21] ;
  wire \sum_reg_n_140_[24] ;
  wire \sum_reg_n_140_[25] ;
  wire \sum_reg_n_140_[28] ;
  wire \sum_reg_n_140_[32] ;
  wire \sum_reg_n_140_[33] ;
  wire \sum_reg_n_140_[36] ;
  wire \sum_reg_n_140_[4] ;
  wire \sum_reg_n_140_[5] ;
  wire \sum_reg_n_140_[9] ;
  wire \sum_reg_n_141_[12] ;
  wire \sum_reg_n_141_[13] ;
  wire \sum_reg_n_141_[16] ;
  wire \sum_reg_n_141_[17] ;
  wire \sum_reg_n_141_[18] ;
  wire \sum_reg_n_141_[19] ;
  wire \sum_reg_n_141_[1] ;
  wire \sum_reg_n_141_[20] ;
  wire \sum_reg_n_141_[21] ;
  wire \sum_reg_n_141_[24] ;
  wire \sum_reg_n_141_[25] ;
  wire \sum_reg_n_141_[28] ;
  wire \sum_reg_n_141_[32] ;
  wire \sum_reg_n_141_[33] ;
  wire \sum_reg_n_141_[36] ;
  wire \sum_reg_n_141_[4] ;
  wire \sum_reg_n_141_[5] ;
  wire \sum_reg_n_141_[9] ;
  wire \sum_reg_n_142_[12] ;
  wire \sum_reg_n_142_[13] ;
  wire \sum_reg_n_142_[16] ;
  wire \sum_reg_n_142_[17] ;
  wire \sum_reg_n_142_[18] ;
  wire \sum_reg_n_142_[19] ;
  wire \sum_reg_n_142_[1] ;
  wire \sum_reg_n_142_[20] ;
  wire \sum_reg_n_142_[21] ;
  wire \sum_reg_n_142_[24] ;
  wire \sum_reg_n_142_[25] ;
  wire \sum_reg_n_142_[28] ;
  wire \sum_reg_n_142_[32] ;
  wire \sum_reg_n_142_[33] ;
  wire \sum_reg_n_142_[36] ;
  wire \sum_reg_n_142_[4] ;
  wire \sum_reg_n_142_[5] ;
  wire \sum_reg_n_142_[9] ;
  wire \sum_reg_n_143_[12] ;
  wire \sum_reg_n_143_[13] ;
  wire \sum_reg_n_143_[16] ;
  wire \sum_reg_n_143_[17] ;
  wire \sum_reg_n_143_[18] ;
  wire \sum_reg_n_143_[19] ;
  wire \sum_reg_n_143_[1] ;
  wire \sum_reg_n_143_[20] ;
  wire \sum_reg_n_143_[21] ;
  wire \sum_reg_n_143_[24] ;
  wire \sum_reg_n_143_[25] ;
  wire \sum_reg_n_143_[28] ;
  wire \sum_reg_n_143_[32] ;
  wire \sum_reg_n_143_[33] ;
  wire \sum_reg_n_143_[36] ;
  wire \sum_reg_n_143_[4] ;
  wire \sum_reg_n_143_[5] ;
  wire \sum_reg_n_143_[9] ;
  wire \sum_reg_n_144_[12] ;
  wire \sum_reg_n_144_[13] ;
  wire \sum_reg_n_144_[16] ;
  wire \sum_reg_n_144_[17] ;
  wire \sum_reg_n_144_[18] ;
  wire \sum_reg_n_144_[19] ;
  wire \sum_reg_n_144_[1] ;
  wire \sum_reg_n_144_[20] ;
  wire \sum_reg_n_144_[21] ;
  wire \sum_reg_n_144_[24] ;
  wire \sum_reg_n_144_[25] ;
  wire \sum_reg_n_144_[28] ;
  wire \sum_reg_n_144_[32] ;
  wire \sum_reg_n_144_[33] ;
  wire \sum_reg_n_144_[36] ;
  wire \sum_reg_n_144_[4] ;
  wire \sum_reg_n_144_[5] ;
  wire \sum_reg_n_144_[9] ;
  wire \sum_reg_n_145_[12] ;
  wire \sum_reg_n_145_[13] ;
  wire \sum_reg_n_145_[16] ;
  wire \sum_reg_n_145_[17] ;
  wire \sum_reg_n_145_[18] ;
  wire \sum_reg_n_145_[19] ;
  wire \sum_reg_n_145_[1] ;
  wire \sum_reg_n_145_[20] ;
  wire \sum_reg_n_145_[21] ;
  wire \sum_reg_n_145_[24] ;
  wire \sum_reg_n_145_[25] ;
  wire \sum_reg_n_145_[28] ;
  wire \sum_reg_n_145_[32] ;
  wire \sum_reg_n_145_[33] ;
  wire \sum_reg_n_145_[36] ;
  wire \sum_reg_n_145_[4] ;
  wire \sum_reg_n_145_[5] ;
  wire \sum_reg_n_145_[9] ;
  wire \sum_reg_n_146_[12] ;
  wire \sum_reg_n_146_[13] ;
  wire \sum_reg_n_146_[16] ;
  wire \sum_reg_n_146_[17] ;
  wire \sum_reg_n_146_[18] ;
  wire \sum_reg_n_146_[19] ;
  wire \sum_reg_n_146_[1] ;
  wire \sum_reg_n_146_[20] ;
  wire \sum_reg_n_146_[21] ;
  wire \sum_reg_n_146_[24] ;
  wire \sum_reg_n_146_[25] ;
  wire \sum_reg_n_146_[28] ;
  wire \sum_reg_n_146_[32] ;
  wire \sum_reg_n_146_[33] ;
  wire \sum_reg_n_146_[36] ;
  wire \sum_reg_n_146_[4] ;
  wire \sum_reg_n_146_[5] ;
  wire \sum_reg_n_146_[9] ;
  wire \sum_reg_n_147_[12] ;
  wire \sum_reg_n_147_[13] ;
  wire \sum_reg_n_147_[16] ;
  wire \sum_reg_n_147_[17] ;
  wire \sum_reg_n_147_[18] ;
  wire \sum_reg_n_147_[19] ;
  wire \sum_reg_n_147_[1] ;
  wire \sum_reg_n_147_[20] ;
  wire \sum_reg_n_147_[21] ;
  wire \sum_reg_n_147_[24] ;
  wire \sum_reg_n_147_[25] ;
  wire \sum_reg_n_147_[28] ;
  wire \sum_reg_n_147_[32] ;
  wire \sum_reg_n_147_[33] ;
  wire \sum_reg_n_147_[36] ;
  wire \sum_reg_n_147_[4] ;
  wire \sum_reg_n_147_[5] ;
  wire \sum_reg_n_147_[9] ;
  wire \sum_reg_n_148_[12] ;
  wire \sum_reg_n_148_[13] ;
  wire \sum_reg_n_148_[16] ;
  wire \sum_reg_n_148_[17] ;
  wire \sum_reg_n_148_[18] ;
  wire \sum_reg_n_148_[19] ;
  wire \sum_reg_n_148_[1] ;
  wire \sum_reg_n_148_[20] ;
  wire \sum_reg_n_148_[21] ;
  wire \sum_reg_n_148_[24] ;
  wire \sum_reg_n_148_[25] ;
  wire \sum_reg_n_148_[28] ;
  wire \sum_reg_n_148_[32] ;
  wire \sum_reg_n_148_[33] ;
  wire \sum_reg_n_148_[36] ;
  wire \sum_reg_n_148_[4] ;
  wire \sum_reg_n_148_[5] ;
  wire \sum_reg_n_148_[9] ;
  wire \sum_reg_n_149_[12] ;
  wire \sum_reg_n_149_[13] ;
  wire \sum_reg_n_149_[16] ;
  wire \sum_reg_n_149_[17] ;
  wire \sum_reg_n_149_[18] ;
  wire \sum_reg_n_149_[19] ;
  wire \sum_reg_n_149_[1] ;
  wire \sum_reg_n_149_[20] ;
  wire \sum_reg_n_149_[21] ;
  wire \sum_reg_n_149_[24] ;
  wire \sum_reg_n_149_[25] ;
  wire \sum_reg_n_149_[28] ;
  wire \sum_reg_n_149_[32] ;
  wire \sum_reg_n_149_[33] ;
  wire \sum_reg_n_149_[36] ;
  wire \sum_reg_n_149_[4] ;
  wire \sum_reg_n_149_[5] ;
  wire \sum_reg_n_149_[9] ;
  wire \sum_reg_n_150_[12] ;
  wire \sum_reg_n_150_[13] ;
  wire \sum_reg_n_150_[16] ;
  wire \sum_reg_n_150_[17] ;
  wire \sum_reg_n_150_[18] ;
  wire \sum_reg_n_150_[19] ;
  wire \sum_reg_n_150_[1] ;
  wire \sum_reg_n_150_[20] ;
  wire \sum_reg_n_150_[21] ;
  wire \sum_reg_n_150_[24] ;
  wire \sum_reg_n_150_[25] ;
  wire \sum_reg_n_150_[28] ;
  wire \sum_reg_n_150_[32] ;
  wire \sum_reg_n_150_[33] ;
  wire \sum_reg_n_150_[36] ;
  wire \sum_reg_n_150_[4] ;
  wire \sum_reg_n_150_[5] ;
  wire \sum_reg_n_150_[9] ;
  wire \sum_reg_n_151_[12] ;
  wire \sum_reg_n_151_[13] ;
  wire \sum_reg_n_151_[16] ;
  wire \sum_reg_n_151_[17] ;
  wire \sum_reg_n_151_[18] ;
  wire \sum_reg_n_151_[19] ;
  wire \sum_reg_n_151_[1] ;
  wire \sum_reg_n_151_[20] ;
  wire \sum_reg_n_151_[21] ;
  wire \sum_reg_n_151_[24] ;
  wire \sum_reg_n_151_[25] ;
  wire \sum_reg_n_151_[28] ;
  wire \sum_reg_n_151_[32] ;
  wire \sum_reg_n_151_[33] ;
  wire \sum_reg_n_151_[36] ;
  wire \sum_reg_n_151_[4] ;
  wire \sum_reg_n_151_[5] ;
  wire \sum_reg_n_151_[9] ;
  wire \sum_reg_n_152_[12] ;
  wire \sum_reg_n_152_[13] ;
  wire \sum_reg_n_152_[16] ;
  wire \sum_reg_n_152_[17] ;
  wire \sum_reg_n_152_[18] ;
  wire \sum_reg_n_152_[19] ;
  wire \sum_reg_n_152_[1] ;
  wire \sum_reg_n_152_[20] ;
  wire \sum_reg_n_152_[21] ;
  wire \sum_reg_n_152_[24] ;
  wire \sum_reg_n_152_[25] ;
  wire \sum_reg_n_152_[28] ;
  wire \sum_reg_n_152_[32] ;
  wire \sum_reg_n_152_[33] ;
  wire \sum_reg_n_152_[36] ;
  wire \sum_reg_n_152_[4] ;
  wire \sum_reg_n_152_[5] ;
  wire \sum_reg_n_152_[9] ;
  wire \sum_reg_n_153_[12] ;
  wire \sum_reg_n_153_[13] ;
  wire \sum_reg_n_153_[16] ;
  wire \sum_reg_n_153_[17] ;
  wire \sum_reg_n_153_[18] ;
  wire \sum_reg_n_153_[19] ;
  wire \sum_reg_n_153_[1] ;
  wire \sum_reg_n_153_[20] ;
  wire \sum_reg_n_153_[21] ;
  wire \sum_reg_n_153_[24] ;
  wire \sum_reg_n_153_[25] ;
  wire \sum_reg_n_153_[28] ;
  wire \sum_reg_n_153_[32] ;
  wire \sum_reg_n_153_[33] ;
  wire \sum_reg_n_153_[36] ;
  wire \sum_reg_n_153_[4] ;
  wire \sum_reg_n_153_[5] ;
  wire \sum_reg_n_153_[9] ;
  wire \sum_reg_n_74_[0] ;
  wire \sum_reg_n_74_[11] ;
  wire \sum_reg_n_74_[12] ;
  wire \sum_reg_n_74_[15] ;
  wire \sum_reg_n_74_[16] ;
  wire \sum_reg_n_74_[17] ;
  wire \sum_reg_n_74_[18] ;
  wire \sum_reg_n_74_[19] ;
  wire \sum_reg_n_74_[20] ;
  wire \sum_reg_n_74_[23] ;
  wire \sum_reg_n_74_[24] ;
  wire \sum_reg_n_74_[27] ;
  wire \sum_reg_n_74_[31] ;
  wire \sum_reg_n_74_[32] ;
  wire \sum_reg_n_74_[35] ;
  wire \sum_reg_n_74_[3] ;
  wire \sum_reg_n_74_[4] ;
  wire \sum_reg_n_74_[8] ;
  wire \sum_reg_n_75_[0] ;
  wire \sum_reg_n_75_[11] ;
  wire \sum_reg_n_75_[12] ;
  wire \sum_reg_n_75_[15] ;
  wire \sum_reg_n_75_[16] ;
  wire \sum_reg_n_75_[17] ;
  wire \sum_reg_n_75_[18] ;
  wire \sum_reg_n_75_[19] ;
  wire \sum_reg_n_75_[20] ;
  wire \sum_reg_n_75_[23] ;
  wire \sum_reg_n_75_[24] ;
  wire \sum_reg_n_75_[27] ;
  wire \sum_reg_n_75_[31] ;
  wire \sum_reg_n_75_[32] ;
  wire \sum_reg_n_75_[35] ;
  wire \sum_reg_n_75_[3] ;
  wire \sum_reg_n_75_[4] ;
  wire \sum_reg_n_75_[8] ;
  wire \sum_reg_n_76_[0] ;
  wire \sum_reg_n_76_[11] ;
  wire \sum_reg_n_76_[12] ;
  wire \sum_reg_n_76_[15] ;
  wire \sum_reg_n_76_[16] ;
  wire \sum_reg_n_76_[17] ;
  wire \sum_reg_n_76_[18] ;
  wire \sum_reg_n_76_[19] ;
  wire \sum_reg_n_76_[20] ;
  wire \sum_reg_n_76_[23] ;
  wire \sum_reg_n_76_[24] ;
  wire \sum_reg_n_76_[27] ;
  wire \sum_reg_n_76_[31] ;
  wire \sum_reg_n_76_[32] ;
  wire \sum_reg_n_76_[35] ;
  wire \sum_reg_n_76_[3] ;
  wire \sum_reg_n_76_[4] ;
  wire \sum_reg_n_76_[8] ;
  wire \sum_reg_n_77_[0] ;
  wire \sum_reg_n_77_[11] ;
  wire \sum_reg_n_77_[12] ;
  wire \sum_reg_n_77_[15] ;
  wire \sum_reg_n_77_[16] ;
  wire \sum_reg_n_77_[17] ;
  wire \sum_reg_n_77_[18] ;
  wire \sum_reg_n_77_[19] ;
  wire \sum_reg_n_77_[20] ;
  wire \sum_reg_n_77_[23] ;
  wire \sum_reg_n_77_[24] ;
  wire \sum_reg_n_77_[27] ;
  wire \sum_reg_n_77_[31] ;
  wire \sum_reg_n_77_[32] ;
  wire \sum_reg_n_77_[35] ;
  wire \sum_reg_n_77_[3] ;
  wire \sum_reg_n_77_[4] ;
  wire \sum_reg_n_77_[8] ;
  wire \sum_reg_n_78_[0] ;
  wire \sum_reg_n_78_[11] ;
  wire \sum_reg_n_78_[12] ;
  wire \sum_reg_n_78_[15] ;
  wire \sum_reg_n_78_[16] ;
  wire \sum_reg_n_78_[17] ;
  wire \sum_reg_n_78_[18] ;
  wire \sum_reg_n_78_[19] ;
  wire \sum_reg_n_78_[20] ;
  wire \sum_reg_n_78_[23] ;
  wire \sum_reg_n_78_[24] ;
  wire \sum_reg_n_78_[27] ;
  wire \sum_reg_n_78_[31] ;
  wire \sum_reg_n_78_[32] ;
  wire \sum_reg_n_78_[35] ;
  wire \sum_reg_n_78_[3] ;
  wire \sum_reg_n_78_[4] ;
  wire \sum_reg_n_78_[8] ;
  wire \sum_reg_n_79_[0] ;
  wire \sum_reg_n_79_[11] ;
  wire \sum_reg_n_79_[12] ;
  wire \sum_reg_n_79_[15] ;
  wire \sum_reg_n_79_[16] ;
  wire \sum_reg_n_79_[17] ;
  wire \sum_reg_n_79_[18] ;
  wire \sum_reg_n_79_[19] ;
  wire \sum_reg_n_79_[20] ;
  wire \sum_reg_n_79_[23] ;
  wire \sum_reg_n_79_[24] ;
  wire \sum_reg_n_79_[27] ;
  wire \sum_reg_n_79_[31] ;
  wire \sum_reg_n_79_[32] ;
  wire \sum_reg_n_79_[35] ;
  wire \sum_reg_n_79_[3] ;
  wire \sum_reg_n_79_[4] ;
  wire \sum_reg_n_79_[8] ;
  wire \sum_reg_n_80_[0] ;
  wire \sum_reg_n_80_[11] ;
  wire \sum_reg_n_80_[12] ;
  wire \sum_reg_n_80_[15] ;
  wire \sum_reg_n_80_[16] ;
  wire \sum_reg_n_80_[17] ;
  wire \sum_reg_n_80_[18] ;
  wire \sum_reg_n_80_[19] ;
  wire \sum_reg_n_80_[20] ;
  wire \sum_reg_n_80_[23] ;
  wire \sum_reg_n_80_[24] ;
  wire \sum_reg_n_80_[27] ;
  wire \sum_reg_n_80_[31] ;
  wire \sum_reg_n_80_[32] ;
  wire \sum_reg_n_80_[35] ;
  wire \sum_reg_n_80_[3] ;
  wire \sum_reg_n_80_[4] ;
  wire \sum_reg_n_80_[8] ;
  wire \sum_reg_n_81_[0] ;
  wire \sum_reg_n_81_[11] ;
  wire \sum_reg_n_81_[12] ;
  wire \sum_reg_n_81_[15] ;
  wire \sum_reg_n_81_[16] ;
  wire \sum_reg_n_81_[17] ;
  wire \sum_reg_n_81_[18] ;
  wire \sum_reg_n_81_[19] ;
  wire \sum_reg_n_81_[20] ;
  wire \sum_reg_n_81_[23] ;
  wire \sum_reg_n_81_[24] ;
  wire \sum_reg_n_81_[27] ;
  wire \sum_reg_n_81_[31] ;
  wire \sum_reg_n_81_[32] ;
  wire \sum_reg_n_81_[35] ;
  wire \sum_reg_n_81_[3] ;
  wire \sum_reg_n_81_[4] ;
  wire \sum_reg_n_81_[8] ;
  wire \sum_reg_n_82_[0] ;
  wire \sum_reg_n_82_[11] ;
  wire \sum_reg_n_82_[12] ;
  wire \sum_reg_n_82_[15] ;
  wire \sum_reg_n_82_[16] ;
  wire \sum_reg_n_82_[17] ;
  wire \sum_reg_n_82_[18] ;
  wire \sum_reg_n_82_[19] ;
  wire \sum_reg_n_82_[20] ;
  wire \sum_reg_n_82_[23] ;
  wire \sum_reg_n_82_[24] ;
  wire \sum_reg_n_82_[27] ;
  wire \sum_reg_n_82_[31] ;
  wire \sum_reg_n_82_[32] ;
  wire \sum_reg_n_82_[35] ;
  wire \sum_reg_n_82_[3] ;
  wire \sum_reg_n_82_[4] ;
  wire \sum_reg_n_82_[8] ;
  wire \sum_reg_n_83_[0] ;
  wire \sum_reg_n_83_[11] ;
  wire \sum_reg_n_83_[12] ;
  wire \sum_reg_n_83_[15] ;
  wire \sum_reg_n_83_[16] ;
  wire \sum_reg_n_83_[17] ;
  wire \sum_reg_n_83_[18] ;
  wire \sum_reg_n_83_[19] ;
  wire \sum_reg_n_83_[20] ;
  wire \sum_reg_n_83_[23] ;
  wire \sum_reg_n_83_[24] ;
  wire \sum_reg_n_83_[27] ;
  wire \sum_reg_n_83_[31] ;
  wire \sum_reg_n_83_[32] ;
  wire \sum_reg_n_83_[35] ;
  wire \sum_reg_n_83_[3] ;
  wire \sum_reg_n_83_[4] ;
  wire \sum_reg_n_83_[8] ;
  wire \sum_reg_n_84_[0] ;
  wire \sum_reg_n_84_[11] ;
  wire \sum_reg_n_84_[12] ;
  wire \sum_reg_n_84_[15] ;
  wire \sum_reg_n_84_[16] ;
  wire \sum_reg_n_84_[17] ;
  wire \sum_reg_n_84_[18] ;
  wire \sum_reg_n_84_[19] ;
  wire \sum_reg_n_84_[20] ;
  wire \sum_reg_n_84_[23] ;
  wire \sum_reg_n_84_[24] ;
  wire \sum_reg_n_84_[27] ;
  wire \sum_reg_n_84_[31] ;
  wire \sum_reg_n_84_[32] ;
  wire \sum_reg_n_84_[35] ;
  wire \sum_reg_n_84_[3] ;
  wire \sum_reg_n_84_[4] ;
  wire \sum_reg_n_84_[8] ;
  wire \sum_reg_n_85_[0] ;
  wire \sum_reg_n_85_[11] ;
  wire \sum_reg_n_85_[12] ;
  wire \sum_reg_n_85_[15] ;
  wire \sum_reg_n_85_[16] ;
  wire \sum_reg_n_85_[17] ;
  wire \sum_reg_n_85_[18] ;
  wire \sum_reg_n_85_[19] ;
  wire \sum_reg_n_85_[20] ;
  wire \sum_reg_n_85_[23] ;
  wire \sum_reg_n_85_[24] ;
  wire \sum_reg_n_85_[27] ;
  wire \sum_reg_n_85_[31] ;
  wire \sum_reg_n_85_[32] ;
  wire \sum_reg_n_85_[35] ;
  wire \sum_reg_n_85_[3] ;
  wire \sum_reg_n_85_[4] ;
  wire \sum_reg_n_85_[8] ;
  wire \sum_reg_n_86_[0] ;
  wire \sum_reg_n_86_[11] ;
  wire \sum_reg_n_86_[12] ;
  wire \sum_reg_n_86_[15] ;
  wire \sum_reg_n_86_[16] ;
  wire \sum_reg_n_86_[17] ;
  wire \sum_reg_n_86_[18] ;
  wire \sum_reg_n_86_[19] ;
  wire \sum_reg_n_86_[20] ;
  wire \sum_reg_n_86_[23] ;
  wire \sum_reg_n_86_[24] ;
  wire \sum_reg_n_86_[27] ;
  wire \sum_reg_n_86_[31] ;
  wire \sum_reg_n_86_[32] ;
  wire \sum_reg_n_86_[35] ;
  wire \sum_reg_n_86_[3] ;
  wire \sum_reg_n_86_[4] ;
  wire \sum_reg_n_86_[8] ;
  wire \sum_reg_n_87_[0] ;
  wire \sum_reg_n_87_[11] ;
  wire \sum_reg_n_87_[12] ;
  wire \sum_reg_n_87_[15] ;
  wire \sum_reg_n_87_[16] ;
  wire \sum_reg_n_87_[17] ;
  wire \sum_reg_n_87_[18] ;
  wire \sum_reg_n_87_[19] ;
  wire \sum_reg_n_87_[20] ;
  wire \sum_reg_n_87_[23] ;
  wire \sum_reg_n_87_[24] ;
  wire \sum_reg_n_87_[27] ;
  wire \sum_reg_n_87_[31] ;
  wire \sum_reg_n_87_[32] ;
  wire \sum_reg_n_87_[35] ;
  wire \sum_reg_n_87_[3] ;
  wire \sum_reg_n_87_[4] ;
  wire \sum_reg_n_87_[8] ;
  wire \sum_reg_n_88_[0] ;
  wire \sum_reg_n_88_[11] ;
  wire \sum_reg_n_88_[12] ;
  wire \sum_reg_n_88_[15] ;
  wire \sum_reg_n_88_[16] ;
  wire \sum_reg_n_88_[17] ;
  wire \sum_reg_n_88_[18] ;
  wire \sum_reg_n_88_[19] ;
  wire \sum_reg_n_88_[20] ;
  wire \sum_reg_n_88_[23] ;
  wire \sum_reg_n_88_[24] ;
  wire \sum_reg_n_88_[27] ;
  wire \sum_reg_n_88_[31] ;
  wire \sum_reg_n_88_[32] ;
  wire \sum_reg_n_88_[35] ;
  wire \sum_reg_n_88_[3] ;
  wire \sum_reg_n_88_[4] ;
  wire \sum_reg_n_88_[8] ;
  wire \sum_reg_n_89_[0] ;
  wire \sum_reg_n_89_[11] ;
  wire \sum_reg_n_89_[12] ;
  wire \sum_reg_n_89_[15] ;
  wire \sum_reg_n_89_[16] ;
  wire \sum_reg_n_89_[17] ;
  wire \sum_reg_n_89_[18] ;
  wire \sum_reg_n_89_[19] ;
  wire \sum_reg_n_89_[20] ;
  wire \sum_reg_n_89_[23] ;
  wire \sum_reg_n_89_[24] ;
  wire \sum_reg_n_89_[27] ;
  wire \sum_reg_n_89_[31] ;
  wire \sum_reg_n_89_[32] ;
  wire \sum_reg_n_89_[35] ;
  wire \sum_reg_n_89_[3] ;
  wire \sum_reg_n_89_[4] ;
  wire \sum_reg_n_89_[8] ;
  wire \sum_reg_n_90_[0] ;
  wire \sum_reg_n_90_[11] ;
  wire \sum_reg_n_90_[12] ;
  wire \sum_reg_n_90_[15] ;
  wire \sum_reg_n_90_[16] ;
  wire \sum_reg_n_90_[17] ;
  wire \sum_reg_n_90_[18] ;
  wire \sum_reg_n_90_[19] ;
  wire \sum_reg_n_90_[20] ;
  wire \sum_reg_n_90_[23] ;
  wire \sum_reg_n_90_[24] ;
  wire \sum_reg_n_90_[27] ;
  wire \sum_reg_n_90_[31] ;
  wire \sum_reg_n_90_[32] ;
  wire \sum_reg_n_90_[35] ;
  wire \sum_reg_n_90_[3] ;
  wire \sum_reg_n_90_[4] ;
  wire \sum_reg_n_90_[8] ;
  wire \sum_reg_n_91_[0] ;
  wire \sum_reg_n_91_[11] ;
  wire \sum_reg_n_91_[12] ;
  wire \sum_reg_n_91_[15] ;
  wire \sum_reg_n_91_[16] ;
  wire \sum_reg_n_91_[17] ;
  wire \sum_reg_n_91_[18] ;
  wire \sum_reg_n_91_[19] ;
  wire \sum_reg_n_91_[20] ;
  wire \sum_reg_n_91_[23] ;
  wire \sum_reg_n_91_[24] ;
  wire \sum_reg_n_91_[27] ;
  wire \sum_reg_n_91_[31] ;
  wire \sum_reg_n_91_[32] ;
  wire \sum_reg_n_91_[35] ;
  wire \sum_reg_n_91_[3] ;
  wire \sum_reg_n_91_[4] ;
  wire \sum_reg_n_91_[8] ;
  wire \sum_reg_n_92_[0] ;
  wire \sum_reg_n_92_[11] ;
  wire \sum_reg_n_92_[12] ;
  wire \sum_reg_n_92_[15] ;
  wire \sum_reg_n_92_[16] ;
  wire \sum_reg_n_92_[17] ;
  wire \sum_reg_n_92_[18] ;
  wire \sum_reg_n_92_[19] ;
  wire \sum_reg_n_92_[20] ;
  wire \sum_reg_n_92_[23] ;
  wire \sum_reg_n_92_[24] ;
  wire \sum_reg_n_92_[27] ;
  wire \sum_reg_n_92_[31] ;
  wire \sum_reg_n_92_[32] ;
  wire \sum_reg_n_92_[35] ;
  wire \sum_reg_n_92_[3] ;
  wire \sum_reg_n_92_[4] ;
  wire \sum_reg_n_92_[8] ;
  wire \sum_reg_n_93_[0] ;
  wire \sum_reg_n_93_[11] ;
  wire \sum_reg_n_93_[12] ;
  wire \sum_reg_n_93_[15] ;
  wire \sum_reg_n_93_[16] ;
  wire \sum_reg_n_93_[17] ;
  wire \sum_reg_n_93_[18] ;
  wire \sum_reg_n_93_[19] ;
  wire \sum_reg_n_93_[20] ;
  wire \sum_reg_n_93_[23] ;
  wire \sum_reg_n_93_[24] ;
  wire \sum_reg_n_93_[27] ;
  wire \sum_reg_n_93_[31] ;
  wire \sum_reg_n_93_[32] ;
  wire \sum_reg_n_93_[35] ;
  wire \sum_reg_n_93_[3] ;
  wire \sum_reg_n_93_[4] ;
  wire \sum_reg_n_93_[8] ;
  wire \sum_reg_n_94_[0] ;
  wire \sum_reg_n_94_[11] ;
  wire \sum_reg_n_94_[12] ;
  wire \sum_reg_n_94_[15] ;
  wire \sum_reg_n_94_[16] ;
  wire \sum_reg_n_94_[17] ;
  wire \sum_reg_n_94_[18] ;
  wire \sum_reg_n_94_[19] ;
  wire \sum_reg_n_94_[20] ;
  wire \sum_reg_n_94_[23] ;
  wire \sum_reg_n_94_[24] ;
  wire \sum_reg_n_94_[27] ;
  wire \sum_reg_n_94_[31] ;
  wire \sum_reg_n_94_[32] ;
  wire \sum_reg_n_94_[35] ;
  wire \sum_reg_n_94_[3] ;
  wire \sum_reg_n_94_[4] ;
  wire \sum_reg_n_94_[8] ;
  wire \sum_reg_n_95_[0] ;
  wire \sum_reg_n_95_[11] ;
  wire \sum_reg_n_95_[12] ;
  wire \sum_reg_n_95_[15] ;
  wire \sum_reg_n_95_[16] ;
  wire \sum_reg_n_95_[17] ;
  wire \sum_reg_n_95_[18] ;
  wire \sum_reg_n_95_[19] ;
  wire \sum_reg_n_95_[20] ;
  wire \sum_reg_n_95_[23] ;
  wire \sum_reg_n_95_[24] ;
  wire \sum_reg_n_95_[27] ;
  wire \sum_reg_n_95_[31] ;
  wire \sum_reg_n_95_[32] ;
  wire \sum_reg_n_95_[35] ;
  wire \sum_reg_n_95_[3] ;
  wire \sum_reg_n_95_[4] ;
  wire \sum_reg_n_95_[8] ;
  wire \sum_reg_n_96_[0] ;
  wire \sum_reg_n_96_[11] ;
  wire \sum_reg_n_96_[12] ;
  wire \sum_reg_n_96_[15] ;
  wire \sum_reg_n_96_[16] ;
  wire \sum_reg_n_96_[17] ;
  wire \sum_reg_n_96_[18] ;
  wire \sum_reg_n_96_[19] ;
  wire \sum_reg_n_96_[20] ;
  wire \sum_reg_n_96_[23] ;
  wire \sum_reg_n_96_[24] ;
  wire \sum_reg_n_96_[27] ;
  wire \sum_reg_n_96_[31] ;
  wire \sum_reg_n_96_[32] ;
  wire \sum_reg_n_96_[35] ;
  wire \sum_reg_n_96_[3] ;
  wire \sum_reg_n_96_[4] ;
  wire \sum_reg_n_96_[8] ;
  wire \sum_reg_n_97_[0] ;
  wire \sum_reg_n_97_[11] ;
  wire \sum_reg_n_97_[12] ;
  wire \sum_reg_n_97_[15] ;
  wire \sum_reg_n_97_[16] ;
  wire \sum_reg_n_97_[17] ;
  wire \sum_reg_n_97_[18] ;
  wire \sum_reg_n_97_[19] ;
  wire \sum_reg_n_97_[20] ;
  wire \sum_reg_n_97_[23] ;
  wire \sum_reg_n_97_[24] ;
  wire \sum_reg_n_97_[27] ;
  wire \sum_reg_n_97_[31] ;
  wire \sum_reg_n_97_[32] ;
  wire \sum_reg_n_97_[35] ;
  wire \sum_reg_n_97_[3] ;
  wire \sum_reg_n_97_[4] ;
  wire \sum_reg_n_97_[8] ;
  wire \sum_reg_n_98_[0] ;
  wire \sum_reg_n_98_[11] ;
  wire \sum_reg_n_98_[12] ;
  wire \sum_reg_n_98_[15] ;
  wire \sum_reg_n_98_[16] ;
  wire \sum_reg_n_98_[17] ;
  wire \sum_reg_n_98_[18] ;
  wire \sum_reg_n_98_[19] ;
  wire \sum_reg_n_98_[20] ;
  wire \sum_reg_n_98_[23] ;
  wire \sum_reg_n_98_[24] ;
  wire \sum_reg_n_98_[27] ;
  wire \sum_reg_n_98_[31] ;
  wire \sum_reg_n_98_[32] ;
  wire \sum_reg_n_98_[35] ;
  wire \sum_reg_n_98_[3] ;
  wire \sum_reg_n_98_[4] ;
  wire \sum_reg_n_98_[8] ;
  wire \sum_reg_n_99_[0] ;
  wire \sum_reg_n_99_[11] ;
  wire \sum_reg_n_99_[12] ;
  wire \sum_reg_n_99_[15] ;
  wire \sum_reg_n_99_[16] ;
  wire \sum_reg_n_99_[17] ;
  wire \sum_reg_n_99_[18] ;
  wire \sum_reg_n_99_[19] ;
  wire \sum_reg_n_99_[20] ;
  wire \sum_reg_n_99_[23] ;
  wire \sum_reg_n_99_[24] ;
  wire \sum_reg_n_99_[27] ;
  wire \sum_reg_n_99_[31] ;
  wire \sum_reg_n_99_[32] ;
  wire \sum_reg_n_99_[35] ;
  wire \sum_reg_n_99_[3] ;
  wire \sum_reg_n_99_[4] ;
  wire \sum_reg_n_99_[8] ;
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
  wire [47:0]\NLW_sum_reg[11]_PCOUT_UNCONNECTED ;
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
  wire [47:32]\NLW_sum_reg[18]_P_UNCONNECTED ;
  wire \NLW_sum_reg[19]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[19]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[19]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[19]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[19]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[19]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[19]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[19]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[19]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[19]_P_UNCONNECTED ;
  wire \NLW_sum_reg[1]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[1]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[1]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[1]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[1]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[1]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[1]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[1]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[1]_CARRYOUT_UNCONNECTED ;
  wire [47:0]\NLW_sum_reg[1]_P_UNCONNECTED ;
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
  wire \NLW_sum_reg[21]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[21]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[21]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[21]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[21]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[21]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[21]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[21]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[21]_CARRYOUT_UNCONNECTED ;
  wire [47:0]\NLW_sum_reg[21]_P_UNCONNECTED ;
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
  wire [47:0]\NLW_sum_reg[23]_PCOUT_UNCONNECTED ;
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
  wire [47:0]\NLW_sum_reg[25]_P_UNCONNECTED ;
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
  wire [47:0]\NLW_sum_reg[27]_PCOUT_UNCONNECTED ;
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
  wire [3:3]\NLW_sum_reg[28]_i_2_CO_UNCONNECTED ;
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
  wire [47:0]\NLW_sum_reg[31]_PCOUT_UNCONNECTED ;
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
  wire [47:0]\NLW_sum_reg[36]_P_UNCONNECTED ;
  wire \NLW_sum_reg[3]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[3]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[3]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[3]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[3]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[3]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[3]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[3]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[3]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[3]_P_UNCONNECTED ;
  wire [47:0]\NLW_sum_reg[3]_PCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[4]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[4]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[4]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[4]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[4]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[4]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[4]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[4]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[4]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[4]_P_UNCONNECTED ;
  wire \NLW_sum_reg[5]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[5]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[5]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[5]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[5]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[5]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[5]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[5]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[5]_CARRYOUT_UNCONNECTED ;
  wire [47:0]\NLW_sum_reg[5]_P_UNCONNECTED ;
  wire [3:3]\NLW_sum_reg[7][31]_i_1_CO_UNCONNECTED ;
  wire \NLW_sum_reg[8]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[8]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[8]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[8]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[8]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[8]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[8]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[8]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[8]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[8]_P_UNCONNECTED ;
  wire [47:0]\NLW_sum_reg[8]_PCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[9]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[9]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[9]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[9]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[9]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[9]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[9]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[9]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[9]_CARRYOUT_UNCONNECTED ;
  wire [47:0]\NLW_sum_reg[9]_P_UNCONNECTED ;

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
  LUT1 #(
    .INIT(2'h1)) 
    \samples[7][25]_i_1 
       (.I0(reset_n),
        .O(RSTM));
  LUT2 #(
    .INIT(4'h2)) 
    \samples[7][25]_i_2 
       (.I0(din_rdy),
        .I1(din_rdy_d),
        .O(din_rdy_posedge));
  FDRE \samples_reg[7][10] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(data_in[2]),
        .Q(\samples_reg[7] [10]),
        .R(RSTM));
  FDRE \samples_reg[7][11] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(data_in[3]),
        .Q(\samples_reg[7] [11]),
        .R(RSTM));
  FDRE \samples_reg[7][12] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(data_in[4]),
        .Q(\samples_reg[7] [12]),
        .R(RSTM));
  FDRE \samples_reg[7][13] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(data_in[5]),
        .Q(\samples_reg[7] [13]),
        .R(RSTM));
  FDRE \samples_reg[7][14] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(data_in[6]),
        .Q(\samples_reg[7] [14]),
        .R(RSTM));
  FDRE \samples_reg[7][15] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(data_in[7]),
        .Q(\samples_reg[7] [15]),
        .R(RSTM));
  FDRE \samples_reg[7][16] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(data_in[8]),
        .Q(\samples_reg[7] [16]),
        .R(RSTM));
  FDRE \samples_reg[7][17] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(data_in[9]),
        .Q(\samples_reg[7] [17]),
        .R(RSTM));
  FDRE \samples_reg[7][18] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(data_in[10]),
        .Q(\samples_reg[7] [18]),
        .R(RSTM));
  FDRE \samples_reg[7][19] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(data_in[11]),
        .Q(\samples_reg[7] [19]),
        .R(RSTM));
  FDRE \samples_reg[7][20] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(data_in[12]),
        .Q(\samples_reg[7] [20]),
        .R(RSTM));
  FDRE \samples_reg[7][21] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(data_in[13]),
        .Q(\samples_reg[7] [21]),
        .R(RSTM));
  FDRE \samples_reg[7][22] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(data_in[14]),
        .Q(\samples_reg[7] [22]),
        .R(RSTM));
  FDRE \samples_reg[7][25] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(data_in[15]),
        .Q(\samples_reg[7] [25]),
        .R(RSTM));
  FDRE \samples_reg[7][8] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(data_in[0]),
        .Q(\samples_reg[7] [8]),
        .R(RSTM));
  FDRE \samples_reg[7][9] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(data_in[1]),
        .Q(\samples_reg[7] [9]),
        .R(RSTM));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[7][11]_i_2 
       (.I0(\sum_reg_n_94_[8] ),
        .I1(\samples_reg[7] [11]),
        .O(\sum[7][11]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[7][11]_i_3 
       (.I0(\sum_reg_n_95_[8] ),
        .I1(\samples_reg[7] [10]),
        .O(\sum[7][11]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[7][11]_i_4 
       (.I0(\sum_reg_n_96_[8] ),
        .I1(\samples_reg[7] [9]),
        .O(\sum[7][11]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[7][11]_i_5 
       (.I0(\sum_reg_n_97_[8] ),
        .I1(\samples_reg[7] [8]),
        .O(\sum[7][11]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[7][15]_i_2 
       (.I0(\sum_reg_n_90_[8] ),
        .I1(\samples_reg[7] [15]),
        .O(\sum[7][15]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[7][15]_i_3 
       (.I0(\sum_reg_n_91_[8] ),
        .I1(\samples_reg[7] [14]),
        .O(\sum[7][15]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[7][15]_i_4 
       (.I0(\sum_reg_n_92_[8] ),
        .I1(\samples_reg[7] [13]),
        .O(\sum[7][15]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[7][15]_i_5 
       (.I0(\sum_reg_n_93_[8] ),
        .I1(\samples_reg[7] [12]),
        .O(\sum[7][15]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[7][19]_i_2 
       (.I0(\sum_reg_n_86_[8] ),
        .I1(\samples_reg[7] [19]),
        .O(\sum[7][19]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[7][19]_i_3 
       (.I0(\sum_reg_n_87_[8] ),
        .I1(\samples_reg[7] [18]),
        .O(\sum[7][19]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[7][19]_i_4 
       (.I0(\sum_reg_n_88_[8] ),
        .I1(\samples_reg[7] [17]),
        .O(\sum[7][19]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[7][19]_i_5 
       (.I0(\sum_reg_n_89_[8] ),
        .I1(\samples_reg[7] [16]),
        .O(\sum[7][19]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[7][23]_i_2 
       (.I0(\sum_reg_n_82_[8] ),
        .I1(\samples_reg[7] [25]),
        .O(\sum[7][23]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[7][23]_i_3 
       (.I0(\sum_reg_n_83_[8] ),
        .I1(\samples_reg[7] [22]),
        .O(\sum[7][23]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[7][23]_i_4 
       (.I0(\sum_reg_n_84_[8] ),
        .I1(\samples_reg[7] [21]),
        .O(\sum[7][23]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[7][23]_i_5 
       (.I0(\sum_reg_n_85_[8] ),
        .I1(\samples_reg[7] [20]),
        .O(\sum[7][23]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \sum[7][27]_i_2 
       (.I0(\samples_reg[7] [25]),
        .O(\sum[7][27]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum[7][27]_i_3 
       (.I0(\sum_reg_n_79_[8] ),
        .I1(\sum_reg_n_78_[8] ),
        .O(\sum[7][27]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[7][27]_i_4 
       (.I0(\samples_reg[7] [25]),
        .I1(\sum_reg_n_79_[8] ),
        .O(\sum[7][27]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[7][27]_i_5 
       (.I0(\samples_reg[7] [25]),
        .I1(\sum_reg_n_80_[8] ),
        .O(\sum[7][27]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[7][27]_i_6 
       (.I0(\sum_reg_n_81_[8] ),
        .I1(\samples_reg[7] [25]),
        .O(\sum[7][27]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum[7][31]_i_2 
       (.I0(\sum_reg_n_75_[8] ),
        .I1(\sum_reg_n_74_[8] ),
        .O(\sum[7][31]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum[7][31]_i_3 
       (.I0(\sum_reg_n_76_[8] ),
        .I1(\sum_reg_n_75_[8] ),
        .O(\sum[7][31]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum[7][31]_i_4 
       (.I0(\sum_reg_n_77_[8] ),
        .I1(\sum_reg_n_76_[8] ),
        .O(\sum[7][31]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum[7][31]_i_5 
       (.I0(\sum_reg_n_78_[8] ),
        .I1(\sum_reg_n_77_[8] ),
        .O(\sum[7][31]_i_5_n_0 ));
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
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b1,1'b1,1'b0}),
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
    \sum_reg[11] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[11]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b1,1'b0}),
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
        .CEM(\sum_reg[12]_i_1_n_0 ),
        .CEP(\sum_reg[12]_i_1_n_0 ),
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
        .PCOUT(\NLW_sum_reg[11]_PCOUT_UNCONNECTED [47:0]),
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
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1,1'b1,1'b0,1'b0,1'b0,1'b1,1'b1,1'b1}),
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
        .CEM(\sum_reg[12]_i_1_n_0 ),
        .CEP(\sum_reg[17]_i_1_n_0 ),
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
  LUT2 #(
    .INIT(4'h2)) 
    \sum_reg[12]_i_1 
       (.I0(din_rdy),
        .I1(din_rdy_d),
        .O(\sum_reg[12]_i_1_n_0 ));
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
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1,1'b0,1'b0,1'b1,1'b1,1'b0,1'b0,1'b0,1'b1}),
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
        .CEC(\sum_reg[17]_i_1_n_0 ),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[17]_i_1_n_0 ),
        .CEP(\sum_reg[17]_i_1_n_0 ),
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
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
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
        .CEM(\sum_reg[17]_i_1_n_0 ),
        .CEP(\sum_reg[17]_i_1_n_0 ),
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
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b1,1'b1,1'b1,1'b0,1'b0,1'b0,1'b1,1'b1,1'b1}),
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
        .CEM(\sum_reg[17]_i_1_n_0 ),
        .CEP(\sum_reg[17]_i_1_n_0 ),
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
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1,1'b1,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b0}),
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
        .CEM(\sum_reg[17]_i_1_n_0 ),
        .CEP(\sum_reg[17]_i_1_n_0 ),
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
  LUT2 #(
    .INIT(4'h2)) 
    \sum_reg[17]_i_1 
       (.I0(din_rdy),
        .I1(din_rdy_d),
        .O(\sum_reg[17]_i_1_n_0 ));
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
    \sum_reg[18] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[18]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[18]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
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
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[23]_i_1_n_0 ),
        .CEP(\sum_reg[23]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[18]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[18]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[18]_P_UNCONNECTED [47:32],\sum_reg_n_74_[18] ,\sum_reg_n_75_[18] ,\sum_reg_n_76_[18] ,\sum_reg_n_77_[18] ,\sum_reg_n_78_[18] ,\sum_reg_n_79_[18] ,\sum_reg_n_80_[18] ,\sum_reg_n_81_[18] ,\sum_reg_n_82_[18] ,\sum_reg_n_83_[18] ,\sum_reg_n_84_[18] ,\sum_reg_n_85_[18] ,\sum_reg_n_86_[18] ,\sum_reg_n_87_[18] ,\sum_reg_n_88_[18] ,\sum_reg_n_89_[18] ,\sum_reg_n_90_[18] ,\sum_reg_n_91_[18] ,\sum_reg_n_92_[18] ,\sum_reg_n_93_[18] ,\sum_reg_n_94_[18] ,\sum_reg_n_95_[18] ,\sum_reg_n_96_[18] ,\sum_reg_n_97_[18] ,\sum_reg_n_98_[18] ,\sum_reg_n_99_[18] ,\sum_reg_n_100_[18] ,\sum_reg_n_101_[18] ,\sum_reg_n_102_[18] ,\sum_reg_n_103_[18] ,\sum_reg_n_104_[18] ,\sum_reg_n_105_[18] }),
        .PATTERNBDETECT(\NLW_sum_reg[18]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[18]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[19] ,\sum_reg_n_107_[19] ,\sum_reg_n_108_[19] ,\sum_reg_n_109_[19] ,\sum_reg_n_110_[19] ,\sum_reg_n_111_[19] ,\sum_reg_n_112_[19] ,\sum_reg_n_113_[19] ,\sum_reg_n_114_[19] ,\sum_reg_n_115_[19] ,\sum_reg_n_116_[19] ,\sum_reg_n_117_[19] ,\sum_reg_n_118_[19] ,\sum_reg_n_119_[19] ,\sum_reg_n_120_[19] ,\sum_reg_n_121_[19] ,\sum_reg_n_122_[19] ,\sum_reg_n_123_[19] ,\sum_reg_n_124_[19] ,\sum_reg_n_125_[19] ,\sum_reg_n_126_[19] ,\sum_reg_n_127_[19] ,\sum_reg_n_128_[19] ,\sum_reg_n_129_[19] ,\sum_reg_n_130_[19] ,\sum_reg_n_131_[19] ,\sum_reg_n_132_[19] ,\sum_reg_n_133_[19] ,\sum_reg_n_134_[19] ,\sum_reg_n_135_[19] ,\sum_reg_n_136_[19] ,\sum_reg_n_137_[19] ,\sum_reg_n_138_[19] ,\sum_reg_n_139_[19] ,\sum_reg_n_140_[19] ,\sum_reg_n_141_[19] ,\sum_reg_n_142_[19] ,\sum_reg_n_143_[19] ,\sum_reg_n_144_[19] ,\sum_reg_n_145_[19] ,\sum_reg_n_146_[19] ,\sum_reg_n_147_[19] ,\sum_reg_n_148_[19] ,\sum_reg_n_149_[19] ,\sum_reg_n_150_[19] ,\sum_reg_n_151_[19] ,\sum_reg_n_152_[19] ,\sum_reg_n_153_[19] }),
        .PCOUT({\sum_reg_n_106_[18] ,\sum_reg_n_107_[18] ,\sum_reg_n_108_[18] ,\sum_reg_n_109_[18] ,\sum_reg_n_110_[18] ,\sum_reg_n_111_[18] ,\sum_reg_n_112_[18] ,\sum_reg_n_113_[18] ,\sum_reg_n_114_[18] ,\sum_reg_n_115_[18] ,\sum_reg_n_116_[18] ,\sum_reg_n_117_[18] ,\sum_reg_n_118_[18] ,\sum_reg_n_119_[18] ,\sum_reg_n_120_[18] ,\sum_reg_n_121_[18] ,\sum_reg_n_122_[18] ,\sum_reg_n_123_[18] ,\sum_reg_n_124_[18] ,\sum_reg_n_125_[18] ,\sum_reg_n_126_[18] ,\sum_reg_n_127_[18] ,\sum_reg_n_128_[18] ,\sum_reg_n_129_[18] ,\sum_reg_n_130_[18] ,\sum_reg_n_131_[18] ,\sum_reg_n_132_[18] ,\sum_reg_n_133_[18] ,\sum_reg_n_134_[18] ,\sum_reg_n_135_[18] ,\sum_reg_n_136_[18] ,\sum_reg_n_137_[18] ,\sum_reg_n_138_[18] ,\sum_reg_n_139_[18] ,\sum_reg_n_140_[18] ,\sum_reg_n_141_[18] ,\sum_reg_n_142_[18] ,\sum_reg_n_143_[18] ,\sum_reg_n_144_[18] ,\sum_reg_n_145_[18] ,\sum_reg_n_146_[18] ,\sum_reg_n_147_[18] ,\sum_reg_n_148_[18] ,\sum_reg_n_149_[18] ,\sum_reg_n_150_[18] ,\sum_reg_n_151_[18] ,\sum_reg_n_152_[18] ,\sum_reg_n_153_[18] }),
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
    \sum_reg[19] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[19]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1,1'b1,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[19]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[19]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[19]_CARRYOUT_UNCONNECTED [3:0]),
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
        .CEM(\sum_reg[23]_i_1_n_0 ),
        .CEP(\sum_reg[23]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[19]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[19]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[19]_P_UNCONNECTED [47:32],\sum_reg_n_74_[19] ,\sum_reg_n_75_[19] ,\sum_reg_n_76_[19] ,\sum_reg_n_77_[19] ,\sum_reg_n_78_[19] ,\sum_reg_n_79_[19] ,\sum_reg_n_80_[19] ,\sum_reg_n_81_[19] ,\sum_reg_n_82_[19] ,\sum_reg_n_83_[19] ,\sum_reg_n_84_[19] ,\sum_reg_n_85_[19] ,\sum_reg_n_86_[19] ,\sum_reg_n_87_[19] ,\sum_reg_n_88_[19] ,\sum_reg_n_89_[19] ,\sum_reg_n_90_[19] ,\sum_reg_n_91_[19] ,\sum_reg_n_92_[19] ,\sum_reg_n_93_[19] ,\sum_reg_n_94_[19] ,\sum_reg_n_95_[19] ,\sum_reg_n_96_[19] ,\sum_reg_n_97_[19] ,\sum_reg_n_98_[19] ,\sum_reg_n_99_[19] ,\sum_reg_n_100_[19] ,\sum_reg_n_101_[19] ,\sum_reg_n_102_[19] ,\sum_reg_n_103_[19] ,\sum_reg_n_104_[19] ,\sum_reg_n_105_[19] }),
        .PATTERNBDETECT(\NLW_sum_reg[19]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[19]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[20] ,\sum_reg_n_107_[20] ,\sum_reg_n_108_[20] ,\sum_reg_n_109_[20] ,\sum_reg_n_110_[20] ,\sum_reg_n_111_[20] ,\sum_reg_n_112_[20] ,\sum_reg_n_113_[20] ,\sum_reg_n_114_[20] ,\sum_reg_n_115_[20] ,\sum_reg_n_116_[20] ,\sum_reg_n_117_[20] ,\sum_reg_n_118_[20] ,\sum_reg_n_119_[20] ,\sum_reg_n_120_[20] ,\sum_reg_n_121_[20] ,\sum_reg_n_122_[20] ,\sum_reg_n_123_[20] ,\sum_reg_n_124_[20] ,\sum_reg_n_125_[20] ,\sum_reg_n_126_[20] ,\sum_reg_n_127_[20] ,\sum_reg_n_128_[20] ,\sum_reg_n_129_[20] ,\sum_reg_n_130_[20] ,\sum_reg_n_131_[20] ,\sum_reg_n_132_[20] ,\sum_reg_n_133_[20] ,\sum_reg_n_134_[20] ,\sum_reg_n_135_[20] ,\sum_reg_n_136_[20] ,\sum_reg_n_137_[20] ,\sum_reg_n_138_[20] ,\sum_reg_n_139_[20] ,\sum_reg_n_140_[20] ,\sum_reg_n_141_[20] ,\sum_reg_n_142_[20] ,\sum_reg_n_143_[20] ,\sum_reg_n_144_[20] ,\sum_reg_n_145_[20] ,\sum_reg_n_146_[20] ,\sum_reg_n_147_[20] ,\sum_reg_n_148_[20] ,\sum_reg_n_149_[20] ,\sum_reg_n_150_[20] ,\sum_reg_n_151_[20] ,\sum_reg_n_152_[20] ,\sum_reg_n_153_[20] }),
        .PCOUT({\sum_reg_n_106_[19] ,\sum_reg_n_107_[19] ,\sum_reg_n_108_[19] ,\sum_reg_n_109_[19] ,\sum_reg_n_110_[19] ,\sum_reg_n_111_[19] ,\sum_reg_n_112_[19] ,\sum_reg_n_113_[19] ,\sum_reg_n_114_[19] ,\sum_reg_n_115_[19] ,\sum_reg_n_116_[19] ,\sum_reg_n_117_[19] ,\sum_reg_n_118_[19] ,\sum_reg_n_119_[19] ,\sum_reg_n_120_[19] ,\sum_reg_n_121_[19] ,\sum_reg_n_122_[19] ,\sum_reg_n_123_[19] ,\sum_reg_n_124_[19] ,\sum_reg_n_125_[19] ,\sum_reg_n_126_[19] ,\sum_reg_n_127_[19] ,\sum_reg_n_128_[19] ,\sum_reg_n_129_[19] ,\sum_reg_n_130_[19] ,\sum_reg_n_131_[19] ,\sum_reg_n_132_[19] ,\sum_reg_n_133_[19] ,\sum_reg_n_134_[19] ,\sum_reg_n_135_[19] ,\sum_reg_n_136_[19] ,\sum_reg_n_137_[19] ,\sum_reg_n_138_[19] ,\sum_reg_n_139_[19] ,\sum_reg_n_140_[19] ,\sum_reg_n_141_[19] ,\sum_reg_n_142_[19] ,\sum_reg_n_143_[19] ,\sum_reg_n_144_[19] ,\sum_reg_n_145_[19] ,\sum_reg_n_146_[19] ,\sum_reg_n_147_[19] ,\sum_reg_n_148_[19] ,\sum_reg_n_149_[19] ,\sum_reg_n_150_[19] ,\sum_reg_n_151_[19] ,\sum_reg_n_152_[19] ,\sum_reg_n_153_[19] }),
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
        .UNDERFLOW(\NLW_sum_reg[19]_UNDERFLOW_UNCONNECTED ));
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
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b1,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[1]_BCOUT_UNCONNECTED [17:0]),
        .C({\sum_reg_n_74_[3] ,\sum_reg_n_74_[3] ,\sum_reg_n_74_[3] ,\sum_reg_n_74_[3] ,\sum_reg_n_74_[3] ,\sum_reg_n_74_[3] ,\sum_reg_n_74_[3] ,\sum_reg_n_74_[3] ,\sum_reg_n_74_[3] ,\sum_reg_n_74_[3] ,\sum_reg_n_74_[3] ,\sum_reg_n_74_[3] ,\sum_reg_n_74_[3] ,\sum_reg_n_74_[3] ,\sum_reg_n_74_[3] ,\sum_reg_n_74_[3] ,\sum_reg_n_74_[3] ,\sum_reg_n_75_[3] ,\sum_reg_n_76_[3] ,\sum_reg_n_77_[3] ,\sum_reg_n_78_[3] ,\sum_reg_n_79_[3] ,\sum_reg_n_80_[3] ,\sum_reg_n_81_[3] ,\sum_reg_n_82_[3] ,\sum_reg_n_83_[3] ,\sum_reg_n_84_[3] ,\sum_reg_n_85_[3] ,\sum_reg_n_86_[3] ,\sum_reg_n_87_[3] ,\sum_reg_n_88_[3] ,\sum_reg_n_89_[3] ,\sum_reg_n_90_[3] ,\sum_reg_n_91_[3] ,\sum_reg_n_92_[3] ,\sum_reg_n_93_[3] ,\sum_reg_n_94_[3] ,\sum_reg_n_95_[3] ,\sum_reg_n_96_[3] ,\sum_reg_n_97_[3] ,\sum_reg_n_98_[3] ,\sum_reg_n_99_[3] ,\sum_reg_n_100_[3] ,\sum_reg_n_101_[3] ,\sum_reg_n_102_[3] ,\sum_reg_n_103_[3] ,\sum_reg_n_104_[3] ,\sum_reg_n_105_[3] }),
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
        .MULTSIGNOUT(\NLW_sum_reg[1]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[1]_OVERFLOW_UNCONNECTED ),
        .P(\NLW_sum_reg[1]_P_UNCONNECTED [47:0]),
        .PATTERNBDETECT(\NLW_sum_reg[1]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[1]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT({\sum_reg_n_106_[1] ,\sum_reg_n_107_[1] ,\sum_reg_n_108_[1] ,\sum_reg_n_109_[1] ,\sum_reg_n_110_[1] ,\sum_reg_n_111_[1] ,\sum_reg_n_112_[1] ,\sum_reg_n_113_[1] ,\sum_reg_n_114_[1] ,\sum_reg_n_115_[1] ,\sum_reg_n_116_[1] ,\sum_reg_n_117_[1] ,\sum_reg_n_118_[1] ,\sum_reg_n_119_[1] ,\sum_reg_n_120_[1] ,\sum_reg_n_121_[1] ,\sum_reg_n_122_[1] ,\sum_reg_n_123_[1] ,\sum_reg_n_124_[1] ,\sum_reg_n_125_[1] ,\sum_reg_n_126_[1] ,\sum_reg_n_127_[1] ,\sum_reg_n_128_[1] ,\sum_reg_n_129_[1] ,\sum_reg_n_130_[1] ,\sum_reg_n_131_[1] ,\sum_reg_n_132_[1] ,\sum_reg_n_133_[1] ,\sum_reg_n_134_[1] ,\sum_reg_n_135_[1] ,\sum_reg_n_136_[1] ,\sum_reg_n_137_[1] ,\sum_reg_n_138_[1] ,\sum_reg_n_139_[1] ,\sum_reg_n_140_[1] ,\sum_reg_n_141_[1] ,\sum_reg_n_142_[1] ,\sum_reg_n_143_[1] ,\sum_reg_n_144_[1] ,\sum_reg_n_145_[1] ,\sum_reg_n_146_[1] ,\sum_reg_n_147_[1] ,\sum_reg_n_148_[1] ,\sum_reg_n_149_[1] ,\sum_reg_n_150_[1] ,\sum_reg_n_151_[1] ,\sum_reg_n_152_[1] ,\sum_reg_n_153_[1] }),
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
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b1,1'b1,1'b1,1'b0,1'b0,1'b0,1'b1,1'b1,1'b1}),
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
        .CEM(\sum_reg[23]_i_1_n_0 ),
        .CEP(\sum_reg[23]_i_1_n_0 ),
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
        .PCOUT({\sum_reg_n_106_[20] ,\sum_reg_n_107_[20] ,\sum_reg_n_108_[20] ,\sum_reg_n_109_[20] ,\sum_reg_n_110_[20] ,\sum_reg_n_111_[20] ,\sum_reg_n_112_[20] ,\sum_reg_n_113_[20] ,\sum_reg_n_114_[20] ,\sum_reg_n_115_[20] ,\sum_reg_n_116_[20] ,\sum_reg_n_117_[20] ,\sum_reg_n_118_[20] ,\sum_reg_n_119_[20] ,\sum_reg_n_120_[20] ,\sum_reg_n_121_[20] ,\sum_reg_n_122_[20] ,\sum_reg_n_123_[20] ,\sum_reg_n_124_[20] ,\sum_reg_n_125_[20] ,\sum_reg_n_126_[20] ,\sum_reg_n_127_[20] ,\sum_reg_n_128_[20] ,\sum_reg_n_129_[20] ,\sum_reg_n_130_[20] ,\sum_reg_n_131_[20] ,\sum_reg_n_132_[20] ,\sum_reg_n_133_[20] ,\sum_reg_n_134_[20] ,\sum_reg_n_135_[20] ,\sum_reg_n_136_[20] ,\sum_reg_n_137_[20] ,\sum_reg_n_138_[20] ,\sum_reg_n_139_[20] ,\sum_reg_n_140_[20] ,\sum_reg_n_141_[20] ,\sum_reg_n_142_[20] ,\sum_reg_n_143_[20] ,\sum_reg_n_144_[20] ,\sum_reg_n_145_[20] ,\sum_reg_n_146_[20] ,\sum_reg_n_147_[20] ,\sum_reg_n_148_[20] ,\sum_reg_n_149_[20] ,\sum_reg_n_150_[20] ,\sum_reg_n_151_[20] ,\sum_reg_n_152_[20] ,\sum_reg_n_153_[20] }),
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
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[21]_BCOUT_UNCONNECTED [17:0]),
        .C({\sum_reg_n_74_[23] ,\sum_reg_n_74_[23] ,\sum_reg_n_74_[23] ,\sum_reg_n_74_[23] ,\sum_reg_n_74_[23] ,\sum_reg_n_74_[23] ,\sum_reg_n_74_[23] ,\sum_reg_n_74_[23] ,\sum_reg_n_74_[23] ,\sum_reg_n_74_[23] ,\sum_reg_n_74_[23] ,\sum_reg_n_74_[23] ,\sum_reg_n_74_[23] ,\sum_reg_n_74_[23] ,\sum_reg_n_74_[23] ,\sum_reg_n_74_[23] ,\sum_reg_n_74_[23] ,\sum_reg_n_75_[23] ,\sum_reg_n_76_[23] ,\sum_reg_n_77_[23] ,\sum_reg_n_78_[23] ,\sum_reg_n_79_[23] ,\sum_reg_n_80_[23] ,\sum_reg_n_81_[23] ,\sum_reg_n_82_[23] ,\sum_reg_n_83_[23] ,\sum_reg_n_84_[23] ,\sum_reg_n_85_[23] ,\sum_reg_n_86_[23] ,\sum_reg_n_87_[23] ,\sum_reg_n_88_[23] ,\sum_reg_n_89_[23] ,\sum_reg_n_90_[23] ,\sum_reg_n_91_[23] ,\sum_reg_n_92_[23] ,\sum_reg_n_93_[23] ,\sum_reg_n_94_[23] ,\sum_reg_n_95_[23] ,\sum_reg_n_96_[23] ,\sum_reg_n_97_[23] ,\sum_reg_n_98_[23] ,\sum_reg_n_99_[23] ,\sum_reg_n_100_[23] ,\sum_reg_n_101_[23] ,\sum_reg_n_102_[23] ,\sum_reg_n_103_[23] ,\sum_reg_n_104_[23] ,\sum_reg_n_105_[23] }),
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
        .CEC(\sum_reg[23]_i_1_n_0 ),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[23]_i_1_n_0 ),
        .CEP(\sum_reg[23]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[21]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[21]_OVERFLOW_UNCONNECTED ),
        .P(\NLW_sum_reg[21]_P_UNCONNECTED [47:0]),
        .PATTERNBDETECT(\NLW_sum_reg[21]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[21]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT({\sum_reg_n_106_[21] ,\sum_reg_n_107_[21] ,\sum_reg_n_108_[21] ,\sum_reg_n_109_[21] ,\sum_reg_n_110_[21] ,\sum_reg_n_111_[21] ,\sum_reg_n_112_[21] ,\sum_reg_n_113_[21] ,\sum_reg_n_114_[21] ,\sum_reg_n_115_[21] ,\sum_reg_n_116_[21] ,\sum_reg_n_117_[21] ,\sum_reg_n_118_[21] ,\sum_reg_n_119_[21] ,\sum_reg_n_120_[21] ,\sum_reg_n_121_[21] ,\sum_reg_n_122_[21] ,\sum_reg_n_123_[21] ,\sum_reg_n_124_[21] ,\sum_reg_n_125_[21] ,\sum_reg_n_126_[21] ,\sum_reg_n_127_[21] ,\sum_reg_n_128_[21] ,\sum_reg_n_129_[21] ,\sum_reg_n_130_[21] ,\sum_reg_n_131_[21] ,\sum_reg_n_132_[21] ,\sum_reg_n_133_[21] ,\sum_reg_n_134_[21] ,\sum_reg_n_135_[21] ,\sum_reg_n_136_[21] ,\sum_reg_n_137_[21] ,\sum_reg_n_138_[21] ,\sum_reg_n_139_[21] ,\sum_reg_n_140_[21] ,\sum_reg_n_141_[21] ,\sum_reg_n_142_[21] ,\sum_reg_n_143_[21] ,\sum_reg_n_144_[21] ,\sum_reg_n_145_[21] ,\sum_reg_n_146_[21] ,\sum_reg_n_147_[21] ,\sum_reg_n_148_[21] ,\sum_reg_n_149_[21] ,\sum_reg_n_150_[21] ,\sum_reg_n_151_[21] ,\sum_reg_n_152_[21] ,\sum_reg_n_153_[21] }),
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
        .UNDERFLOW(\NLW_sum_reg[21]_UNDERFLOW_UNCONNECTED ));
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
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1,1'b0,1'b0,1'b1,1'b1,1'b0,1'b0,1'b0,1'b1}),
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
        .CEM(\sum_reg[23]_i_1_n_0 ),
        .CEP(\sum_reg[28]_i_1_n_0 ),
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
        .PCOUT(\NLW_sum_reg[23]_PCOUT_UNCONNECTED [47:0]),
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
  LUT2 #(
    .INIT(4'h2)) 
    \sum_reg[23]_i_1 
       (.I0(din_rdy),
        .I1(din_rdy_d),
        .O(\sum_reg[23]_i_1_n_0 ));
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
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1,1'b1,1'b0,1'b0,1'b0,1'b1,1'b1,1'b1}),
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
        .CEM(\sum_reg[28]_i_1_n_0 ),
        .CEP(\sum_reg[28]_i_1_n_0 ),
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
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b1,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[25]_BCOUT_UNCONNECTED [17:0]),
        .C({\sum_reg_n_74_[27] ,\sum_reg_n_74_[27] ,\sum_reg_n_74_[27] ,\sum_reg_n_74_[27] ,\sum_reg_n_74_[27] ,\sum_reg_n_74_[27] ,\sum_reg_n_74_[27] ,\sum_reg_n_74_[27] ,\sum_reg_n_74_[27] ,\sum_reg_n_74_[27] ,\sum_reg_n_74_[27] ,\sum_reg_n_74_[27] ,\sum_reg_n_74_[27] ,\sum_reg_n_74_[27] ,\sum_reg_n_74_[27] ,\sum_reg_n_74_[27] ,\sum_reg_n_74_[27] ,\sum_reg_n_75_[27] ,\sum_reg_n_76_[27] ,\sum_reg_n_77_[27] ,\sum_reg_n_78_[27] ,\sum_reg_n_79_[27] ,\sum_reg_n_80_[27] ,\sum_reg_n_81_[27] ,\sum_reg_n_82_[27] ,\sum_reg_n_83_[27] ,\sum_reg_n_84_[27] ,\sum_reg_n_85_[27] ,\sum_reg_n_86_[27] ,\sum_reg_n_87_[27] ,\sum_reg_n_88_[27] ,\sum_reg_n_89_[27] ,\sum_reg_n_90_[27] ,\sum_reg_n_91_[27] ,\sum_reg_n_92_[27] ,\sum_reg_n_93_[27] ,\sum_reg_n_94_[27] ,\sum_reg_n_95_[27] ,\sum_reg_n_96_[27] ,\sum_reg_n_97_[27] ,\sum_reg_n_98_[27] ,\sum_reg_n_99_[27] ,\sum_reg_n_100_[27] ,\sum_reg_n_101_[27] ,\sum_reg_n_102_[27] ,\sum_reg_n_103_[27] ,\sum_reg_n_104_[27] ,\sum_reg_n_105_[27] }),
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
        .CEC(\sum_reg[28]_i_1_n_0 ),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[28]_i_1_n_0 ),
        .CEP(\sum_reg[28]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[25]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[25]_OVERFLOW_UNCONNECTED ),
        .P(\NLW_sum_reg[25]_P_UNCONNECTED [47:0]),
        .PATTERNBDETECT(\NLW_sum_reg[25]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[25]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT({\sum_reg_n_106_[25] ,\sum_reg_n_107_[25] ,\sum_reg_n_108_[25] ,\sum_reg_n_109_[25] ,\sum_reg_n_110_[25] ,\sum_reg_n_111_[25] ,\sum_reg_n_112_[25] ,\sum_reg_n_113_[25] ,\sum_reg_n_114_[25] ,\sum_reg_n_115_[25] ,\sum_reg_n_116_[25] ,\sum_reg_n_117_[25] ,\sum_reg_n_118_[25] ,\sum_reg_n_119_[25] ,\sum_reg_n_120_[25] ,\sum_reg_n_121_[25] ,\sum_reg_n_122_[25] ,\sum_reg_n_123_[25] ,\sum_reg_n_124_[25] ,\sum_reg_n_125_[25] ,\sum_reg_n_126_[25] ,\sum_reg_n_127_[25] ,\sum_reg_n_128_[25] ,\sum_reg_n_129_[25] ,\sum_reg_n_130_[25] ,\sum_reg_n_131_[25] ,\sum_reg_n_132_[25] ,\sum_reg_n_133_[25] ,\sum_reg_n_134_[25] ,\sum_reg_n_135_[25] ,\sum_reg_n_136_[25] ,\sum_reg_n_137_[25] ,\sum_reg_n_138_[25] ,\sum_reg_n_139_[25] ,\sum_reg_n_140_[25] ,\sum_reg_n_141_[25] ,\sum_reg_n_142_[25] ,\sum_reg_n_143_[25] ,\sum_reg_n_144_[25] ,\sum_reg_n_145_[25] ,\sum_reg_n_146_[25] ,\sum_reg_n_147_[25] ,\sum_reg_n_148_[25] ,\sum_reg_n_149_[25] ,\sum_reg_n_150_[25] ,\sum_reg_n_151_[25] ,\sum_reg_n_152_[25] ,\sum_reg_n_153_[25] }),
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
    \sum_reg[27] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[27]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1,1'b1,1'b1,1'b0,1'b1,1'b0}),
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
        .CEM(\sum_reg[28]_i_1_n_0 ),
        .CEP(\sum_reg[28]_i_1_n_0 ),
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
        .PCOUT(\NLW_sum_reg[27]_PCOUT_UNCONNECTED [47:0]),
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
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[28]_BCOUT_UNCONNECTED [17:0]),
        .C({\sum_reg[28]_i_2_n_4 ,\sum_reg[28]_i_2_n_4 ,\sum_reg[28]_i_2_n_4 ,\sum_reg[28]_i_2_n_4 ,\sum_reg[28]_i_2_n_4 ,\sum_reg[28]_i_2_n_4 ,\sum_reg[28]_i_2_n_4 ,\sum_reg[28]_i_2_n_4 ,\sum_reg[28]_i_2_n_4 ,\sum_reg[28]_i_2_n_4 ,\sum_reg[28]_i_2_n_4 ,\sum_reg[28]_i_2_n_4 ,\sum_reg[28]_i_2_n_4 ,\sum_reg[28]_i_2_n_4 ,\sum_reg[28]_i_2_n_4 ,\sum_reg[28]_i_2_n_4 ,\sum_reg[28]_i_2_n_4 ,\sum_reg[28]_i_2_n_5 ,\sum_reg[28]_i_2_n_6 ,\sum_reg[28]_i_2_n_7 ,\sum_reg[28]_i_3_n_4 ,\sum_reg[28]_i_3_n_5 ,\sum_reg[28]_i_3_n_6 ,\sum_reg[28]_i_3_n_7 ,\sum_reg[28]_i_4_n_4 ,\sum_reg[28]_i_4_n_5 ,\sum_reg[28]_i_4_n_6 ,\sum_reg[28]_i_4_n_7 ,\sum_reg[28]_i_5_n_4 ,\sum_reg[28]_i_5_n_5 ,\sum_reg[28]_i_5_n_6 ,\sum_reg[28]_i_5_n_7 ,\sum_reg[28]_i_6_n_4 ,\sum_reg[28]_i_6_n_5 ,\sum_reg[28]_i_6_n_6 ,\sum_reg[28]_i_6_n_7 ,\sum_reg[28]_i_7_n_4 ,\sum_reg[28]_i_7_n_5 ,\sum_reg[28]_i_7_n_6 ,\sum_reg[28]_i_7_n_7 ,\sum_reg_n_0_[30][7] ,\sum_reg_n_0_[30][6] ,\sum_reg_n_0_[30][5] ,\sum_reg_n_0_[30][4] ,\sum_reg_n_0_[30][3] ,\sum_reg_n_0_[30][2] ,\sum_reg_n_0_[30][1] ,\sum_reg_n_0_[30][0] }),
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
        .CEC(\sum_reg[28]_i_1_n_0 ),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[28]_i_1_n_0 ),
        .CEP(\sum_reg[35]_i_1_n_0 ),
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
  LUT2 #(
    .INIT(4'h2)) 
    \sum_reg[28]_i_1 
       (.I0(din_rdy),
        .I1(din_rdy_d),
        .O(\sum_reg[28]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum_reg[28]_i_10 
       (.I0(\sum_reg_n_0_[30][28] ),
        .I1(\sum_reg_n_0_[30][29] ),
        .O(\sum_reg[28]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum_reg[28]_i_11 
       (.I0(\sum_reg_n_0_[30][27] ),
        .I1(\sum_reg_n_0_[30][28] ),
        .O(\sum_reg[28]_i_11_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \sum_reg[28]_i_12 
       (.I0(\samples_reg[7] [25]),
        .O(\sum_reg[28]_i_12_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum_reg[28]_i_13 
       (.I0(\sum_reg_n_0_[30][26] ),
        .I1(\sum_reg_n_0_[30][27] ),
        .O(\sum_reg[28]_i_13_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum_reg[28]_i_14 
       (.I0(\samples_reg[7] [25]),
        .I1(\sum_reg_n_0_[30][26] ),
        .O(\sum_reg[28]_i_14_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum_reg[28]_i_15 
       (.I0(\samples_reg[7] [25]),
        .I1(\sum_reg_n_0_[30][25] ),
        .O(\sum_reg[28]_i_15_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum_reg[28]_i_16 
       (.I0(\sum_reg_n_0_[30][24] ),
        .I1(\samples_reg[7] [25]),
        .O(\sum_reg[28]_i_16_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum_reg[28]_i_17 
       (.I0(\sum_reg_n_0_[30][23] ),
        .I1(\samples_reg[7] [25]),
        .O(\sum_reg[28]_i_17_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum_reg[28]_i_18 
       (.I0(\sum_reg_n_0_[30][22] ),
        .I1(\samples_reg[7] [22]),
        .O(\sum_reg[28]_i_18_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum_reg[28]_i_19 
       (.I0(\sum_reg_n_0_[30][21] ),
        .I1(\samples_reg[7] [21]),
        .O(\sum_reg[28]_i_19_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[28]_i_2 
       (.CI(\sum_reg[28]_i_3_n_0 ),
        .CO({\NLW_sum_reg[28]_i_2_CO_UNCONNECTED [3],\sum_reg[28]_i_2_n_1 ,\sum_reg[28]_i_2_n_2 ,\sum_reg[28]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,\sum_reg_n_0_[30][29] ,\sum_reg_n_0_[30][28] ,\sum_reg_n_0_[30][27] }),
        .O({\sum_reg[28]_i_2_n_4 ,\sum_reg[28]_i_2_n_5 ,\sum_reg[28]_i_2_n_6 ,\sum_reg[28]_i_2_n_7 }),
        .S({\sum_reg[28]_i_8_n_0 ,\sum_reg[28]_i_9_n_0 ,\sum_reg[28]_i_10_n_0 ,\sum_reg[28]_i_11_n_0 }));
  LUT2 #(
    .INIT(4'h6)) 
    \sum_reg[28]_i_20 
       (.I0(\sum_reg_n_0_[30][20] ),
        .I1(\samples_reg[7] [20]),
        .O(\sum_reg[28]_i_20_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum_reg[28]_i_21 
       (.I0(\sum_reg_n_0_[30][19] ),
        .I1(\samples_reg[7] [19]),
        .O(\sum_reg[28]_i_21_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum_reg[28]_i_22 
       (.I0(\sum_reg_n_0_[30][18] ),
        .I1(\samples_reg[7] [18]),
        .O(\sum_reg[28]_i_22_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum_reg[28]_i_23 
       (.I0(\sum_reg_n_0_[30][17] ),
        .I1(\samples_reg[7] [17]),
        .O(\sum_reg[28]_i_23_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum_reg[28]_i_24 
       (.I0(\sum_reg_n_0_[30][16] ),
        .I1(\samples_reg[7] [16]),
        .O(\sum_reg[28]_i_24_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum_reg[28]_i_25 
       (.I0(\sum_reg_n_0_[30][15] ),
        .I1(\samples_reg[7] [15]),
        .O(\sum_reg[28]_i_25_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum_reg[28]_i_26 
       (.I0(\sum_reg_n_0_[30][14] ),
        .I1(\samples_reg[7] [14]),
        .O(\sum_reg[28]_i_26_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum_reg[28]_i_27 
       (.I0(\sum_reg_n_0_[30][13] ),
        .I1(\samples_reg[7] [13]),
        .O(\sum_reg[28]_i_27_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum_reg[28]_i_28 
       (.I0(\sum_reg_n_0_[30][12] ),
        .I1(\samples_reg[7] [12]),
        .O(\sum_reg[28]_i_28_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum_reg[28]_i_29 
       (.I0(\sum_reg_n_0_[30][11] ),
        .I1(\samples_reg[7] [11]),
        .O(\sum_reg[28]_i_29_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[28]_i_3 
       (.CI(\sum_reg[28]_i_4_n_0 ),
        .CO({\sum_reg[28]_i_3_n_0 ,\sum_reg[28]_i_3_n_1 ,\sum_reg[28]_i_3_n_2 ,\sum_reg[28]_i_3_n_3 }),
        .CYINIT(1'b0),
        .DI({\sum_reg_n_0_[30][26] ,\sum_reg[28]_i_12_n_0 ,\samples_reg[7] [25],\sum_reg_n_0_[30][24] }),
        .O({\sum_reg[28]_i_3_n_4 ,\sum_reg[28]_i_3_n_5 ,\sum_reg[28]_i_3_n_6 ,\sum_reg[28]_i_3_n_7 }),
        .S({\sum_reg[28]_i_13_n_0 ,\sum_reg[28]_i_14_n_0 ,\sum_reg[28]_i_15_n_0 ,\sum_reg[28]_i_16_n_0 }));
  LUT2 #(
    .INIT(4'h6)) 
    \sum_reg[28]_i_30 
       (.I0(\sum_reg_n_0_[30][10] ),
        .I1(\samples_reg[7] [10]),
        .O(\sum_reg[28]_i_30_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum_reg[28]_i_31 
       (.I0(\sum_reg_n_0_[30][9] ),
        .I1(\samples_reg[7] [9]),
        .O(\sum_reg[28]_i_31_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum_reg[28]_i_32 
       (.I0(\sum_reg_n_0_[30][8] ),
        .I1(\samples_reg[7] [8]),
        .O(\sum_reg[28]_i_32_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[28]_i_4 
       (.CI(\sum_reg[28]_i_5_n_0 ),
        .CO({\sum_reg[28]_i_4_n_0 ,\sum_reg[28]_i_4_n_1 ,\sum_reg[28]_i_4_n_2 ,\sum_reg[28]_i_4_n_3 }),
        .CYINIT(1'b0),
        .DI({\sum_reg_n_0_[30][23] ,\sum_reg_n_0_[30][22] ,\sum_reg_n_0_[30][21] ,\sum_reg_n_0_[30][20] }),
        .O({\sum_reg[28]_i_4_n_4 ,\sum_reg[28]_i_4_n_5 ,\sum_reg[28]_i_4_n_6 ,\sum_reg[28]_i_4_n_7 }),
        .S({\sum_reg[28]_i_17_n_0 ,\sum_reg[28]_i_18_n_0 ,\sum_reg[28]_i_19_n_0 ,\sum_reg[28]_i_20_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[28]_i_5 
       (.CI(\sum_reg[28]_i_6_n_0 ),
        .CO({\sum_reg[28]_i_5_n_0 ,\sum_reg[28]_i_5_n_1 ,\sum_reg[28]_i_5_n_2 ,\sum_reg[28]_i_5_n_3 }),
        .CYINIT(1'b0),
        .DI({\sum_reg_n_0_[30][19] ,\sum_reg_n_0_[30][18] ,\sum_reg_n_0_[30][17] ,\sum_reg_n_0_[30][16] }),
        .O({\sum_reg[28]_i_5_n_4 ,\sum_reg[28]_i_5_n_5 ,\sum_reg[28]_i_5_n_6 ,\sum_reg[28]_i_5_n_7 }),
        .S({\sum_reg[28]_i_21_n_0 ,\sum_reg[28]_i_22_n_0 ,\sum_reg[28]_i_23_n_0 ,\sum_reg[28]_i_24_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[28]_i_6 
       (.CI(\sum_reg[28]_i_7_n_0 ),
        .CO({\sum_reg[28]_i_6_n_0 ,\sum_reg[28]_i_6_n_1 ,\sum_reg[28]_i_6_n_2 ,\sum_reg[28]_i_6_n_3 }),
        .CYINIT(1'b0),
        .DI({\sum_reg_n_0_[30][15] ,\sum_reg_n_0_[30][14] ,\sum_reg_n_0_[30][13] ,\sum_reg_n_0_[30][12] }),
        .O({\sum_reg[28]_i_6_n_4 ,\sum_reg[28]_i_6_n_5 ,\sum_reg[28]_i_6_n_6 ,\sum_reg[28]_i_6_n_7 }),
        .S({\sum_reg[28]_i_25_n_0 ,\sum_reg[28]_i_26_n_0 ,\sum_reg[28]_i_27_n_0 ,\sum_reg[28]_i_28_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[28]_i_7 
       (.CI(1'b0),
        .CO({\sum_reg[28]_i_7_n_0 ,\sum_reg[28]_i_7_n_1 ,\sum_reg[28]_i_7_n_2 ,\sum_reg[28]_i_7_n_3 }),
        .CYINIT(1'b0),
        .DI({\sum_reg_n_0_[30][11] ,\sum_reg_n_0_[30][10] ,\sum_reg_n_0_[30][9] ,\sum_reg_n_0_[30][8] }),
        .O({\sum_reg[28]_i_7_n_4 ,\sum_reg[28]_i_7_n_5 ,\sum_reg[28]_i_7_n_6 ,\sum_reg[28]_i_7_n_7 }),
        .S({\sum_reg[28]_i_29_n_0 ,\sum_reg[28]_i_30_n_0 ,\sum_reg[28]_i_31_n_0 ,\sum_reg[28]_i_32_n_0 }));
  LUT2 #(
    .INIT(4'h9)) 
    \sum_reg[28]_i_8 
       (.I0(\sum_reg_n_0_[30][30] ),
        .I1(\sum_reg_n_0_[30][31] ),
        .O(\sum_reg[28]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum_reg[28]_i_9 
       (.I0(\sum_reg_n_0_[30][29] ),
        .I1(\sum_reg_n_0_[30][30] ),
        .O(\sum_reg[28]_i_9_n_0 ));
  FDRE \sum_reg[30][0] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_105_[31] ),
        .Q(\sum_reg_n_0_[30][0] ),
        .R(RSTM));
  FDRE \sum_reg[30][10] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_95_[31] ),
        .Q(\sum_reg_n_0_[30][10] ),
        .R(RSTM));
  FDRE \sum_reg[30][11] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_94_[31] ),
        .Q(\sum_reg_n_0_[30][11] ),
        .R(RSTM));
  FDRE \sum_reg[30][12] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_93_[31] ),
        .Q(\sum_reg_n_0_[30][12] ),
        .R(RSTM));
  FDRE \sum_reg[30][13] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_92_[31] ),
        .Q(\sum_reg_n_0_[30][13] ),
        .R(RSTM));
  FDRE \sum_reg[30][14] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_91_[31] ),
        .Q(\sum_reg_n_0_[30][14] ),
        .R(RSTM));
  FDRE \sum_reg[30][15] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_90_[31] ),
        .Q(\sum_reg_n_0_[30][15] ),
        .R(RSTM));
  FDRE \sum_reg[30][16] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_89_[31] ),
        .Q(\sum_reg_n_0_[30][16] ),
        .R(RSTM));
  FDRE \sum_reg[30][17] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_88_[31] ),
        .Q(\sum_reg_n_0_[30][17] ),
        .R(RSTM));
  FDRE \sum_reg[30][18] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_87_[31] ),
        .Q(\sum_reg_n_0_[30][18] ),
        .R(RSTM));
  FDRE \sum_reg[30][19] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_86_[31] ),
        .Q(\sum_reg_n_0_[30][19] ),
        .R(RSTM));
  FDRE \sum_reg[30][1] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_104_[31] ),
        .Q(\sum_reg_n_0_[30][1] ),
        .R(RSTM));
  FDRE \sum_reg[30][20] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_85_[31] ),
        .Q(\sum_reg_n_0_[30][20] ),
        .R(RSTM));
  FDRE \sum_reg[30][21] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_84_[31] ),
        .Q(\sum_reg_n_0_[30][21] ),
        .R(RSTM));
  FDRE \sum_reg[30][22] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_83_[31] ),
        .Q(\sum_reg_n_0_[30][22] ),
        .R(RSTM));
  FDRE \sum_reg[30][23] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_82_[31] ),
        .Q(\sum_reg_n_0_[30][23] ),
        .R(RSTM));
  FDRE \sum_reg[30][24] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_81_[31] ),
        .Q(\sum_reg_n_0_[30][24] ),
        .R(RSTM));
  FDRE \sum_reg[30][25] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_80_[31] ),
        .Q(\sum_reg_n_0_[30][25] ),
        .R(RSTM));
  FDRE \sum_reg[30][26] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_79_[31] ),
        .Q(\sum_reg_n_0_[30][26] ),
        .R(RSTM));
  FDRE \sum_reg[30][27] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_78_[31] ),
        .Q(\sum_reg_n_0_[30][27] ),
        .R(RSTM));
  FDRE \sum_reg[30][28] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_77_[31] ),
        .Q(\sum_reg_n_0_[30][28] ),
        .R(RSTM));
  FDRE \sum_reg[30][29] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_76_[31] ),
        .Q(\sum_reg_n_0_[30][29] ),
        .R(RSTM));
  FDRE \sum_reg[30][2] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_103_[31] ),
        .Q(\sum_reg_n_0_[30][2] ),
        .R(RSTM));
  FDRE \sum_reg[30][30] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_75_[31] ),
        .Q(\sum_reg_n_0_[30][30] ),
        .R(RSTM));
  FDRE \sum_reg[30][31] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_74_[31] ),
        .Q(\sum_reg_n_0_[30][31] ),
        .R(RSTM));
  FDRE \sum_reg[30][3] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_102_[31] ),
        .Q(\sum_reg_n_0_[30][3] ),
        .R(RSTM));
  FDRE \sum_reg[30][4] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_101_[31] ),
        .Q(\sum_reg_n_0_[30][4] ),
        .R(RSTM));
  FDRE \sum_reg[30][5] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_100_[31] ),
        .Q(\sum_reg_n_0_[30][5] ),
        .R(RSTM));
  FDRE \sum_reg[30][6] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_99_[31] ),
        .Q(\sum_reg_n_0_[30][6] ),
        .R(RSTM));
  FDRE \sum_reg[30][7] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_98_[31] ),
        .Q(\sum_reg_n_0_[30][7] ),
        .R(RSTM));
  FDRE \sum_reg[30][8] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_97_[31] ),
        .Q(\sum_reg_n_0_[30][8] ),
        .R(RSTM));
  FDRE \sum_reg[30][9] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_96_[31] ),
        .Q(\sum_reg_n_0_[30][9] ),
        .R(RSTM));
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
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1,1'b0}),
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
        .CEM(\sum_reg[35]_i_1_n_0 ),
        .CEP(\sum_reg[35]_i_1_n_0 ),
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
        .PCOUT(\NLW_sum_reg[31]_PCOUT_UNCONNECTED [47:0]),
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
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1,1'b1,1'b0,1'b1,1'b0,1'b0}),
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
        .CEM(\sum_reg[35]_i_1_n_0 ),
        .CEP(\sum_reg[35]_i_1_n_0 ),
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
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1,1'b1,1'b0,1'b1,1'b0}),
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
        .CEC(\sum_reg[35]_i_1_n_0 ),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[35]_i_1_n_0 ),
        .CEP(\sum_reg[35]_i_1_n_0 ),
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
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b1,1'b0}),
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
        .CEM(\sum_reg[35]_i_1_n_0 ),
        .CEP(\sum_reg[35]_i_1_n_0 ),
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
  LUT2 #(
    .INIT(4'h2)) 
    \sum_reg[35]_i_1 
       (.I0(din_rdy),
        .I1(din_rdy_d),
        .O(\sum_reg[35]_i_1_n_0 ));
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
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b1,1'b1,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[36]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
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
        .CEC(\sum_reg[36]_i_1_n_0 ),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[36]_i_1_n_0 ),
        .CEP(\sum_reg[36]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[36]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[36]_OVERFLOW_UNCONNECTED ),
        .P(\NLW_sum_reg[36]_P_UNCONNECTED [47:0]),
        .PATTERNBDETECT(\NLW_sum_reg[36]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[36]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT({\sum_reg_n_106_[36] ,\sum_reg_n_107_[36] ,\sum_reg_n_108_[36] ,\sum_reg_n_109_[36] ,\sum_reg_n_110_[36] ,\sum_reg_n_111_[36] ,\sum_reg_n_112_[36] ,\sum_reg_n_113_[36] ,\sum_reg_n_114_[36] ,\sum_reg_n_115_[36] ,\sum_reg_n_116_[36] ,\sum_reg_n_117_[36] ,\sum_reg_n_118_[36] ,\sum_reg_n_119_[36] ,\sum_reg_n_120_[36] ,\sum_reg_n_121_[36] ,\sum_reg_n_122_[36] ,\sum_reg_n_123_[36] ,\sum_reg_n_124_[36] ,\sum_reg_n_125_[36] ,\sum_reg_n_126_[36] ,\sum_reg_n_127_[36] ,\sum_reg_n_128_[36] ,\sum_reg_n_129_[36] ,\sum_reg_n_130_[36] ,\sum_reg_n_131_[36] ,\sum_reg_n_132_[36] ,\sum_reg_n_133_[36] ,\sum_reg_n_134_[36] ,\sum_reg_n_135_[36] ,\sum_reg_n_136_[36] ,\sum_reg_n_137_[36] ,\sum_reg_n_138_[36] ,\sum_reg_n_139_[36] ,\sum_reg_n_140_[36] ,\sum_reg_n_141_[36] ,\sum_reg_n_142_[36] ,\sum_reg_n_143_[36] ,\sum_reg_n_144_[36] ,\sum_reg_n_145_[36] ,\sum_reg_n_146_[36] ,\sum_reg_n_147_[36] ,\sum_reg_n_148_[36] ,\sum_reg_n_149_[36] ,\sum_reg_n_150_[36] ,\sum_reg_n_151_[36] ,\sum_reg_n_152_[36] ,\sum_reg_n_153_[36] }),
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
        .UNDERFLOW(\NLW_sum_reg[36]_UNDERFLOW_UNCONNECTED ));
  LUT2 #(
    .INIT(4'h2)) 
    \sum_reg[36]_i_1 
       (.I0(din_rdy),
        .I1(din_rdy_d),
        .O(\sum_reg[36]_i_1_n_0 ));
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
    \sum_reg[3] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[3]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1,1'b1,1'b0,1'b1,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[3]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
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
        .MULTSIGNOUT(\NLW_sum_reg[3]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[3]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[3]_P_UNCONNECTED [47:32],\sum_reg_n_74_[3] ,\sum_reg_n_75_[3] ,\sum_reg_n_76_[3] ,\sum_reg_n_77_[3] ,\sum_reg_n_78_[3] ,\sum_reg_n_79_[3] ,\sum_reg_n_80_[3] ,\sum_reg_n_81_[3] ,\sum_reg_n_82_[3] ,\sum_reg_n_83_[3] ,\sum_reg_n_84_[3] ,\sum_reg_n_85_[3] ,\sum_reg_n_86_[3] ,\sum_reg_n_87_[3] ,\sum_reg_n_88_[3] ,\sum_reg_n_89_[3] ,\sum_reg_n_90_[3] ,\sum_reg_n_91_[3] ,\sum_reg_n_92_[3] ,\sum_reg_n_93_[3] ,\sum_reg_n_94_[3] ,\sum_reg_n_95_[3] ,\sum_reg_n_96_[3] ,\sum_reg_n_97_[3] ,\sum_reg_n_98_[3] ,\sum_reg_n_99_[3] ,\sum_reg_n_100_[3] ,\sum_reg_n_101_[3] ,\sum_reg_n_102_[3] ,\sum_reg_n_103_[3] ,\sum_reg_n_104_[3] ,\sum_reg_n_105_[3] }),
        .PATTERNBDETECT(\NLW_sum_reg[3]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[3]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[4] ,\sum_reg_n_107_[4] ,\sum_reg_n_108_[4] ,\sum_reg_n_109_[4] ,\sum_reg_n_110_[4] ,\sum_reg_n_111_[4] ,\sum_reg_n_112_[4] ,\sum_reg_n_113_[4] ,\sum_reg_n_114_[4] ,\sum_reg_n_115_[4] ,\sum_reg_n_116_[4] ,\sum_reg_n_117_[4] ,\sum_reg_n_118_[4] ,\sum_reg_n_119_[4] ,\sum_reg_n_120_[4] ,\sum_reg_n_121_[4] ,\sum_reg_n_122_[4] ,\sum_reg_n_123_[4] ,\sum_reg_n_124_[4] ,\sum_reg_n_125_[4] ,\sum_reg_n_126_[4] ,\sum_reg_n_127_[4] ,\sum_reg_n_128_[4] ,\sum_reg_n_129_[4] ,\sum_reg_n_130_[4] ,\sum_reg_n_131_[4] ,\sum_reg_n_132_[4] ,\sum_reg_n_133_[4] ,\sum_reg_n_134_[4] ,\sum_reg_n_135_[4] ,\sum_reg_n_136_[4] ,\sum_reg_n_137_[4] ,\sum_reg_n_138_[4] ,\sum_reg_n_139_[4] ,\sum_reg_n_140_[4] ,\sum_reg_n_141_[4] ,\sum_reg_n_142_[4] ,\sum_reg_n_143_[4] ,\sum_reg_n_144_[4] ,\sum_reg_n_145_[4] ,\sum_reg_n_146_[4] ,\sum_reg_n_147_[4] ,\sum_reg_n_148_[4] ,\sum_reg_n_149_[4] ,\sum_reg_n_150_[4] ,\sum_reg_n_151_[4] ,\sum_reg_n_152_[4] ,\sum_reg_n_153_[4] }),
        .PCOUT(\NLW_sum_reg[3]_PCOUT_UNCONNECTED [47:0]),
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
    \sum_reg[4] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[4]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1,1'b1,1'b0,1'b1,1'b0,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[4]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[4]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[4]_CARRYOUT_UNCONNECTED [3:0]),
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
        .MULTSIGNOUT(\NLW_sum_reg[4]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[4]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[4]_P_UNCONNECTED [47:32],\sum_reg_n_74_[4] ,\sum_reg_n_75_[4] ,\sum_reg_n_76_[4] ,\sum_reg_n_77_[4] ,\sum_reg_n_78_[4] ,\sum_reg_n_79_[4] ,\sum_reg_n_80_[4] ,\sum_reg_n_81_[4] ,\sum_reg_n_82_[4] ,\sum_reg_n_83_[4] ,\sum_reg_n_84_[4] ,\sum_reg_n_85_[4] ,\sum_reg_n_86_[4] ,\sum_reg_n_87_[4] ,\sum_reg_n_88_[4] ,\sum_reg_n_89_[4] ,\sum_reg_n_90_[4] ,\sum_reg_n_91_[4] ,\sum_reg_n_92_[4] ,\sum_reg_n_93_[4] ,\sum_reg_n_94_[4] ,\sum_reg_n_95_[4] ,\sum_reg_n_96_[4] ,\sum_reg_n_97_[4] ,\sum_reg_n_98_[4] ,\sum_reg_n_99_[4] ,\sum_reg_n_100_[4] ,\sum_reg_n_101_[4] ,\sum_reg_n_102_[4] ,\sum_reg_n_103_[4] ,\sum_reg_n_104_[4] ,\sum_reg_n_105_[4] }),
        .PATTERNBDETECT(\NLW_sum_reg[4]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[4]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[5] ,\sum_reg_n_107_[5] ,\sum_reg_n_108_[5] ,\sum_reg_n_109_[5] ,\sum_reg_n_110_[5] ,\sum_reg_n_111_[5] ,\sum_reg_n_112_[5] ,\sum_reg_n_113_[5] ,\sum_reg_n_114_[5] ,\sum_reg_n_115_[5] ,\sum_reg_n_116_[5] ,\sum_reg_n_117_[5] ,\sum_reg_n_118_[5] ,\sum_reg_n_119_[5] ,\sum_reg_n_120_[5] ,\sum_reg_n_121_[5] ,\sum_reg_n_122_[5] ,\sum_reg_n_123_[5] ,\sum_reg_n_124_[5] ,\sum_reg_n_125_[5] ,\sum_reg_n_126_[5] ,\sum_reg_n_127_[5] ,\sum_reg_n_128_[5] ,\sum_reg_n_129_[5] ,\sum_reg_n_130_[5] ,\sum_reg_n_131_[5] ,\sum_reg_n_132_[5] ,\sum_reg_n_133_[5] ,\sum_reg_n_134_[5] ,\sum_reg_n_135_[5] ,\sum_reg_n_136_[5] ,\sum_reg_n_137_[5] ,\sum_reg_n_138_[5] ,\sum_reg_n_139_[5] ,\sum_reg_n_140_[5] ,\sum_reg_n_141_[5] ,\sum_reg_n_142_[5] ,\sum_reg_n_143_[5] ,\sum_reg_n_144_[5] ,\sum_reg_n_145_[5] ,\sum_reg_n_146_[5] ,\sum_reg_n_147_[5] ,\sum_reg_n_148_[5] ,\sum_reg_n_149_[5] ,\sum_reg_n_150_[5] ,\sum_reg_n_151_[5] ,\sum_reg_n_152_[5] ,\sum_reg_n_153_[5] }),
        .PCOUT({\sum_reg_n_106_[4] ,\sum_reg_n_107_[4] ,\sum_reg_n_108_[4] ,\sum_reg_n_109_[4] ,\sum_reg_n_110_[4] ,\sum_reg_n_111_[4] ,\sum_reg_n_112_[4] ,\sum_reg_n_113_[4] ,\sum_reg_n_114_[4] ,\sum_reg_n_115_[4] ,\sum_reg_n_116_[4] ,\sum_reg_n_117_[4] ,\sum_reg_n_118_[4] ,\sum_reg_n_119_[4] ,\sum_reg_n_120_[4] ,\sum_reg_n_121_[4] ,\sum_reg_n_122_[4] ,\sum_reg_n_123_[4] ,\sum_reg_n_124_[4] ,\sum_reg_n_125_[4] ,\sum_reg_n_126_[4] ,\sum_reg_n_127_[4] ,\sum_reg_n_128_[4] ,\sum_reg_n_129_[4] ,\sum_reg_n_130_[4] ,\sum_reg_n_131_[4] ,\sum_reg_n_132_[4] ,\sum_reg_n_133_[4] ,\sum_reg_n_134_[4] ,\sum_reg_n_135_[4] ,\sum_reg_n_136_[4] ,\sum_reg_n_137_[4] ,\sum_reg_n_138_[4] ,\sum_reg_n_139_[4] ,\sum_reg_n_140_[4] ,\sum_reg_n_141_[4] ,\sum_reg_n_142_[4] ,\sum_reg_n_143_[4] ,\sum_reg_n_144_[4] ,\sum_reg_n_145_[4] ,\sum_reg_n_146_[4] ,\sum_reg_n_147_[4] ,\sum_reg_n_148_[4] ,\sum_reg_n_149_[4] ,\sum_reg_n_150_[4] ,\sum_reg_n_151_[4] ,\sum_reg_n_152_[4] ,\sum_reg_n_153_[4] }),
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
        .UNDERFLOW(\NLW_sum_reg[4]_UNDERFLOW_UNCONNECTED ));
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
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[5]_BCOUT_UNCONNECTED [17:0]),
        .C({\sum_reg[7] [31],\sum_reg[7] [31],\sum_reg[7] [31],\sum_reg[7] [31],\sum_reg[7] [31],\sum_reg[7] [31],\sum_reg[7] [31],\sum_reg[7] [31],\sum_reg[7] [31],\sum_reg[7] [31],\sum_reg[7] [31],\sum_reg[7] [31],\sum_reg[7] [31],\sum_reg[7] [31],\sum_reg[7] [31],\sum_reg[7] [31],\sum_reg[7] }),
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
        .CEC(\sum_reg[5]_i_1_n_0 ),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[12]_i_1_n_0 ),
        .CEP(\sum_reg[12]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[5]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[5]_OVERFLOW_UNCONNECTED ),
        .P(\NLW_sum_reg[5]_P_UNCONNECTED [47:0]),
        .PATTERNBDETECT(\NLW_sum_reg[5]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[5]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT({\sum_reg_n_106_[5] ,\sum_reg_n_107_[5] ,\sum_reg_n_108_[5] ,\sum_reg_n_109_[5] ,\sum_reg_n_110_[5] ,\sum_reg_n_111_[5] ,\sum_reg_n_112_[5] ,\sum_reg_n_113_[5] ,\sum_reg_n_114_[5] ,\sum_reg_n_115_[5] ,\sum_reg_n_116_[5] ,\sum_reg_n_117_[5] ,\sum_reg_n_118_[5] ,\sum_reg_n_119_[5] ,\sum_reg_n_120_[5] ,\sum_reg_n_121_[5] ,\sum_reg_n_122_[5] ,\sum_reg_n_123_[5] ,\sum_reg_n_124_[5] ,\sum_reg_n_125_[5] ,\sum_reg_n_126_[5] ,\sum_reg_n_127_[5] ,\sum_reg_n_128_[5] ,\sum_reg_n_129_[5] ,\sum_reg_n_130_[5] ,\sum_reg_n_131_[5] ,\sum_reg_n_132_[5] ,\sum_reg_n_133_[5] ,\sum_reg_n_134_[5] ,\sum_reg_n_135_[5] ,\sum_reg_n_136_[5] ,\sum_reg_n_137_[5] ,\sum_reg_n_138_[5] ,\sum_reg_n_139_[5] ,\sum_reg_n_140_[5] ,\sum_reg_n_141_[5] ,\sum_reg_n_142_[5] ,\sum_reg_n_143_[5] ,\sum_reg_n_144_[5] ,\sum_reg_n_145_[5] ,\sum_reg_n_146_[5] ,\sum_reg_n_147_[5] ,\sum_reg_n_148_[5] ,\sum_reg_n_149_[5] ,\sum_reg_n_150_[5] ,\sum_reg_n_151_[5] ,\sum_reg_n_152_[5] ,\sum_reg_n_153_[5] }),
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
        .UNDERFLOW(\NLW_sum_reg[5]_UNDERFLOW_UNCONNECTED ));
  LUT2 #(
    .INIT(4'h2)) 
    \sum_reg[5]_i_1 
       (.I0(din_rdy),
        .I1(din_rdy_d),
        .O(\sum_reg[5]_i_1_n_0 ));
  FDRE \sum_reg[7][0] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_105_[8] ),
        .Q(\sum_reg[7] [0]),
        .R(RSTM));
  FDRE \sum_reg[7][10] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[10]),
        .Q(\sum_reg[7] [10]),
        .R(RSTM));
  FDRE \sum_reg[7][11] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[11]),
        .Q(\sum_reg[7] [11]),
        .R(RSTM));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[7][11]_i_1 
       (.CI(1'b0),
        .CO({\sum_reg[7][11]_i_1_n_0 ,\sum_reg[7][11]_i_1_n_1 ,\sum_reg[7][11]_i_1_n_2 ,\sum_reg[7][11]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\sum_reg_n_94_[8] ,\sum_reg_n_95_[8] ,\sum_reg_n_96_[8] ,\sum_reg_n_97_[8] }),
        .O(p_0_out[11:8]),
        .S({\sum[7][11]_i_2_n_0 ,\sum[7][11]_i_3_n_0 ,\sum[7][11]_i_4_n_0 ,\sum[7][11]_i_5_n_0 }));
  FDRE \sum_reg[7][12] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[12]),
        .Q(\sum_reg[7] [12]),
        .R(RSTM));
  FDRE \sum_reg[7][13] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[13]),
        .Q(\sum_reg[7] [13]),
        .R(RSTM));
  FDRE \sum_reg[7][14] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[14]),
        .Q(\sum_reg[7] [14]),
        .R(RSTM));
  FDRE \sum_reg[7][15] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[15]),
        .Q(\sum_reg[7] [15]),
        .R(RSTM));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[7][15]_i_1 
       (.CI(\sum_reg[7][11]_i_1_n_0 ),
        .CO({\sum_reg[7][15]_i_1_n_0 ,\sum_reg[7][15]_i_1_n_1 ,\sum_reg[7][15]_i_1_n_2 ,\sum_reg[7][15]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\sum_reg_n_90_[8] ,\sum_reg_n_91_[8] ,\sum_reg_n_92_[8] ,\sum_reg_n_93_[8] }),
        .O(p_0_out[15:12]),
        .S({\sum[7][15]_i_2_n_0 ,\sum[7][15]_i_3_n_0 ,\sum[7][15]_i_4_n_0 ,\sum[7][15]_i_5_n_0 }));
  FDRE \sum_reg[7][16] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[16]),
        .Q(\sum_reg[7] [16]),
        .R(RSTM));
  FDRE \sum_reg[7][17] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[17]),
        .Q(\sum_reg[7] [17]),
        .R(RSTM));
  FDRE \sum_reg[7][18] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[18]),
        .Q(\sum_reg[7] [18]),
        .R(RSTM));
  FDRE \sum_reg[7][19] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[19]),
        .Q(\sum_reg[7] [19]),
        .R(RSTM));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[7][19]_i_1 
       (.CI(\sum_reg[7][15]_i_1_n_0 ),
        .CO({\sum_reg[7][19]_i_1_n_0 ,\sum_reg[7][19]_i_1_n_1 ,\sum_reg[7][19]_i_1_n_2 ,\sum_reg[7][19]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\sum_reg_n_86_[8] ,\sum_reg_n_87_[8] ,\sum_reg_n_88_[8] ,\sum_reg_n_89_[8] }),
        .O(p_0_out[19:16]),
        .S({\sum[7][19]_i_2_n_0 ,\sum[7][19]_i_3_n_0 ,\sum[7][19]_i_4_n_0 ,\sum[7][19]_i_5_n_0 }));
  FDRE \sum_reg[7][1] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_104_[8] ),
        .Q(\sum_reg[7] [1]),
        .R(RSTM));
  FDRE \sum_reg[7][20] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[20]),
        .Q(\sum_reg[7] [20]),
        .R(RSTM));
  FDRE \sum_reg[7][21] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[21]),
        .Q(\sum_reg[7] [21]),
        .R(RSTM));
  FDRE \sum_reg[7][22] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[22]),
        .Q(\sum_reg[7] [22]),
        .R(RSTM));
  FDRE \sum_reg[7][23] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[23]),
        .Q(\sum_reg[7] [23]),
        .R(RSTM));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[7][23]_i_1 
       (.CI(\sum_reg[7][19]_i_1_n_0 ),
        .CO({\sum_reg[7][23]_i_1_n_0 ,\sum_reg[7][23]_i_1_n_1 ,\sum_reg[7][23]_i_1_n_2 ,\sum_reg[7][23]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\sum_reg_n_82_[8] ,\sum_reg_n_83_[8] ,\sum_reg_n_84_[8] ,\sum_reg_n_85_[8] }),
        .O(p_0_out[23:20]),
        .S({\sum[7][23]_i_2_n_0 ,\sum[7][23]_i_3_n_0 ,\sum[7][23]_i_4_n_0 ,\sum[7][23]_i_5_n_0 }));
  FDRE \sum_reg[7][24] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[24]),
        .Q(\sum_reg[7] [24]),
        .R(RSTM));
  FDRE \sum_reg[7][25] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[25]),
        .Q(\sum_reg[7] [25]),
        .R(RSTM));
  FDRE \sum_reg[7][26] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[26]),
        .Q(\sum_reg[7] [26]),
        .R(RSTM));
  FDRE \sum_reg[7][27] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[27]),
        .Q(\sum_reg[7] [27]),
        .R(RSTM));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[7][27]_i_1 
       (.CI(\sum_reg[7][23]_i_1_n_0 ),
        .CO({\sum_reg[7][27]_i_1_n_0 ,\sum_reg[7][27]_i_1_n_1 ,\sum_reg[7][27]_i_1_n_2 ,\sum_reg[7][27]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\sum_reg_n_79_[8] ,\sum[7][27]_i_2_n_0 ,\samples_reg[7] [25],\sum_reg_n_81_[8] }),
        .O(p_0_out[27:24]),
        .S({\sum[7][27]_i_3_n_0 ,\sum[7][27]_i_4_n_0 ,\sum[7][27]_i_5_n_0 ,\sum[7][27]_i_6_n_0 }));
  FDRE \sum_reg[7][28] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[28]),
        .Q(\sum_reg[7] [28]),
        .R(RSTM));
  FDRE \sum_reg[7][29] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[29]),
        .Q(\sum_reg[7] [29]),
        .R(RSTM));
  FDRE \sum_reg[7][2] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_103_[8] ),
        .Q(\sum_reg[7] [2]),
        .R(RSTM));
  FDRE \sum_reg[7][30] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[30]),
        .Q(\sum_reg[7] [30]),
        .R(RSTM));
  FDRE \sum_reg[7][31] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[31]),
        .Q(\sum_reg[7] [31]),
        .R(RSTM));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[7][31]_i_1 
       (.CI(\sum_reg[7][27]_i_1_n_0 ),
        .CO({\NLW_sum_reg[7][31]_i_1_CO_UNCONNECTED [3],\sum_reg[7][31]_i_1_n_1 ,\sum_reg[7][31]_i_1_n_2 ,\sum_reg[7][31]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,\sum_reg_n_76_[8] ,\sum_reg_n_77_[8] ,\sum_reg_n_78_[8] }),
        .O(p_0_out[31:28]),
        .S({\sum[7][31]_i_2_n_0 ,\sum[7][31]_i_3_n_0 ,\sum[7][31]_i_4_n_0 ,\sum[7][31]_i_5_n_0 }));
  FDRE \sum_reg[7][3] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_102_[8] ),
        .Q(\sum_reg[7] [3]),
        .R(RSTM));
  FDRE \sum_reg[7][4] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_101_[8] ),
        .Q(\sum_reg[7] [4]),
        .R(RSTM));
  FDRE \sum_reg[7][5] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_100_[8] ),
        .Q(\sum_reg[7] [5]),
        .R(RSTM));
  FDRE \sum_reg[7][6] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_99_[8] ),
        .Q(\sum_reg[7] [6]),
        .R(RSTM));
  FDRE \sum_reg[7][7] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_98_[8] ),
        .Q(\sum_reg[7] [7]),
        .R(RSTM));
  FDRE \sum_reg[7][8] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[8]),
        .Q(\sum_reg[7] [8]),
        .R(RSTM));
  FDRE \sum_reg[7][9] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[9]),
        .Q(\sum_reg[7] [9]),
        .R(RSTM));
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
    \sum_reg[8] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[8]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[8]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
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
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[12]_i_1_n_0 ),
        .CEP(\sum_reg[12]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[8]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[8]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[8]_P_UNCONNECTED [47:32],\sum_reg_n_74_[8] ,\sum_reg_n_75_[8] ,\sum_reg_n_76_[8] ,\sum_reg_n_77_[8] ,\sum_reg_n_78_[8] ,\sum_reg_n_79_[8] ,\sum_reg_n_80_[8] ,\sum_reg_n_81_[8] ,\sum_reg_n_82_[8] ,\sum_reg_n_83_[8] ,\sum_reg_n_84_[8] ,\sum_reg_n_85_[8] ,\sum_reg_n_86_[8] ,\sum_reg_n_87_[8] ,\sum_reg_n_88_[8] ,\sum_reg_n_89_[8] ,\sum_reg_n_90_[8] ,\sum_reg_n_91_[8] ,\sum_reg_n_92_[8] ,\sum_reg_n_93_[8] ,\sum_reg_n_94_[8] ,\sum_reg_n_95_[8] ,\sum_reg_n_96_[8] ,\sum_reg_n_97_[8] ,\sum_reg_n_98_[8] ,\sum_reg_n_99_[8] ,\sum_reg_n_100_[8] ,\sum_reg_n_101_[8] ,\sum_reg_n_102_[8] ,\sum_reg_n_103_[8] ,\sum_reg_n_104_[8] ,\sum_reg_n_105_[8] }),
        .PATTERNBDETECT(\NLW_sum_reg[8]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[8]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[9] ,\sum_reg_n_107_[9] ,\sum_reg_n_108_[9] ,\sum_reg_n_109_[9] ,\sum_reg_n_110_[9] ,\sum_reg_n_111_[9] ,\sum_reg_n_112_[9] ,\sum_reg_n_113_[9] ,\sum_reg_n_114_[9] ,\sum_reg_n_115_[9] ,\sum_reg_n_116_[9] ,\sum_reg_n_117_[9] ,\sum_reg_n_118_[9] ,\sum_reg_n_119_[9] ,\sum_reg_n_120_[9] ,\sum_reg_n_121_[9] ,\sum_reg_n_122_[9] ,\sum_reg_n_123_[9] ,\sum_reg_n_124_[9] ,\sum_reg_n_125_[9] ,\sum_reg_n_126_[9] ,\sum_reg_n_127_[9] ,\sum_reg_n_128_[9] ,\sum_reg_n_129_[9] ,\sum_reg_n_130_[9] ,\sum_reg_n_131_[9] ,\sum_reg_n_132_[9] ,\sum_reg_n_133_[9] ,\sum_reg_n_134_[9] ,\sum_reg_n_135_[9] ,\sum_reg_n_136_[9] ,\sum_reg_n_137_[9] ,\sum_reg_n_138_[9] ,\sum_reg_n_139_[9] ,\sum_reg_n_140_[9] ,\sum_reg_n_141_[9] ,\sum_reg_n_142_[9] ,\sum_reg_n_143_[9] ,\sum_reg_n_144_[9] ,\sum_reg_n_145_[9] ,\sum_reg_n_146_[9] ,\sum_reg_n_147_[9] ,\sum_reg_n_148_[9] ,\sum_reg_n_149_[9] ,\sum_reg_n_150_[9] ,\sum_reg_n_151_[9] ,\sum_reg_n_152_[9] ,\sum_reg_n_153_[9] }),
        .PCOUT(\NLW_sum_reg[8]_PCOUT_UNCONNECTED [47:0]),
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
        .UNDERFLOW(\NLW_sum_reg[8]_UNDERFLOW_UNCONNECTED ));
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
    \sum_reg[9] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[9]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1,1'b1,1'b1,1'b0,1'b1,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[9]_BCOUT_UNCONNECTED [17:0]),
        .C({\sum_reg_n_74_[11] ,\sum_reg_n_74_[11] ,\sum_reg_n_74_[11] ,\sum_reg_n_74_[11] ,\sum_reg_n_74_[11] ,\sum_reg_n_74_[11] ,\sum_reg_n_74_[11] ,\sum_reg_n_74_[11] ,\sum_reg_n_74_[11] ,\sum_reg_n_74_[11] ,\sum_reg_n_74_[11] ,\sum_reg_n_74_[11] ,\sum_reg_n_74_[11] ,\sum_reg_n_74_[11] ,\sum_reg_n_74_[11] ,\sum_reg_n_74_[11] ,\sum_reg_n_74_[11] ,\sum_reg_n_75_[11] ,\sum_reg_n_76_[11] ,\sum_reg_n_77_[11] ,\sum_reg_n_78_[11] ,\sum_reg_n_79_[11] ,\sum_reg_n_80_[11] ,\sum_reg_n_81_[11] ,\sum_reg_n_82_[11] ,\sum_reg_n_83_[11] ,\sum_reg_n_84_[11] ,\sum_reg_n_85_[11] ,\sum_reg_n_86_[11] ,\sum_reg_n_87_[11] ,\sum_reg_n_88_[11] ,\sum_reg_n_89_[11] ,\sum_reg_n_90_[11] ,\sum_reg_n_91_[11] ,\sum_reg_n_92_[11] ,\sum_reg_n_93_[11] ,\sum_reg_n_94_[11] ,\sum_reg_n_95_[11] ,\sum_reg_n_96_[11] ,\sum_reg_n_97_[11] ,\sum_reg_n_98_[11] ,\sum_reg_n_99_[11] ,\sum_reg_n_100_[11] ,\sum_reg_n_101_[11] ,\sum_reg_n_102_[11] ,\sum_reg_n_103_[11] ,\sum_reg_n_104_[11] ,\sum_reg_n_105_[11] }),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[9]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[9]_CARRYOUT_UNCONNECTED [3:0]),
        .CEA1(1'b0),
        .CEA2(1'b0),
        .CEAD(1'b0),
        .CEALUMODE(1'b0),
        .CEB1(1'b0),
        .CEB2(1'b0),
        .CEC(\sum_reg[12]_i_1_n_0 ),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[12]_i_1_n_0 ),
        .CEP(\sum_reg[12]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[9]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[9]_OVERFLOW_UNCONNECTED ),
        .P(\NLW_sum_reg[9]_P_UNCONNECTED [47:0]),
        .PATTERNBDETECT(\NLW_sum_reg[9]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[9]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT({\sum_reg_n_106_[9] ,\sum_reg_n_107_[9] ,\sum_reg_n_108_[9] ,\sum_reg_n_109_[9] ,\sum_reg_n_110_[9] ,\sum_reg_n_111_[9] ,\sum_reg_n_112_[9] ,\sum_reg_n_113_[9] ,\sum_reg_n_114_[9] ,\sum_reg_n_115_[9] ,\sum_reg_n_116_[9] ,\sum_reg_n_117_[9] ,\sum_reg_n_118_[9] ,\sum_reg_n_119_[9] ,\sum_reg_n_120_[9] ,\sum_reg_n_121_[9] ,\sum_reg_n_122_[9] ,\sum_reg_n_123_[9] ,\sum_reg_n_124_[9] ,\sum_reg_n_125_[9] ,\sum_reg_n_126_[9] ,\sum_reg_n_127_[9] ,\sum_reg_n_128_[9] ,\sum_reg_n_129_[9] ,\sum_reg_n_130_[9] ,\sum_reg_n_131_[9] ,\sum_reg_n_132_[9] ,\sum_reg_n_133_[9] ,\sum_reg_n_134_[9] ,\sum_reg_n_135_[9] ,\sum_reg_n_136_[9] ,\sum_reg_n_137_[9] ,\sum_reg_n_138_[9] ,\sum_reg_n_139_[9] ,\sum_reg_n_140_[9] ,\sum_reg_n_141_[9] ,\sum_reg_n_142_[9] ,\sum_reg_n_143_[9] ,\sum_reg_n_144_[9] ,\sum_reg_n_145_[9] ,\sum_reg_n_146_[9] ,\sum_reg_n_147_[9] ,\sum_reg_n_148_[9] ,\sum_reg_n_149_[9] ,\sum_reg_n_150_[9] ,\sum_reg_n_151_[9] ,\sum_reg_n_152_[9] ,\sum_reg_n_153_[9] }),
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
        .UNDERFLOW(\NLW_sum_reg[9]_UNDERFLOW_UNCONNECTED ));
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
