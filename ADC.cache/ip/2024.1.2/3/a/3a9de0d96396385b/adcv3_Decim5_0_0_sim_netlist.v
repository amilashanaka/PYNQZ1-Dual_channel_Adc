// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.1.2 (win64) Build 5164865 Thu Sep  5 14:37:11 MDT 2024
// Date        : Mon Jan 13 11:41:34 2025
// Host        : DonGun running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ adcv3_Decim5_0_0_sim_netlist.v
// Design      : adcv3_Decim5_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_Decim5
   (dout_rdy,
    data_out,
    din_rdy,
    en,
    clk,
    data_in,
    reset_n);
  output dout_rdy;
  output [15:0]data_out;
  input din_rdy;
  input en;
  input clk;
  input [15:0]data_in;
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
    .INIT(64'hDDDF000000020000)) 
    dout_rdy_flg_i_1
       (.I0(din_rdy),
        .I1(din_rdy_d),
        .I2(sample_count[0]),
        .I3(dout_rdy_flg_i_2_n_0),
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
    .INIT(8'h20)) 
    \sample_count[7]_i_1 
       (.I0(din_rdy),
        .I1(din_rdy_d),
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
  wire [31:5]p_0_out;
  wire [21:5]p_169_out;
  wire p_169_out__5_carry__0_i_1_n_0;
  wire p_169_out__5_carry__0_i_2_n_0;
  wire p_169_out__5_carry__0_i_3_n_0;
  wire p_169_out__5_carry__0_i_4_n_0;
  wire p_169_out__5_carry__0_n_0;
  wire p_169_out__5_carry__0_n_1;
  wire p_169_out__5_carry__0_n_2;
  wire p_169_out__5_carry__0_n_3;
  wire p_169_out__5_carry__1_i_1_n_0;
  wire p_169_out__5_carry__1_i_2_n_0;
  wire p_169_out__5_carry__1_i_3_n_0;
  wire p_169_out__5_carry__1_i_4_n_0;
  wire p_169_out__5_carry__1_n_0;
  wire p_169_out__5_carry__1_n_1;
  wire p_169_out__5_carry__1_n_2;
  wire p_169_out__5_carry__1_n_3;
  wire p_169_out__5_carry__2_i_1_n_0;
  wire p_169_out__5_carry__2_i_2_n_0;
  wire p_169_out__5_carry__2_i_3_n_0;
  wire p_169_out__5_carry__2_n_0;
  wire p_169_out__5_carry__2_n_1;
  wire p_169_out__5_carry__2_n_2;
  wire p_169_out__5_carry__2_n_3;
  wire p_169_out__5_carry__3_n_3;
  wire p_169_out__5_carry_i_1_n_0;
  wire p_169_out__5_carry_i_2_n_0;
  wire p_169_out__5_carry_i_3_n_0;
  wire p_169_out__5_carry_n_0;
  wire p_169_out__5_carry_n_1;
  wire p_169_out__5_carry_n_2;
  wire p_169_out__5_carry_n_3;
  wire p_169_out_carry_n_1;
  wire p_169_out_carry_n_2;
  wire p_169_out_carry_n_3;
  wire p_169_out_carry_n_4;
  wire p_169_out_carry_n_5;
  wire p_169_out_carry_n_6;
  wire p_169_out_carry_n_7;
  wire reset_n;
  wire [21:5]\samples_reg[2] ;
  wire \sum[2][12]_i_2_n_0 ;
  wire \sum[2][12]_i_3_n_0 ;
  wire \sum[2][12]_i_4_n_0 ;
  wire \sum[2][12]_i_5_n_0 ;
  wire \sum[2][16]_i_2_n_0 ;
  wire \sum[2][16]_i_3_n_0 ;
  wire \sum[2][16]_i_4_n_0 ;
  wire \sum[2][16]_i_5_n_0 ;
  wire \sum[2][20]_i_2_n_0 ;
  wire \sum[2][20]_i_3_n_0 ;
  wire \sum[2][20]_i_4_n_0 ;
  wire \sum[2][20]_i_5_n_0 ;
  wire \sum[2][24]_i_2_n_0 ;
  wire \sum[2][24]_i_3_n_0 ;
  wire \sum[2][24]_i_4_n_0 ;
  wire \sum[2][24]_i_5_n_0 ;
  wire \sum[2][24]_i_6_n_0 ;
  wire \sum[2][28]_i_2_n_0 ;
  wire \sum[2][28]_i_3_n_0 ;
  wire \sum[2][28]_i_4_n_0 ;
  wire \sum[2][28]_i_5_n_0 ;
  wire \sum[2][31]_i_2_n_0 ;
  wire \sum[2][31]_i_3_n_0 ;
  wire \sum[2][31]_i_4_n_0 ;
  wire \sum[2][8]_i_2_n_0 ;
  wire \sum[2][8]_i_3_n_0 ;
  wire \sum[2][8]_i_4_n_0 ;
  wire \sum[2][8]_i_5_n_0 ;
  wire \sum_reg[12]_i_1_n_0 ;
  wire \sum_reg[17]_i_1_n_0 ;
  wire \sum_reg[22]_i_1_n_0 ;
  wire \sum_reg[28]_i_1_n_0 ;
  wire [31:0]\sum_reg[2] ;
  wire \sum_reg[2][12]_i_1_n_0 ;
  wire \sum_reg[2][12]_i_1_n_1 ;
  wire \sum_reg[2][12]_i_1_n_2 ;
  wire \sum_reg[2][12]_i_1_n_3 ;
  wire \sum_reg[2][16]_i_1_n_0 ;
  wire \sum_reg[2][16]_i_1_n_1 ;
  wire \sum_reg[2][16]_i_1_n_2 ;
  wire \sum_reg[2][16]_i_1_n_3 ;
  wire \sum_reg[2][20]_i_1_n_0 ;
  wire \sum_reg[2][20]_i_1_n_1 ;
  wire \sum_reg[2][20]_i_1_n_2 ;
  wire \sum_reg[2][20]_i_1_n_3 ;
  wire \sum_reg[2][24]_i_1_n_0 ;
  wire \sum_reg[2][24]_i_1_n_1 ;
  wire \sum_reg[2][24]_i_1_n_2 ;
  wire \sum_reg[2][24]_i_1_n_3 ;
  wire \sum_reg[2][28]_i_1_n_0 ;
  wire \sum_reg[2][28]_i_1_n_1 ;
  wire \sum_reg[2][28]_i_1_n_2 ;
  wire \sum_reg[2][28]_i_1_n_3 ;
  wire \sum_reg[2][31]_i_1_n_2 ;
  wire \sum_reg[2][31]_i_1_n_3 ;
  wire \sum_reg[2][8]_i_1_n_0 ;
  wire \sum_reg[2][8]_i_1_n_1 ;
  wire \sum_reg[2][8]_i_1_n_2 ;
  wire \sum_reg[2][8]_i_1_n_3 ;
  wire \sum_reg[33]_i_1_n_0 ;
  wire \sum_reg[39]_i_1_n_0 ;
  wire \sum_reg[42]_i_1_n_0 ;
  wire \sum_reg[5]_i_1_n_0 ;
  wire \sum_reg_n_100_[0] ;
  wire \sum_reg_n_100_[12] ;
  wire \sum_reg_n_100_[13] ;
  wire \sum_reg_n_100_[14] ;
  wire \sum_reg_n_100_[17] ;
  wire \sum_reg_n_100_[18] ;
  wire \sum_reg_n_100_[19] ;
  wire \sum_reg_n_100_[20] ;
  wire \sum_reg_n_100_[21] ;
  wire \sum_reg_n_100_[22] ;
  wire \sum_reg_n_100_[23] ;
  wire \sum_reg_n_100_[24] ;
  wire \sum_reg_n_100_[27] ;
  wire \sum_reg_n_100_[28] ;
  wire \sum_reg_n_100_[29] ;
  wire \sum_reg_n_100_[32] ;
  wire \sum_reg_n_100_[33] ;
  wire \sum_reg_n_100_[34] ;
  wire \sum_reg_n_100_[37] ;
  wire \sum_reg_n_100_[38] ;
  wire \sum_reg_n_100_[39] ;
  wire \sum_reg_n_100_[3] ;
  wire \sum_reg_n_100_[42] ;
  wire \sum_reg_n_100_[4] ;
  wire \sum_reg_n_100_[7] ;
  wire \sum_reg_n_100_[8] ;
  wire \sum_reg_n_100_[9] ;
  wire \sum_reg_n_101_[0] ;
  wire \sum_reg_n_101_[12] ;
  wire \sum_reg_n_101_[13] ;
  wire \sum_reg_n_101_[14] ;
  wire \sum_reg_n_101_[17] ;
  wire \sum_reg_n_101_[18] ;
  wire \sum_reg_n_101_[19] ;
  wire \sum_reg_n_101_[20] ;
  wire \sum_reg_n_101_[21] ;
  wire \sum_reg_n_101_[22] ;
  wire \sum_reg_n_101_[23] ;
  wire \sum_reg_n_101_[24] ;
  wire \sum_reg_n_101_[27] ;
  wire \sum_reg_n_101_[28] ;
  wire \sum_reg_n_101_[29] ;
  wire \sum_reg_n_101_[32] ;
  wire \sum_reg_n_101_[33] ;
  wire \sum_reg_n_101_[34] ;
  wire \sum_reg_n_101_[37] ;
  wire \sum_reg_n_101_[38] ;
  wire \sum_reg_n_101_[39] ;
  wire \sum_reg_n_101_[3] ;
  wire \sum_reg_n_101_[42] ;
  wire \sum_reg_n_101_[4] ;
  wire \sum_reg_n_101_[7] ;
  wire \sum_reg_n_101_[8] ;
  wire \sum_reg_n_101_[9] ;
  wire \sum_reg_n_102_[0] ;
  wire \sum_reg_n_102_[12] ;
  wire \sum_reg_n_102_[13] ;
  wire \sum_reg_n_102_[14] ;
  wire \sum_reg_n_102_[17] ;
  wire \sum_reg_n_102_[18] ;
  wire \sum_reg_n_102_[19] ;
  wire \sum_reg_n_102_[20] ;
  wire \sum_reg_n_102_[21] ;
  wire \sum_reg_n_102_[22] ;
  wire \sum_reg_n_102_[23] ;
  wire \sum_reg_n_102_[24] ;
  wire \sum_reg_n_102_[27] ;
  wire \sum_reg_n_102_[28] ;
  wire \sum_reg_n_102_[29] ;
  wire \sum_reg_n_102_[32] ;
  wire \sum_reg_n_102_[33] ;
  wire \sum_reg_n_102_[34] ;
  wire \sum_reg_n_102_[37] ;
  wire \sum_reg_n_102_[38] ;
  wire \sum_reg_n_102_[39] ;
  wire \sum_reg_n_102_[3] ;
  wire \sum_reg_n_102_[42] ;
  wire \sum_reg_n_102_[4] ;
  wire \sum_reg_n_102_[7] ;
  wire \sum_reg_n_102_[8] ;
  wire \sum_reg_n_102_[9] ;
  wire \sum_reg_n_103_[0] ;
  wire \sum_reg_n_103_[12] ;
  wire \sum_reg_n_103_[13] ;
  wire \sum_reg_n_103_[14] ;
  wire \sum_reg_n_103_[17] ;
  wire \sum_reg_n_103_[18] ;
  wire \sum_reg_n_103_[19] ;
  wire \sum_reg_n_103_[20] ;
  wire \sum_reg_n_103_[21] ;
  wire \sum_reg_n_103_[22] ;
  wire \sum_reg_n_103_[23] ;
  wire \sum_reg_n_103_[24] ;
  wire \sum_reg_n_103_[27] ;
  wire \sum_reg_n_103_[28] ;
  wire \sum_reg_n_103_[29] ;
  wire \sum_reg_n_103_[32] ;
  wire \sum_reg_n_103_[33] ;
  wire \sum_reg_n_103_[34] ;
  wire \sum_reg_n_103_[37] ;
  wire \sum_reg_n_103_[38] ;
  wire \sum_reg_n_103_[39] ;
  wire \sum_reg_n_103_[3] ;
  wire \sum_reg_n_103_[42] ;
  wire \sum_reg_n_103_[4] ;
  wire \sum_reg_n_103_[7] ;
  wire \sum_reg_n_103_[8] ;
  wire \sum_reg_n_103_[9] ;
  wire \sum_reg_n_104_[0] ;
  wire \sum_reg_n_104_[12] ;
  wire \sum_reg_n_104_[13] ;
  wire \sum_reg_n_104_[14] ;
  wire \sum_reg_n_104_[17] ;
  wire \sum_reg_n_104_[18] ;
  wire \sum_reg_n_104_[19] ;
  wire \sum_reg_n_104_[20] ;
  wire \sum_reg_n_104_[21] ;
  wire \sum_reg_n_104_[22] ;
  wire \sum_reg_n_104_[23] ;
  wire \sum_reg_n_104_[24] ;
  wire \sum_reg_n_104_[27] ;
  wire \sum_reg_n_104_[28] ;
  wire \sum_reg_n_104_[29] ;
  wire \sum_reg_n_104_[32] ;
  wire \sum_reg_n_104_[33] ;
  wire \sum_reg_n_104_[34] ;
  wire \sum_reg_n_104_[37] ;
  wire \sum_reg_n_104_[38] ;
  wire \sum_reg_n_104_[39] ;
  wire \sum_reg_n_104_[3] ;
  wire \sum_reg_n_104_[42] ;
  wire \sum_reg_n_104_[4] ;
  wire \sum_reg_n_104_[7] ;
  wire \sum_reg_n_104_[8] ;
  wire \sum_reg_n_104_[9] ;
  wire \sum_reg_n_105_[0] ;
  wire \sum_reg_n_105_[12] ;
  wire \sum_reg_n_105_[13] ;
  wire \sum_reg_n_105_[14] ;
  wire \sum_reg_n_105_[17] ;
  wire \sum_reg_n_105_[18] ;
  wire \sum_reg_n_105_[19] ;
  wire \sum_reg_n_105_[20] ;
  wire \sum_reg_n_105_[21] ;
  wire \sum_reg_n_105_[22] ;
  wire \sum_reg_n_105_[23] ;
  wire \sum_reg_n_105_[24] ;
  wire \sum_reg_n_105_[27] ;
  wire \sum_reg_n_105_[28] ;
  wire \sum_reg_n_105_[29] ;
  wire \sum_reg_n_105_[32] ;
  wire \sum_reg_n_105_[33] ;
  wire \sum_reg_n_105_[34] ;
  wire \sum_reg_n_105_[37] ;
  wire \sum_reg_n_105_[38] ;
  wire \sum_reg_n_105_[39] ;
  wire \sum_reg_n_105_[3] ;
  wire \sum_reg_n_105_[42] ;
  wire \sum_reg_n_105_[4] ;
  wire \sum_reg_n_105_[7] ;
  wire \sum_reg_n_105_[8] ;
  wire \sum_reg_n_105_[9] ;
  wire \sum_reg_n_106_[10] ;
  wire \sum_reg_n_106_[13] ;
  wire \sum_reg_n_106_[14] ;
  wire \sum_reg_n_106_[15] ;
  wire \sum_reg_n_106_[18] ;
  wire \sum_reg_n_106_[19] ;
  wire \sum_reg_n_106_[20] ;
  wire \sum_reg_n_106_[21] ;
  wire \sum_reg_n_106_[22] ;
  wire \sum_reg_n_106_[23] ;
  wire \sum_reg_n_106_[24] ;
  wire \sum_reg_n_106_[25] ;
  wire \sum_reg_n_106_[28] ;
  wire \sum_reg_n_106_[29] ;
  wire \sum_reg_n_106_[30] ;
  wire \sum_reg_n_106_[33] ;
  wire \sum_reg_n_106_[34] ;
  wire \sum_reg_n_106_[35] ;
  wire \sum_reg_n_106_[38] ;
  wire \sum_reg_n_106_[39] ;
  wire \sum_reg_n_106_[40] ;
  wire \sum_reg_n_106_[4] ;
  wire \sum_reg_n_106_[5] ;
  wire \sum_reg_n_106_[8] ;
  wire \sum_reg_n_106_[9] ;
  wire \sum_reg_n_107_[10] ;
  wire \sum_reg_n_107_[13] ;
  wire \sum_reg_n_107_[14] ;
  wire \sum_reg_n_107_[15] ;
  wire \sum_reg_n_107_[18] ;
  wire \sum_reg_n_107_[19] ;
  wire \sum_reg_n_107_[20] ;
  wire \sum_reg_n_107_[21] ;
  wire \sum_reg_n_107_[22] ;
  wire \sum_reg_n_107_[23] ;
  wire \sum_reg_n_107_[24] ;
  wire \sum_reg_n_107_[25] ;
  wire \sum_reg_n_107_[28] ;
  wire \sum_reg_n_107_[29] ;
  wire \sum_reg_n_107_[30] ;
  wire \sum_reg_n_107_[33] ;
  wire \sum_reg_n_107_[34] ;
  wire \sum_reg_n_107_[35] ;
  wire \sum_reg_n_107_[38] ;
  wire \sum_reg_n_107_[39] ;
  wire \sum_reg_n_107_[40] ;
  wire \sum_reg_n_107_[4] ;
  wire \sum_reg_n_107_[5] ;
  wire \sum_reg_n_107_[8] ;
  wire \sum_reg_n_107_[9] ;
  wire \sum_reg_n_108_[10] ;
  wire \sum_reg_n_108_[13] ;
  wire \sum_reg_n_108_[14] ;
  wire \sum_reg_n_108_[15] ;
  wire \sum_reg_n_108_[18] ;
  wire \sum_reg_n_108_[19] ;
  wire \sum_reg_n_108_[20] ;
  wire \sum_reg_n_108_[21] ;
  wire \sum_reg_n_108_[22] ;
  wire \sum_reg_n_108_[23] ;
  wire \sum_reg_n_108_[24] ;
  wire \sum_reg_n_108_[25] ;
  wire \sum_reg_n_108_[28] ;
  wire \sum_reg_n_108_[29] ;
  wire \sum_reg_n_108_[30] ;
  wire \sum_reg_n_108_[33] ;
  wire \sum_reg_n_108_[34] ;
  wire \sum_reg_n_108_[35] ;
  wire \sum_reg_n_108_[38] ;
  wire \sum_reg_n_108_[39] ;
  wire \sum_reg_n_108_[40] ;
  wire \sum_reg_n_108_[4] ;
  wire \sum_reg_n_108_[5] ;
  wire \sum_reg_n_108_[8] ;
  wire \sum_reg_n_108_[9] ;
  wire \sum_reg_n_109_[10] ;
  wire \sum_reg_n_109_[13] ;
  wire \sum_reg_n_109_[14] ;
  wire \sum_reg_n_109_[15] ;
  wire \sum_reg_n_109_[18] ;
  wire \sum_reg_n_109_[19] ;
  wire \sum_reg_n_109_[20] ;
  wire \sum_reg_n_109_[21] ;
  wire \sum_reg_n_109_[22] ;
  wire \sum_reg_n_109_[23] ;
  wire \sum_reg_n_109_[24] ;
  wire \sum_reg_n_109_[25] ;
  wire \sum_reg_n_109_[28] ;
  wire \sum_reg_n_109_[29] ;
  wire \sum_reg_n_109_[30] ;
  wire \sum_reg_n_109_[33] ;
  wire \sum_reg_n_109_[34] ;
  wire \sum_reg_n_109_[35] ;
  wire \sum_reg_n_109_[38] ;
  wire \sum_reg_n_109_[39] ;
  wire \sum_reg_n_109_[40] ;
  wire \sum_reg_n_109_[4] ;
  wire \sum_reg_n_109_[5] ;
  wire \sum_reg_n_109_[8] ;
  wire \sum_reg_n_109_[9] ;
  wire \sum_reg_n_110_[10] ;
  wire \sum_reg_n_110_[13] ;
  wire \sum_reg_n_110_[14] ;
  wire \sum_reg_n_110_[15] ;
  wire \sum_reg_n_110_[18] ;
  wire \sum_reg_n_110_[19] ;
  wire \sum_reg_n_110_[20] ;
  wire \sum_reg_n_110_[21] ;
  wire \sum_reg_n_110_[22] ;
  wire \sum_reg_n_110_[23] ;
  wire \sum_reg_n_110_[24] ;
  wire \sum_reg_n_110_[25] ;
  wire \sum_reg_n_110_[28] ;
  wire \sum_reg_n_110_[29] ;
  wire \sum_reg_n_110_[30] ;
  wire \sum_reg_n_110_[33] ;
  wire \sum_reg_n_110_[34] ;
  wire \sum_reg_n_110_[35] ;
  wire \sum_reg_n_110_[38] ;
  wire \sum_reg_n_110_[39] ;
  wire \sum_reg_n_110_[40] ;
  wire \sum_reg_n_110_[4] ;
  wire \sum_reg_n_110_[5] ;
  wire \sum_reg_n_110_[8] ;
  wire \sum_reg_n_110_[9] ;
  wire \sum_reg_n_111_[10] ;
  wire \sum_reg_n_111_[13] ;
  wire \sum_reg_n_111_[14] ;
  wire \sum_reg_n_111_[15] ;
  wire \sum_reg_n_111_[18] ;
  wire \sum_reg_n_111_[19] ;
  wire \sum_reg_n_111_[20] ;
  wire \sum_reg_n_111_[21] ;
  wire \sum_reg_n_111_[22] ;
  wire \sum_reg_n_111_[23] ;
  wire \sum_reg_n_111_[24] ;
  wire \sum_reg_n_111_[25] ;
  wire \sum_reg_n_111_[28] ;
  wire \sum_reg_n_111_[29] ;
  wire \sum_reg_n_111_[30] ;
  wire \sum_reg_n_111_[33] ;
  wire \sum_reg_n_111_[34] ;
  wire \sum_reg_n_111_[35] ;
  wire \sum_reg_n_111_[38] ;
  wire \sum_reg_n_111_[39] ;
  wire \sum_reg_n_111_[40] ;
  wire \sum_reg_n_111_[4] ;
  wire \sum_reg_n_111_[5] ;
  wire \sum_reg_n_111_[8] ;
  wire \sum_reg_n_111_[9] ;
  wire \sum_reg_n_112_[10] ;
  wire \sum_reg_n_112_[13] ;
  wire \sum_reg_n_112_[14] ;
  wire \sum_reg_n_112_[15] ;
  wire \sum_reg_n_112_[18] ;
  wire \sum_reg_n_112_[19] ;
  wire \sum_reg_n_112_[20] ;
  wire \sum_reg_n_112_[21] ;
  wire \sum_reg_n_112_[22] ;
  wire \sum_reg_n_112_[23] ;
  wire \sum_reg_n_112_[24] ;
  wire \sum_reg_n_112_[25] ;
  wire \sum_reg_n_112_[28] ;
  wire \sum_reg_n_112_[29] ;
  wire \sum_reg_n_112_[30] ;
  wire \sum_reg_n_112_[33] ;
  wire \sum_reg_n_112_[34] ;
  wire \sum_reg_n_112_[35] ;
  wire \sum_reg_n_112_[38] ;
  wire \sum_reg_n_112_[39] ;
  wire \sum_reg_n_112_[40] ;
  wire \sum_reg_n_112_[4] ;
  wire \sum_reg_n_112_[5] ;
  wire \sum_reg_n_112_[8] ;
  wire \sum_reg_n_112_[9] ;
  wire \sum_reg_n_113_[10] ;
  wire \sum_reg_n_113_[13] ;
  wire \sum_reg_n_113_[14] ;
  wire \sum_reg_n_113_[15] ;
  wire \sum_reg_n_113_[18] ;
  wire \sum_reg_n_113_[19] ;
  wire \sum_reg_n_113_[20] ;
  wire \sum_reg_n_113_[21] ;
  wire \sum_reg_n_113_[22] ;
  wire \sum_reg_n_113_[23] ;
  wire \sum_reg_n_113_[24] ;
  wire \sum_reg_n_113_[25] ;
  wire \sum_reg_n_113_[28] ;
  wire \sum_reg_n_113_[29] ;
  wire \sum_reg_n_113_[30] ;
  wire \sum_reg_n_113_[33] ;
  wire \sum_reg_n_113_[34] ;
  wire \sum_reg_n_113_[35] ;
  wire \sum_reg_n_113_[38] ;
  wire \sum_reg_n_113_[39] ;
  wire \sum_reg_n_113_[40] ;
  wire \sum_reg_n_113_[4] ;
  wire \sum_reg_n_113_[5] ;
  wire \sum_reg_n_113_[8] ;
  wire \sum_reg_n_113_[9] ;
  wire \sum_reg_n_114_[10] ;
  wire \sum_reg_n_114_[13] ;
  wire \sum_reg_n_114_[14] ;
  wire \sum_reg_n_114_[15] ;
  wire \sum_reg_n_114_[18] ;
  wire \sum_reg_n_114_[19] ;
  wire \sum_reg_n_114_[20] ;
  wire \sum_reg_n_114_[21] ;
  wire \sum_reg_n_114_[22] ;
  wire \sum_reg_n_114_[23] ;
  wire \sum_reg_n_114_[24] ;
  wire \sum_reg_n_114_[25] ;
  wire \sum_reg_n_114_[28] ;
  wire \sum_reg_n_114_[29] ;
  wire \sum_reg_n_114_[30] ;
  wire \sum_reg_n_114_[33] ;
  wire \sum_reg_n_114_[34] ;
  wire \sum_reg_n_114_[35] ;
  wire \sum_reg_n_114_[38] ;
  wire \sum_reg_n_114_[39] ;
  wire \sum_reg_n_114_[40] ;
  wire \sum_reg_n_114_[4] ;
  wire \sum_reg_n_114_[5] ;
  wire \sum_reg_n_114_[8] ;
  wire \sum_reg_n_114_[9] ;
  wire \sum_reg_n_115_[10] ;
  wire \sum_reg_n_115_[13] ;
  wire \sum_reg_n_115_[14] ;
  wire \sum_reg_n_115_[15] ;
  wire \sum_reg_n_115_[18] ;
  wire \sum_reg_n_115_[19] ;
  wire \sum_reg_n_115_[20] ;
  wire \sum_reg_n_115_[21] ;
  wire \sum_reg_n_115_[22] ;
  wire \sum_reg_n_115_[23] ;
  wire \sum_reg_n_115_[24] ;
  wire \sum_reg_n_115_[25] ;
  wire \sum_reg_n_115_[28] ;
  wire \sum_reg_n_115_[29] ;
  wire \sum_reg_n_115_[30] ;
  wire \sum_reg_n_115_[33] ;
  wire \sum_reg_n_115_[34] ;
  wire \sum_reg_n_115_[35] ;
  wire \sum_reg_n_115_[38] ;
  wire \sum_reg_n_115_[39] ;
  wire \sum_reg_n_115_[40] ;
  wire \sum_reg_n_115_[4] ;
  wire \sum_reg_n_115_[5] ;
  wire \sum_reg_n_115_[8] ;
  wire \sum_reg_n_115_[9] ;
  wire \sum_reg_n_116_[10] ;
  wire \sum_reg_n_116_[13] ;
  wire \sum_reg_n_116_[14] ;
  wire \sum_reg_n_116_[15] ;
  wire \sum_reg_n_116_[18] ;
  wire \sum_reg_n_116_[19] ;
  wire \sum_reg_n_116_[20] ;
  wire \sum_reg_n_116_[21] ;
  wire \sum_reg_n_116_[22] ;
  wire \sum_reg_n_116_[23] ;
  wire \sum_reg_n_116_[24] ;
  wire \sum_reg_n_116_[25] ;
  wire \sum_reg_n_116_[28] ;
  wire \sum_reg_n_116_[29] ;
  wire \sum_reg_n_116_[30] ;
  wire \sum_reg_n_116_[33] ;
  wire \sum_reg_n_116_[34] ;
  wire \sum_reg_n_116_[35] ;
  wire \sum_reg_n_116_[38] ;
  wire \sum_reg_n_116_[39] ;
  wire \sum_reg_n_116_[40] ;
  wire \sum_reg_n_116_[4] ;
  wire \sum_reg_n_116_[5] ;
  wire \sum_reg_n_116_[8] ;
  wire \sum_reg_n_116_[9] ;
  wire \sum_reg_n_117_[10] ;
  wire \sum_reg_n_117_[13] ;
  wire \sum_reg_n_117_[14] ;
  wire \sum_reg_n_117_[15] ;
  wire \sum_reg_n_117_[18] ;
  wire \sum_reg_n_117_[19] ;
  wire \sum_reg_n_117_[20] ;
  wire \sum_reg_n_117_[21] ;
  wire \sum_reg_n_117_[22] ;
  wire \sum_reg_n_117_[23] ;
  wire \sum_reg_n_117_[24] ;
  wire \sum_reg_n_117_[25] ;
  wire \sum_reg_n_117_[28] ;
  wire \sum_reg_n_117_[29] ;
  wire \sum_reg_n_117_[30] ;
  wire \sum_reg_n_117_[33] ;
  wire \sum_reg_n_117_[34] ;
  wire \sum_reg_n_117_[35] ;
  wire \sum_reg_n_117_[38] ;
  wire \sum_reg_n_117_[39] ;
  wire \sum_reg_n_117_[40] ;
  wire \sum_reg_n_117_[4] ;
  wire \sum_reg_n_117_[5] ;
  wire \sum_reg_n_117_[8] ;
  wire \sum_reg_n_117_[9] ;
  wire \sum_reg_n_118_[10] ;
  wire \sum_reg_n_118_[13] ;
  wire \sum_reg_n_118_[14] ;
  wire \sum_reg_n_118_[15] ;
  wire \sum_reg_n_118_[18] ;
  wire \sum_reg_n_118_[19] ;
  wire \sum_reg_n_118_[20] ;
  wire \sum_reg_n_118_[21] ;
  wire \sum_reg_n_118_[22] ;
  wire \sum_reg_n_118_[23] ;
  wire \sum_reg_n_118_[24] ;
  wire \sum_reg_n_118_[25] ;
  wire \sum_reg_n_118_[28] ;
  wire \sum_reg_n_118_[29] ;
  wire \sum_reg_n_118_[30] ;
  wire \sum_reg_n_118_[33] ;
  wire \sum_reg_n_118_[34] ;
  wire \sum_reg_n_118_[35] ;
  wire \sum_reg_n_118_[38] ;
  wire \sum_reg_n_118_[39] ;
  wire \sum_reg_n_118_[40] ;
  wire \sum_reg_n_118_[4] ;
  wire \sum_reg_n_118_[5] ;
  wire \sum_reg_n_118_[8] ;
  wire \sum_reg_n_118_[9] ;
  wire \sum_reg_n_119_[10] ;
  wire \sum_reg_n_119_[13] ;
  wire \sum_reg_n_119_[14] ;
  wire \sum_reg_n_119_[15] ;
  wire \sum_reg_n_119_[18] ;
  wire \sum_reg_n_119_[19] ;
  wire \sum_reg_n_119_[20] ;
  wire \sum_reg_n_119_[21] ;
  wire \sum_reg_n_119_[22] ;
  wire \sum_reg_n_119_[23] ;
  wire \sum_reg_n_119_[24] ;
  wire \sum_reg_n_119_[25] ;
  wire \sum_reg_n_119_[28] ;
  wire \sum_reg_n_119_[29] ;
  wire \sum_reg_n_119_[30] ;
  wire \sum_reg_n_119_[33] ;
  wire \sum_reg_n_119_[34] ;
  wire \sum_reg_n_119_[35] ;
  wire \sum_reg_n_119_[38] ;
  wire \sum_reg_n_119_[39] ;
  wire \sum_reg_n_119_[40] ;
  wire \sum_reg_n_119_[4] ;
  wire \sum_reg_n_119_[5] ;
  wire \sum_reg_n_119_[8] ;
  wire \sum_reg_n_119_[9] ;
  wire \sum_reg_n_120_[10] ;
  wire \sum_reg_n_120_[13] ;
  wire \sum_reg_n_120_[14] ;
  wire \sum_reg_n_120_[15] ;
  wire \sum_reg_n_120_[18] ;
  wire \sum_reg_n_120_[19] ;
  wire \sum_reg_n_120_[20] ;
  wire \sum_reg_n_120_[21] ;
  wire \sum_reg_n_120_[22] ;
  wire \sum_reg_n_120_[23] ;
  wire \sum_reg_n_120_[24] ;
  wire \sum_reg_n_120_[25] ;
  wire \sum_reg_n_120_[28] ;
  wire \sum_reg_n_120_[29] ;
  wire \sum_reg_n_120_[30] ;
  wire \sum_reg_n_120_[33] ;
  wire \sum_reg_n_120_[34] ;
  wire \sum_reg_n_120_[35] ;
  wire \sum_reg_n_120_[38] ;
  wire \sum_reg_n_120_[39] ;
  wire \sum_reg_n_120_[40] ;
  wire \sum_reg_n_120_[4] ;
  wire \sum_reg_n_120_[5] ;
  wire \sum_reg_n_120_[8] ;
  wire \sum_reg_n_120_[9] ;
  wire \sum_reg_n_121_[10] ;
  wire \sum_reg_n_121_[13] ;
  wire \sum_reg_n_121_[14] ;
  wire \sum_reg_n_121_[15] ;
  wire \sum_reg_n_121_[18] ;
  wire \sum_reg_n_121_[19] ;
  wire \sum_reg_n_121_[20] ;
  wire \sum_reg_n_121_[21] ;
  wire \sum_reg_n_121_[22] ;
  wire \sum_reg_n_121_[23] ;
  wire \sum_reg_n_121_[24] ;
  wire \sum_reg_n_121_[25] ;
  wire \sum_reg_n_121_[28] ;
  wire \sum_reg_n_121_[29] ;
  wire \sum_reg_n_121_[30] ;
  wire \sum_reg_n_121_[33] ;
  wire \sum_reg_n_121_[34] ;
  wire \sum_reg_n_121_[35] ;
  wire \sum_reg_n_121_[38] ;
  wire \sum_reg_n_121_[39] ;
  wire \sum_reg_n_121_[40] ;
  wire \sum_reg_n_121_[4] ;
  wire \sum_reg_n_121_[5] ;
  wire \sum_reg_n_121_[8] ;
  wire \sum_reg_n_121_[9] ;
  wire \sum_reg_n_122_[10] ;
  wire \sum_reg_n_122_[13] ;
  wire \sum_reg_n_122_[14] ;
  wire \sum_reg_n_122_[15] ;
  wire \sum_reg_n_122_[18] ;
  wire \sum_reg_n_122_[19] ;
  wire \sum_reg_n_122_[20] ;
  wire \sum_reg_n_122_[21] ;
  wire \sum_reg_n_122_[22] ;
  wire \sum_reg_n_122_[23] ;
  wire \sum_reg_n_122_[24] ;
  wire \sum_reg_n_122_[25] ;
  wire \sum_reg_n_122_[28] ;
  wire \sum_reg_n_122_[29] ;
  wire \sum_reg_n_122_[30] ;
  wire \sum_reg_n_122_[33] ;
  wire \sum_reg_n_122_[34] ;
  wire \sum_reg_n_122_[35] ;
  wire \sum_reg_n_122_[38] ;
  wire \sum_reg_n_122_[39] ;
  wire \sum_reg_n_122_[40] ;
  wire \sum_reg_n_122_[4] ;
  wire \sum_reg_n_122_[5] ;
  wire \sum_reg_n_122_[8] ;
  wire \sum_reg_n_122_[9] ;
  wire \sum_reg_n_123_[10] ;
  wire \sum_reg_n_123_[13] ;
  wire \sum_reg_n_123_[14] ;
  wire \sum_reg_n_123_[15] ;
  wire \sum_reg_n_123_[18] ;
  wire \sum_reg_n_123_[19] ;
  wire \sum_reg_n_123_[20] ;
  wire \sum_reg_n_123_[21] ;
  wire \sum_reg_n_123_[22] ;
  wire \sum_reg_n_123_[23] ;
  wire \sum_reg_n_123_[24] ;
  wire \sum_reg_n_123_[25] ;
  wire \sum_reg_n_123_[28] ;
  wire \sum_reg_n_123_[29] ;
  wire \sum_reg_n_123_[30] ;
  wire \sum_reg_n_123_[33] ;
  wire \sum_reg_n_123_[34] ;
  wire \sum_reg_n_123_[35] ;
  wire \sum_reg_n_123_[38] ;
  wire \sum_reg_n_123_[39] ;
  wire \sum_reg_n_123_[40] ;
  wire \sum_reg_n_123_[4] ;
  wire \sum_reg_n_123_[5] ;
  wire \sum_reg_n_123_[8] ;
  wire \sum_reg_n_123_[9] ;
  wire \sum_reg_n_124_[10] ;
  wire \sum_reg_n_124_[13] ;
  wire \sum_reg_n_124_[14] ;
  wire \sum_reg_n_124_[15] ;
  wire \sum_reg_n_124_[18] ;
  wire \sum_reg_n_124_[19] ;
  wire \sum_reg_n_124_[20] ;
  wire \sum_reg_n_124_[21] ;
  wire \sum_reg_n_124_[22] ;
  wire \sum_reg_n_124_[23] ;
  wire \sum_reg_n_124_[24] ;
  wire \sum_reg_n_124_[25] ;
  wire \sum_reg_n_124_[28] ;
  wire \sum_reg_n_124_[29] ;
  wire \sum_reg_n_124_[30] ;
  wire \sum_reg_n_124_[33] ;
  wire \sum_reg_n_124_[34] ;
  wire \sum_reg_n_124_[35] ;
  wire \sum_reg_n_124_[38] ;
  wire \sum_reg_n_124_[39] ;
  wire \sum_reg_n_124_[40] ;
  wire \sum_reg_n_124_[4] ;
  wire \sum_reg_n_124_[5] ;
  wire \sum_reg_n_124_[8] ;
  wire \sum_reg_n_124_[9] ;
  wire \sum_reg_n_125_[10] ;
  wire \sum_reg_n_125_[13] ;
  wire \sum_reg_n_125_[14] ;
  wire \sum_reg_n_125_[15] ;
  wire \sum_reg_n_125_[18] ;
  wire \sum_reg_n_125_[19] ;
  wire \sum_reg_n_125_[20] ;
  wire \sum_reg_n_125_[21] ;
  wire \sum_reg_n_125_[22] ;
  wire \sum_reg_n_125_[23] ;
  wire \sum_reg_n_125_[24] ;
  wire \sum_reg_n_125_[25] ;
  wire \sum_reg_n_125_[28] ;
  wire \sum_reg_n_125_[29] ;
  wire \sum_reg_n_125_[30] ;
  wire \sum_reg_n_125_[33] ;
  wire \sum_reg_n_125_[34] ;
  wire \sum_reg_n_125_[35] ;
  wire \sum_reg_n_125_[38] ;
  wire \sum_reg_n_125_[39] ;
  wire \sum_reg_n_125_[40] ;
  wire \sum_reg_n_125_[4] ;
  wire \sum_reg_n_125_[5] ;
  wire \sum_reg_n_125_[8] ;
  wire \sum_reg_n_125_[9] ;
  wire \sum_reg_n_126_[10] ;
  wire \sum_reg_n_126_[13] ;
  wire \sum_reg_n_126_[14] ;
  wire \sum_reg_n_126_[15] ;
  wire \sum_reg_n_126_[18] ;
  wire \sum_reg_n_126_[19] ;
  wire \sum_reg_n_126_[20] ;
  wire \sum_reg_n_126_[21] ;
  wire \sum_reg_n_126_[22] ;
  wire \sum_reg_n_126_[23] ;
  wire \sum_reg_n_126_[24] ;
  wire \sum_reg_n_126_[25] ;
  wire \sum_reg_n_126_[28] ;
  wire \sum_reg_n_126_[29] ;
  wire \sum_reg_n_126_[30] ;
  wire \sum_reg_n_126_[33] ;
  wire \sum_reg_n_126_[34] ;
  wire \sum_reg_n_126_[35] ;
  wire \sum_reg_n_126_[38] ;
  wire \sum_reg_n_126_[39] ;
  wire \sum_reg_n_126_[40] ;
  wire \sum_reg_n_126_[4] ;
  wire \sum_reg_n_126_[5] ;
  wire \sum_reg_n_126_[8] ;
  wire \sum_reg_n_126_[9] ;
  wire \sum_reg_n_127_[10] ;
  wire \sum_reg_n_127_[13] ;
  wire \sum_reg_n_127_[14] ;
  wire \sum_reg_n_127_[15] ;
  wire \sum_reg_n_127_[18] ;
  wire \sum_reg_n_127_[19] ;
  wire \sum_reg_n_127_[20] ;
  wire \sum_reg_n_127_[21] ;
  wire \sum_reg_n_127_[22] ;
  wire \sum_reg_n_127_[23] ;
  wire \sum_reg_n_127_[24] ;
  wire \sum_reg_n_127_[25] ;
  wire \sum_reg_n_127_[28] ;
  wire \sum_reg_n_127_[29] ;
  wire \sum_reg_n_127_[30] ;
  wire \sum_reg_n_127_[33] ;
  wire \sum_reg_n_127_[34] ;
  wire \sum_reg_n_127_[35] ;
  wire \sum_reg_n_127_[38] ;
  wire \sum_reg_n_127_[39] ;
  wire \sum_reg_n_127_[40] ;
  wire \sum_reg_n_127_[4] ;
  wire \sum_reg_n_127_[5] ;
  wire \sum_reg_n_127_[8] ;
  wire \sum_reg_n_127_[9] ;
  wire \sum_reg_n_128_[10] ;
  wire \sum_reg_n_128_[13] ;
  wire \sum_reg_n_128_[14] ;
  wire \sum_reg_n_128_[15] ;
  wire \sum_reg_n_128_[18] ;
  wire \sum_reg_n_128_[19] ;
  wire \sum_reg_n_128_[20] ;
  wire \sum_reg_n_128_[21] ;
  wire \sum_reg_n_128_[22] ;
  wire \sum_reg_n_128_[23] ;
  wire \sum_reg_n_128_[24] ;
  wire \sum_reg_n_128_[25] ;
  wire \sum_reg_n_128_[28] ;
  wire \sum_reg_n_128_[29] ;
  wire \sum_reg_n_128_[30] ;
  wire \sum_reg_n_128_[33] ;
  wire \sum_reg_n_128_[34] ;
  wire \sum_reg_n_128_[35] ;
  wire \sum_reg_n_128_[38] ;
  wire \sum_reg_n_128_[39] ;
  wire \sum_reg_n_128_[40] ;
  wire \sum_reg_n_128_[4] ;
  wire \sum_reg_n_128_[5] ;
  wire \sum_reg_n_128_[8] ;
  wire \sum_reg_n_128_[9] ;
  wire \sum_reg_n_129_[10] ;
  wire \sum_reg_n_129_[13] ;
  wire \sum_reg_n_129_[14] ;
  wire \sum_reg_n_129_[15] ;
  wire \sum_reg_n_129_[18] ;
  wire \sum_reg_n_129_[19] ;
  wire \sum_reg_n_129_[20] ;
  wire \sum_reg_n_129_[21] ;
  wire \sum_reg_n_129_[22] ;
  wire \sum_reg_n_129_[23] ;
  wire \sum_reg_n_129_[24] ;
  wire \sum_reg_n_129_[25] ;
  wire \sum_reg_n_129_[28] ;
  wire \sum_reg_n_129_[29] ;
  wire \sum_reg_n_129_[30] ;
  wire \sum_reg_n_129_[33] ;
  wire \sum_reg_n_129_[34] ;
  wire \sum_reg_n_129_[35] ;
  wire \sum_reg_n_129_[38] ;
  wire \sum_reg_n_129_[39] ;
  wire \sum_reg_n_129_[40] ;
  wire \sum_reg_n_129_[4] ;
  wire \sum_reg_n_129_[5] ;
  wire \sum_reg_n_129_[8] ;
  wire \sum_reg_n_129_[9] ;
  wire \sum_reg_n_130_[10] ;
  wire \sum_reg_n_130_[13] ;
  wire \sum_reg_n_130_[14] ;
  wire \sum_reg_n_130_[15] ;
  wire \sum_reg_n_130_[18] ;
  wire \sum_reg_n_130_[19] ;
  wire \sum_reg_n_130_[20] ;
  wire \sum_reg_n_130_[21] ;
  wire \sum_reg_n_130_[22] ;
  wire \sum_reg_n_130_[23] ;
  wire \sum_reg_n_130_[24] ;
  wire \sum_reg_n_130_[25] ;
  wire \sum_reg_n_130_[28] ;
  wire \sum_reg_n_130_[29] ;
  wire \sum_reg_n_130_[30] ;
  wire \sum_reg_n_130_[33] ;
  wire \sum_reg_n_130_[34] ;
  wire \sum_reg_n_130_[35] ;
  wire \sum_reg_n_130_[38] ;
  wire \sum_reg_n_130_[39] ;
  wire \sum_reg_n_130_[40] ;
  wire \sum_reg_n_130_[4] ;
  wire \sum_reg_n_130_[5] ;
  wire \sum_reg_n_130_[8] ;
  wire \sum_reg_n_130_[9] ;
  wire \sum_reg_n_131_[10] ;
  wire \sum_reg_n_131_[13] ;
  wire \sum_reg_n_131_[14] ;
  wire \sum_reg_n_131_[15] ;
  wire \sum_reg_n_131_[18] ;
  wire \sum_reg_n_131_[19] ;
  wire \sum_reg_n_131_[20] ;
  wire \sum_reg_n_131_[21] ;
  wire \sum_reg_n_131_[22] ;
  wire \sum_reg_n_131_[23] ;
  wire \sum_reg_n_131_[24] ;
  wire \sum_reg_n_131_[25] ;
  wire \sum_reg_n_131_[28] ;
  wire \sum_reg_n_131_[29] ;
  wire \sum_reg_n_131_[30] ;
  wire \sum_reg_n_131_[33] ;
  wire \sum_reg_n_131_[34] ;
  wire \sum_reg_n_131_[35] ;
  wire \sum_reg_n_131_[38] ;
  wire \sum_reg_n_131_[39] ;
  wire \sum_reg_n_131_[40] ;
  wire \sum_reg_n_131_[4] ;
  wire \sum_reg_n_131_[5] ;
  wire \sum_reg_n_131_[8] ;
  wire \sum_reg_n_131_[9] ;
  wire \sum_reg_n_132_[10] ;
  wire \sum_reg_n_132_[13] ;
  wire \sum_reg_n_132_[14] ;
  wire \sum_reg_n_132_[15] ;
  wire \sum_reg_n_132_[18] ;
  wire \sum_reg_n_132_[19] ;
  wire \sum_reg_n_132_[20] ;
  wire \sum_reg_n_132_[21] ;
  wire \sum_reg_n_132_[22] ;
  wire \sum_reg_n_132_[23] ;
  wire \sum_reg_n_132_[24] ;
  wire \sum_reg_n_132_[25] ;
  wire \sum_reg_n_132_[28] ;
  wire \sum_reg_n_132_[29] ;
  wire \sum_reg_n_132_[30] ;
  wire \sum_reg_n_132_[33] ;
  wire \sum_reg_n_132_[34] ;
  wire \sum_reg_n_132_[35] ;
  wire \sum_reg_n_132_[38] ;
  wire \sum_reg_n_132_[39] ;
  wire \sum_reg_n_132_[40] ;
  wire \sum_reg_n_132_[4] ;
  wire \sum_reg_n_132_[5] ;
  wire \sum_reg_n_132_[8] ;
  wire \sum_reg_n_132_[9] ;
  wire \sum_reg_n_133_[10] ;
  wire \sum_reg_n_133_[13] ;
  wire \sum_reg_n_133_[14] ;
  wire \sum_reg_n_133_[15] ;
  wire \sum_reg_n_133_[18] ;
  wire \sum_reg_n_133_[19] ;
  wire \sum_reg_n_133_[20] ;
  wire \sum_reg_n_133_[21] ;
  wire \sum_reg_n_133_[22] ;
  wire \sum_reg_n_133_[23] ;
  wire \sum_reg_n_133_[24] ;
  wire \sum_reg_n_133_[25] ;
  wire \sum_reg_n_133_[28] ;
  wire \sum_reg_n_133_[29] ;
  wire \sum_reg_n_133_[30] ;
  wire \sum_reg_n_133_[33] ;
  wire \sum_reg_n_133_[34] ;
  wire \sum_reg_n_133_[35] ;
  wire \sum_reg_n_133_[38] ;
  wire \sum_reg_n_133_[39] ;
  wire \sum_reg_n_133_[40] ;
  wire \sum_reg_n_133_[4] ;
  wire \sum_reg_n_133_[5] ;
  wire \sum_reg_n_133_[8] ;
  wire \sum_reg_n_133_[9] ;
  wire \sum_reg_n_134_[10] ;
  wire \sum_reg_n_134_[13] ;
  wire \sum_reg_n_134_[14] ;
  wire \sum_reg_n_134_[15] ;
  wire \sum_reg_n_134_[18] ;
  wire \sum_reg_n_134_[19] ;
  wire \sum_reg_n_134_[20] ;
  wire \sum_reg_n_134_[21] ;
  wire \sum_reg_n_134_[22] ;
  wire \sum_reg_n_134_[23] ;
  wire \sum_reg_n_134_[24] ;
  wire \sum_reg_n_134_[25] ;
  wire \sum_reg_n_134_[28] ;
  wire \sum_reg_n_134_[29] ;
  wire \sum_reg_n_134_[30] ;
  wire \sum_reg_n_134_[33] ;
  wire \sum_reg_n_134_[34] ;
  wire \sum_reg_n_134_[35] ;
  wire \sum_reg_n_134_[38] ;
  wire \sum_reg_n_134_[39] ;
  wire \sum_reg_n_134_[40] ;
  wire \sum_reg_n_134_[4] ;
  wire \sum_reg_n_134_[5] ;
  wire \sum_reg_n_134_[8] ;
  wire \sum_reg_n_134_[9] ;
  wire \sum_reg_n_135_[10] ;
  wire \sum_reg_n_135_[13] ;
  wire \sum_reg_n_135_[14] ;
  wire \sum_reg_n_135_[15] ;
  wire \sum_reg_n_135_[18] ;
  wire \sum_reg_n_135_[19] ;
  wire \sum_reg_n_135_[20] ;
  wire \sum_reg_n_135_[21] ;
  wire \sum_reg_n_135_[22] ;
  wire \sum_reg_n_135_[23] ;
  wire \sum_reg_n_135_[24] ;
  wire \sum_reg_n_135_[25] ;
  wire \sum_reg_n_135_[28] ;
  wire \sum_reg_n_135_[29] ;
  wire \sum_reg_n_135_[30] ;
  wire \sum_reg_n_135_[33] ;
  wire \sum_reg_n_135_[34] ;
  wire \sum_reg_n_135_[35] ;
  wire \sum_reg_n_135_[38] ;
  wire \sum_reg_n_135_[39] ;
  wire \sum_reg_n_135_[40] ;
  wire \sum_reg_n_135_[4] ;
  wire \sum_reg_n_135_[5] ;
  wire \sum_reg_n_135_[8] ;
  wire \sum_reg_n_135_[9] ;
  wire \sum_reg_n_136_[10] ;
  wire \sum_reg_n_136_[13] ;
  wire \sum_reg_n_136_[14] ;
  wire \sum_reg_n_136_[15] ;
  wire \sum_reg_n_136_[18] ;
  wire \sum_reg_n_136_[19] ;
  wire \sum_reg_n_136_[20] ;
  wire \sum_reg_n_136_[21] ;
  wire \sum_reg_n_136_[22] ;
  wire \sum_reg_n_136_[23] ;
  wire \sum_reg_n_136_[24] ;
  wire \sum_reg_n_136_[25] ;
  wire \sum_reg_n_136_[28] ;
  wire \sum_reg_n_136_[29] ;
  wire \sum_reg_n_136_[30] ;
  wire \sum_reg_n_136_[33] ;
  wire \sum_reg_n_136_[34] ;
  wire \sum_reg_n_136_[35] ;
  wire \sum_reg_n_136_[38] ;
  wire \sum_reg_n_136_[39] ;
  wire \sum_reg_n_136_[40] ;
  wire \sum_reg_n_136_[4] ;
  wire \sum_reg_n_136_[5] ;
  wire \sum_reg_n_136_[8] ;
  wire \sum_reg_n_136_[9] ;
  wire \sum_reg_n_137_[10] ;
  wire \sum_reg_n_137_[13] ;
  wire \sum_reg_n_137_[14] ;
  wire \sum_reg_n_137_[15] ;
  wire \sum_reg_n_137_[18] ;
  wire \sum_reg_n_137_[19] ;
  wire \sum_reg_n_137_[20] ;
  wire \sum_reg_n_137_[21] ;
  wire \sum_reg_n_137_[22] ;
  wire \sum_reg_n_137_[23] ;
  wire \sum_reg_n_137_[24] ;
  wire \sum_reg_n_137_[25] ;
  wire \sum_reg_n_137_[28] ;
  wire \sum_reg_n_137_[29] ;
  wire \sum_reg_n_137_[30] ;
  wire \sum_reg_n_137_[33] ;
  wire \sum_reg_n_137_[34] ;
  wire \sum_reg_n_137_[35] ;
  wire \sum_reg_n_137_[38] ;
  wire \sum_reg_n_137_[39] ;
  wire \sum_reg_n_137_[40] ;
  wire \sum_reg_n_137_[4] ;
  wire \sum_reg_n_137_[5] ;
  wire \sum_reg_n_137_[8] ;
  wire \sum_reg_n_137_[9] ;
  wire \sum_reg_n_138_[10] ;
  wire \sum_reg_n_138_[13] ;
  wire \sum_reg_n_138_[14] ;
  wire \sum_reg_n_138_[15] ;
  wire \sum_reg_n_138_[18] ;
  wire \sum_reg_n_138_[19] ;
  wire \sum_reg_n_138_[20] ;
  wire \sum_reg_n_138_[21] ;
  wire \sum_reg_n_138_[22] ;
  wire \sum_reg_n_138_[23] ;
  wire \sum_reg_n_138_[24] ;
  wire \sum_reg_n_138_[25] ;
  wire \sum_reg_n_138_[28] ;
  wire \sum_reg_n_138_[29] ;
  wire \sum_reg_n_138_[30] ;
  wire \sum_reg_n_138_[33] ;
  wire \sum_reg_n_138_[34] ;
  wire \sum_reg_n_138_[35] ;
  wire \sum_reg_n_138_[38] ;
  wire \sum_reg_n_138_[39] ;
  wire \sum_reg_n_138_[40] ;
  wire \sum_reg_n_138_[4] ;
  wire \sum_reg_n_138_[5] ;
  wire \sum_reg_n_138_[8] ;
  wire \sum_reg_n_138_[9] ;
  wire \sum_reg_n_139_[10] ;
  wire \sum_reg_n_139_[13] ;
  wire \sum_reg_n_139_[14] ;
  wire \sum_reg_n_139_[15] ;
  wire \sum_reg_n_139_[18] ;
  wire \sum_reg_n_139_[19] ;
  wire \sum_reg_n_139_[20] ;
  wire \sum_reg_n_139_[21] ;
  wire \sum_reg_n_139_[22] ;
  wire \sum_reg_n_139_[23] ;
  wire \sum_reg_n_139_[24] ;
  wire \sum_reg_n_139_[25] ;
  wire \sum_reg_n_139_[28] ;
  wire \sum_reg_n_139_[29] ;
  wire \sum_reg_n_139_[30] ;
  wire \sum_reg_n_139_[33] ;
  wire \sum_reg_n_139_[34] ;
  wire \sum_reg_n_139_[35] ;
  wire \sum_reg_n_139_[38] ;
  wire \sum_reg_n_139_[39] ;
  wire \sum_reg_n_139_[40] ;
  wire \sum_reg_n_139_[4] ;
  wire \sum_reg_n_139_[5] ;
  wire \sum_reg_n_139_[8] ;
  wire \sum_reg_n_139_[9] ;
  wire \sum_reg_n_140_[10] ;
  wire \sum_reg_n_140_[13] ;
  wire \sum_reg_n_140_[14] ;
  wire \sum_reg_n_140_[15] ;
  wire \sum_reg_n_140_[18] ;
  wire \sum_reg_n_140_[19] ;
  wire \sum_reg_n_140_[20] ;
  wire \sum_reg_n_140_[21] ;
  wire \sum_reg_n_140_[22] ;
  wire \sum_reg_n_140_[23] ;
  wire \sum_reg_n_140_[24] ;
  wire \sum_reg_n_140_[25] ;
  wire \sum_reg_n_140_[28] ;
  wire \sum_reg_n_140_[29] ;
  wire \sum_reg_n_140_[30] ;
  wire \sum_reg_n_140_[33] ;
  wire \sum_reg_n_140_[34] ;
  wire \sum_reg_n_140_[35] ;
  wire \sum_reg_n_140_[38] ;
  wire \sum_reg_n_140_[39] ;
  wire \sum_reg_n_140_[40] ;
  wire \sum_reg_n_140_[4] ;
  wire \sum_reg_n_140_[5] ;
  wire \sum_reg_n_140_[8] ;
  wire \sum_reg_n_140_[9] ;
  wire \sum_reg_n_141_[10] ;
  wire \sum_reg_n_141_[13] ;
  wire \sum_reg_n_141_[14] ;
  wire \sum_reg_n_141_[15] ;
  wire \sum_reg_n_141_[18] ;
  wire \sum_reg_n_141_[19] ;
  wire \sum_reg_n_141_[20] ;
  wire \sum_reg_n_141_[21] ;
  wire \sum_reg_n_141_[22] ;
  wire \sum_reg_n_141_[23] ;
  wire \sum_reg_n_141_[24] ;
  wire \sum_reg_n_141_[25] ;
  wire \sum_reg_n_141_[28] ;
  wire \sum_reg_n_141_[29] ;
  wire \sum_reg_n_141_[30] ;
  wire \sum_reg_n_141_[33] ;
  wire \sum_reg_n_141_[34] ;
  wire \sum_reg_n_141_[35] ;
  wire \sum_reg_n_141_[38] ;
  wire \sum_reg_n_141_[39] ;
  wire \sum_reg_n_141_[40] ;
  wire \sum_reg_n_141_[4] ;
  wire \sum_reg_n_141_[5] ;
  wire \sum_reg_n_141_[8] ;
  wire \sum_reg_n_141_[9] ;
  wire \sum_reg_n_142_[10] ;
  wire \sum_reg_n_142_[13] ;
  wire \sum_reg_n_142_[14] ;
  wire \sum_reg_n_142_[15] ;
  wire \sum_reg_n_142_[18] ;
  wire \sum_reg_n_142_[19] ;
  wire \sum_reg_n_142_[20] ;
  wire \sum_reg_n_142_[21] ;
  wire \sum_reg_n_142_[22] ;
  wire \sum_reg_n_142_[23] ;
  wire \sum_reg_n_142_[24] ;
  wire \sum_reg_n_142_[25] ;
  wire \sum_reg_n_142_[28] ;
  wire \sum_reg_n_142_[29] ;
  wire \sum_reg_n_142_[30] ;
  wire \sum_reg_n_142_[33] ;
  wire \sum_reg_n_142_[34] ;
  wire \sum_reg_n_142_[35] ;
  wire \sum_reg_n_142_[38] ;
  wire \sum_reg_n_142_[39] ;
  wire \sum_reg_n_142_[40] ;
  wire \sum_reg_n_142_[4] ;
  wire \sum_reg_n_142_[5] ;
  wire \sum_reg_n_142_[8] ;
  wire \sum_reg_n_142_[9] ;
  wire \sum_reg_n_143_[10] ;
  wire \sum_reg_n_143_[13] ;
  wire \sum_reg_n_143_[14] ;
  wire \sum_reg_n_143_[15] ;
  wire \sum_reg_n_143_[18] ;
  wire \sum_reg_n_143_[19] ;
  wire \sum_reg_n_143_[20] ;
  wire \sum_reg_n_143_[21] ;
  wire \sum_reg_n_143_[22] ;
  wire \sum_reg_n_143_[23] ;
  wire \sum_reg_n_143_[24] ;
  wire \sum_reg_n_143_[25] ;
  wire \sum_reg_n_143_[28] ;
  wire \sum_reg_n_143_[29] ;
  wire \sum_reg_n_143_[30] ;
  wire \sum_reg_n_143_[33] ;
  wire \sum_reg_n_143_[34] ;
  wire \sum_reg_n_143_[35] ;
  wire \sum_reg_n_143_[38] ;
  wire \sum_reg_n_143_[39] ;
  wire \sum_reg_n_143_[40] ;
  wire \sum_reg_n_143_[4] ;
  wire \sum_reg_n_143_[5] ;
  wire \sum_reg_n_143_[8] ;
  wire \sum_reg_n_143_[9] ;
  wire \sum_reg_n_144_[10] ;
  wire \sum_reg_n_144_[13] ;
  wire \sum_reg_n_144_[14] ;
  wire \sum_reg_n_144_[15] ;
  wire \sum_reg_n_144_[18] ;
  wire \sum_reg_n_144_[19] ;
  wire \sum_reg_n_144_[20] ;
  wire \sum_reg_n_144_[21] ;
  wire \sum_reg_n_144_[22] ;
  wire \sum_reg_n_144_[23] ;
  wire \sum_reg_n_144_[24] ;
  wire \sum_reg_n_144_[25] ;
  wire \sum_reg_n_144_[28] ;
  wire \sum_reg_n_144_[29] ;
  wire \sum_reg_n_144_[30] ;
  wire \sum_reg_n_144_[33] ;
  wire \sum_reg_n_144_[34] ;
  wire \sum_reg_n_144_[35] ;
  wire \sum_reg_n_144_[38] ;
  wire \sum_reg_n_144_[39] ;
  wire \sum_reg_n_144_[40] ;
  wire \sum_reg_n_144_[4] ;
  wire \sum_reg_n_144_[5] ;
  wire \sum_reg_n_144_[8] ;
  wire \sum_reg_n_144_[9] ;
  wire \sum_reg_n_145_[10] ;
  wire \sum_reg_n_145_[13] ;
  wire \sum_reg_n_145_[14] ;
  wire \sum_reg_n_145_[15] ;
  wire \sum_reg_n_145_[18] ;
  wire \sum_reg_n_145_[19] ;
  wire \sum_reg_n_145_[20] ;
  wire \sum_reg_n_145_[21] ;
  wire \sum_reg_n_145_[22] ;
  wire \sum_reg_n_145_[23] ;
  wire \sum_reg_n_145_[24] ;
  wire \sum_reg_n_145_[25] ;
  wire \sum_reg_n_145_[28] ;
  wire \sum_reg_n_145_[29] ;
  wire \sum_reg_n_145_[30] ;
  wire \sum_reg_n_145_[33] ;
  wire \sum_reg_n_145_[34] ;
  wire \sum_reg_n_145_[35] ;
  wire \sum_reg_n_145_[38] ;
  wire \sum_reg_n_145_[39] ;
  wire \sum_reg_n_145_[40] ;
  wire \sum_reg_n_145_[4] ;
  wire \sum_reg_n_145_[5] ;
  wire \sum_reg_n_145_[8] ;
  wire \sum_reg_n_145_[9] ;
  wire \sum_reg_n_146_[10] ;
  wire \sum_reg_n_146_[13] ;
  wire \sum_reg_n_146_[14] ;
  wire \sum_reg_n_146_[15] ;
  wire \sum_reg_n_146_[18] ;
  wire \sum_reg_n_146_[19] ;
  wire \sum_reg_n_146_[20] ;
  wire \sum_reg_n_146_[21] ;
  wire \sum_reg_n_146_[22] ;
  wire \sum_reg_n_146_[23] ;
  wire \sum_reg_n_146_[24] ;
  wire \sum_reg_n_146_[25] ;
  wire \sum_reg_n_146_[28] ;
  wire \sum_reg_n_146_[29] ;
  wire \sum_reg_n_146_[30] ;
  wire \sum_reg_n_146_[33] ;
  wire \sum_reg_n_146_[34] ;
  wire \sum_reg_n_146_[35] ;
  wire \sum_reg_n_146_[38] ;
  wire \sum_reg_n_146_[39] ;
  wire \sum_reg_n_146_[40] ;
  wire \sum_reg_n_146_[4] ;
  wire \sum_reg_n_146_[5] ;
  wire \sum_reg_n_146_[8] ;
  wire \sum_reg_n_146_[9] ;
  wire \sum_reg_n_147_[10] ;
  wire \sum_reg_n_147_[13] ;
  wire \sum_reg_n_147_[14] ;
  wire \sum_reg_n_147_[15] ;
  wire \sum_reg_n_147_[18] ;
  wire \sum_reg_n_147_[19] ;
  wire \sum_reg_n_147_[20] ;
  wire \sum_reg_n_147_[21] ;
  wire \sum_reg_n_147_[22] ;
  wire \sum_reg_n_147_[23] ;
  wire \sum_reg_n_147_[24] ;
  wire \sum_reg_n_147_[25] ;
  wire \sum_reg_n_147_[28] ;
  wire \sum_reg_n_147_[29] ;
  wire \sum_reg_n_147_[30] ;
  wire \sum_reg_n_147_[33] ;
  wire \sum_reg_n_147_[34] ;
  wire \sum_reg_n_147_[35] ;
  wire \sum_reg_n_147_[38] ;
  wire \sum_reg_n_147_[39] ;
  wire \sum_reg_n_147_[40] ;
  wire \sum_reg_n_147_[4] ;
  wire \sum_reg_n_147_[5] ;
  wire \sum_reg_n_147_[8] ;
  wire \sum_reg_n_147_[9] ;
  wire \sum_reg_n_148_[10] ;
  wire \sum_reg_n_148_[13] ;
  wire \sum_reg_n_148_[14] ;
  wire \sum_reg_n_148_[15] ;
  wire \sum_reg_n_148_[18] ;
  wire \sum_reg_n_148_[19] ;
  wire \sum_reg_n_148_[20] ;
  wire \sum_reg_n_148_[21] ;
  wire \sum_reg_n_148_[22] ;
  wire \sum_reg_n_148_[23] ;
  wire \sum_reg_n_148_[24] ;
  wire \sum_reg_n_148_[25] ;
  wire \sum_reg_n_148_[28] ;
  wire \sum_reg_n_148_[29] ;
  wire \sum_reg_n_148_[30] ;
  wire \sum_reg_n_148_[33] ;
  wire \sum_reg_n_148_[34] ;
  wire \sum_reg_n_148_[35] ;
  wire \sum_reg_n_148_[38] ;
  wire \sum_reg_n_148_[39] ;
  wire \sum_reg_n_148_[40] ;
  wire \sum_reg_n_148_[4] ;
  wire \sum_reg_n_148_[5] ;
  wire \sum_reg_n_148_[8] ;
  wire \sum_reg_n_148_[9] ;
  wire \sum_reg_n_149_[10] ;
  wire \sum_reg_n_149_[13] ;
  wire \sum_reg_n_149_[14] ;
  wire \sum_reg_n_149_[15] ;
  wire \sum_reg_n_149_[18] ;
  wire \sum_reg_n_149_[19] ;
  wire \sum_reg_n_149_[20] ;
  wire \sum_reg_n_149_[21] ;
  wire \sum_reg_n_149_[22] ;
  wire \sum_reg_n_149_[23] ;
  wire \sum_reg_n_149_[24] ;
  wire \sum_reg_n_149_[25] ;
  wire \sum_reg_n_149_[28] ;
  wire \sum_reg_n_149_[29] ;
  wire \sum_reg_n_149_[30] ;
  wire \sum_reg_n_149_[33] ;
  wire \sum_reg_n_149_[34] ;
  wire \sum_reg_n_149_[35] ;
  wire \sum_reg_n_149_[38] ;
  wire \sum_reg_n_149_[39] ;
  wire \sum_reg_n_149_[40] ;
  wire \sum_reg_n_149_[4] ;
  wire \sum_reg_n_149_[5] ;
  wire \sum_reg_n_149_[8] ;
  wire \sum_reg_n_149_[9] ;
  wire \sum_reg_n_150_[10] ;
  wire \sum_reg_n_150_[13] ;
  wire \sum_reg_n_150_[14] ;
  wire \sum_reg_n_150_[15] ;
  wire \sum_reg_n_150_[18] ;
  wire \sum_reg_n_150_[19] ;
  wire \sum_reg_n_150_[20] ;
  wire \sum_reg_n_150_[21] ;
  wire \sum_reg_n_150_[22] ;
  wire \sum_reg_n_150_[23] ;
  wire \sum_reg_n_150_[24] ;
  wire \sum_reg_n_150_[25] ;
  wire \sum_reg_n_150_[28] ;
  wire \sum_reg_n_150_[29] ;
  wire \sum_reg_n_150_[30] ;
  wire \sum_reg_n_150_[33] ;
  wire \sum_reg_n_150_[34] ;
  wire \sum_reg_n_150_[35] ;
  wire \sum_reg_n_150_[38] ;
  wire \sum_reg_n_150_[39] ;
  wire \sum_reg_n_150_[40] ;
  wire \sum_reg_n_150_[4] ;
  wire \sum_reg_n_150_[5] ;
  wire \sum_reg_n_150_[8] ;
  wire \sum_reg_n_150_[9] ;
  wire \sum_reg_n_151_[10] ;
  wire \sum_reg_n_151_[13] ;
  wire \sum_reg_n_151_[14] ;
  wire \sum_reg_n_151_[15] ;
  wire \sum_reg_n_151_[18] ;
  wire \sum_reg_n_151_[19] ;
  wire \sum_reg_n_151_[20] ;
  wire \sum_reg_n_151_[21] ;
  wire \sum_reg_n_151_[22] ;
  wire \sum_reg_n_151_[23] ;
  wire \sum_reg_n_151_[24] ;
  wire \sum_reg_n_151_[25] ;
  wire \sum_reg_n_151_[28] ;
  wire \sum_reg_n_151_[29] ;
  wire \sum_reg_n_151_[30] ;
  wire \sum_reg_n_151_[33] ;
  wire \sum_reg_n_151_[34] ;
  wire \sum_reg_n_151_[35] ;
  wire \sum_reg_n_151_[38] ;
  wire \sum_reg_n_151_[39] ;
  wire \sum_reg_n_151_[40] ;
  wire \sum_reg_n_151_[4] ;
  wire \sum_reg_n_151_[5] ;
  wire \sum_reg_n_151_[8] ;
  wire \sum_reg_n_151_[9] ;
  wire \sum_reg_n_152_[10] ;
  wire \sum_reg_n_152_[13] ;
  wire \sum_reg_n_152_[14] ;
  wire \sum_reg_n_152_[15] ;
  wire \sum_reg_n_152_[18] ;
  wire \sum_reg_n_152_[19] ;
  wire \sum_reg_n_152_[20] ;
  wire \sum_reg_n_152_[21] ;
  wire \sum_reg_n_152_[22] ;
  wire \sum_reg_n_152_[23] ;
  wire \sum_reg_n_152_[24] ;
  wire \sum_reg_n_152_[25] ;
  wire \sum_reg_n_152_[28] ;
  wire \sum_reg_n_152_[29] ;
  wire \sum_reg_n_152_[30] ;
  wire \sum_reg_n_152_[33] ;
  wire \sum_reg_n_152_[34] ;
  wire \sum_reg_n_152_[35] ;
  wire \sum_reg_n_152_[38] ;
  wire \sum_reg_n_152_[39] ;
  wire \sum_reg_n_152_[40] ;
  wire \sum_reg_n_152_[4] ;
  wire \sum_reg_n_152_[5] ;
  wire \sum_reg_n_152_[8] ;
  wire \sum_reg_n_152_[9] ;
  wire \sum_reg_n_153_[10] ;
  wire \sum_reg_n_153_[13] ;
  wire \sum_reg_n_153_[14] ;
  wire \sum_reg_n_153_[15] ;
  wire \sum_reg_n_153_[18] ;
  wire \sum_reg_n_153_[19] ;
  wire \sum_reg_n_153_[20] ;
  wire \sum_reg_n_153_[21] ;
  wire \sum_reg_n_153_[22] ;
  wire \sum_reg_n_153_[23] ;
  wire \sum_reg_n_153_[24] ;
  wire \sum_reg_n_153_[25] ;
  wire \sum_reg_n_153_[28] ;
  wire \sum_reg_n_153_[29] ;
  wire \sum_reg_n_153_[30] ;
  wire \sum_reg_n_153_[33] ;
  wire \sum_reg_n_153_[34] ;
  wire \sum_reg_n_153_[35] ;
  wire \sum_reg_n_153_[38] ;
  wire \sum_reg_n_153_[39] ;
  wire \sum_reg_n_153_[40] ;
  wire \sum_reg_n_153_[4] ;
  wire \sum_reg_n_153_[5] ;
  wire \sum_reg_n_153_[8] ;
  wire \sum_reg_n_153_[9] ;
  wire \sum_reg_n_74_[0] ;
  wire \sum_reg_n_74_[12] ;
  wire \sum_reg_n_74_[13] ;
  wire \sum_reg_n_74_[14] ;
  wire \sum_reg_n_74_[17] ;
  wire \sum_reg_n_74_[18] ;
  wire \sum_reg_n_74_[19] ;
  wire \sum_reg_n_74_[20] ;
  wire \sum_reg_n_74_[21] ;
  wire \sum_reg_n_74_[22] ;
  wire \sum_reg_n_74_[23] ;
  wire \sum_reg_n_74_[24] ;
  wire \sum_reg_n_74_[27] ;
  wire \sum_reg_n_74_[28] ;
  wire \sum_reg_n_74_[29] ;
  wire \sum_reg_n_74_[32] ;
  wire \sum_reg_n_74_[33] ;
  wire \sum_reg_n_74_[34] ;
  wire \sum_reg_n_74_[37] ;
  wire \sum_reg_n_74_[38] ;
  wire \sum_reg_n_74_[39] ;
  wire \sum_reg_n_74_[3] ;
  wire \sum_reg_n_74_[42] ;
  wire \sum_reg_n_74_[4] ;
  wire \sum_reg_n_74_[7] ;
  wire \sum_reg_n_74_[8] ;
  wire \sum_reg_n_74_[9] ;
  wire \sum_reg_n_75_[0] ;
  wire \sum_reg_n_75_[12] ;
  wire \sum_reg_n_75_[13] ;
  wire \sum_reg_n_75_[14] ;
  wire \sum_reg_n_75_[17] ;
  wire \sum_reg_n_75_[18] ;
  wire \sum_reg_n_75_[19] ;
  wire \sum_reg_n_75_[20] ;
  wire \sum_reg_n_75_[21] ;
  wire \sum_reg_n_75_[22] ;
  wire \sum_reg_n_75_[23] ;
  wire \sum_reg_n_75_[24] ;
  wire \sum_reg_n_75_[27] ;
  wire \sum_reg_n_75_[28] ;
  wire \sum_reg_n_75_[29] ;
  wire \sum_reg_n_75_[32] ;
  wire \sum_reg_n_75_[33] ;
  wire \sum_reg_n_75_[34] ;
  wire \sum_reg_n_75_[37] ;
  wire \sum_reg_n_75_[38] ;
  wire \sum_reg_n_75_[39] ;
  wire \sum_reg_n_75_[3] ;
  wire \sum_reg_n_75_[42] ;
  wire \sum_reg_n_75_[4] ;
  wire \sum_reg_n_75_[7] ;
  wire \sum_reg_n_75_[8] ;
  wire \sum_reg_n_75_[9] ;
  wire \sum_reg_n_76_[0] ;
  wire \sum_reg_n_76_[12] ;
  wire \sum_reg_n_76_[13] ;
  wire \sum_reg_n_76_[14] ;
  wire \sum_reg_n_76_[17] ;
  wire \sum_reg_n_76_[18] ;
  wire \sum_reg_n_76_[19] ;
  wire \sum_reg_n_76_[20] ;
  wire \sum_reg_n_76_[21] ;
  wire \sum_reg_n_76_[22] ;
  wire \sum_reg_n_76_[23] ;
  wire \sum_reg_n_76_[24] ;
  wire \sum_reg_n_76_[27] ;
  wire \sum_reg_n_76_[28] ;
  wire \sum_reg_n_76_[29] ;
  wire \sum_reg_n_76_[32] ;
  wire \sum_reg_n_76_[33] ;
  wire \sum_reg_n_76_[34] ;
  wire \sum_reg_n_76_[37] ;
  wire \sum_reg_n_76_[38] ;
  wire \sum_reg_n_76_[39] ;
  wire \sum_reg_n_76_[3] ;
  wire \sum_reg_n_76_[42] ;
  wire \sum_reg_n_76_[4] ;
  wire \sum_reg_n_76_[7] ;
  wire \sum_reg_n_76_[8] ;
  wire \sum_reg_n_76_[9] ;
  wire \sum_reg_n_77_[0] ;
  wire \sum_reg_n_77_[12] ;
  wire \sum_reg_n_77_[13] ;
  wire \sum_reg_n_77_[14] ;
  wire \sum_reg_n_77_[17] ;
  wire \sum_reg_n_77_[18] ;
  wire \sum_reg_n_77_[19] ;
  wire \sum_reg_n_77_[20] ;
  wire \sum_reg_n_77_[21] ;
  wire \sum_reg_n_77_[22] ;
  wire \sum_reg_n_77_[23] ;
  wire \sum_reg_n_77_[24] ;
  wire \sum_reg_n_77_[27] ;
  wire \sum_reg_n_77_[28] ;
  wire \sum_reg_n_77_[29] ;
  wire \sum_reg_n_77_[32] ;
  wire \sum_reg_n_77_[33] ;
  wire \sum_reg_n_77_[34] ;
  wire \sum_reg_n_77_[37] ;
  wire \sum_reg_n_77_[38] ;
  wire \sum_reg_n_77_[39] ;
  wire \sum_reg_n_77_[3] ;
  wire \sum_reg_n_77_[42] ;
  wire \sum_reg_n_77_[4] ;
  wire \sum_reg_n_77_[7] ;
  wire \sum_reg_n_77_[8] ;
  wire \sum_reg_n_77_[9] ;
  wire \sum_reg_n_78_[0] ;
  wire \sum_reg_n_78_[12] ;
  wire \sum_reg_n_78_[13] ;
  wire \sum_reg_n_78_[14] ;
  wire \sum_reg_n_78_[17] ;
  wire \sum_reg_n_78_[18] ;
  wire \sum_reg_n_78_[19] ;
  wire \sum_reg_n_78_[20] ;
  wire \sum_reg_n_78_[21] ;
  wire \sum_reg_n_78_[22] ;
  wire \sum_reg_n_78_[23] ;
  wire \sum_reg_n_78_[24] ;
  wire \sum_reg_n_78_[27] ;
  wire \sum_reg_n_78_[28] ;
  wire \sum_reg_n_78_[29] ;
  wire \sum_reg_n_78_[32] ;
  wire \sum_reg_n_78_[33] ;
  wire \sum_reg_n_78_[34] ;
  wire \sum_reg_n_78_[37] ;
  wire \sum_reg_n_78_[38] ;
  wire \sum_reg_n_78_[39] ;
  wire \sum_reg_n_78_[3] ;
  wire \sum_reg_n_78_[42] ;
  wire \sum_reg_n_78_[4] ;
  wire \sum_reg_n_78_[7] ;
  wire \sum_reg_n_78_[8] ;
  wire \sum_reg_n_78_[9] ;
  wire \sum_reg_n_79_[0] ;
  wire \sum_reg_n_79_[12] ;
  wire \sum_reg_n_79_[13] ;
  wire \sum_reg_n_79_[14] ;
  wire \sum_reg_n_79_[17] ;
  wire \sum_reg_n_79_[18] ;
  wire \sum_reg_n_79_[19] ;
  wire \sum_reg_n_79_[20] ;
  wire \sum_reg_n_79_[21] ;
  wire \sum_reg_n_79_[22] ;
  wire \sum_reg_n_79_[23] ;
  wire \sum_reg_n_79_[24] ;
  wire \sum_reg_n_79_[27] ;
  wire \sum_reg_n_79_[28] ;
  wire \sum_reg_n_79_[29] ;
  wire \sum_reg_n_79_[32] ;
  wire \sum_reg_n_79_[33] ;
  wire \sum_reg_n_79_[34] ;
  wire \sum_reg_n_79_[37] ;
  wire \sum_reg_n_79_[38] ;
  wire \sum_reg_n_79_[39] ;
  wire \sum_reg_n_79_[3] ;
  wire \sum_reg_n_79_[42] ;
  wire \sum_reg_n_79_[4] ;
  wire \sum_reg_n_79_[7] ;
  wire \sum_reg_n_79_[8] ;
  wire \sum_reg_n_79_[9] ;
  wire \sum_reg_n_80_[0] ;
  wire \sum_reg_n_80_[12] ;
  wire \sum_reg_n_80_[13] ;
  wire \sum_reg_n_80_[14] ;
  wire \sum_reg_n_80_[17] ;
  wire \sum_reg_n_80_[18] ;
  wire \sum_reg_n_80_[19] ;
  wire \sum_reg_n_80_[20] ;
  wire \sum_reg_n_80_[21] ;
  wire \sum_reg_n_80_[22] ;
  wire \sum_reg_n_80_[23] ;
  wire \sum_reg_n_80_[24] ;
  wire \sum_reg_n_80_[27] ;
  wire \sum_reg_n_80_[28] ;
  wire \sum_reg_n_80_[29] ;
  wire \sum_reg_n_80_[32] ;
  wire \sum_reg_n_80_[33] ;
  wire \sum_reg_n_80_[34] ;
  wire \sum_reg_n_80_[37] ;
  wire \sum_reg_n_80_[38] ;
  wire \sum_reg_n_80_[39] ;
  wire \sum_reg_n_80_[3] ;
  wire \sum_reg_n_80_[42] ;
  wire \sum_reg_n_80_[4] ;
  wire \sum_reg_n_80_[7] ;
  wire \sum_reg_n_80_[8] ;
  wire \sum_reg_n_80_[9] ;
  wire \sum_reg_n_81_[0] ;
  wire \sum_reg_n_81_[12] ;
  wire \sum_reg_n_81_[13] ;
  wire \sum_reg_n_81_[14] ;
  wire \sum_reg_n_81_[17] ;
  wire \sum_reg_n_81_[18] ;
  wire \sum_reg_n_81_[19] ;
  wire \sum_reg_n_81_[20] ;
  wire \sum_reg_n_81_[21] ;
  wire \sum_reg_n_81_[22] ;
  wire \sum_reg_n_81_[23] ;
  wire \sum_reg_n_81_[24] ;
  wire \sum_reg_n_81_[27] ;
  wire \sum_reg_n_81_[28] ;
  wire \sum_reg_n_81_[29] ;
  wire \sum_reg_n_81_[32] ;
  wire \sum_reg_n_81_[33] ;
  wire \sum_reg_n_81_[34] ;
  wire \sum_reg_n_81_[37] ;
  wire \sum_reg_n_81_[38] ;
  wire \sum_reg_n_81_[39] ;
  wire \sum_reg_n_81_[3] ;
  wire \sum_reg_n_81_[42] ;
  wire \sum_reg_n_81_[4] ;
  wire \sum_reg_n_81_[7] ;
  wire \sum_reg_n_81_[8] ;
  wire \sum_reg_n_81_[9] ;
  wire \sum_reg_n_82_[0] ;
  wire \sum_reg_n_82_[12] ;
  wire \sum_reg_n_82_[13] ;
  wire \sum_reg_n_82_[14] ;
  wire \sum_reg_n_82_[17] ;
  wire \sum_reg_n_82_[18] ;
  wire \sum_reg_n_82_[19] ;
  wire \sum_reg_n_82_[20] ;
  wire \sum_reg_n_82_[21] ;
  wire \sum_reg_n_82_[22] ;
  wire \sum_reg_n_82_[23] ;
  wire \sum_reg_n_82_[24] ;
  wire \sum_reg_n_82_[27] ;
  wire \sum_reg_n_82_[28] ;
  wire \sum_reg_n_82_[29] ;
  wire \sum_reg_n_82_[32] ;
  wire \sum_reg_n_82_[33] ;
  wire \sum_reg_n_82_[34] ;
  wire \sum_reg_n_82_[37] ;
  wire \sum_reg_n_82_[38] ;
  wire \sum_reg_n_82_[39] ;
  wire \sum_reg_n_82_[3] ;
  wire \sum_reg_n_82_[42] ;
  wire \sum_reg_n_82_[4] ;
  wire \sum_reg_n_82_[7] ;
  wire \sum_reg_n_82_[8] ;
  wire \sum_reg_n_82_[9] ;
  wire \sum_reg_n_83_[0] ;
  wire \sum_reg_n_83_[12] ;
  wire \sum_reg_n_83_[13] ;
  wire \sum_reg_n_83_[14] ;
  wire \sum_reg_n_83_[17] ;
  wire \sum_reg_n_83_[18] ;
  wire \sum_reg_n_83_[19] ;
  wire \sum_reg_n_83_[20] ;
  wire \sum_reg_n_83_[21] ;
  wire \sum_reg_n_83_[22] ;
  wire \sum_reg_n_83_[23] ;
  wire \sum_reg_n_83_[24] ;
  wire \sum_reg_n_83_[27] ;
  wire \sum_reg_n_83_[28] ;
  wire \sum_reg_n_83_[29] ;
  wire \sum_reg_n_83_[32] ;
  wire \sum_reg_n_83_[33] ;
  wire \sum_reg_n_83_[34] ;
  wire \sum_reg_n_83_[37] ;
  wire \sum_reg_n_83_[38] ;
  wire \sum_reg_n_83_[39] ;
  wire \sum_reg_n_83_[3] ;
  wire \sum_reg_n_83_[42] ;
  wire \sum_reg_n_83_[4] ;
  wire \sum_reg_n_83_[7] ;
  wire \sum_reg_n_83_[8] ;
  wire \sum_reg_n_83_[9] ;
  wire \sum_reg_n_84_[0] ;
  wire \sum_reg_n_84_[12] ;
  wire \sum_reg_n_84_[13] ;
  wire \sum_reg_n_84_[14] ;
  wire \sum_reg_n_84_[17] ;
  wire \sum_reg_n_84_[18] ;
  wire \sum_reg_n_84_[19] ;
  wire \sum_reg_n_84_[20] ;
  wire \sum_reg_n_84_[21] ;
  wire \sum_reg_n_84_[22] ;
  wire \sum_reg_n_84_[23] ;
  wire \sum_reg_n_84_[24] ;
  wire \sum_reg_n_84_[27] ;
  wire \sum_reg_n_84_[28] ;
  wire \sum_reg_n_84_[29] ;
  wire \sum_reg_n_84_[32] ;
  wire \sum_reg_n_84_[33] ;
  wire \sum_reg_n_84_[34] ;
  wire \sum_reg_n_84_[37] ;
  wire \sum_reg_n_84_[38] ;
  wire \sum_reg_n_84_[39] ;
  wire \sum_reg_n_84_[3] ;
  wire \sum_reg_n_84_[42] ;
  wire \sum_reg_n_84_[4] ;
  wire \sum_reg_n_84_[7] ;
  wire \sum_reg_n_84_[8] ;
  wire \sum_reg_n_84_[9] ;
  wire \sum_reg_n_85_[0] ;
  wire \sum_reg_n_85_[12] ;
  wire \sum_reg_n_85_[13] ;
  wire \sum_reg_n_85_[14] ;
  wire \sum_reg_n_85_[17] ;
  wire \sum_reg_n_85_[18] ;
  wire \sum_reg_n_85_[19] ;
  wire \sum_reg_n_85_[20] ;
  wire \sum_reg_n_85_[21] ;
  wire \sum_reg_n_85_[22] ;
  wire \sum_reg_n_85_[23] ;
  wire \sum_reg_n_85_[24] ;
  wire \sum_reg_n_85_[27] ;
  wire \sum_reg_n_85_[28] ;
  wire \sum_reg_n_85_[29] ;
  wire \sum_reg_n_85_[32] ;
  wire \sum_reg_n_85_[33] ;
  wire \sum_reg_n_85_[34] ;
  wire \sum_reg_n_85_[37] ;
  wire \sum_reg_n_85_[38] ;
  wire \sum_reg_n_85_[39] ;
  wire \sum_reg_n_85_[3] ;
  wire \sum_reg_n_85_[42] ;
  wire \sum_reg_n_85_[4] ;
  wire \sum_reg_n_85_[7] ;
  wire \sum_reg_n_85_[8] ;
  wire \sum_reg_n_85_[9] ;
  wire \sum_reg_n_86_[0] ;
  wire \sum_reg_n_86_[12] ;
  wire \sum_reg_n_86_[13] ;
  wire \sum_reg_n_86_[14] ;
  wire \sum_reg_n_86_[17] ;
  wire \sum_reg_n_86_[18] ;
  wire \sum_reg_n_86_[19] ;
  wire \sum_reg_n_86_[20] ;
  wire \sum_reg_n_86_[21] ;
  wire \sum_reg_n_86_[22] ;
  wire \sum_reg_n_86_[23] ;
  wire \sum_reg_n_86_[24] ;
  wire \sum_reg_n_86_[27] ;
  wire \sum_reg_n_86_[28] ;
  wire \sum_reg_n_86_[29] ;
  wire \sum_reg_n_86_[32] ;
  wire \sum_reg_n_86_[33] ;
  wire \sum_reg_n_86_[34] ;
  wire \sum_reg_n_86_[37] ;
  wire \sum_reg_n_86_[38] ;
  wire \sum_reg_n_86_[39] ;
  wire \sum_reg_n_86_[3] ;
  wire \sum_reg_n_86_[42] ;
  wire \sum_reg_n_86_[4] ;
  wire \sum_reg_n_86_[7] ;
  wire \sum_reg_n_86_[8] ;
  wire \sum_reg_n_86_[9] ;
  wire \sum_reg_n_87_[0] ;
  wire \sum_reg_n_87_[12] ;
  wire \sum_reg_n_87_[13] ;
  wire \sum_reg_n_87_[14] ;
  wire \sum_reg_n_87_[17] ;
  wire \sum_reg_n_87_[18] ;
  wire \sum_reg_n_87_[19] ;
  wire \sum_reg_n_87_[20] ;
  wire \sum_reg_n_87_[21] ;
  wire \sum_reg_n_87_[22] ;
  wire \sum_reg_n_87_[23] ;
  wire \sum_reg_n_87_[24] ;
  wire \sum_reg_n_87_[27] ;
  wire \sum_reg_n_87_[28] ;
  wire \sum_reg_n_87_[29] ;
  wire \sum_reg_n_87_[32] ;
  wire \sum_reg_n_87_[33] ;
  wire \sum_reg_n_87_[34] ;
  wire \sum_reg_n_87_[37] ;
  wire \sum_reg_n_87_[38] ;
  wire \sum_reg_n_87_[39] ;
  wire \sum_reg_n_87_[3] ;
  wire \sum_reg_n_87_[42] ;
  wire \sum_reg_n_87_[4] ;
  wire \sum_reg_n_87_[7] ;
  wire \sum_reg_n_87_[8] ;
  wire \sum_reg_n_87_[9] ;
  wire \sum_reg_n_88_[0] ;
  wire \sum_reg_n_88_[12] ;
  wire \sum_reg_n_88_[13] ;
  wire \sum_reg_n_88_[14] ;
  wire \sum_reg_n_88_[17] ;
  wire \sum_reg_n_88_[18] ;
  wire \sum_reg_n_88_[19] ;
  wire \sum_reg_n_88_[20] ;
  wire \sum_reg_n_88_[21] ;
  wire \sum_reg_n_88_[22] ;
  wire \sum_reg_n_88_[23] ;
  wire \sum_reg_n_88_[24] ;
  wire \sum_reg_n_88_[27] ;
  wire \sum_reg_n_88_[28] ;
  wire \sum_reg_n_88_[29] ;
  wire \sum_reg_n_88_[32] ;
  wire \sum_reg_n_88_[33] ;
  wire \sum_reg_n_88_[34] ;
  wire \sum_reg_n_88_[37] ;
  wire \sum_reg_n_88_[38] ;
  wire \sum_reg_n_88_[39] ;
  wire \sum_reg_n_88_[3] ;
  wire \sum_reg_n_88_[42] ;
  wire \sum_reg_n_88_[4] ;
  wire \sum_reg_n_88_[7] ;
  wire \sum_reg_n_88_[8] ;
  wire \sum_reg_n_88_[9] ;
  wire \sum_reg_n_89_[0] ;
  wire \sum_reg_n_89_[12] ;
  wire \sum_reg_n_89_[13] ;
  wire \sum_reg_n_89_[14] ;
  wire \sum_reg_n_89_[17] ;
  wire \sum_reg_n_89_[18] ;
  wire \sum_reg_n_89_[19] ;
  wire \sum_reg_n_89_[20] ;
  wire \sum_reg_n_89_[21] ;
  wire \sum_reg_n_89_[22] ;
  wire \sum_reg_n_89_[23] ;
  wire \sum_reg_n_89_[24] ;
  wire \sum_reg_n_89_[27] ;
  wire \sum_reg_n_89_[28] ;
  wire \sum_reg_n_89_[29] ;
  wire \sum_reg_n_89_[32] ;
  wire \sum_reg_n_89_[33] ;
  wire \sum_reg_n_89_[34] ;
  wire \sum_reg_n_89_[37] ;
  wire \sum_reg_n_89_[38] ;
  wire \sum_reg_n_89_[39] ;
  wire \sum_reg_n_89_[3] ;
  wire \sum_reg_n_89_[42] ;
  wire \sum_reg_n_89_[4] ;
  wire \sum_reg_n_89_[7] ;
  wire \sum_reg_n_89_[8] ;
  wire \sum_reg_n_89_[9] ;
  wire \sum_reg_n_90_[0] ;
  wire \sum_reg_n_90_[12] ;
  wire \sum_reg_n_90_[13] ;
  wire \sum_reg_n_90_[14] ;
  wire \sum_reg_n_90_[17] ;
  wire \sum_reg_n_90_[18] ;
  wire \sum_reg_n_90_[19] ;
  wire \sum_reg_n_90_[20] ;
  wire \sum_reg_n_90_[21] ;
  wire \sum_reg_n_90_[22] ;
  wire \sum_reg_n_90_[23] ;
  wire \sum_reg_n_90_[24] ;
  wire \sum_reg_n_90_[27] ;
  wire \sum_reg_n_90_[28] ;
  wire \sum_reg_n_90_[29] ;
  wire \sum_reg_n_90_[32] ;
  wire \sum_reg_n_90_[33] ;
  wire \sum_reg_n_90_[34] ;
  wire \sum_reg_n_90_[37] ;
  wire \sum_reg_n_90_[38] ;
  wire \sum_reg_n_90_[39] ;
  wire \sum_reg_n_90_[3] ;
  wire \sum_reg_n_90_[42] ;
  wire \sum_reg_n_90_[4] ;
  wire \sum_reg_n_90_[7] ;
  wire \sum_reg_n_90_[8] ;
  wire \sum_reg_n_90_[9] ;
  wire \sum_reg_n_91_[0] ;
  wire \sum_reg_n_91_[12] ;
  wire \sum_reg_n_91_[13] ;
  wire \sum_reg_n_91_[14] ;
  wire \sum_reg_n_91_[17] ;
  wire \sum_reg_n_91_[18] ;
  wire \sum_reg_n_91_[19] ;
  wire \sum_reg_n_91_[20] ;
  wire \sum_reg_n_91_[21] ;
  wire \sum_reg_n_91_[22] ;
  wire \sum_reg_n_91_[23] ;
  wire \sum_reg_n_91_[24] ;
  wire \sum_reg_n_91_[27] ;
  wire \sum_reg_n_91_[28] ;
  wire \sum_reg_n_91_[29] ;
  wire \sum_reg_n_91_[32] ;
  wire \sum_reg_n_91_[33] ;
  wire \sum_reg_n_91_[34] ;
  wire \sum_reg_n_91_[37] ;
  wire \sum_reg_n_91_[38] ;
  wire \sum_reg_n_91_[39] ;
  wire \sum_reg_n_91_[3] ;
  wire \sum_reg_n_91_[42] ;
  wire \sum_reg_n_91_[4] ;
  wire \sum_reg_n_91_[7] ;
  wire \sum_reg_n_91_[8] ;
  wire \sum_reg_n_91_[9] ;
  wire \sum_reg_n_92_[0] ;
  wire \sum_reg_n_92_[12] ;
  wire \sum_reg_n_92_[13] ;
  wire \sum_reg_n_92_[14] ;
  wire \sum_reg_n_92_[17] ;
  wire \sum_reg_n_92_[18] ;
  wire \sum_reg_n_92_[19] ;
  wire \sum_reg_n_92_[20] ;
  wire \sum_reg_n_92_[21] ;
  wire \sum_reg_n_92_[22] ;
  wire \sum_reg_n_92_[23] ;
  wire \sum_reg_n_92_[24] ;
  wire \sum_reg_n_92_[27] ;
  wire \sum_reg_n_92_[28] ;
  wire \sum_reg_n_92_[29] ;
  wire \sum_reg_n_92_[32] ;
  wire \sum_reg_n_92_[33] ;
  wire \sum_reg_n_92_[34] ;
  wire \sum_reg_n_92_[37] ;
  wire \sum_reg_n_92_[38] ;
  wire \sum_reg_n_92_[39] ;
  wire \sum_reg_n_92_[3] ;
  wire \sum_reg_n_92_[42] ;
  wire \sum_reg_n_92_[4] ;
  wire \sum_reg_n_92_[7] ;
  wire \sum_reg_n_92_[8] ;
  wire \sum_reg_n_92_[9] ;
  wire \sum_reg_n_93_[0] ;
  wire \sum_reg_n_93_[12] ;
  wire \sum_reg_n_93_[13] ;
  wire \sum_reg_n_93_[14] ;
  wire \sum_reg_n_93_[17] ;
  wire \sum_reg_n_93_[18] ;
  wire \sum_reg_n_93_[19] ;
  wire \sum_reg_n_93_[20] ;
  wire \sum_reg_n_93_[21] ;
  wire \sum_reg_n_93_[22] ;
  wire \sum_reg_n_93_[23] ;
  wire \sum_reg_n_93_[24] ;
  wire \sum_reg_n_93_[27] ;
  wire \sum_reg_n_93_[28] ;
  wire \sum_reg_n_93_[29] ;
  wire \sum_reg_n_93_[32] ;
  wire \sum_reg_n_93_[33] ;
  wire \sum_reg_n_93_[34] ;
  wire \sum_reg_n_93_[37] ;
  wire \sum_reg_n_93_[38] ;
  wire \sum_reg_n_93_[39] ;
  wire \sum_reg_n_93_[3] ;
  wire \sum_reg_n_93_[42] ;
  wire \sum_reg_n_93_[4] ;
  wire \sum_reg_n_93_[7] ;
  wire \sum_reg_n_93_[8] ;
  wire \sum_reg_n_93_[9] ;
  wire \sum_reg_n_94_[0] ;
  wire \sum_reg_n_94_[12] ;
  wire \sum_reg_n_94_[13] ;
  wire \sum_reg_n_94_[14] ;
  wire \sum_reg_n_94_[17] ;
  wire \sum_reg_n_94_[18] ;
  wire \sum_reg_n_94_[19] ;
  wire \sum_reg_n_94_[20] ;
  wire \sum_reg_n_94_[21] ;
  wire \sum_reg_n_94_[22] ;
  wire \sum_reg_n_94_[23] ;
  wire \sum_reg_n_94_[24] ;
  wire \sum_reg_n_94_[27] ;
  wire \sum_reg_n_94_[28] ;
  wire \sum_reg_n_94_[29] ;
  wire \sum_reg_n_94_[32] ;
  wire \sum_reg_n_94_[33] ;
  wire \sum_reg_n_94_[34] ;
  wire \sum_reg_n_94_[37] ;
  wire \sum_reg_n_94_[38] ;
  wire \sum_reg_n_94_[39] ;
  wire \sum_reg_n_94_[3] ;
  wire \sum_reg_n_94_[42] ;
  wire \sum_reg_n_94_[4] ;
  wire \sum_reg_n_94_[7] ;
  wire \sum_reg_n_94_[8] ;
  wire \sum_reg_n_94_[9] ;
  wire \sum_reg_n_95_[0] ;
  wire \sum_reg_n_95_[12] ;
  wire \sum_reg_n_95_[13] ;
  wire \sum_reg_n_95_[14] ;
  wire \sum_reg_n_95_[17] ;
  wire \sum_reg_n_95_[18] ;
  wire \sum_reg_n_95_[19] ;
  wire \sum_reg_n_95_[20] ;
  wire \sum_reg_n_95_[21] ;
  wire \sum_reg_n_95_[22] ;
  wire \sum_reg_n_95_[23] ;
  wire \sum_reg_n_95_[24] ;
  wire \sum_reg_n_95_[27] ;
  wire \sum_reg_n_95_[28] ;
  wire \sum_reg_n_95_[29] ;
  wire \sum_reg_n_95_[32] ;
  wire \sum_reg_n_95_[33] ;
  wire \sum_reg_n_95_[34] ;
  wire \sum_reg_n_95_[37] ;
  wire \sum_reg_n_95_[38] ;
  wire \sum_reg_n_95_[39] ;
  wire \sum_reg_n_95_[3] ;
  wire \sum_reg_n_95_[42] ;
  wire \sum_reg_n_95_[4] ;
  wire \sum_reg_n_95_[7] ;
  wire \sum_reg_n_95_[8] ;
  wire \sum_reg_n_95_[9] ;
  wire \sum_reg_n_96_[0] ;
  wire \sum_reg_n_96_[12] ;
  wire \sum_reg_n_96_[13] ;
  wire \sum_reg_n_96_[14] ;
  wire \sum_reg_n_96_[17] ;
  wire \sum_reg_n_96_[18] ;
  wire \sum_reg_n_96_[19] ;
  wire \sum_reg_n_96_[20] ;
  wire \sum_reg_n_96_[21] ;
  wire \sum_reg_n_96_[22] ;
  wire \sum_reg_n_96_[23] ;
  wire \sum_reg_n_96_[24] ;
  wire \sum_reg_n_96_[27] ;
  wire \sum_reg_n_96_[28] ;
  wire \sum_reg_n_96_[29] ;
  wire \sum_reg_n_96_[32] ;
  wire \sum_reg_n_96_[33] ;
  wire \sum_reg_n_96_[34] ;
  wire \sum_reg_n_96_[37] ;
  wire \sum_reg_n_96_[38] ;
  wire \sum_reg_n_96_[39] ;
  wire \sum_reg_n_96_[3] ;
  wire \sum_reg_n_96_[42] ;
  wire \sum_reg_n_96_[4] ;
  wire \sum_reg_n_96_[7] ;
  wire \sum_reg_n_96_[8] ;
  wire \sum_reg_n_96_[9] ;
  wire \sum_reg_n_97_[0] ;
  wire \sum_reg_n_97_[12] ;
  wire \sum_reg_n_97_[13] ;
  wire \sum_reg_n_97_[14] ;
  wire \sum_reg_n_97_[17] ;
  wire \sum_reg_n_97_[18] ;
  wire \sum_reg_n_97_[19] ;
  wire \sum_reg_n_97_[20] ;
  wire \sum_reg_n_97_[21] ;
  wire \sum_reg_n_97_[22] ;
  wire \sum_reg_n_97_[23] ;
  wire \sum_reg_n_97_[24] ;
  wire \sum_reg_n_97_[27] ;
  wire \sum_reg_n_97_[28] ;
  wire \sum_reg_n_97_[29] ;
  wire \sum_reg_n_97_[32] ;
  wire \sum_reg_n_97_[33] ;
  wire \sum_reg_n_97_[34] ;
  wire \sum_reg_n_97_[37] ;
  wire \sum_reg_n_97_[38] ;
  wire \sum_reg_n_97_[39] ;
  wire \sum_reg_n_97_[3] ;
  wire \sum_reg_n_97_[42] ;
  wire \sum_reg_n_97_[4] ;
  wire \sum_reg_n_97_[7] ;
  wire \sum_reg_n_97_[8] ;
  wire \sum_reg_n_97_[9] ;
  wire \sum_reg_n_98_[0] ;
  wire \sum_reg_n_98_[12] ;
  wire \sum_reg_n_98_[13] ;
  wire \sum_reg_n_98_[14] ;
  wire \sum_reg_n_98_[17] ;
  wire \sum_reg_n_98_[18] ;
  wire \sum_reg_n_98_[19] ;
  wire \sum_reg_n_98_[20] ;
  wire \sum_reg_n_98_[21] ;
  wire \sum_reg_n_98_[22] ;
  wire \sum_reg_n_98_[23] ;
  wire \sum_reg_n_98_[24] ;
  wire \sum_reg_n_98_[27] ;
  wire \sum_reg_n_98_[28] ;
  wire \sum_reg_n_98_[29] ;
  wire \sum_reg_n_98_[32] ;
  wire \sum_reg_n_98_[33] ;
  wire \sum_reg_n_98_[34] ;
  wire \sum_reg_n_98_[37] ;
  wire \sum_reg_n_98_[38] ;
  wire \sum_reg_n_98_[39] ;
  wire \sum_reg_n_98_[3] ;
  wire \sum_reg_n_98_[42] ;
  wire \sum_reg_n_98_[4] ;
  wire \sum_reg_n_98_[7] ;
  wire \sum_reg_n_98_[8] ;
  wire \sum_reg_n_98_[9] ;
  wire \sum_reg_n_99_[0] ;
  wire \sum_reg_n_99_[12] ;
  wire \sum_reg_n_99_[13] ;
  wire \sum_reg_n_99_[14] ;
  wire \sum_reg_n_99_[17] ;
  wire \sum_reg_n_99_[18] ;
  wire \sum_reg_n_99_[19] ;
  wire \sum_reg_n_99_[20] ;
  wire \sum_reg_n_99_[21] ;
  wire \sum_reg_n_99_[22] ;
  wire \sum_reg_n_99_[23] ;
  wire \sum_reg_n_99_[24] ;
  wire \sum_reg_n_99_[27] ;
  wire \sum_reg_n_99_[28] ;
  wire \sum_reg_n_99_[29] ;
  wire \sum_reg_n_99_[32] ;
  wire \sum_reg_n_99_[33] ;
  wire \sum_reg_n_99_[34] ;
  wire \sum_reg_n_99_[37] ;
  wire \sum_reg_n_99_[38] ;
  wire \sum_reg_n_99_[39] ;
  wire \sum_reg_n_99_[3] ;
  wire \sum_reg_n_99_[42] ;
  wire \sum_reg_n_99_[4] ;
  wire \sum_reg_n_99_[7] ;
  wire \sum_reg_n_99_[8] ;
  wire \sum_reg_n_99_[9] ;
  wire [0:0]NLW_p_169_out__5_carry_O_UNCONNECTED;
  wire [3:1]NLW_p_169_out__5_carry__3_CO_UNCONNECTED;
  wire [3:2]NLW_p_169_out__5_carry__3_O_UNCONNECTED;
  wire [3:3]NLW_p_169_out_carry_CO_UNCONNECTED;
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
  wire [47:0]\NLW_sum_reg[10]_P_UNCONNECTED ;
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
  wire [47:0]\NLW_sum_reg[12]_PCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[13]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[13]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[13]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[13]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[13]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[13]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[13]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[13]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[13]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[13]_P_UNCONNECTED ;
  wire \NLW_sum_reg[14]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[14]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[14]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[14]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[14]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[14]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[14]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[14]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[14]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[14]_P_UNCONNECTED ;
  wire \NLW_sum_reg[15]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[15]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[15]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[15]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[15]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[15]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[15]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[15]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[15]_CARRYOUT_UNCONNECTED ;
  wire [47:0]\NLW_sum_reg[15]_P_UNCONNECTED ;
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
  wire [47:0]\NLW_sum_reg[17]_PCOUT_UNCONNECTED ;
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
  wire [47:32]\NLW_sum_reg[28]_P_UNCONNECTED ;
  wire \NLW_sum_reg[29]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[29]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[29]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[29]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[29]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[29]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[29]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[29]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[29]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[29]_P_UNCONNECTED ;
  wire [3:2]\NLW_sum_reg[2][31]_i_1_CO_UNCONNECTED ;
  wire [3:3]\NLW_sum_reg[2][31]_i_1_O_UNCONNECTED ;
  wire \NLW_sum_reg[30]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[30]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[30]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[30]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[30]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[30]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[30]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[30]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[30]_CARRYOUT_UNCONNECTED ;
  wire [47:0]\NLW_sum_reg[30]_P_UNCONNECTED ;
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
  wire [47:0]\NLW_sum_reg[32]_PCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[33]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[33]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[33]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[33]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[33]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[33]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[33]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[33]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[33]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[33]_P_UNCONNECTED ;
  wire \NLW_sum_reg[34]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[34]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[34]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[34]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[34]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[34]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[34]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[34]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[34]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[34]_P_UNCONNECTED ;
  wire \NLW_sum_reg[35]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[35]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[35]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[35]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[35]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[35]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[35]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[35]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[35]_CARRYOUT_UNCONNECTED ;
  wire [47:0]\NLW_sum_reg[35]_P_UNCONNECTED ;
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
  wire [47:0]\NLW_sum_reg[37]_PCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[38]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[38]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[38]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[38]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[38]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[38]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[38]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[38]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[38]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[38]_P_UNCONNECTED ;
  wire \NLW_sum_reg[39]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[39]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[39]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[39]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[39]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[39]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[39]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[39]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[39]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[39]_P_UNCONNECTED ;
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
  wire \NLW_sum_reg[40]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[40]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[40]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[40]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[40]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[40]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[40]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[40]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[40]_CARRYOUT_UNCONNECTED ;
  wire [47:0]\NLW_sum_reg[40]_P_UNCONNECTED ;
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
  wire [47:0]\NLW_sum_reg[42]_PCOUT_UNCONNECTED ;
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
  wire [47:0]\NLW_sum_reg[7]_PCOUT_UNCONNECTED ;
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
  wire \NLW_sum_reg[9]_CARRYCASCOUT_UNCONNECTED ;
  wire \NLW_sum_reg[9]_MULTSIGNOUT_UNCONNECTED ;
  wire \NLW_sum_reg[9]_OVERFLOW_UNCONNECTED ;
  wire \NLW_sum_reg[9]_PATTERNBDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[9]_PATTERNDETECT_UNCONNECTED ;
  wire \NLW_sum_reg[9]_UNDERFLOW_UNCONNECTED ;
  wire [29:0]\NLW_sum_reg[9]_ACOUT_UNCONNECTED ;
  wire [17:0]\NLW_sum_reg[9]_BCOUT_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[9]_CARRYOUT_UNCONNECTED ;
  wire [47:32]\NLW_sum_reg[9]_P_UNCONNECTED ;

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
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 p_169_out__5_carry
       (.CI(1'b0),
        .CO({p_169_out__5_carry_n_0,p_169_out__5_carry_n_1,p_169_out__5_carry_n_2,p_169_out__5_carry_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,p_169_out__5_carry_i_1_n_0,1'b0}),
        .O({p_169_out[7:5],NLW_p_169_out__5_carry_O_UNCONNECTED[0]}),
        .S({p_169_out__5_carry_i_2_n_0,p_169_out__5_carry_i_3_n_0,data_in[0],1'b0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 p_169_out__5_carry__0
       (.CI(p_169_out__5_carry_n_0),
        .CO({p_169_out__5_carry__0_n_0,p_169_out__5_carry__0_n_1,p_169_out__5_carry__0_n_2,p_169_out__5_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(p_169_out[11:8]),
        .S({p_169_out__5_carry__0_i_1_n_0,p_169_out__5_carry__0_i_2_n_0,p_169_out__5_carry__0_i_3_n_0,p_169_out__5_carry__0_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    p_169_out__5_carry__0_i_1
       (.I0(data_in[6]),
        .O(p_169_out__5_carry__0_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_169_out__5_carry__0_i_2
       (.I0(data_in[5]),
        .O(p_169_out__5_carry__0_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_169_out__5_carry__0_i_3
       (.I0(data_in[4]),
        .O(p_169_out__5_carry__0_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_169_out__5_carry__0_i_4
       (.I0(data_in[3]),
        .O(p_169_out__5_carry__0_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 p_169_out__5_carry__1
       (.CI(p_169_out__5_carry__0_n_0),
        .CO({p_169_out__5_carry__1_n_0,p_169_out__5_carry__1_n_1,p_169_out__5_carry__1_n_2,p_169_out__5_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(p_169_out[15:12]),
        .S({p_169_out__5_carry__1_i_1_n_0,p_169_out__5_carry__1_i_2_n_0,p_169_out__5_carry__1_i_3_n_0,p_169_out__5_carry__1_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    p_169_out__5_carry__1_i_1
       (.I0(data_in[10]),
        .O(p_169_out__5_carry__1_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_169_out__5_carry__1_i_2
       (.I0(data_in[9]),
        .O(p_169_out__5_carry__1_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_169_out__5_carry__1_i_3
       (.I0(data_in[8]),
        .O(p_169_out__5_carry__1_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_169_out__5_carry__1_i_4
       (.I0(data_in[7]),
        .O(p_169_out__5_carry__1_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 p_169_out__5_carry__2
       (.CI(p_169_out__5_carry__1_n_0),
        .CO({p_169_out__5_carry__2_n_0,p_169_out__5_carry__2_n_1,p_169_out__5_carry__2_n_2,p_169_out__5_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,p_169_out_carry_n_7,1'b0,1'b0}),
        .O(p_169_out[19:16]),
        .S({p_169_out_carry_n_6,p_169_out__5_carry__2_i_1_n_0,p_169_out__5_carry__2_i_2_n_0,p_169_out__5_carry__2_i_3_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    p_169_out__5_carry__2_i_1
       (.I0(p_169_out_carry_n_7),
        .O(p_169_out__5_carry__2_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_169_out__5_carry__2_i_2
       (.I0(data_in[12]),
        .O(p_169_out__5_carry__2_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_169_out__5_carry__2_i_3
       (.I0(data_in[11]),
        .O(p_169_out__5_carry__2_i_3_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 p_169_out__5_carry__3
       (.CI(p_169_out__5_carry__2_n_0),
        .CO({NLW_p_169_out__5_carry__3_CO_UNCONNECTED[3:1],p_169_out__5_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_p_169_out__5_carry__3_O_UNCONNECTED[3:2],p_169_out[21:20]}),
        .S({1'b0,1'b0,p_169_out_carry_n_4,p_169_out_carry_n_5}));
  LUT1 #(
    .INIT(2'h1)) 
    p_169_out__5_carry_i_1
       (.I0(data_in[0]),
        .O(p_169_out__5_carry_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_169_out__5_carry_i_2
       (.I0(data_in[2]),
        .O(p_169_out__5_carry_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_169_out__5_carry_i_3
       (.I0(data_in[1]),
        .O(p_169_out__5_carry_i_3_n_0));
  CARRY4 p_169_out_carry
       (.CI(1'b0),
        .CO({NLW_p_169_out_carry_CO_UNCONNECTED[3],p_169_out_carry_n_1,p_169_out_carry_n_2,p_169_out_carry_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b1,1'b1}),
        .O({p_169_out_carry_n_4,p_169_out_carry_n_5,p_169_out_carry_n_6,p_169_out_carry_n_7}),
        .S({1'b1,data_in[15:13]}));
  LUT2 #(
    .INIT(4'h2)) 
    \samples[2][21]_i_1 
       (.I0(din_rdy),
        .I1(din_rdy_d),
        .O(din_rdy_posedge));
  FDRE \samples_reg[2][10] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_169_out[10]),
        .Q(\samples_reg[2] [10]),
        .R(RSTM));
  FDRE \samples_reg[2][11] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_169_out[11]),
        .Q(\samples_reg[2] [11]),
        .R(RSTM));
  FDRE \samples_reg[2][12] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_169_out[12]),
        .Q(\samples_reg[2] [12]),
        .R(RSTM));
  FDRE \samples_reg[2][13] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_169_out[13]),
        .Q(\samples_reg[2] [13]),
        .R(RSTM));
  FDRE \samples_reg[2][14] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_169_out[14]),
        .Q(\samples_reg[2] [14]),
        .R(RSTM));
  FDRE \samples_reg[2][15] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_169_out[15]),
        .Q(\samples_reg[2] [15]),
        .R(RSTM));
  FDRE \samples_reg[2][16] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_169_out[16]),
        .Q(\samples_reg[2] [16]),
        .R(RSTM));
  FDRE \samples_reg[2][17] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_169_out[17]),
        .Q(\samples_reg[2] [17]),
        .R(RSTM));
  FDRE \samples_reg[2][18] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_169_out[18]),
        .Q(\samples_reg[2] [18]),
        .R(RSTM));
  FDRE \samples_reg[2][19] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_169_out[19]),
        .Q(\samples_reg[2] [19]),
        .R(RSTM));
  FDRE \samples_reg[2][20] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_169_out[20]),
        .Q(\samples_reg[2] [20]),
        .R(RSTM));
  FDRE \samples_reg[2][21] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_169_out[21]),
        .Q(\samples_reg[2] [21]),
        .R(RSTM));
  FDRE \samples_reg[2][5] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_169_out[5]),
        .Q(\samples_reg[2] [5]),
        .R(RSTM));
  FDRE \samples_reg[2][6] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_169_out[6]),
        .Q(\samples_reg[2] [6]),
        .R(RSTM));
  FDRE \samples_reg[2][7] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_169_out[7]),
        .Q(\samples_reg[2] [7]),
        .R(RSTM));
  FDRE \samples_reg[2][8] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_169_out[8]),
        .Q(\samples_reg[2] [8]),
        .R(RSTM));
  FDRE \samples_reg[2][9] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_169_out[9]),
        .Q(\samples_reg[2] [9]),
        .R(RSTM));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[2][12]_i_2 
       (.I0(\samples_reg[2] [12]),
        .I1(\sum_reg_n_93_[3] ),
        .O(\sum[2][12]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[2][12]_i_3 
       (.I0(\samples_reg[2] [11]),
        .I1(\sum_reg_n_94_[3] ),
        .O(\sum[2][12]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[2][12]_i_4 
       (.I0(\samples_reg[2] [10]),
        .I1(\sum_reg_n_95_[3] ),
        .O(\sum[2][12]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[2][12]_i_5 
       (.I0(\samples_reg[2] [9]),
        .I1(\sum_reg_n_96_[3] ),
        .O(\sum[2][12]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[2][16]_i_2 
       (.I0(\samples_reg[2] [16]),
        .I1(\sum_reg_n_89_[3] ),
        .O(\sum[2][16]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[2][16]_i_3 
       (.I0(\samples_reg[2] [15]),
        .I1(\sum_reg_n_90_[3] ),
        .O(\sum[2][16]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[2][16]_i_4 
       (.I0(\samples_reg[2] [14]),
        .I1(\sum_reg_n_91_[3] ),
        .O(\sum[2][16]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[2][16]_i_5 
       (.I0(\samples_reg[2] [13]),
        .I1(\sum_reg_n_92_[3] ),
        .O(\sum[2][16]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[2][20]_i_2 
       (.I0(\samples_reg[2] [20]),
        .I1(\sum_reg_n_85_[3] ),
        .O(\sum[2][20]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[2][20]_i_3 
       (.I0(\samples_reg[2] [19]),
        .I1(\sum_reg_n_86_[3] ),
        .O(\sum[2][20]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[2][20]_i_4 
       (.I0(\samples_reg[2] [18]),
        .I1(\sum_reg_n_87_[3] ),
        .O(\sum[2][20]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[2][20]_i_5 
       (.I0(\samples_reg[2] [17]),
        .I1(\sum_reg_n_88_[3] ),
        .O(\sum[2][20]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \sum[2][24]_i_2 
       (.I0(\sum_reg_n_84_[3] ),
        .O(\sum[2][24]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum[2][24]_i_3 
       (.I0(\sum_reg_n_82_[3] ),
        .I1(\sum_reg_n_81_[3] ),
        .O(\sum[2][24]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum[2][24]_i_4 
       (.I0(\sum_reg_n_83_[3] ),
        .I1(\sum_reg_n_82_[3] ),
        .O(\sum[2][24]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum[2][24]_i_5 
       (.I0(\sum_reg_n_84_[3] ),
        .I1(\sum_reg_n_83_[3] ),
        .O(\sum[2][24]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[2][24]_i_6 
       (.I0(\sum_reg_n_84_[3] ),
        .I1(\samples_reg[2] [21]),
        .O(\sum[2][24]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum[2][28]_i_2 
       (.I0(\sum_reg_n_78_[3] ),
        .I1(\sum_reg_n_77_[3] ),
        .O(\sum[2][28]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum[2][28]_i_3 
       (.I0(\sum_reg_n_79_[3] ),
        .I1(\sum_reg_n_78_[3] ),
        .O(\sum[2][28]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum[2][28]_i_4 
       (.I0(\sum_reg_n_80_[3] ),
        .I1(\sum_reg_n_79_[3] ),
        .O(\sum[2][28]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum[2][28]_i_5 
       (.I0(\sum_reg_n_81_[3] ),
        .I1(\sum_reg_n_80_[3] ),
        .O(\sum[2][28]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum[2][31]_i_2 
       (.I0(\sum_reg_n_75_[3] ),
        .I1(\sum_reg_n_74_[3] ),
        .O(\sum[2][31]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum[2][31]_i_3 
       (.I0(\sum_reg_n_76_[3] ),
        .I1(\sum_reg_n_75_[3] ),
        .O(\sum[2][31]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum[2][31]_i_4 
       (.I0(\sum_reg_n_77_[3] ),
        .I1(\sum_reg_n_76_[3] ),
        .O(\sum[2][31]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[2][8]_i_2 
       (.I0(\samples_reg[2] [8]),
        .I1(\sum_reg_n_97_[3] ),
        .O(\sum[2][8]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[2][8]_i_3 
       (.I0(\samples_reg[2] [7]),
        .I1(\sum_reg_n_98_[3] ),
        .O(\sum[2][8]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[2][8]_i_4 
       (.I0(\samples_reg[2] [6]),
        .I1(\sum_reg_n_99_[3] ),
        .O(\sum[2][8]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[2][8]_i_5 
       (.I0(\samples_reg[2] [5]),
        .I1(\sum_reg_n_100_[3] ),
        .O(\sum[2][8]_i_5_n_0 ));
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
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b1,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[0]_BCOUT_UNCONNECTED [17:0]),
        .C({\sum_reg[2] [31],\sum_reg[2] [31],\sum_reg[2] [31],\sum_reg[2] [31],\sum_reg[2] [31],\sum_reg[2] [31],\sum_reg[2] [31],\sum_reg[2] [31],\sum_reg[2] [31],\sum_reg[2] [31],\sum_reg[2] [31],\sum_reg[2] [31],\sum_reg[2] [31],\sum_reg[2] [31],\sum_reg[2] [31],\sum_reg[2] [31],\sum_reg[2] }),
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
        .MULTSIGNOUT(\NLW_sum_reg[0]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[0]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[0]_P_UNCONNECTED [47:32],\sum_reg_n_74_[0] ,\sum_reg_n_75_[0] ,\sum_reg_n_76_[0] ,\sum_reg_n_77_[0] ,\sum_reg_n_78_[0] ,\sum_reg_n_79_[0] ,\sum_reg_n_80_[0] ,\sum_reg_n_81_[0] ,\sum_reg_n_82_[0] ,\sum_reg_n_83_[0] ,\sum_reg_n_84_[0] ,\sum_reg_n_85_[0] ,\sum_reg_n_86_[0] ,\sum_reg_n_87_[0] ,\sum_reg_n_88_[0] ,\sum_reg_n_89_[0] ,\sum_reg_n_90_[0] ,\sum_reg_n_91_[0] ,\sum_reg_n_92_[0] ,\sum_reg_n_93_[0] ,\sum_reg_n_94_[0] ,\sum_reg_n_95_[0] ,\sum_reg_n_96_[0] ,\sum_reg_n_97_[0] ,\sum_reg_n_98_[0] ,\sum_reg_n_99_[0] ,\sum_reg_n_100_[0] ,\sum_reg_n_101_[0] ,\sum_reg_n_102_[0] ,\sum_reg_n_103_[0] ,\sum_reg_n_104_[0] ,\sum_reg_n_105_[0] }),
        .PATTERNBDETECT(\NLW_sum_reg[0]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[0]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(\NLW_sum_reg[0]_PCOUT_UNCONNECTED [47:0]),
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
        .UNDERFLOW(\NLW_sum_reg[0]_UNDERFLOW_UNCONNECTED ));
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
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[10]_BCOUT_UNCONNECTED [17:0]),
        .C({\sum_reg_n_74_[12] ,\sum_reg_n_74_[12] ,\sum_reg_n_74_[12] ,\sum_reg_n_74_[12] ,\sum_reg_n_74_[12] ,\sum_reg_n_74_[12] ,\sum_reg_n_74_[12] ,\sum_reg_n_74_[12] ,\sum_reg_n_74_[12] ,\sum_reg_n_74_[12] ,\sum_reg_n_74_[12] ,\sum_reg_n_74_[12] ,\sum_reg_n_74_[12] ,\sum_reg_n_74_[12] ,\sum_reg_n_74_[12] ,\sum_reg_n_74_[12] ,\sum_reg_n_74_[12] ,\sum_reg_n_75_[12] ,\sum_reg_n_76_[12] ,\sum_reg_n_77_[12] ,\sum_reg_n_78_[12] ,\sum_reg_n_79_[12] ,\sum_reg_n_80_[12] ,\sum_reg_n_81_[12] ,\sum_reg_n_82_[12] ,\sum_reg_n_83_[12] ,\sum_reg_n_84_[12] ,\sum_reg_n_85_[12] ,\sum_reg_n_86_[12] ,\sum_reg_n_87_[12] ,\sum_reg_n_88_[12] ,\sum_reg_n_89_[12] ,\sum_reg_n_90_[12] ,\sum_reg_n_91_[12] ,\sum_reg_n_92_[12] ,\sum_reg_n_93_[12] ,\sum_reg_n_94_[12] ,\sum_reg_n_95_[12] ,\sum_reg_n_96_[12] ,\sum_reg_n_97_[12] ,\sum_reg_n_98_[12] ,\sum_reg_n_99_[12] ,\sum_reg_n_100_[12] ,\sum_reg_n_101_[12] ,\sum_reg_n_102_[12] ,\sum_reg_n_103_[12] ,\sum_reg_n_104_[12] ,\sum_reg_n_105_[12] }),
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
        .MULTSIGNOUT(\NLW_sum_reg[10]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[10]_OVERFLOW_UNCONNECTED ),
        .P(\NLW_sum_reg[10]_P_UNCONNECTED [47:0]),
        .PATTERNBDETECT(\NLW_sum_reg[10]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[10]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT({\sum_reg_n_106_[10] ,\sum_reg_n_107_[10] ,\sum_reg_n_108_[10] ,\sum_reg_n_109_[10] ,\sum_reg_n_110_[10] ,\sum_reg_n_111_[10] ,\sum_reg_n_112_[10] ,\sum_reg_n_113_[10] ,\sum_reg_n_114_[10] ,\sum_reg_n_115_[10] ,\sum_reg_n_116_[10] ,\sum_reg_n_117_[10] ,\sum_reg_n_118_[10] ,\sum_reg_n_119_[10] ,\sum_reg_n_120_[10] ,\sum_reg_n_121_[10] ,\sum_reg_n_122_[10] ,\sum_reg_n_123_[10] ,\sum_reg_n_124_[10] ,\sum_reg_n_125_[10] ,\sum_reg_n_126_[10] ,\sum_reg_n_127_[10] ,\sum_reg_n_128_[10] ,\sum_reg_n_129_[10] ,\sum_reg_n_130_[10] ,\sum_reg_n_131_[10] ,\sum_reg_n_132_[10] ,\sum_reg_n_133_[10] ,\sum_reg_n_134_[10] ,\sum_reg_n_135_[10] ,\sum_reg_n_136_[10] ,\sum_reg_n_137_[10] ,\sum_reg_n_138_[10] ,\sum_reg_n_139_[10] ,\sum_reg_n_140_[10] ,\sum_reg_n_141_[10] ,\sum_reg_n_142_[10] ,\sum_reg_n_143_[10] ,\sum_reg_n_144_[10] ,\sum_reg_n_145_[10] ,\sum_reg_n_146_[10] ,\sum_reg_n_147_[10] ,\sum_reg_n_148_[10] ,\sum_reg_n_149_[10] ,\sum_reg_n_150_[10] ,\sum_reg_n_151_[10] ,\sum_reg_n_152_[10] ,\sum_reg_n_153_[10] }),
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
        .UNDERFLOW(\NLW_sum_reg[10]_UNDERFLOW_UNCONNECTED ));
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
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b0,1'b1,1'b0}),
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
        .PCOUT(\NLW_sum_reg[12]_PCOUT_UNCONNECTED [47:0]),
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
    \sum_reg[13] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[13]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[13]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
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
        .MULTSIGNOUT(\NLW_sum_reg[13]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[13]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[13]_P_UNCONNECTED [47:32],\sum_reg_n_74_[13] ,\sum_reg_n_75_[13] ,\sum_reg_n_76_[13] ,\sum_reg_n_77_[13] ,\sum_reg_n_78_[13] ,\sum_reg_n_79_[13] ,\sum_reg_n_80_[13] ,\sum_reg_n_81_[13] ,\sum_reg_n_82_[13] ,\sum_reg_n_83_[13] ,\sum_reg_n_84_[13] ,\sum_reg_n_85_[13] ,\sum_reg_n_86_[13] ,\sum_reg_n_87_[13] ,\sum_reg_n_88_[13] ,\sum_reg_n_89_[13] ,\sum_reg_n_90_[13] ,\sum_reg_n_91_[13] ,\sum_reg_n_92_[13] ,\sum_reg_n_93_[13] ,\sum_reg_n_94_[13] ,\sum_reg_n_95_[13] ,\sum_reg_n_96_[13] ,\sum_reg_n_97_[13] ,\sum_reg_n_98_[13] ,\sum_reg_n_99_[13] ,\sum_reg_n_100_[13] ,\sum_reg_n_101_[13] ,\sum_reg_n_102_[13] ,\sum_reg_n_103_[13] ,\sum_reg_n_104_[13] ,\sum_reg_n_105_[13] }),
        .PATTERNBDETECT(\NLW_sum_reg[13]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[13]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[14] ,\sum_reg_n_107_[14] ,\sum_reg_n_108_[14] ,\sum_reg_n_109_[14] ,\sum_reg_n_110_[14] ,\sum_reg_n_111_[14] ,\sum_reg_n_112_[14] ,\sum_reg_n_113_[14] ,\sum_reg_n_114_[14] ,\sum_reg_n_115_[14] ,\sum_reg_n_116_[14] ,\sum_reg_n_117_[14] ,\sum_reg_n_118_[14] ,\sum_reg_n_119_[14] ,\sum_reg_n_120_[14] ,\sum_reg_n_121_[14] ,\sum_reg_n_122_[14] ,\sum_reg_n_123_[14] ,\sum_reg_n_124_[14] ,\sum_reg_n_125_[14] ,\sum_reg_n_126_[14] ,\sum_reg_n_127_[14] ,\sum_reg_n_128_[14] ,\sum_reg_n_129_[14] ,\sum_reg_n_130_[14] ,\sum_reg_n_131_[14] ,\sum_reg_n_132_[14] ,\sum_reg_n_133_[14] ,\sum_reg_n_134_[14] ,\sum_reg_n_135_[14] ,\sum_reg_n_136_[14] ,\sum_reg_n_137_[14] ,\sum_reg_n_138_[14] ,\sum_reg_n_139_[14] ,\sum_reg_n_140_[14] ,\sum_reg_n_141_[14] ,\sum_reg_n_142_[14] ,\sum_reg_n_143_[14] ,\sum_reg_n_144_[14] ,\sum_reg_n_145_[14] ,\sum_reg_n_146_[14] ,\sum_reg_n_147_[14] ,\sum_reg_n_148_[14] ,\sum_reg_n_149_[14] ,\sum_reg_n_150_[14] ,\sum_reg_n_151_[14] ,\sum_reg_n_152_[14] ,\sum_reg_n_153_[14] }),
        .PCOUT({\sum_reg_n_106_[13] ,\sum_reg_n_107_[13] ,\sum_reg_n_108_[13] ,\sum_reg_n_109_[13] ,\sum_reg_n_110_[13] ,\sum_reg_n_111_[13] ,\sum_reg_n_112_[13] ,\sum_reg_n_113_[13] ,\sum_reg_n_114_[13] ,\sum_reg_n_115_[13] ,\sum_reg_n_116_[13] ,\sum_reg_n_117_[13] ,\sum_reg_n_118_[13] ,\sum_reg_n_119_[13] ,\sum_reg_n_120_[13] ,\sum_reg_n_121_[13] ,\sum_reg_n_122_[13] ,\sum_reg_n_123_[13] ,\sum_reg_n_124_[13] ,\sum_reg_n_125_[13] ,\sum_reg_n_126_[13] ,\sum_reg_n_127_[13] ,\sum_reg_n_128_[13] ,\sum_reg_n_129_[13] ,\sum_reg_n_130_[13] ,\sum_reg_n_131_[13] ,\sum_reg_n_132_[13] ,\sum_reg_n_133_[13] ,\sum_reg_n_134_[13] ,\sum_reg_n_135_[13] ,\sum_reg_n_136_[13] ,\sum_reg_n_137_[13] ,\sum_reg_n_138_[13] ,\sum_reg_n_139_[13] ,\sum_reg_n_140_[13] ,\sum_reg_n_141_[13] ,\sum_reg_n_142_[13] ,\sum_reg_n_143_[13] ,\sum_reg_n_144_[13] ,\sum_reg_n_145_[13] ,\sum_reg_n_146_[13] ,\sum_reg_n_147_[13] ,\sum_reg_n_148_[13] ,\sum_reg_n_149_[13] ,\sum_reg_n_150_[13] ,\sum_reg_n_151_[13] ,\sum_reg_n_152_[13] ,\sum_reg_n_153_[13] }),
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
    \sum_reg[14] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[14]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[14]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[14]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[14]_CARRYOUT_UNCONNECTED [3:0]),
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
        .MULTSIGNOUT(\NLW_sum_reg[14]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[14]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[14]_P_UNCONNECTED [47:32],\sum_reg_n_74_[14] ,\sum_reg_n_75_[14] ,\sum_reg_n_76_[14] ,\sum_reg_n_77_[14] ,\sum_reg_n_78_[14] ,\sum_reg_n_79_[14] ,\sum_reg_n_80_[14] ,\sum_reg_n_81_[14] ,\sum_reg_n_82_[14] ,\sum_reg_n_83_[14] ,\sum_reg_n_84_[14] ,\sum_reg_n_85_[14] ,\sum_reg_n_86_[14] ,\sum_reg_n_87_[14] ,\sum_reg_n_88_[14] ,\sum_reg_n_89_[14] ,\sum_reg_n_90_[14] ,\sum_reg_n_91_[14] ,\sum_reg_n_92_[14] ,\sum_reg_n_93_[14] ,\sum_reg_n_94_[14] ,\sum_reg_n_95_[14] ,\sum_reg_n_96_[14] ,\sum_reg_n_97_[14] ,\sum_reg_n_98_[14] ,\sum_reg_n_99_[14] ,\sum_reg_n_100_[14] ,\sum_reg_n_101_[14] ,\sum_reg_n_102_[14] ,\sum_reg_n_103_[14] ,\sum_reg_n_104_[14] ,\sum_reg_n_105_[14] }),
        .PATTERNBDETECT(\NLW_sum_reg[14]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[14]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[15] ,\sum_reg_n_107_[15] ,\sum_reg_n_108_[15] ,\sum_reg_n_109_[15] ,\sum_reg_n_110_[15] ,\sum_reg_n_111_[15] ,\sum_reg_n_112_[15] ,\sum_reg_n_113_[15] ,\sum_reg_n_114_[15] ,\sum_reg_n_115_[15] ,\sum_reg_n_116_[15] ,\sum_reg_n_117_[15] ,\sum_reg_n_118_[15] ,\sum_reg_n_119_[15] ,\sum_reg_n_120_[15] ,\sum_reg_n_121_[15] ,\sum_reg_n_122_[15] ,\sum_reg_n_123_[15] ,\sum_reg_n_124_[15] ,\sum_reg_n_125_[15] ,\sum_reg_n_126_[15] ,\sum_reg_n_127_[15] ,\sum_reg_n_128_[15] ,\sum_reg_n_129_[15] ,\sum_reg_n_130_[15] ,\sum_reg_n_131_[15] ,\sum_reg_n_132_[15] ,\sum_reg_n_133_[15] ,\sum_reg_n_134_[15] ,\sum_reg_n_135_[15] ,\sum_reg_n_136_[15] ,\sum_reg_n_137_[15] ,\sum_reg_n_138_[15] ,\sum_reg_n_139_[15] ,\sum_reg_n_140_[15] ,\sum_reg_n_141_[15] ,\sum_reg_n_142_[15] ,\sum_reg_n_143_[15] ,\sum_reg_n_144_[15] ,\sum_reg_n_145_[15] ,\sum_reg_n_146_[15] ,\sum_reg_n_147_[15] ,\sum_reg_n_148_[15] ,\sum_reg_n_149_[15] ,\sum_reg_n_150_[15] ,\sum_reg_n_151_[15] ,\sum_reg_n_152_[15] ,\sum_reg_n_153_[15] }),
        .PCOUT({\sum_reg_n_106_[14] ,\sum_reg_n_107_[14] ,\sum_reg_n_108_[14] ,\sum_reg_n_109_[14] ,\sum_reg_n_110_[14] ,\sum_reg_n_111_[14] ,\sum_reg_n_112_[14] ,\sum_reg_n_113_[14] ,\sum_reg_n_114_[14] ,\sum_reg_n_115_[14] ,\sum_reg_n_116_[14] ,\sum_reg_n_117_[14] ,\sum_reg_n_118_[14] ,\sum_reg_n_119_[14] ,\sum_reg_n_120_[14] ,\sum_reg_n_121_[14] ,\sum_reg_n_122_[14] ,\sum_reg_n_123_[14] ,\sum_reg_n_124_[14] ,\sum_reg_n_125_[14] ,\sum_reg_n_126_[14] ,\sum_reg_n_127_[14] ,\sum_reg_n_128_[14] ,\sum_reg_n_129_[14] ,\sum_reg_n_130_[14] ,\sum_reg_n_131_[14] ,\sum_reg_n_132_[14] ,\sum_reg_n_133_[14] ,\sum_reg_n_134_[14] ,\sum_reg_n_135_[14] ,\sum_reg_n_136_[14] ,\sum_reg_n_137_[14] ,\sum_reg_n_138_[14] ,\sum_reg_n_139_[14] ,\sum_reg_n_140_[14] ,\sum_reg_n_141_[14] ,\sum_reg_n_142_[14] ,\sum_reg_n_143_[14] ,\sum_reg_n_144_[14] ,\sum_reg_n_145_[14] ,\sum_reg_n_146_[14] ,\sum_reg_n_147_[14] ,\sum_reg_n_148_[14] ,\sum_reg_n_149_[14] ,\sum_reg_n_150_[14] ,\sum_reg_n_151_[14] ,\sum_reg_n_152_[14] ,\sum_reg_n_153_[14] }),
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
        .UNDERFLOW(\NLW_sum_reg[14]_UNDERFLOW_UNCONNECTED ));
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
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b0,1'b1,1'b0,1'b1,1'b1,1'b0,1'b0,1'b1,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[15]_BCOUT_UNCONNECTED [17:0]),
        .C({\sum_reg_n_74_[17] ,\sum_reg_n_74_[17] ,\sum_reg_n_74_[17] ,\sum_reg_n_74_[17] ,\sum_reg_n_74_[17] ,\sum_reg_n_74_[17] ,\sum_reg_n_74_[17] ,\sum_reg_n_74_[17] ,\sum_reg_n_74_[17] ,\sum_reg_n_74_[17] ,\sum_reg_n_74_[17] ,\sum_reg_n_74_[17] ,\sum_reg_n_74_[17] ,\sum_reg_n_74_[17] ,\sum_reg_n_74_[17] ,\sum_reg_n_74_[17] ,\sum_reg_n_74_[17] ,\sum_reg_n_75_[17] ,\sum_reg_n_76_[17] ,\sum_reg_n_77_[17] ,\sum_reg_n_78_[17] ,\sum_reg_n_79_[17] ,\sum_reg_n_80_[17] ,\sum_reg_n_81_[17] ,\sum_reg_n_82_[17] ,\sum_reg_n_83_[17] ,\sum_reg_n_84_[17] ,\sum_reg_n_85_[17] ,\sum_reg_n_86_[17] ,\sum_reg_n_87_[17] ,\sum_reg_n_88_[17] ,\sum_reg_n_89_[17] ,\sum_reg_n_90_[17] ,\sum_reg_n_91_[17] ,\sum_reg_n_92_[17] ,\sum_reg_n_93_[17] ,\sum_reg_n_94_[17] ,\sum_reg_n_95_[17] ,\sum_reg_n_96_[17] ,\sum_reg_n_97_[17] ,\sum_reg_n_98_[17] ,\sum_reg_n_99_[17] ,\sum_reg_n_100_[17] ,\sum_reg_n_101_[17] ,\sum_reg_n_102_[17] ,\sum_reg_n_103_[17] ,\sum_reg_n_104_[17] ,\sum_reg_n_105_[17] }),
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
        .MULTSIGNOUT(\NLW_sum_reg[15]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[15]_OVERFLOW_UNCONNECTED ),
        .P(\NLW_sum_reg[15]_P_UNCONNECTED [47:0]),
        .PATTERNBDETECT(\NLW_sum_reg[15]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[15]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT({\sum_reg_n_106_[15] ,\sum_reg_n_107_[15] ,\sum_reg_n_108_[15] ,\sum_reg_n_109_[15] ,\sum_reg_n_110_[15] ,\sum_reg_n_111_[15] ,\sum_reg_n_112_[15] ,\sum_reg_n_113_[15] ,\sum_reg_n_114_[15] ,\sum_reg_n_115_[15] ,\sum_reg_n_116_[15] ,\sum_reg_n_117_[15] ,\sum_reg_n_118_[15] ,\sum_reg_n_119_[15] ,\sum_reg_n_120_[15] ,\sum_reg_n_121_[15] ,\sum_reg_n_122_[15] ,\sum_reg_n_123_[15] ,\sum_reg_n_124_[15] ,\sum_reg_n_125_[15] ,\sum_reg_n_126_[15] ,\sum_reg_n_127_[15] ,\sum_reg_n_128_[15] ,\sum_reg_n_129_[15] ,\sum_reg_n_130_[15] ,\sum_reg_n_131_[15] ,\sum_reg_n_132_[15] ,\sum_reg_n_133_[15] ,\sum_reg_n_134_[15] ,\sum_reg_n_135_[15] ,\sum_reg_n_136_[15] ,\sum_reg_n_137_[15] ,\sum_reg_n_138_[15] ,\sum_reg_n_139_[15] ,\sum_reg_n_140_[15] ,\sum_reg_n_141_[15] ,\sum_reg_n_142_[15] ,\sum_reg_n_143_[15] ,\sum_reg_n_144_[15] ,\sum_reg_n_145_[15] ,\sum_reg_n_146_[15] ,\sum_reg_n_147_[15] ,\sum_reg_n_148_[15] ,\sum_reg_n_149_[15] ,\sum_reg_n_150_[15] ,\sum_reg_n_151_[15] ,\sum_reg_n_152_[15] ,\sum_reg_n_153_[15] }),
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
    \sum_reg[17] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[17]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b1,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0}),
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
        .PCOUT(\NLW_sum_reg[17]_PCOUT_UNCONNECTED [47:0]),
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
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b1,1'b0,1'b0,1'b0}),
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
        .CEM(\sum_reg[22]_i_1_n_0 ),
        .CEP(\sum_reg[22]_i_1_n_0 ),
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
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1}),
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
        .CEM(\sum_reg[22]_i_1_n_0 ),
        .CEP(\sum_reg[22]_i_1_n_0 ),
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
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1,1'b0,1'b1,1'b1}),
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
        .CEM(\sum_reg[22]_i_1_n_0 ),
        .CEP(\sum_reg[22]_i_1_n_0 ),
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
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b0,1'b0,1'b1,1'b0}),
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
        .CEM(\sum_reg[22]_i_1_n_0 ),
        .CEP(\sum_reg[22]_i_1_n_0 ),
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
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1,1'b0,1'b1,1'b1}),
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
        .CEM(\sum_reg[22]_i_1_n_0 ),
        .CEP(\sum_reg[22]_i_1_n_0 ),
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
  LUT2 #(
    .INIT(4'h2)) 
    \sum_reg[22]_i_1 
       (.I0(din_rdy),
        .I1(din_rdy_d),
        .O(\sum_reg[22]_i_1_n_0 ));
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
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1}),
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
        .CEM(\sum_reg[28]_i_1_n_0 ),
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
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b1,1'b0,1'b0,1'b0}),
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
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b1,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0}),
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
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b0,1'b1,1'b0,1'b1,1'b1,1'b0,1'b0,1'b1,1'b0}),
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
    \sum_reg[28] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[28]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[28]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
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
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[28]_i_1_n_0 ),
        .CEP(\sum_reg[33]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[28]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[28]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[28]_P_UNCONNECTED [47:32],\sum_reg_n_74_[28] ,\sum_reg_n_75_[28] ,\sum_reg_n_76_[28] ,\sum_reg_n_77_[28] ,\sum_reg_n_78_[28] ,\sum_reg_n_79_[28] ,\sum_reg_n_80_[28] ,\sum_reg_n_81_[28] ,\sum_reg_n_82_[28] ,\sum_reg_n_83_[28] ,\sum_reg_n_84_[28] ,\sum_reg_n_85_[28] ,\sum_reg_n_86_[28] ,\sum_reg_n_87_[28] ,\sum_reg_n_88_[28] ,\sum_reg_n_89_[28] ,\sum_reg_n_90_[28] ,\sum_reg_n_91_[28] ,\sum_reg_n_92_[28] ,\sum_reg_n_93_[28] ,\sum_reg_n_94_[28] ,\sum_reg_n_95_[28] ,\sum_reg_n_96_[28] ,\sum_reg_n_97_[28] ,\sum_reg_n_98_[28] ,\sum_reg_n_99_[28] ,\sum_reg_n_100_[28] ,\sum_reg_n_101_[28] ,\sum_reg_n_102_[28] ,\sum_reg_n_103_[28] ,\sum_reg_n_104_[28] ,\sum_reg_n_105_[28] }),
        .PATTERNBDETECT(\NLW_sum_reg[28]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[28]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[29] ,\sum_reg_n_107_[29] ,\sum_reg_n_108_[29] ,\sum_reg_n_109_[29] ,\sum_reg_n_110_[29] ,\sum_reg_n_111_[29] ,\sum_reg_n_112_[29] ,\sum_reg_n_113_[29] ,\sum_reg_n_114_[29] ,\sum_reg_n_115_[29] ,\sum_reg_n_116_[29] ,\sum_reg_n_117_[29] ,\sum_reg_n_118_[29] ,\sum_reg_n_119_[29] ,\sum_reg_n_120_[29] ,\sum_reg_n_121_[29] ,\sum_reg_n_122_[29] ,\sum_reg_n_123_[29] ,\sum_reg_n_124_[29] ,\sum_reg_n_125_[29] ,\sum_reg_n_126_[29] ,\sum_reg_n_127_[29] ,\sum_reg_n_128_[29] ,\sum_reg_n_129_[29] ,\sum_reg_n_130_[29] ,\sum_reg_n_131_[29] ,\sum_reg_n_132_[29] ,\sum_reg_n_133_[29] ,\sum_reg_n_134_[29] ,\sum_reg_n_135_[29] ,\sum_reg_n_136_[29] ,\sum_reg_n_137_[29] ,\sum_reg_n_138_[29] ,\sum_reg_n_139_[29] ,\sum_reg_n_140_[29] ,\sum_reg_n_141_[29] ,\sum_reg_n_142_[29] ,\sum_reg_n_143_[29] ,\sum_reg_n_144_[29] ,\sum_reg_n_145_[29] ,\sum_reg_n_146_[29] ,\sum_reg_n_147_[29] ,\sum_reg_n_148_[29] ,\sum_reg_n_149_[29] ,\sum_reg_n_150_[29] ,\sum_reg_n_151_[29] ,\sum_reg_n_152_[29] ,\sum_reg_n_153_[29] }),
        .PCOUT({\sum_reg_n_106_[28] ,\sum_reg_n_107_[28] ,\sum_reg_n_108_[28] ,\sum_reg_n_109_[28] ,\sum_reg_n_110_[28] ,\sum_reg_n_111_[28] ,\sum_reg_n_112_[28] ,\sum_reg_n_113_[28] ,\sum_reg_n_114_[28] ,\sum_reg_n_115_[28] ,\sum_reg_n_116_[28] ,\sum_reg_n_117_[28] ,\sum_reg_n_118_[28] ,\sum_reg_n_119_[28] ,\sum_reg_n_120_[28] ,\sum_reg_n_121_[28] ,\sum_reg_n_122_[28] ,\sum_reg_n_123_[28] ,\sum_reg_n_124_[28] ,\sum_reg_n_125_[28] ,\sum_reg_n_126_[28] ,\sum_reg_n_127_[28] ,\sum_reg_n_128_[28] ,\sum_reg_n_129_[28] ,\sum_reg_n_130_[28] ,\sum_reg_n_131_[28] ,\sum_reg_n_132_[28] ,\sum_reg_n_133_[28] ,\sum_reg_n_134_[28] ,\sum_reg_n_135_[28] ,\sum_reg_n_136_[28] ,\sum_reg_n_137_[28] ,\sum_reg_n_138_[28] ,\sum_reg_n_139_[28] ,\sum_reg_n_140_[28] ,\sum_reg_n_141_[28] ,\sum_reg_n_142_[28] ,\sum_reg_n_143_[28] ,\sum_reg_n_144_[28] ,\sum_reg_n_145_[28] ,\sum_reg_n_146_[28] ,\sum_reg_n_147_[28] ,\sum_reg_n_148_[28] ,\sum_reg_n_149_[28] ,\sum_reg_n_150_[28] ,\sum_reg_n_151_[28] ,\sum_reg_n_152_[28] ,\sum_reg_n_153_[28] }),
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
        .UNDERFLOW(\NLW_sum_reg[28]_UNDERFLOW_UNCONNECTED ));
  LUT2 #(
    .INIT(4'h2)) 
    \sum_reg[28]_i_1 
       (.I0(din_rdy),
        .I1(din_rdy_d),
        .O(\sum_reg[28]_i_1_n_0 ));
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
    \sum_reg[29] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[29]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[29]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[29]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[29]_CARRYOUT_UNCONNECTED [3:0]),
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
        .CEM(\sum_reg[33]_i_1_n_0 ),
        .CEP(\sum_reg[33]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[29]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[29]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[29]_P_UNCONNECTED [47:32],\sum_reg_n_74_[29] ,\sum_reg_n_75_[29] ,\sum_reg_n_76_[29] ,\sum_reg_n_77_[29] ,\sum_reg_n_78_[29] ,\sum_reg_n_79_[29] ,\sum_reg_n_80_[29] ,\sum_reg_n_81_[29] ,\sum_reg_n_82_[29] ,\sum_reg_n_83_[29] ,\sum_reg_n_84_[29] ,\sum_reg_n_85_[29] ,\sum_reg_n_86_[29] ,\sum_reg_n_87_[29] ,\sum_reg_n_88_[29] ,\sum_reg_n_89_[29] ,\sum_reg_n_90_[29] ,\sum_reg_n_91_[29] ,\sum_reg_n_92_[29] ,\sum_reg_n_93_[29] ,\sum_reg_n_94_[29] ,\sum_reg_n_95_[29] ,\sum_reg_n_96_[29] ,\sum_reg_n_97_[29] ,\sum_reg_n_98_[29] ,\sum_reg_n_99_[29] ,\sum_reg_n_100_[29] ,\sum_reg_n_101_[29] ,\sum_reg_n_102_[29] ,\sum_reg_n_103_[29] ,\sum_reg_n_104_[29] ,\sum_reg_n_105_[29] }),
        .PATTERNBDETECT(\NLW_sum_reg[29]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[29]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[30] ,\sum_reg_n_107_[30] ,\sum_reg_n_108_[30] ,\sum_reg_n_109_[30] ,\sum_reg_n_110_[30] ,\sum_reg_n_111_[30] ,\sum_reg_n_112_[30] ,\sum_reg_n_113_[30] ,\sum_reg_n_114_[30] ,\sum_reg_n_115_[30] ,\sum_reg_n_116_[30] ,\sum_reg_n_117_[30] ,\sum_reg_n_118_[30] ,\sum_reg_n_119_[30] ,\sum_reg_n_120_[30] ,\sum_reg_n_121_[30] ,\sum_reg_n_122_[30] ,\sum_reg_n_123_[30] ,\sum_reg_n_124_[30] ,\sum_reg_n_125_[30] ,\sum_reg_n_126_[30] ,\sum_reg_n_127_[30] ,\sum_reg_n_128_[30] ,\sum_reg_n_129_[30] ,\sum_reg_n_130_[30] ,\sum_reg_n_131_[30] ,\sum_reg_n_132_[30] ,\sum_reg_n_133_[30] ,\sum_reg_n_134_[30] ,\sum_reg_n_135_[30] ,\sum_reg_n_136_[30] ,\sum_reg_n_137_[30] ,\sum_reg_n_138_[30] ,\sum_reg_n_139_[30] ,\sum_reg_n_140_[30] ,\sum_reg_n_141_[30] ,\sum_reg_n_142_[30] ,\sum_reg_n_143_[30] ,\sum_reg_n_144_[30] ,\sum_reg_n_145_[30] ,\sum_reg_n_146_[30] ,\sum_reg_n_147_[30] ,\sum_reg_n_148_[30] ,\sum_reg_n_149_[30] ,\sum_reg_n_150_[30] ,\sum_reg_n_151_[30] ,\sum_reg_n_152_[30] ,\sum_reg_n_153_[30] }),
        .PCOUT({\sum_reg_n_106_[29] ,\sum_reg_n_107_[29] ,\sum_reg_n_108_[29] ,\sum_reg_n_109_[29] ,\sum_reg_n_110_[29] ,\sum_reg_n_111_[29] ,\sum_reg_n_112_[29] ,\sum_reg_n_113_[29] ,\sum_reg_n_114_[29] ,\sum_reg_n_115_[29] ,\sum_reg_n_116_[29] ,\sum_reg_n_117_[29] ,\sum_reg_n_118_[29] ,\sum_reg_n_119_[29] ,\sum_reg_n_120_[29] ,\sum_reg_n_121_[29] ,\sum_reg_n_122_[29] ,\sum_reg_n_123_[29] ,\sum_reg_n_124_[29] ,\sum_reg_n_125_[29] ,\sum_reg_n_126_[29] ,\sum_reg_n_127_[29] ,\sum_reg_n_128_[29] ,\sum_reg_n_129_[29] ,\sum_reg_n_130_[29] ,\sum_reg_n_131_[29] ,\sum_reg_n_132_[29] ,\sum_reg_n_133_[29] ,\sum_reg_n_134_[29] ,\sum_reg_n_135_[29] ,\sum_reg_n_136_[29] ,\sum_reg_n_137_[29] ,\sum_reg_n_138_[29] ,\sum_reg_n_139_[29] ,\sum_reg_n_140_[29] ,\sum_reg_n_141_[29] ,\sum_reg_n_142_[29] ,\sum_reg_n_143_[29] ,\sum_reg_n_144_[29] ,\sum_reg_n_145_[29] ,\sum_reg_n_146_[29] ,\sum_reg_n_147_[29] ,\sum_reg_n_148_[29] ,\sum_reg_n_149_[29] ,\sum_reg_n_150_[29] ,\sum_reg_n_151_[29] ,\sum_reg_n_152_[29] ,\sum_reg_n_153_[29] }),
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
        .UNDERFLOW(\NLW_sum_reg[29]_UNDERFLOW_UNCONNECTED ));
  FDRE \sum_reg[2][0] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_105_[3] ),
        .Q(\sum_reg[2] [0]),
        .R(RSTM));
  FDRE \sum_reg[2][10] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[10]),
        .Q(\sum_reg[2] [10]),
        .R(RSTM));
  FDRE \sum_reg[2][11] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[11]),
        .Q(\sum_reg[2] [11]),
        .R(RSTM));
  FDRE \sum_reg[2][12] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[12]),
        .Q(\sum_reg[2] [12]),
        .R(RSTM));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[2][12]_i_1 
       (.CI(\sum_reg[2][8]_i_1_n_0 ),
        .CO({\sum_reg[2][12]_i_1_n_0 ,\sum_reg[2][12]_i_1_n_1 ,\sum_reg[2][12]_i_1_n_2 ,\sum_reg[2][12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\samples_reg[2] [12:9]),
        .O(p_0_out[12:9]),
        .S({\sum[2][12]_i_2_n_0 ,\sum[2][12]_i_3_n_0 ,\sum[2][12]_i_4_n_0 ,\sum[2][12]_i_5_n_0 }));
  FDRE \sum_reg[2][13] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[13]),
        .Q(\sum_reg[2] [13]),
        .R(RSTM));
  FDRE \sum_reg[2][14] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[14]),
        .Q(\sum_reg[2] [14]),
        .R(RSTM));
  FDRE \sum_reg[2][15] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[15]),
        .Q(\sum_reg[2] [15]),
        .R(RSTM));
  FDRE \sum_reg[2][16] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[16]),
        .Q(\sum_reg[2] [16]),
        .R(RSTM));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[2][16]_i_1 
       (.CI(\sum_reg[2][12]_i_1_n_0 ),
        .CO({\sum_reg[2][16]_i_1_n_0 ,\sum_reg[2][16]_i_1_n_1 ,\sum_reg[2][16]_i_1_n_2 ,\sum_reg[2][16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\samples_reg[2] [16:13]),
        .O(p_0_out[16:13]),
        .S({\sum[2][16]_i_2_n_0 ,\sum[2][16]_i_3_n_0 ,\sum[2][16]_i_4_n_0 ,\sum[2][16]_i_5_n_0 }));
  FDRE \sum_reg[2][17] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[17]),
        .Q(\sum_reg[2] [17]),
        .R(RSTM));
  FDRE \sum_reg[2][18] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[18]),
        .Q(\sum_reg[2] [18]),
        .R(RSTM));
  FDRE \sum_reg[2][19] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[19]),
        .Q(\sum_reg[2] [19]),
        .R(RSTM));
  FDRE \sum_reg[2][1] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_104_[3] ),
        .Q(\sum_reg[2] [1]),
        .R(RSTM));
  FDRE \sum_reg[2][20] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[20]),
        .Q(\sum_reg[2] [20]),
        .R(RSTM));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[2][20]_i_1 
       (.CI(\sum_reg[2][16]_i_1_n_0 ),
        .CO({\sum_reg[2][20]_i_1_n_0 ,\sum_reg[2][20]_i_1_n_1 ,\sum_reg[2][20]_i_1_n_2 ,\sum_reg[2][20]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\samples_reg[2] [20:17]),
        .O(p_0_out[20:17]),
        .S({\sum[2][20]_i_2_n_0 ,\sum[2][20]_i_3_n_0 ,\sum[2][20]_i_4_n_0 ,\sum[2][20]_i_5_n_0 }));
  FDRE \sum_reg[2][21] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[21]),
        .Q(\sum_reg[2] [21]),
        .R(RSTM));
  FDRE \sum_reg[2][22] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[22]),
        .Q(\sum_reg[2] [22]),
        .R(RSTM));
  FDRE \sum_reg[2][23] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[23]),
        .Q(\sum_reg[2] [23]),
        .R(RSTM));
  FDRE \sum_reg[2][24] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[24]),
        .Q(\sum_reg[2] [24]),
        .R(RSTM));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[2][24]_i_1 
       (.CI(\sum_reg[2][20]_i_1_n_0 ),
        .CO({\sum_reg[2][24]_i_1_n_0 ,\sum_reg[2][24]_i_1_n_1 ,\sum_reg[2][24]_i_1_n_2 ,\sum_reg[2][24]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\sum_reg_n_82_[3] ,\sum_reg_n_83_[3] ,\sum_reg_n_84_[3] ,\sum[2][24]_i_2_n_0 }),
        .O(p_0_out[24:21]),
        .S({\sum[2][24]_i_3_n_0 ,\sum[2][24]_i_4_n_0 ,\sum[2][24]_i_5_n_0 ,\sum[2][24]_i_6_n_0 }));
  FDRE \sum_reg[2][25] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[25]),
        .Q(\sum_reg[2] [25]),
        .R(RSTM));
  FDRE \sum_reg[2][26] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[26]),
        .Q(\sum_reg[2] [26]),
        .R(RSTM));
  FDRE \sum_reg[2][27] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[27]),
        .Q(\sum_reg[2] [27]),
        .R(RSTM));
  FDRE \sum_reg[2][28] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[28]),
        .Q(\sum_reg[2] [28]),
        .R(RSTM));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[2][28]_i_1 
       (.CI(\sum_reg[2][24]_i_1_n_0 ),
        .CO({\sum_reg[2][28]_i_1_n_0 ,\sum_reg[2][28]_i_1_n_1 ,\sum_reg[2][28]_i_1_n_2 ,\sum_reg[2][28]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\sum_reg_n_78_[3] ,\sum_reg_n_79_[3] ,\sum_reg_n_80_[3] ,\sum_reg_n_81_[3] }),
        .O(p_0_out[28:25]),
        .S({\sum[2][28]_i_2_n_0 ,\sum[2][28]_i_3_n_0 ,\sum[2][28]_i_4_n_0 ,\sum[2][28]_i_5_n_0 }));
  FDRE \sum_reg[2][29] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[29]),
        .Q(\sum_reg[2] [29]),
        .R(RSTM));
  FDRE \sum_reg[2][2] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_103_[3] ),
        .Q(\sum_reg[2] [2]),
        .R(RSTM));
  FDRE \sum_reg[2][30] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[30]),
        .Q(\sum_reg[2] [30]),
        .R(RSTM));
  FDRE \sum_reg[2][31] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[31]),
        .Q(\sum_reg[2] [31]),
        .R(RSTM));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[2][31]_i_1 
       (.CI(\sum_reg[2][28]_i_1_n_0 ),
        .CO({\NLW_sum_reg[2][31]_i_1_CO_UNCONNECTED [3:2],\sum_reg[2][31]_i_1_n_2 ,\sum_reg[2][31]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,\sum_reg_n_76_[3] ,\sum_reg_n_77_[3] }),
        .O({\NLW_sum_reg[2][31]_i_1_O_UNCONNECTED [3],p_0_out[31:29]}),
        .S({1'b0,\sum[2][31]_i_2_n_0 ,\sum[2][31]_i_3_n_0 ,\sum[2][31]_i_4_n_0 }));
  FDRE \sum_reg[2][3] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_102_[3] ),
        .Q(\sum_reg[2] [3]),
        .R(RSTM));
  FDRE \sum_reg[2][4] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg_n_101_[3] ),
        .Q(\sum_reg[2] [4]),
        .R(RSTM));
  FDRE \sum_reg[2][5] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[5]),
        .Q(\sum_reg[2] [5]),
        .R(RSTM));
  FDRE \sum_reg[2][6] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[6]),
        .Q(\sum_reg[2] [6]),
        .R(RSTM));
  FDRE \sum_reg[2][7] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[7]),
        .Q(\sum_reg[2] [7]),
        .R(RSTM));
  FDRE \sum_reg[2][8] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[8]),
        .Q(\sum_reg[2] [8]),
        .R(RSTM));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[2][8]_i_1 
       (.CI(1'b0),
        .CO({\sum_reg[2][8]_i_1_n_0 ,\sum_reg[2][8]_i_1_n_1 ,\sum_reg[2][8]_i_1_n_2 ,\sum_reg[2][8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\samples_reg[2] [8:5]),
        .O(p_0_out[8:5]),
        .S({\sum[2][8]_i_2_n_0 ,\sum[2][8]_i_3_n_0 ,\sum[2][8]_i_4_n_0 ,\sum[2][8]_i_5_n_0 }));
  FDRE \sum_reg[2][9] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_0_out[9]),
        .Q(\sum_reg[2] [9]),
        .R(RSTM));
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
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b0,1'b1,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[30]_BCOUT_UNCONNECTED [17:0]),
        .C({\sum_reg_n_74_[32] ,\sum_reg_n_74_[32] ,\sum_reg_n_74_[32] ,\sum_reg_n_74_[32] ,\sum_reg_n_74_[32] ,\sum_reg_n_74_[32] ,\sum_reg_n_74_[32] ,\sum_reg_n_74_[32] ,\sum_reg_n_74_[32] ,\sum_reg_n_74_[32] ,\sum_reg_n_74_[32] ,\sum_reg_n_74_[32] ,\sum_reg_n_74_[32] ,\sum_reg_n_74_[32] ,\sum_reg_n_74_[32] ,\sum_reg_n_74_[32] ,\sum_reg_n_74_[32] ,\sum_reg_n_75_[32] ,\sum_reg_n_76_[32] ,\sum_reg_n_77_[32] ,\sum_reg_n_78_[32] ,\sum_reg_n_79_[32] ,\sum_reg_n_80_[32] ,\sum_reg_n_81_[32] ,\sum_reg_n_82_[32] ,\sum_reg_n_83_[32] ,\sum_reg_n_84_[32] ,\sum_reg_n_85_[32] ,\sum_reg_n_86_[32] ,\sum_reg_n_87_[32] ,\sum_reg_n_88_[32] ,\sum_reg_n_89_[32] ,\sum_reg_n_90_[32] ,\sum_reg_n_91_[32] ,\sum_reg_n_92_[32] ,\sum_reg_n_93_[32] ,\sum_reg_n_94_[32] ,\sum_reg_n_95_[32] ,\sum_reg_n_96_[32] ,\sum_reg_n_97_[32] ,\sum_reg_n_98_[32] ,\sum_reg_n_99_[32] ,\sum_reg_n_100_[32] ,\sum_reg_n_101_[32] ,\sum_reg_n_102_[32] ,\sum_reg_n_103_[32] ,\sum_reg_n_104_[32] ,\sum_reg_n_105_[32] }),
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
        .CEC(\sum_reg[33]_i_1_n_0 ),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[33]_i_1_n_0 ),
        .CEP(\sum_reg[33]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[30]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[30]_OVERFLOW_UNCONNECTED ),
        .P(\NLW_sum_reg[30]_P_UNCONNECTED [47:0]),
        .PATTERNBDETECT(\NLW_sum_reg[30]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[30]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT({\sum_reg_n_106_[30] ,\sum_reg_n_107_[30] ,\sum_reg_n_108_[30] ,\sum_reg_n_109_[30] ,\sum_reg_n_110_[30] ,\sum_reg_n_111_[30] ,\sum_reg_n_112_[30] ,\sum_reg_n_113_[30] ,\sum_reg_n_114_[30] ,\sum_reg_n_115_[30] ,\sum_reg_n_116_[30] ,\sum_reg_n_117_[30] ,\sum_reg_n_118_[30] ,\sum_reg_n_119_[30] ,\sum_reg_n_120_[30] ,\sum_reg_n_121_[30] ,\sum_reg_n_122_[30] ,\sum_reg_n_123_[30] ,\sum_reg_n_124_[30] ,\sum_reg_n_125_[30] ,\sum_reg_n_126_[30] ,\sum_reg_n_127_[30] ,\sum_reg_n_128_[30] ,\sum_reg_n_129_[30] ,\sum_reg_n_130_[30] ,\sum_reg_n_131_[30] ,\sum_reg_n_132_[30] ,\sum_reg_n_133_[30] ,\sum_reg_n_134_[30] ,\sum_reg_n_135_[30] ,\sum_reg_n_136_[30] ,\sum_reg_n_137_[30] ,\sum_reg_n_138_[30] ,\sum_reg_n_139_[30] ,\sum_reg_n_140_[30] ,\sum_reg_n_141_[30] ,\sum_reg_n_142_[30] ,\sum_reg_n_143_[30] ,\sum_reg_n_144_[30] ,\sum_reg_n_145_[30] ,\sum_reg_n_146_[30] ,\sum_reg_n_147_[30] ,\sum_reg_n_148_[30] ,\sum_reg_n_149_[30] ,\sum_reg_n_150_[30] ,\sum_reg_n_151_[30] ,\sum_reg_n_152_[30] ,\sum_reg_n_153_[30] }),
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
    \sum_reg[32] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[32]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1,1'b0}),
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
        .CEM(\sum_reg[33]_i_1_n_0 ),
        .CEP(\sum_reg[33]_i_1_n_0 ),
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
        .PCOUT(\NLW_sum_reg[32]_PCOUT_UNCONNECTED [47:0]),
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
    \sum_reg[33] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[33]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[33]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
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
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[33]_i_1_n_0 ),
        .CEP(\sum_reg[33]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[33]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[33]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[33]_P_UNCONNECTED [47:32],\sum_reg_n_74_[33] ,\sum_reg_n_75_[33] ,\sum_reg_n_76_[33] ,\sum_reg_n_77_[33] ,\sum_reg_n_78_[33] ,\sum_reg_n_79_[33] ,\sum_reg_n_80_[33] ,\sum_reg_n_81_[33] ,\sum_reg_n_82_[33] ,\sum_reg_n_83_[33] ,\sum_reg_n_84_[33] ,\sum_reg_n_85_[33] ,\sum_reg_n_86_[33] ,\sum_reg_n_87_[33] ,\sum_reg_n_88_[33] ,\sum_reg_n_89_[33] ,\sum_reg_n_90_[33] ,\sum_reg_n_91_[33] ,\sum_reg_n_92_[33] ,\sum_reg_n_93_[33] ,\sum_reg_n_94_[33] ,\sum_reg_n_95_[33] ,\sum_reg_n_96_[33] ,\sum_reg_n_97_[33] ,\sum_reg_n_98_[33] ,\sum_reg_n_99_[33] ,\sum_reg_n_100_[33] ,\sum_reg_n_101_[33] ,\sum_reg_n_102_[33] ,\sum_reg_n_103_[33] ,\sum_reg_n_104_[33] ,\sum_reg_n_105_[33] }),
        .PATTERNBDETECT(\NLW_sum_reg[33]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[33]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[34] ,\sum_reg_n_107_[34] ,\sum_reg_n_108_[34] ,\sum_reg_n_109_[34] ,\sum_reg_n_110_[34] ,\sum_reg_n_111_[34] ,\sum_reg_n_112_[34] ,\sum_reg_n_113_[34] ,\sum_reg_n_114_[34] ,\sum_reg_n_115_[34] ,\sum_reg_n_116_[34] ,\sum_reg_n_117_[34] ,\sum_reg_n_118_[34] ,\sum_reg_n_119_[34] ,\sum_reg_n_120_[34] ,\sum_reg_n_121_[34] ,\sum_reg_n_122_[34] ,\sum_reg_n_123_[34] ,\sum_reg_n_124_[34] ,\sum_reg_n_125_[34] ,\sum_reg_n_126_[34] ,\sum_reg_n_127_[34] ,\sum_reg_n_128_[34] ,\sum_reg_n_129_[34] ,\sum_reg_n_130_[34] ,\sum_reg_n_131_[34] ,\sum_reg_n_132_[34] ,\sum_reg_n_133_[34] ,\sum_reg_n_134_[34] ,\sum_reg_n_135_[34] ,\sum_reg_n_136_[34] ,\sum_reg_n_137_[34] ,\sum_reg_n_138_[34] ,\sum_reg_n_139_[34] ,\sum_reg_n_140_[34] ,\sum_reg_n_141_[34] ,\sum_reg_n_142_[34] ,\sum_reg_n_143_[34] ,\sum_reg_n_144_[34] ,\sum_reg_n_145_[34] ,\sum_reg_n_146_[34] ,\sum_reg_n_147_[34] ,\sum_reg_n_148_[34] ,\sum_reg_n_149_[34] ,\sum_reg_n_150_[34] ,\sum_reg_n_151_[34] ,\sum_reg_n_152_[34] ,\sum_reg_n_153_[34] }),
        .PCOUT({\sum_reg_n_106_[33] ,\sum_reg_n_107_[33] ,\sum_reg_n_108_[33] ,\sum_reg_n_109_[33] ,\sum_reg_n_110_[33] ,\sum_reg_n_111_[33] ,\sum_reg_n_112_[33] ,\sum_reg_n_113_[33] ,\sum_reg_n_114_[33] ,\sum_reg_n_115_[33] ,\sum_reg_n_116_[33] ,\sum_reg_n_117_[33] ,\sum_reg_n_118_[33] ,\sum_reg_n_119_[33] ,\sum_reg_n_120_[33] ,\sum_reg_n_121_[33] ,\sum_reg_n_122_[33] ,\sum_reg_n_123_[33] ,\sum_reg_n_124_[33] ,\sum_reg_n_125_[33] ,\sum_reg_n_126_[33] ,\sum_reg_n_127_[33] ,\sum_reg_n_128_[33] ,\sum_reg_n_129_[33] ,\sum_reg_n_130_[33] ,\sum_reg_n_131_[33] ,\sum_reg_n_132_[33] ,\sum_reg_n_133_[33] ,\sum_reg_n_134_[33] ,\sum_reg_n_135_[33] ,\sum_reg_n_136_[33] ,\sum_reg_n_137_[33] ,\sum_reg_n_138_[33] ,\sum_reg_n_139_[33] ,\sum_reg_n_140_[33] ,\sum_reg_n_141_[33] ,\sum_reg_n_142_[33] ,\sum_reg_n_143_[33] ,\sum_reg_n_144_[33] ,\sum_reg_n_145_[33] ,\sum_reg_n_146_[33] ,\sum_reg_n_147_[33] ,\sum_reg_n_148_[33] ,\sum_reg_n_149_[33] ,\sum_reg_n_150_[33] ,\sum_reg_n_151_[33] ,\sum_reg_n_152_[33] ,\sum_reg_n_153_[33] }),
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
        .UNDERFLOW(\NLW_sum_reg[33]_UNDERFLOW_UNCONNECTED ));
  LUT2 #(
    .INIT(4'h2)) 
    \sum_reg[33]_i_1 
       (.I0(din_rdy),
        .I1(din_rdy_d),
        .O(\sum_reg[33]_i_1_n_0 ));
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
    \sum_reg[34] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[34]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b1,1'b1,1'b1,1'b0,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[34]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[34]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[34]_CARRYOUT_UNCONNECTED [3:0]),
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
        .CEM(\sum_reg[39]_i_1_n_0 ),
        .CEP(\sum_reg[39]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[34]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[34]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[34]_P_UNCONNECTED [47:32],\sum_reg_n_74_[34] ,\sum_reg_n_75_[34] ,\sum_reg_n_76_[34] ,\sum_reg_n_77_[34] ,\sum_reg_n_78_[34] ,\sum_reg_n_79_[34] ,\sum_reg_n_80_[34] ,\sum_reg_n_81_[34] ,\sum_reg_n_82_[34] ,\sum_reg_n_83_[34] ,\sum_reg_n_84_[34] ,\sum_reg_n_85_[34] ,\sum_reg_n_86_[34] ,\sum_reg_n_87_[34] ,\sum_reg_n_88_[34] ,\sum_reg_n_89_[34] ,\sum_reg_n_90_[34] ,\sum_reg_n_91_[34] ,\sum_reg_n_92_[34] ,\sum_reg_n_93_[34] ,\sum_reg_n_94_[34] ,\sum_reg_n_95_[34] ,\sum_reg_n_96_[34] ,\sum_reg_n_97_[34] ,\sum_reg_n_98_[34] ,\sum_reg_n_99_[34] ,\sum_reg_n_100_[34] ,\sum_reg_n_101_[34] ,\sum_reg_n_102_[34] ,\sum_reg_n_103_[34] ,\sum_reg_n_104_[34] ,\sum_reg_n_105_[34] }),
        .PATTERNBDETECT(\NLW_sum_reg[34]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[34]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[35] ,\sum_reg_n_107_[35] ,\sum_reg_n_108_[35] ,\sum_reg_n_109_[35] ,\sum_reg_n_110_[35] ,\sum_reg_n_111_[35] ,\sum_reg_n_112_[35] ,\sum_reg_n_113_[35] ,\sum_reg_n_114_[35] ,\sum_reg_n_115_[35] ,\sum_reg_n_116_[35] ,\sum_reg_n_117_[35] ,\sum_reg_n_118_[35] ,\sum_reg_n_119_[35] ,\sum_reg_n_120_[35] ,\sum_reg_n_121_[35] ,\sum_reg_n_122_[35] ,\sum_reg_n_123_[35] ,\sum_reg_n_124_[35] ,\sum_reg_n_125_[35] ,\sum_reg_n_126_[35] ,\sum_reg_n_127_[35] ,\sum_reg_n_128_[35] ,\sum_reg_n_129_[35] ,\sum_reg_n_130_[35] ,\sum_reg_n_131_[35] ,\sum_reg_n_132_[35] ,\sum_reg_n_133_[35] ,\sum_reg_n_134_[35] ,\sum_reg_n_135_[35] ,\sum_reg_n_136_[35] ,\sum_reg_n_137_[35] ,\sum_reg_n_138_[35] ,\sum_reg_n_139_[35] ,\sum_reg_n_140_[35] ,\sum_reg_n_141_[35] ,\sum_reg_n_142_[35] ,\sum_reg_n_143_[35] ,\sum_reg_n_144_[35] ,\sum_reg_n_145_[35] ,\sum_reg_n_146_[35] ,\sum_reg_n_147_[35] ,\sum_reg_n_148_[35] ,\sum_reg_n_149_[35] ,\sum_reg_n_150_[35] ,\sum_reg_n_151_[35] ,\sum_reg_n_152_[35] ,\sum_reg_n_153_[35] }),
        .PCOUT({\sum_reg_n_106_[34] ,\sum_reg_n_107_[34] ,\sum_reg_n_108_[34] ,\sum_reg_n_109_[34] ,\sum_reg_n_110_[34] ,\sum_reg_n_111_[34] ,\sum_reg_n_112_[34] ,\sum_reg_n_113_[34] ,\sum_reg_n_114_[34] ,\sum_reg_n_115_[34] ,\sum_reg_n_116_[34] ,\sum_reg_n_117_[34] ,\sum_reg_n_118_[34] ,\sum_reg_n_119_[34] ,\sum_reg_n_120_[34] ,\sum_reg_n_121_[34] ,\sum_reg_n_122_[34] ,\sum_reg_n_123_[34] ,\sum_reg_n_124_[34] ,\sum_reg_n_125_[34] ,\sum_reg_n_126_[34] ,\sum_reg_n_127_[34] ,\sum_reg_n_128_[34] ,\sum_reg_n_129_[34] ,\sum_reg_n_130_[34] ,\sum_reg_n_131_[34] ,\sum_reg_n_132_[34] ,\sum_reg_n_133_[34] ,\sum_reg_n_134_[34] ,\sum_reg_n_135_[34] ,\sum_reg_n_136_[34] ,\sum_reg_n_137_[34] ,\sum_reg_n_138_[34] ,\sum_reg_n_139_[34] ,\sum_reg_n_140_[34] ,\sum_reg_n_141_[34] ,\sum_reg_n_142_[34] ,\sum_reg_n_143_[34] ,\sum_reg_n_144_[34] ,\sum_reg_n_145_[34] ,\sum_reg_n_146_[34] ,\sum_reg_n_147_[34] ,\sum_reg_n_148_[34] ,\sum_reg_n_149_[34] ,\sum_reg_n_150_[34] ,\sum_reg_n_151_[34] ,\sum_reg_n_152_[34] ,\sum_reg_n_153_[34] }),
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
        .UNDERFLOW(\NLW_sum_reg[34]_UNDERFLOW_UNCONNECTED ));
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
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[35]_BCOUT_UNCONNECTED [17:0]),
        .C({\sum_reg_n_74_[37] ,\sum_reg_n_74_[37] ,\sum_reg_n_74_[37] ,\sum_reg_n_74_[37] ,\sum_reg_n_74_[37] ,\sum_reg_n_74_[37] ,\sum_reg_n_74_[37] ,\sum_reg_n_74_[37] ,\sum_reg_n_74_[37] ,\sum_reg_n_74_[37] ,\sum_reg_n_74_[37] ,\sum_reg_n_74_[37] ,\sum_reg_n_74_[37] ,\sum_reg_n_74_[37] ,\sum_reg_n_74_[37] ,\sum_reg_n_74_[37] ,\sum_reg_n_74_[37] ,\sum_reg_n_75_[37] ,\sum_reg_n_76_[37] ,\sum_reg_n_77_[37] ,\sum_reg_n_78_[37] ,\sum_reg_n_79_[37] ,\sum_reg_n_80_[37] ,\sum_reg_n_81_[37] ,\sum_reg_n_82_[37] ,\sum_reg_n_83_[37] ,\sum_reg_n_84_[37] ,\sum_reg_n_85_[37] ,\sum_reg_n_86_[37] ,\sum_reg_n_87_[37] ,\sum_reg_n_88_[37] ,\sum_reg_n_89_[37] ,\sum_reg_n_90_[37] ,\sum_reg_n_91_[37] ,\sum_reg_n_92_[37] ,\sum_reg_n_93_[37] ,\sum_reg_n_94_[37] ,\sum_reg_n_95_[37] ,\sum_reg_n_96_[37] ,\sum_reg_n_97_[37] ,\sum_reg_n_98_[37] ,\sum_reg_n_99_[37] ,\sum_reg_n_100_[37] ,\sum_reg_n_101_[37] ,\sum_reg_n_102_[37] ,\sum_reg_n_103_[37] ,\sum_reg_n_104_[37] ,\sum_reg_n_105_[37] }),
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
        .CEC(\sum_reg[39]_i_1_n_0 ),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[39]_i_1_n_0 ),
        .CEP(\sum_reg[39]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[35]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[35]_OVERFLOW_UNCONNECTED ),
        .P(\NLW_sum_reg[35]_P_UNCONNECTED [47:0]),
        .PATTERNBDETECT(\NLW_sum_reg[35]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[35]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT({\sum_reg_n_106_[35] ,\sum_reg_n_107_[35] ,\sum_reg_n_108_[35] ,\sum_reg_n_109_[35] ,\sum_reg_n_110_[35] ,\sum_reg_n_111_[35] ,\sum_reg_n_112_[35] ,\sum_reg_n_113_[35] ,\sum_reg_n_114_[35] ,\sum_reg_n_115_[35] ,\sum_reg_n_116_[35] ,\sum_reg_n_117_[35] ,\sum_reg_n_118_[35] ,\sum_reg_n_119_[35] ,\sum_reg_n_120_[35] ,\sum_reg_n_121_[35] ,\sum_reg_n_122_[35] ,\sum_reg_n_123_[35] ,\sum_reg_n_124_[35] ,\sum_reg_n_125_[35] ,\sum_reg_n_126_[35] ,\sum_reg_n_127_[35] ,\sum_reg_n_128_[35] ,\sum_reg_n_129_[35] ,\sum_reg_n_130_[35] ,\sum_reg_n_131_[35] ,\sum_reg_n_132_[35] ,\sum_reg_n_133_[35] ,\sum_reg_n_134_[35] ,\sum_reg_n_135_[35] ,\sum_reg_n_136_[35] ,\sum_reg_n_137_[35] ,\sum_reg_n_138_[35] ,\sum_reg_n_139_[35] ,\sum_reg_n_140_[35] ,\sum_reg_n_141_[35] ,\sum_reg_n_142_[35] ,\sum_reg_n_143_[35] ,\sum_reg_n_144_[35] ,\sum_reg_n_145_[35] ,\sum_reg_n_146_[35] ,\sum_reg_n_147_[35] ,\sum_reg_n_148_[35] ,\sum_reg_n_149_[35] ,\sum_reg_n_150_[35] ,\sum_reg_n_151_[35] ,\sum_reg_n_152_[35] ,\sum_reg_n_153_[35] }),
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
    \sum_reg[37] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[37]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1,1'b0,1'b0,1'b1,1'b0}),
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
        .CEM(\sum_reg[39]_i_1_n_0 ),
        .CEP(\sum_reg[39]_i_1_n_0 ),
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
        .PCOUT(\NLW_sum_reg[37]_PCOUT_UNCONNECTED [47:0]),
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
    \sum_reg[38] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[38]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b0,1'b0,1'b0,1'b1,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[38]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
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
        .CEC(1'b0),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[39]_i_1_n_0 ),
        .CEP(\sum_reg[39]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[38]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[38]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[38]_P_UNCONNECTED [47:32],\sum_reg_n_74_[38] ,\sum_reg_n_75_[38] ,\sum_reg_n_76_[38] ,\sum_reg_n_77_[38] ,\sum_reg_n_78_[38] ,\sum_reg_n_79_[38] ,\sum_reg_n_80_[38] ,\sum_reg_n_81_[38] ,\sum_reg_n_82_[38] ,\sum_reg_n_83_[38] ,\sum_reg_n_84_[38] ,\sum_reg_n_85_[38] ,\sum_reg_n_86_[38] ,\sum_reg_n_87_[38] ,\sum_reg_n_88_[38] ,\sum_reg_n_89_[38] ,\sum_reg_n_90_[38] ,\sum_reg_n_91_[38] ,\sum_reg_n_92_[38] ,\sum_reg_n_93_[38] ,\sum_reg_n_94_[38] ,\sum_reg_n_95_[38] ,\sum_reg_n_96_[38] ,\sum_reg_n_97_[38] ,\sum_reg_n_98_[38] ,\sum_reg_n_99_[38] ,\sum_reg_n_100_[38] ,\sum_reg_n_101_[38] ,\sum_reg_n_102_[38] ,\sum_reg_n_103_[38] ,\sum_reg_n_104_[38] ,\sum_reg_n_105_[38] }),
        .PATTERNBDETECT(\NLW_sum_reg[38]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[38]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[39] ,\sum_reg_n_107_[39] ,\sum_reg_n_108_[39] ,\sum_reg_n_109_[39] ,\sum_reg_n_110_[39] ,\sum_reg_n_111_[39] ,\sum_reg_n_112_[39] ,\sum_reg_n_113_[39] ,\sum_reg_n_114_[39] ,\sum_reg_n_115_[39] ,\sum_reg_n_116_[39] ,\sum_reg_n_117_[39] ,\sum_reg_n_118_[39] ,\sum_reg_n_119_[39] ,\sum_reg_n_120_[39] ,\sum_reg_n_121_[39] ,\sum_reg_n_122_[39] ,\sum_reg_n_123_[39] ,\sum_reg_n_124_[39] ,\sum_reg_n_125_[39] ,\sum_reg_n_126_[39] ,\sum_reg_n_127_[39] ,\sum_reg_n_128_[39] ,\sum_reg_n_129_[39] ,\sum_reg_n_130_[39] ,\sum_reg_n_131_[39] ,\sum_reg_n_132_[39] ,\sum_reg_n_133_[39] ,\sum_reg_n_134_[39] ,\sum_reg_n_135_[39] ,\sum_reg_n_136_[39] ,\sum_reg_n_137_[39] ,\sum_reg_n_138_[39] ,\sum_reg_n_139_[39] ,\sum_reg_n_140_[39] ,\sum_reg_n_141_[39] ,\sum_reg_n_142_[39] ,\sum_reg_n_143_[39] ,\sum_reg_n_144_[39] ,\sum_reg_n_145_[39] ,\sum_reg_n_146_[39] ,\sum_reg_n_147_[39] ,\sum_reg_n_148_[39] ,\sum_reg_n_149_[39] ,\sum_reg_n_150_[39] ,\sum_reg_n_151_[39] ,\sum_reg_n_152_[39] ,\sum_reg_n_153_[39] }),
        .PCOUT({\sum_reg_n_106_[38] ,\sum_reg_n_107_[38] ,\sum_reg_n_108_[38] ,\sum_reg_n_109_[38] ,\sum_reg_n_110_[38] ,\sum_reg_n_111_[38] ,\sum_reg_n_112_[38] ,\sum_reg_n_113_[38] ,\sum_reg_n_114_[38] ,\sum_reg_n_115_[38] ,\sum_reg_n_116_[38] ,\sum_reg_n_117_[38] ,\sum_reg_n_118_[38] ,\sum_reg_n_119_[38] ,\sum_reg_n_120_[38] ,\sum_reg_n_121_[38] ,\sum_reg_n_122_[38] ,\sum_reg_n_123_[38] ,\sum_reg_n_124_[38] ,\sum_reg_n_125_[38] ,\sum_reg_n_126_[38] ,\sum_reg_n_127_[38] ,\sum_reg_n_128_[38] ,\sum_reg_n_129_[38] ,\sum_reg_n_130_[38] ,\sum_reg_n_131_[38] ,\sum_reg_n_132_[38] ,\sum_reg_n_133_[38] ,\sum_reg_n_134_[38] ,\sum_reg_n_135_[38] ,\sum_reg_n_136_[38] ,\sum_reg_n_137_[38] ,\sum_reg_n_138_[38] ,\sum_reg_n_139_[38] ,\sum_reg_n_140_[38] ,\sum_reg_n_141_[38] ,\sum_reg_n_142_[38] ,\sum_reg_n_143_[38] ,\sum_reg_n_144_[38] ,\sum_reg_n_145_[38] ,\sum_reg_n_146_[38] ,\sum_reg_n_147_[38] ,\sum_reg_n_148_[38] ,\sum_reg_n_149_[38] ,\sum_reg_n_150_[38] ,\sum_reg_n_151_[38] ,\sum_reg_n_152_[38] ,\sum_reg_n_153_[38] }),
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
        .UNDERFLOW(\NLW_sum_reg[38]_UNDERFLOW_UNCONNECTED ));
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
    \sum_reg[39] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[39]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[39]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .CARRYCASCIN(1'b0),
        .CARRYCASCOUT(\NLW_sum_reg[39]_CARRYCASCOUT_UNCONNECTED ),
        .CARRYIN(1'b0),
        .CARRYINSEL({1'b0,1'b0,1'b0}),
        .CARRYOUT(\NLW_sum_reg[39]_CARRYOUT_UNCONNECTED [3:0]),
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
        .CEM(\sum_reg[39]_i_1_n_0 ),
        .CEP(\sum_reg[42]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[39]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[39]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[39]_P_UNCONNECTED [47:32],\sum_reg_n_74_[39] ,\sum_reg_n_75_[39] ,\sum_reg_n_76_[39] ,\sum_reg_n_77_[39] ,\sum_reg_n_78_[39] ,\sum_reg_n_79_[39] ,\sum_reg_n_80_[39] ,\sum_reg_n_81_[39] ,\sum_reg_n_82_[39] ,\sum_reg_n_83_[39] ,\sum_reg_n_84_[39] ,\sum_reg_n_85_[39] ,\sum_reg_n_86_[39] ,\sum_reg_n_87_[39] ,\sum_reg_n_88_[39] ,\sum_reg_n_89_[39] ,\sum_reg_n_90_[39] ,\sum_reg_n_91_[39] ,\sum_reg_n_92_[39] ,\sum_reg_n_93_[39] ,\sum_reg_n_94_[39] ,\sum_reg_n_95_[39] ,\sum_reg_n_96_[39] ,\sum_reg_n_97_[39] ,\sum_reg_n_98_[39] ,\sum_reg_n_99_[39] ,\sum_reg_n_100_[39] ,\sum_reg_n_101_[39] ,\sum_reg_n_102_[39] ,\sum_reg_n_103_[39] ,\sum_reg_n_104_[39] ,\sum_reg_n_105_[39] }),
        .PATTERNBDETECT(\NLW_sum_reg[39]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[39]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[40] ,\sum_reg_n_107_[40] ,\sum_reg_n_108_[40] ,\sum_reg_n_109_[40] ,\sum_reg_n_110_[40] ,\sum_reg_n_111_[40] ,\sum_reg_n_112_[40] ,\sum_reg_n_113_[40] ,\sum_reg_n_114_[40] ,\sum_reg_n_115_[40] ,\sum_reg_n_116_[40] ,\sum_reg_n_117_[40] ,\sum_reg_n_118_[40] ,\sum_reg_n_119_[40] ,\sum_reg_n_120_[40] ,\sum_reg_n_121_[40] ,\sum_reg_n_122_[40] ,\sum_reg_n_123_[40] ,\sum_reg_n_124_[40] ,\sum_reg_n_125_[40] ,\sum_reg_n_126_[40] ,\sum_reg_n_127_[40] ,\sum_reg_n_128_[40] ,\sum_reg_n_129_[40] ,\sum_reg_n_130_[40] ,\sum_reg_n_131_[40] ,\sum_reg_n_132_[40] ,\sum_reg_n_133_[40] ,\sum_reg_n_134_[40] ,\sum_reg_n_135_[40] ,\sum_reg_n_136_[40] ,\sum_reg_n_137_[40] ,\sum_reg_n_138_[40] ,\sum_reg_n_139_[40] ,\sum_reg_n_140_[40] ,\sum_reg_n_141_[40] ,\sum_reg_n_142_[40] ,\sum_reg_n_143_[40] ,\sum_reg_n_144_[40] ,\sum_reg_n_145_[40] ,\sum_reg_n_146_[40] ,\sum_reg_n_147_[40] ,\sum_reg_n_148_[40] ,\sum_reg_n_149_[40] ,\sum_reg_n_150_[40] ,\sum_reg_n_151_[40] ,\sum_reg_n_152_[40] ,\sum_reg_n_153_[40] }),
        .PCOUT({\sum_reg_n_106_[39] ,\sum_reg_n_107_[39] ,\sum_reg_n_108_[39] ,\sum_reg_n_109_[39] ,\sum_reg_n_110_[39] ,\sum_reg_n_111_[39] ,\sum_reg_n_112_[39] ,\sum_reg_n_113_[39] ,\sum_reg_n_114_[39] ,\sum_reg_n_115_[39] ,\sum_reg_n_116_[39] ,\sum_reg_n_117_[39] ,\sum_reg_n_118_[39] ,\sum_reg_n_119_[39] ,\sum_reg_n_120_[39] ,\sum_reg_n_121_[39] ,\sum_reg_n_122_[39] ,\sum_reg_n_123_[39] ,\sum_reg_n_124_[39] ,\sum_reg_n_125_[39] ,\sum_reg_n_126_[39] ,\sum_reg_n_127_[39] ,\sum_reg_n_128_[39] ,\sum_reg_n_129_[39] ,\sum_reg_n_130_[39] ,\sum_reg_n_131_[39] ,\sum_reg_n_132_[39] ,\sum_reg_n_133_[39] ,\sum_reg_n_134_[39] ,\sum_reg_n_135_[39] ,\sum_reg_n_136_[39] ,\sum_reg_n_137_[39] ,\sum_reg_n_138_[39] ,\sum_reg_n_139_[39] ,\sum_reg_n_140_[39] ,\sum_reg_n_141_[39] ,\sum_reg_n_142_[39] ,\sum_reg_n_143_[39] ,\sum_reg_n_144_[39] ,\sum_reg_n_145_[39] ,\sum_reg_n_146_[39] ,\sum_reg_n_147_[39] ,\sum_reg_n_148_[39] ,\sum_reg_n_149_[39] ,\sum_reg_n_150_[39] ,\sum_reg_n_151_[39] ,\sum_reg_n_152_[39] ,\sum_reg_n_153_[39] }),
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
        .UNDERFLOW(\NLW_sum_reg[39]_UNDERFLOW_UNCONNECTED ));
  LUT2 #(
    .INIT(4'h2)) 
    \sum_reg[39]_i_1 
       (.I0(din_rdy),
        .I1(din_rdy_d),
        .O(\sum_reg[39]_i_1_n_0 ));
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
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1}),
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
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[40]_BCOUT_UNCONNECTED [17:0]),
        .C({\sum_reg_n_74_[42] ,\sum_reg_n_74_[42] ,\sum_reg_n_74_[42] ,\sum_reg_n_74_[42] ,\sum_reg_n_74_[42] ,\sum_reg_n_74_[42] ,\sum_reg_n_74_[42] ,\sum_reg_n_74_[42] ,\sum_reg_n_74_[42] ,\sum_reg_n_74_[42] ,\sum_reg_n_74_[42] ,\sum_reg_n_74_[42] ,\sum_reg_n_74_[42] ,\sum_reg_n_74_[42] ,\sum_reg_n_74_[42] ,\sum_reg_n_74_[42] ,\sum_reg_n_74_[42] ,\sum_reg_n_75_[42] ,\sum_reg_n_76_[42] ,\sum_reg_n_77_[42] ,\sum_reg_n_78_[42] ,\sum_reg_n_79_[42] ,\sum_reg_n_80_[42] ,\sum_reg_n_81_[42] ,\sum_reg_n_82_[42] ,\sum_reg_n_83_[42] ,\sum_reg_n_84_[42] ,\sum_reg_n_85_[42] ,\sum_reg_n_86_[42] ,\sum_reg_n_87_[42] ,\sum_reg_n_88_[42] ,\sum_reg_n_89_[42] ,\sum_reg_n_90_[42] ,\sum_reg_n_91_[42] ,\sum_reg_n_92_[42] ,\sum_reg_n_93_[42] ,\sum_reg_n_94_[42] ,\sum_reg_n_95_[42] ,\sum_reg_n_96_[42] ,\sum_reg_n_97_[42] ,\sum_reg_n_98_[42] ,\sum_reg_n_99_[42] ,\sum_reg_n_100_[42] ,\sum_reg_n_101_[42] ,\sum_reg_n_102_[42] ,\sum_reg_n_103_[42] ,\sum_reg_n_104_[42] ,\sum_reg_n_105_[42] }),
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
        .CEC(\sum_reg[42]_i_1_n_0 ),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[42]_i_1_n_0 ),
        .CEP(\sum_reg[42]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[40]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[40]_OVERFLOW_UNCONNECTED ),
        .P(\NLW_sum_reg[40]_P_UNCONNECTED [47:0]),
        .PATTERNBDETECT(\NLW_sum_reg[40]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[40]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT({\sum_reg_n_106_[40] ,\sum_reg_n_107_[40] ,\sum_reg_n_108_[40] ,\sum_reg_n_109_[40] ,\sum_reg_n_110_[40] ,\sum_reg_n_111_[40] ,\sum_reg_n_112_[40] ,\sum_reg_n_113_[40] ,\sum_reg_n_114_[40] ,\sum_reg_n_115_[40] ,\sum_reg_n_116_[40] ,\sum_reg_n_117_[40] ,\sum_reg_n_118_[40] ,\sum_reg_n_119_[40] ,\sum_reg_n_120_[40] ,\sum_reg_n_121_[40] ,\sum_reg_n_122_[40] ,\sum_reg_n_123_[40] ,\sum_reg_n_124_[40] ,\sum_reg_n_125_[40] ,\sum_reg_n_126_[40] ,\sum_reg_n_127_[40] ,\sum_reg_n_128_[40] ,\sum_reg_n_129_[40] ,\sum_reg_n_130_[40] ,\sum_reg_n_131_[40] ,\sum_reg_n_132_[40] ,\sum_reg_n_133_[40] ,\sum_reg_n_134_[40] ,\sum_reg_n_135_[40] ,\sum_reg_n_136_[40] ,\sum_reg_n_137_[40] ,\sum_reg_n_138_[40] ,\sum_reg_n_139_[40] ,\sum_reg_n_140_[40] ,\sum_reg_n_141_[40] ,\sum_reg_n_142_[40] ,\sum_reg_n_143_[40] ,\sum_reg_n_144_[40] ,\sum_reg_n_145_[40] ,\sum_reg_n_146_[40] ,\sum_reg_n_147_[40] ,\sum_reg_n_148_[40] ,\sum_reg_n_149_[40] ,\sum_reg_n_150_[40] ,\sum_reg_n_151_[40] ,\sum_reg_n_152_[40] ,\sum_reg_n_153_[40] }),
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
        .UNDERFLOW(\NLW_sum_reg[40]_UNDERFLOW_UNCONNECTED ));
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
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b1,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[42]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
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
        .CEC(\sum_reg[42]_i_1_n_0 ),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(\sum_reg[42]_i_1_n_0 ),
        .CEP(\sum_reg[42]_i_1_n_0 ),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[42]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[42]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[42]_P_UNCONNECTED [47:32],\sum_reg_n_74_[42] ,\sum_reg_n_75_[42] ,\sum_reg_n_76_[42] ,\sum_reg_n_77_[42] ,\sum_reg_n_78_[42] ,\sum_reg_n_79_[42] ,\sum_reg_n_80_[42] ,\sum_reg_n_81_[42] ,\sum_reg_n_82_[42] ,\sum_reg_n_83_[42] ,\sum_reg_n_84_[42] ,\sum_reg_n_85_[42] ,\sum_reg_n_86_[42] ,\sum_reg_n_87_[42] ,\sum_reg_n_88_[42] ,\sum_reg_n_89_[42] ,\sum_reg_n_90_[42] ,\sum_reg_n_91_[42] ,\sum_reg_n_92_[42] ,\sum_reg_n_93_[42] ,\sum_reg_n_94_[42] ,\sum_reg_n_95_[42] ,\sum_reg_n_96_[42] ,\sum_reg_n_97_[42] ,\sum_reg_n_98_[42] ,\sum_reg_n_99_[42] ,\sum_reg_n_100_[42] ,\sum_reg_n_101_[42] ,\sum_reg_n_102_[42] ,\sum_reg_n_103_[42] ,\sum_reg_n_104_[42] ,\sum_reg_n_105_[42] }),
        .PATTERNBDETECT(\NLW_sum_reg[42]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[42]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(\NLW_sum_reg[42]_PCOUT_UNCONNECTED [47:0]),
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
        .UNDERFLOW(\NLW_sum_reg[42]_UNDERFLOW_UNCONNECTED ));
  LUT2 #(
    .INIT(4'h2)) 
    \sum_reg[42]_i_1 
       (.I0(din_rdy),
        .I1(din_rdy_d),
        .O(\sum_reg[42]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \sum_reg[42]_i_2 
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
    \sum_reg[4] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[4]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b0,1'b0,1'b0,1'b1,1'b1}),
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
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1,1'b0,1'b0,1'b1,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[5]_BCOUT_UNCONNECTED [17:0]),
        .C({\sum_reg_n_74_[7] ,\sum_reg_n_74_[7] ,\sum_reg_n_74_[7] ,\sum_reg_n_74_[7] ,\sum_reg_n_74_[7] ,\sum_reg_n_74_[7] ,\sum_reg_n_74_[7] ,\sum_reg_n_74_[7] ,\sum_reg_n_74_[7] ,\sum_reg_n_74_[7] ,\sum_reg_n_74_[7] ,\sum_reg_n_74_[7] ,\sum_reg_n_74_[7] ,\sum_reg_n_74_[7] ,\sum_reg_n_74_[7] ,\sum_reg_n_74_[7] ,\sum_reg_n_74_[7] ,\sum_reg_n_75_[7] ,\sum_reg_n_76_[7] ,\sum_reg_n_77_[7] ,\sum_reg_n_78_[7] ,\sum_reg_n_79_[7] ,\sum_reg_n_80_[7] ,\sum_reg_n_81_[7] ,\sum_reg_n_82_[7] ,\sum_reg_n_83_[7] ,\sum_reg_n_84_[7] ,\sum_reg_n_85_[7] ,\sum_reg_n_86_[7] ,\sum_reg_n_87_[7] ,\sum_reg_n_88_[7] ,\sum_reg_n_89_[7] ,\sum_reg_n_90_[7] ,\sum_reg_n_91_[7] ,\sum_reg_n_92_[7] ,\sum_reg_n_93_[7] ,\sum_reg_n_94_[7] ,\sum_reg_n_95_[7] ,\sum_reg_n_96_[7] ,\sum_reg_n_97_[7] ,\sum_reg_n_98_[7] ,\sum_reg_n_99_[7] ,\sum_reg_n_100_[7] ,\sum_reg_n_101_[7] ,\sum_reg_n_102_[7] ,\sum_reg_n_103_[7] ,\sum_reg_n_104_[7] ,\sum_reg_n_105_[7] }),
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
        .CEM(\sum_reg[5]_i_1_n_0 ),
        .CEP(\sum_reg[5]_i_1_n_0 ),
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
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0}),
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
        .CEM(\sum_reg[12]_i_1_n_0 ),
        .CEP(\sum_reg[12]_i_1_n_0 ),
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
        .PCOUT(\NLW_sum_reg[7]_PCOUT_UNCONNECTED [47:0]),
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
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b1,1'b1,1'b1,1'b0,1'b0}),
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
        .PCOUT({\sum_reg_n_106_[8] ,\sum_reg_n_107_[8] ,\sum_reg_n_108_[8] ,\sum_reg_n_109_[8] ,\sum_reg_n_110_[8] ,\sum_reg_n_111_[8] ,\sum_reg_n_112_[8] ,\sum_reg_n_113_[8] ,\sum_reg_n_114_[8] ,\sum_reg_n_115_[8] ,\sum_reg_n_116_[8] ,\sum_reg_n_117_[8] ,\sum_reg_n_118_[8] ,\sum_reg_n_119_[8] ,\sum_reg_n_120_[8] ,\sum_reg_n_121_[8] ,\sum_reg_n_122_[8] ,\sum_reg_n_123_[8] ,\sum_reg_n_124_[8] ,\sum_reg_n_125_[8] ,\sum_reg_n_126_[8] ,\sum_reg_n_127_[8] ,\sum_reg_n_128_[8] ,\sum_reg_n_129_[8] ,\sum_reg_n_130_[8] ,\sum_reg_n_131_[8] ,\sum_reg_n_132_[8] ,\sum_reg_n_133_[8] ,\sum_reg_n_134_[8] ,\sum_reg_n_135_[8] ,\sum_reg_n_136_[8] ,\sum_reg_n_137_[8] ,\sum_reg_n_138_[8] ,\sum_reg_n_139_[8] ,\sum_reg_n_140_[8] ,\sum_reg_n_141_[8] ,\sum_reg_n_142_[8] ,\sum_reg_n_143_[8] ,\sum_reg_n_144_[8] ,\sum_reg_n_145_[8] ,\sum_reg_n_146_[8] ,\sum_reg_n_147_[8] ,\sum_reg_n_148_[8] ,\sum_reg_n_149_[8] ,\sum_reg_n_150_[8] ,\sum_reg_n_151_[8] ,\sum_reg_n_152_[8] ,\sum_reg_n_153_[8] }),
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
    \sum_reg[9] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[9]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[9]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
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
        .MULTSIGNOUT(\NLW_sum_reg[9]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[9]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[9]_P_UNCONNECTED [47:32],\sum_reg_n_74_[9] ,\sum_reg_n_75_[9] ,\sum_reg_n_76_[9] ,\sum_reg_n_77_[9] ,\sum_reg_n_78_[9] ,\sum_reg_n_79_[9] ,\sum_reg_n_80_[9] ,\sum_reg_n_81_[9] ,\sum_reg_n_82_[9] ,\sum_reg_n_83_[9] ,\sum_reg_n_84_[9] ,\sum_reg_n_85_[9] ,\sum_reg_n_86_[9] ,\sum_reg_n_87_[9] ,\sum_reg_n_88_[9] ,\sum_reg_n_89_[9] ,\sum_reg_n_90_[9] ,\sum_reg_n_91_[9] ,\sum_reg_n_92_[9] ,\sum_reg_n_93_[9] ,\sum_reg_n_94_[9] ,\sum_reg_n_95_[9] ,\sum_reg_n_96_[9] ,\sum_reg_n_97_[9] ,\sum_reg_n_98_[9] ,\sum_reg_n_99_[9] ,\sum_reg_n_100_[9] ,\sum_reg_n_101_[9] ,\sum_reg_n_102_[9] ,\sum_reg_n_103_[9] ,\sum_reg_n_104_[9] ,\sum_reg_n_105_[9] }),
        .PATTERNBDETECT(\NLW_sum_reg[9]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[9]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({\sum_reg_n_106_[10] ,\sum_reg_n_107_[10] ,\sum_reg_n_108_[10] ,\sum_reg_n_109_[10] ,\sum_reg_n_110_[10] ,\sum_reg_n_111_[10] ,\sum_reg_n_112_[10] ,\sum_reg_n_113_[10] ,\sum_reg_n_114_[10] ,\sum_reg_n_115_[10] ,\sum_reg_n_116_[10] ,\sum_reg_n_117_[10] ,\sum_reg_n_118_[10] ,\sum_reg_n_119_[10] ,\sum_reg_n_120_[10] ,\sum_reg_n_121_[10] ,\sum_reg_n_122_[10] ,\sum_reg_n_123_[10] ,\sum_reg_n_124_[10] ,\sum_reg_n_125_[10] ,\sum_reg_n_126_[10] ,\sum_reg_n_127_[10] ,\sum_reg_n_128_[10] ,\sum_reg_n_129_[10] ,\sum_reg_n_130_[10] ,\sum_reg_n_131_[10] ,\sum_reg_n_132_[10] ,\sum_reg_n_133_[10] ,\sum_reg_n_134_[10] ,\sum_reg_n_135_[10] ,\sum_reg_n_136_[10] ,\sum_reg_n_137_[10] ,\sum_reg_n_138_[10] ,\sum_reg_n_139_[10] ,\sum_reg_n_140_[10] ,\sum_reg_n_141_[10] ,\sum_reg_n_142_[10] ,\sum_reg_n_143_[10] ,\sum_reg_n_144_[10] ,\sum_reg_n_145_[10] ,\sum_reg_n_146_[10] ,\sum_reg_n_147_[10] ,\sum_reg_n_148_[10] ,\sum_reg_n_149_[10] ,\sum_reg_n_150_[10] ,\sum_reg_n_151_[10] ,\sum_reg_n_152_[10] ,\sum_reg_n_153_[10] }),
        .PCOUT({\sum_reg_n_106_[9] ,\sum_reg_n_107_[9] ,\sum_reg_n_108_[9] ,\sum_reg_n_109_[9] ,\sum_reg_n_110_[9] ,\sum_reg_n_111_[9] ,\sum_reg_n_112_[9] ,\sum_reg_n_113_[9] ,\sum_reg_n_114_[9] ,\sum_reg_n_115_[9] ,\sum_reg_n_116_[9] ,\sum_reg_n_117_[9] ,\sum_reg_n_118_[9] ,\sum_reg_n_119_[9] ,\sum_reg_n_120_[9] ,\sum_reg_n_121_[9] ,\sum_reg_n_122_[9] ,\sum_reg_n_123_[9] ,\sum_reg_n_124_[9] ,\sum_reg_n_125_[9] ,\sum_reg_n_126_[9] ,\sum_reg_n_127_[9] ,\sum_reg_n_128_[9] ,\sum_reg_n_129_[9] ,\sum_reg_n_130_[9] ,\sum_reg_n_131_[9] ,\sum_reg_n_132_[9] ,\sum_reg_n_133_[9] ,\sum_reg_n_134_[9] ,\sum_reg_n_135_[9] ,\sum_reg_n_136_[9] ,\sum_reg_n_137_[9] ,\sum_reg_n_138_[9] ,\sum_reg_n_139_[9] ,\sum_reg_n_140_[9] ,\sum_reg_n_141_[9] ,\sum_reg_n_142_[9] ,\sum_reg_n_143_[9] ,\sum_reg_n_144_[9] ,\sum_reg_n_145_[9] ,\sum_reg_n_146_[9] ,\sum_reg_n_147_[9] ,\sum_reg_n_148_[9] ,\sum_reg_n_149_[9] ,\sum_reg_n_150_[9] ,\sum_reg_n_151_[9] ,\sum_reg_n_152_[9] ,\sum_reg_n_153_[9] }),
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
