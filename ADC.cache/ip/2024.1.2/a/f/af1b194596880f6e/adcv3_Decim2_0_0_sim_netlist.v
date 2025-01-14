// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.1.2 (win64) Build 5164865 Thu Sep  5 14:37:11 MDT 2024
// Date        : Mon Jan 13 15:29:43 2025
// Host        : DonGun running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ adcv3_Decim2_0_0_sim_netlist.v
// Design      : adcv3_Decim2_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_Decim2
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
  wire p_0_in;
  wire reset_n;
  wire [7:0]sample_count;
  wire \sample_count[1]_i_2_n_0 ;
  wire \sample_count[7]_i_1_n_0 ;
  wire \sample_count[7]_i_3_n_0 ;
  wire [7:0]sample_count_24;

  FDCE din_rdy_d_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(p_0_in),
        .D(din_rdy),
        .Q(din_rdy_d));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    dout_rdy_INST_0
       (.I0(dout_rdy_flg_reg_n_0),
        .I1(en),
        .I2(din_rdy),
        .O(dout_rdy));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT5 #(
    .INIT(32'hDF000200)) 
    dout_rdy_flg_i_1
       (.I0(din_rdy),
        .I1(din_rdy_d),
        .I2(dout_rdy_flg_i_2_n_0),
        .I3(en),
        .I4(dout_rdy_flg_reg_n_0),
        .O(dout_rdy_flg_i_1_n_0));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    dout_rdy_flg_i_2
       (.I0(sample_count[2]),
        .I1(sample_count[4]),
        .I2(sample_count[1]),
        .I3(sample_count[6]),
        .I4(\sample_count[1]_i_2_n_0 ),
        .O(dout_rdy_flg_i_2_n_0));
  FDCE dout_rdy_flg_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(p_0_in),
        .D(dout_rdy_flg_i_1_n_0),
        .Q(dout_rdy_flg_reg_n_0));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fir_filter fir_filter_inst
       (.clk(clk),
        .data_in(data_in),
        .data_out(data_out),
        .din_rdy(din_rdy),
        .din_rdy_d(din_rdy_d),
        .en(en),
        .p_0_in(p_0_in),
        .reset_n(reset_n));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \sample_count[0]_i_1 
       (.I0(sample_count[0]),
        .O(sample_count_24[0]));
  LUT6 #(
    .INIT(64'h0000FFFEFFFF0000)) 
    \sample_count[1]_i_1 
       (.I0(\sample_count[1]_i_2_n_0 ),
        .I1(sample_count[6]),
        .I2(sample_count[4]),
        .I3(sample_count[2]),
        .I4(sample_count[1]),
        .I5(sample_count[0]),
        .O(sample_count_24[1]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT4 #(
    .INIT(16'hFFFD)) 
    \sample_count[1]_i_2 
       (.I0(sample_count[0]),
        .I1(sample_count[5]),
        .I2(sample_count[7]),
        .I3(sample_count[3]),
        .O(\sample_count[1]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \sample_count[2]_i_1 
       (.I0(sample_count[0]),
        .I1(sample_count[1]),
        .I2(sample_count[2]),
        .O(sample_count_24[2]));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \sample_count[3]_i_1 
       (.I0(sample_count[3]),
        .I1(sample_count[0]),
        .I2(sample_count[1]),
        .I3(sample_count[2]),
        .O(sample_count_24[3]));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \sample_count[4]_i_1 
       (.I0(sample_count[4]),
        .I1(sample_count[2]),
        .I2(sample_count[1]),
        .I3(sample_count[0]),
        .I4(sample_count[3]),
        .O(sample_count_24[4]));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \sample_count[5]_i_1 
       (.I0(sample_count[5]),
        .I1(sample_count[3]),
        .I2(sample_count[0]),
        .I3(sample_count[1]),
        .I4(sample_count[2]),
        .I5(sample_count[4]),
        .O(sample_count_24[5]));
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \sample_count[6]_i_1 
       (.I0(sample_count[6]),
        .I1(sample_count[4]),
        .I2(\sample_count[7]_i_3_n_0 ),
        .I3(sample_count[3]),
        .I4(sample_count[5]),
        .O(sample_count_24[6]));
  LUT3 #(
    .INIT(8'h20)) 
    \sample_count[7]_i_1 
       (.I0(din_rdy),
        .I1(din_rdy_d),
        .I2(en),
        .O(\sample_count[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \sample_count[7]_i_2 
       (.I0(sample_count[7]),
        .I1(sample_count[5]),
        .I2(sample_count[3]),
        .I3(\sample_count[7]_i_3_n_0 ),
        .I4(sample_count[4]),
        .I5(sample_count[6]),
        .O(sample_count_24[7]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \sample_count[7]_i_3 
       (.I0(sample_count[2]),
        .I1(sample_count[1]),
        .I2(sample_count[0]),
        .O(\sample_count[7]_i_3_n_0 ));
  FDCE \sample_count_reg[0] 
       (.C(clk),
        .CE(\sample_count[7]_i_1_n_0 ),
        .CLR(p_0_in),
        .D(sample_count_24[0]),
        .Q(sample_count[0]));
  FDCE \sample_count_reg[1] 
       (.C(clk),
        .CE(\sample_count[7]_i_1_n_0 ),
        .CLR(p_0_in),
        .D(sample_count_24[1]),
        .Q(sample_count[1]));
  FDCE \sample_count_reg[2] 
       (.C(clk),
        .CE(\sample_count[7]_i_1_n_0 ),
        .CLR(p_0_in),
        .D(sample_count_24[2]),
        .Q(sample_count[2]));
  FDCE \sample_count_reg[3] 
       (.C(clk),
        .CE(\sample_count[7]_i_1_n_0 ),
        .CLR(p_0_in),
        .D(sample_count_24[3]),
        .Q(sample_count[3]));
  FDCE \sample_count_reg[4] 
       (.C(clk),
        .CE(\sample_count[7]_i_1_n_0 ),
        .CLR(p_0_in),
        .D(sample_count_24[4]),
        .Q(sample_count[4]));
  FDCE \sample_count_reg[5] 
       (.C(clk),
        .CE(\sample_count[7]_i_1_n_0 ),
        .CLR(p_0_in),
        .D(sample_count_24[5]),
        .Q(sample_count[5]));
  FDCE \sample_count_reg[6] 
       (.C(clk),
        .CE(\sample_count[7]_i_1_n_0 ),
        .CLR(p_0_in),
        .D(sample_count_24[6]),
        .Q(sample_count[6]));
  FDCE \sample_count_reg[7] 
       (.C(clk),
        .CE(\sample_count[7]_i_1_n_0 ),
        .CLR(p_0_in),
        .D(sample_count_24[7]),
        .Q(sample_count[7]));
endmodule

(* CHECK_LICENSE_TYPE = "adcv3_Decim2_0_0,Decim2,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* X_CORE_INFO = "Decim2,Vivado 2024.1.2" *) 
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

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_Decim2 inst
       (.clk(clk),
        .data_in(data_in),
        .data_out(data_out),
        .din_rdy(din_rdy),
        .dout_rdy(dout_rdy),
        .en(en),
        .reset_n(reset_n));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fir_filter
   (p_0_in,
    data_out,
    clk,
    data_in,
    din_rdy,
    din_rdy_d,
    en,
    reset_n);
  output p_0_in;
  output [15:0]data_out;
  input clk;
  input [15:0]data_in;
  input din_rdy;
  input din_rdy_d;
  input en;
  input reset_n;

  wire clk;
  wire [15:0]data_in;
  wire [15:0]data_out;
  wire din_rdy;
  wire din_rdy_d;
  wire din_rdy_posedge;
  wire en;
  wire [15:0]filtered_data;
  wire i___0_carry__0_i_1_n_0;
  wire i___0_carry__0_i_2_n_0;
  wire i___0_carry__0_i_3_n_0;
  wire i___0_carry__0_i_4_n_0;
  wire i___0_carry__1_i_1_n_0;
  wire i___0_carry__1_i_2_n_0;
  wire i___0_carry__1_i_3_n_0;
  wire i___0_carry__1_i_4_n_0;
  wire i___0_carry__2_i_1_n_0;
  wire i___0_carry__2_i_2_n_0;
  wire i___0_carry__2_i_3_n_0;
  wire i___0_carry__2_i_4_n_0;
  wire i___0_carry__2_i_5_n_0;
  wire i___0_carry__3_i_1_n_0;
  wire i___0_carry__3_i_2_n_0;
  wire i___0_carry__3_i_3_n_0;
  wire i___0_carry__3_i_4_n_0;
  wire i___0_carry_i_1_n_0;
  wire i___0_carry_i_2_n_0;
  wire i___0_carry_i_3_n_0;
  wire i___106_carry_i_1_n_0;
  wire i___106_carry_i_2_n_0;
  wire i___112_carry__0_i_10_n_0;
  wire i___112_carry__0_i_11_n_0;
  wire i___112_carry__0_i_1_n_0;
  wire i___112_carry__0_i_2_n_0;
  wire i___112_carry__0_i_3_n_0;
  wire i___112_carry__0_i_4_n_0;
  wire i___112_carry__0_i_5_n_0;
  wire i___112_carry__0_i_6_n_0;
  wire i___112_carry__0_i_7_n_0;
  wire i___112_carry__0_i_8_n_0;
  wire i___112_carry__0_i_9_n_0;
  wire i___112_carry__1_i_10_n_0;
  wire i___112_carry__1_i_11_n_0;
  wire i___112_carry__1_i_12_n_0;
  wire i___112_carry__1_i_13_n_0;
  wire i___112_carry__1_i_14_n_0;
  wire i___112_carry__1_i_1_n_0;
  wire i___112_carry__1_i_2_n_0;
  wire i___112_carry__1_i_3_n_0;
  wire i___112_carry__1_i_4_n_0;
  wire i___112_carry__1_i_5_n_0;
  wire i___112_carry__1_i_6_n_0;
  wire i___112_carry__1_i_7_n_0;
  wire i___112_carry__1_i_8_n_0;
  wire i___112_carry__1_i_9_n_0;
  wire i___112_carry__2_i_10_n_0;
  wire i___112_carry__2_i_11_n_0;
  wire i___112_carry__2_i_1_n_0;
  wire i___112_carry__2_i_2_n_0;
  wire i___112_carry__2_i_3_n_0;
  wire i___112_carry__2_i_4_n_0;
  wire i___112_carry__2_i_5_n_0;
  wire i___112_carry__2_i_6_n_0;
  wire i___112_carry__2_i_7_n_0;
  wire i___112_carry__2_i_8_n_0;
  wire i___112_carry__2_i_9_n_0;
  wire i___112_carry__3_i_1_n_0;
  wire i___112_carry__3_i_2_n_0;
  wire i___112_carry__3_i_3_n_0;
  wire i___112_carry__3_i_4_n_0;
  wire i___112_carry__3_i_5_n_0;
  wire i___112_carry__3_i_6_n_0;
  wire i___112_carry__3_i_7_n_0;
  wire i___112_carry__3_i_8_n_0;
  wire i___112_carry__4_i_1_n_0;
  wire i___112_carry__4_i_2_n_0;
  wire i___112_carry__4_i_3_n_0;
  wire i___112_carry__4_i_4_n_0;
  wire i___112_carry__4_i_5_n_0;
  wire i___112_carry__4_i_6_n_3;
  wire i___112_carry_i_1_n_0;
  wire i___112_carry_i_2_n_0;
  wire i___112_carry_i_3_n_0;
  wire i___112_carry_i_4_n_0;
  wire i___112_carry_i_5_n_0;
  wire i___112_carry_i_6_n_0;
  wire i___112_carry_i_7_n_0;
  wire i___112_carry_i_8_n_0;
  wire i___119_carry__0_i_1_n_0;
  wire i___119_carry__0_i_2_n_0;
  wire i___119_carry__0_i_3_n_0;
  wire i___119_carry__0_i_4_n_0;
  wire i___119_carry__0_i_5_n_0;
  wire i___119_carry__0_i_6_n_0;
  wire i___119_carry__0_i_7_n_0;
  wire i___119_carry__0_i_8_n_0;
  wire i___119_carry__1_i_1_n_0;
  wire i___119_carry__1_i_2_n_0;
  wire i___119_carry__1_i_3_n_0;
  wire i___119_carry__1_i_4_n_0;
  wire i___119_carry__1_i_5_n_0;
  wire i___119_carry__1_i_6_n_0;
  wire i___119_carry__1_i_7_n_0;
  wire i___119_carry__1_i_8_n_0;
  wire i___119_carry__2_i_1_n_0;
  wire i___119_carry__2_i_2_n_0;
  wire i___119_carry__2_i_3_n_0;
  wire i___119_carry__2_i_4_n_0;
  wire i___119_carry__2_i_5_n_0;
  wire i___119_carry__2_i_6_n_0;
  wire i___119_carry__2_i_7_n_0;
  wire i___119_carry__2_i_8_n_0;
  wire i___119_carry__3_i_1_n_0;
  wire i___119_carry__3_i_2_n_0;
  wire i___119_carry_i_1_n_0;
  wire i___119_carry_i_2_n_0;
  wire i___119_carry_i_3_n_0;
  wire i___119_carry_i_4_n_0;
  wire i___169_carry__0_i_1_n_0;
  wire i___169_carry__0_i_2_n_0;
  wire i___169_carry__0_i_3_n_0;
  wire i___169_carry__0_i_4_n_0;
  wire i___169_carry__1_i_1_n_0;
  wire i___169_carry__1_i_2_n_0;
  wire i___169_carry__1_i_3_n_0;
  wire i___169_carry__1_i_4_n_0;
  wire i___169_carry__1_i_5_n_0;
  wire i___169_carry__2_i_1_n_0;
  wire i___169_carry__2_i_2_n_0;
  wire i___169_carry__2_i_3_n_0;
  wire i___169_carry__2_i_4_n_0;
  wire i___169_carry__2_i_5_n_0;
  wire i___169_carry__2_i_6_n_0;
  wire i___169_carry__2_i_7_n_0;
  wire i___169_carry__3_i_1_n_0;
  wire i___169_carry_i_1_n_0;
  wire i___169_carry_i_2_n_0;
  wire i___169_carry_i_3_n_0;
  wire i___169_carry_i_4_n_0;
  wire i___221_carry__0_i_10_n_0;
  wire i___221_carry__0_i_11_n_0;
  wire i___221_carry__0_i_1_n_0;
  wire i___221_carry__0_i_2_n_0;
  wire i___221_carry__0_i_3_n_0;
  wire i___221_carry__0_i_4_n_0;
  wire i___221_carry__0_i_5_n_0;
  wire i___221_carry__0_i_6_n_0;
  wire i___221_carry__0_i_7_n_0;
  wire i___221_carry__0_i_8_n_0;
  wire i___221_carry__0_i_9_n_0;
  wire i___221_carry__1_i_10_n_0;
  wire i___221_carry__1_i_11_n_0;
  wire i___221_carry__1_i_12_n_0;
  wire i___221_carry__1_i_1_n_0;
  wire i___221_carry__1_i_2_n_0;
  wire i___221_carry__1_i_3_n_0;
  wire i___221_carry__1_i_4_n_0;
  wire i___221_carry__1_i_5_n_0;
  wire i___221_carry__1_i_6_n_0;
  wire i___221_carry__1_i_7_n_0;
  wire i___221_carry__1_i_8_n_0;
  wire i___221_carry__1_i_9_n_0;
  wire i___221_carry__2_i_10_n_0;
  wire i___221_carry__2_i_11_n_0;
  wire i___221_carry__2_i_12_n_0;
  wire i___221_carry__2_i_1_n_0;
  wire i___221_carry__2_i_2_n_0;
  wire i___221_carry__2_i_3_n_0;
  wire i___221_carry__2_i_4_n_0;
  wire i___221_carry__2_i_5_n_0;
  wire i___221_carry__2_i_6_n_0;
  wire i___221_carry__2_i_7_n_0;
  wire i___221_carry__2_i_8_n_0;
  wire i___221_carry__2_i_9_n_0;
  wire i___221_carry__3_i_1_n_0;
  wire i___221_carry__3_i_2_n_0;
  wire i___221_carry__3_i_3_n_0;
  wire i___221_carry__3_i_4_n_0;
  wire i___221_carry__3_i_5_n_0;
  wire i___221_carry__3_i_6_n_0;
  wire i___221_carry__3_i_7_n_0;
  wire i___221_carry__3_i_8_n_0;
  wire i___221_carry__3_i_9_n_0;
  wire i___221_carry__4_i_1_n_0;
  wire i___221_carry__4_i_2_n_0;
  wire i___221_carry__4_i_3_n_0;
  wire i___221_carry__4_i_4_n_0;
  wire i___221_carry__4_i_5_n_0;
  wire i___221_carry__4_i_6_n_0;
  wire i___221_carry__4_i_7_n_0;
  wire i___221_carry_i_1_n_0;
  wire i___221_carry_i_2_n_0;
  wire i___221_carry_i_3_n_0;
  wire i___221_carry_i_4_n_0;
  wire i___221_carry_i_5_n_0;
  wire i___221_carry_i_6_n_0;
  wire i___221_carry_i_7_n_0;
  wire i___221_carry_i_8_n_0;
  wire i___36_carry_i_1_n_0;
  wire i___36_carry_i_2_n_0;
  wire i___38_carry__0_i_1_n_0;
  wire i___38_carry__0_i_2_n_0;
  wire i___38_carry__0_i_3_n_0;
  wire i___38_carry__0_i_4_n_0;
  wire i___38_carry__1_i_1_n_0;
  wire i___38_carry__1_i_2_n_0;
  wire i___38_carry__1_i_3_n_0;
  wire i___38_carry__1_i_4_n_0;
  wire i___38_carry__2_i_1_n_0;
  wire i___38_carry__2_i_2_n_0;
  wire i___38_carry__2_i_3_n_0;
  wire i___38_carry__2_i_4_n_0;
  wire i___38_carry__3_i_1_n_0;
  wire i___38_carry__3_i_2_n_0;
  wire i___38_carry_i_1_n_0;
  wire i___38_carry_i_2_n_0;
  wire i___38_carry_i_3_n_0;
  wire i___42_carry__0_i_1_n_0;
  wire i___42_carry__0_i_2_n_0;
  wire i___42_carry__0_i_3_n_0;
  wire i___42_carry__0_i_4_n_0;
  wire i___42_carry__1_i_1_n_0;
  wire i___42_carry__1_i_2_n_0;
  wire i___42_carry__1_i_3_n_0;
  wire i___42_carry__1_i_4_n_0;
  wire i___42_carry__2_i_1_n_0;
  wire i___42_carry__2_i_2_n_0;
  wire i___42_carry__2_i_3_n_0;
  wire i___42_carry__2_i_4_n_0;
  wire i___42_carry__3_i_1_n_0;
  wire i___42_carry__3_i_2_n_0;
  wire i___42_carry_i_1_n_0;
  wire i___42_carry_i_2_n_0;
  wire i___42_carry_i_3_n_0;
  wire i___74_carry__0_i_1_n_0;
  wire i___74_carry__0_i_2_n_0;
  wire i___74_carry__0_i_3_n_0;
  wire i___74_carry__0_i_4_n_0;
  wire i___74_carry__1_i_1_n_0;
  wire i___74_carry__1_i_2_n_0;
  wire i___74_carry__1_i_3_n_0;
  wire i___74_carry__1_i_4_n_0;
  wire i___74_carry__2_i_1_n_0;
  wire i___74_carry__2_i_2_n_0;
  wire i___74_carry__2_i_3_n_0;
  wire i___74_carry_i_1_n_0;
  wire i___74_carry_i_2_n_0;
  wire i___74_carry_i_3_n_0;
  wire i___80_carry__0_i_1_n_0;
  wire i___80_carry__0_i_2_n_0;
  wire i___80_carry__0_i_3_n_0;
  wire i___80_carry__0_i_4_n_0;
  wire i___80_carry__1_i_1_n_0;
  wire i___80_carry__1_i_2_n_0;
  wire i___80_carry__1_i_3_n_0;
  wire i___80_carry__1_i_4_n_0;
  wire i___80_carry__2_i_1_n_0;
  wire i___80_carry__2_i_2_n_0;
  wire i___80_carry__2_i_3_n_0;
  wire i___80_carry__2_i_4_n_0;
  wire i___80_carry__3_i_1_n_0;
  wire i___80_carry__3_i_2_n_0;
  wire i___80_carry_i_1_n_0;
  wire i___80_carry_i_2_n_0;
  wire i___80_carry_i_3_n_0;
  wire i__carry__0_i_1__0_n_0;
  wire i__carry__0_i_1__1_n_0;
  wire i__carry__0_i_1__2_n_0;
  wire i__carry__0_i_1__3_n_0;
  wire i__carry__0_i_1__4_n_0;
  wire i__carry__0_i_1__5_n_0;
  wire i__carry__0_i_1__6_n_0;
  wire i__carry__0_i_1__7_n_0;
  wire i__carry__0_i_1_n_0;
  wire i__carry__0_i_2__0_n_0;
  wire i__carry__0_i_2__1_n_0;
  wire i__carry__0_i_2__2_n_0;
  wire i__carry__0_i_2__3_n_0;
  wire i__carry__0_i_2__4_n_0;
  wire i__carry__0_i_2__5_n_0;
  wire i__carry__0_i_2__6_n_0;
  wire i__carry__0_i_2__7_n_0;
  wire i__carry__0_i_2_n_0;
  wire i__carry__0_i_3__0_n_0;
  wire i__carry__0_i_3__1_n_0;
  wire i__carry__0_i_3__2_n_0;
  wire i__carry__0_i_3__3_n_0;
  wire i__carry__0_i_3__4_n_0;
  wire i__carry__0_i_3__5_n_0;
  wire i__carry__0_i_3__6_n_0;
  wire i__carry__0_i_3__7_n_0;
  wire i__carry__0_i_3_n_0;
  wire i__carry__0_i_4__0_n_0;
  wire i__carry__0_i_4__1_n_0;
  wire i__carry__0_i_4__2_n_0;
  wire i__carry__0_i_4__3_n_0;
  wire i__carry__0_i_4__4_n_0;
  wire i__carry__0_i_4__5_n_0;
  wire i__carry__0_i_4__6_n_0;
  wire i__carry__0_i_4__7_n_0;
  wire i__carry__0_i_4_n_0;
  wire i__carry__1_i_1__0_n_0;
  wire i__carry__1_i_1__1_n_0;
  wire i__carry__1_i_1__2_n_0;
  wire i__carry__1_i_1__3_n_0;
  wire i__carry__1_i_1__4_n_0;
  wire i__carry__1_i_1__5_n_0;
  wire i__carry__1_i_1__6_n_0;
  wire i__carry__1_i_1__7_n_0;
  wire i__carry__1_i_1_n_0;
  wire i__carry__1_i_2__0_n_0;
  wire i__carry__1_i_2__1_n_0;
  wire i__carry__1_i_2__2_n_0;
  wire i__carry__1_i_2__3_n_0;
  wire i__carry__1_i_2__4_n_0;
  wire i__carry__1_i_2__5_n_0;
  wire i__carry__1_i_2__6_n_0;
  wire i__carry__1_i_2__7_n_0;
  wire i__carry__1_i_2_n_0;
  wire i__carry__1_i_3__0_n_0;
  wire i__carry__1_i_3__1_n_0;
  wire i__carry__1_i_3__2_n_0;
  wire i__carry__1_i_3__3_n_0;
  wire i__carry__1_i_3__4_n_0;
  wire i__carry__1_i_3__5_n_0;
  wire i__carry__1_i_3__6_n_0;
  wire i__carry__1_i_3__7_n_0;
  wire i__carry__1_i_3_n_0;
  wire i__carry__1_i_4__0_n_0;
  wire i__carry__1_i_4__1_n_0;
  wire i__carry__1_i_4__2_n_0;
  wire i__carry__1_i_4__3_n_0;
  wire i__carry__1_i_4__4_n_0;
  wire i__carry__1_i_4__5_n_0;
  wire i__carry__1_i_4__6_n_0;
  wire i__carry__1_i_4__7_n_0;
  wire i__carry__1_i_4_n_0;
  wire i__carry__2_i_1__0_n_0;
  wire i__carry__2_i_1__1_n_0;
  wire i__carry__2_i_1__2_n_0;
  wire i__carry__2_i_1__3_n_0;
  wire i__carry__2_i_1__4_n_0;
  wire i__carry__2_i_1__5_n_0;
  wire i__carry__2_i_1__6_n_0;
  wire i__carry__2_i_1__7_n_0;
  wire i__carry__2_i_1_n_0;
  wire i__carry__2_i_2__0_n_0;
  wire i__carry__2_i_2__1_n_0;
  wire i__carry__2_i_2__2_n_0;
  wire i__carry__2_i_2__3_n_0;
  wire i__carry__2_i_2__4_n_0;
  wire i__carry__2_i_2__5_n_0;
  wire i__carry__2_i_2__6_n_0;
  wire i__carry__2_i_2__7_n_0;
  wire i__carry__2_i_2_n_0;
  wire i__carry__2_i_3__0_n_0;
  wire i__carry__2_i_3__1_n_0;
  wire i__carry__2_i_3__2_n_0;
  wire i__carry__2_i_3__3_n_0;
  wire i__carry__2_i_3__4_n_0;
  wire i__carry__2_i_3__5_n_0;
  wire i__carry__2_i_3__6_n_0;
  wire i__carry__2_i_3__7_n_0;
  wire i__carry__2_i_3_n_0;
  wire i__carry__2_i_4__0_n_0;
  wire i__carry__2_i_4__1_n_0;
  wire i__carry__2_i_4__2_n_0;
  wire i__carry__2_i_4__3_n_0;
  wire i__carry__2_i_4__4_n_0;
  wire i__carry__2_i_4__5_n_0;
  wire i__carry__2_i_4__6_n_0;
  wire i__carry__2_i_4__7_n_0;
  wire i__carry__2_i_4_n_0;
  wire i__carry__3_i_1__0_n_0;
  wire i__carry__3_i_1__1_n_0;
  wire i__carry__3_i_1__2_n_0;
  wire i__carry__3_i_1__3_n_0;
  wire i__carry__3_i_1__4_n_0;
  wire i__carry__3_i_1__5_n_0;
  wire i__carry__3_i_1__6_n_0;
  wire i__carry__3_i_1__7_n_0;
  wire i__carry__3_i_1_n_0;
  wire i__carry__3_i_2__0_n_0;
  wire i__carry__3_i_2__1_n_0;
  wire i__carry__3_i_2__2_n_0;
  wire i__carry__3_i_2__3_n_0;
  wire i__carry__3_i_2__4_n_0;
  wire i__carry__3_i_2__5_n_0;
  wire i__carry__3_i_2__6_n_0;
  wire i__carry__3_i_2__7_n_0;
  wire i__carry__3_i_2_n_0;
  wire i__carry__3_i_3__0_n_0;
  wire i__carry__3_i_3__1_n_0;
  wire i__carry__3_i_3__2_n_0;
  wire i__carry__3_i_3__3_n_0;
  wire i__carry__3_i_3__4_n_0;
  wire i__carry__3_i_3__5_n_0;
  wire i__carry__3_i_3__6_n_0;
  wire i__carry__3_i_3_n_0;
  wire i__carry__3_i_4__0_n_0;
  wire i__carry__3_i_4__1_n_0;
  wire i__carry__3_i_4__2_n_0;
  wire i__carry__3_i_4__3_n_0;
  wire i__carry__3_i_4__4_n_0;
  wire i__carry__3_i_4__5_n_0;
  wire i__carry__3_i_4__6_n_0;
  wire i__carry__3_i_4_n_0;
  wire i__carry__4_i_1__0_n_0;
  wire i__carry__4_i_1__1_n_0;
  wire i__carry__4_i_1__2_n_0;
  wire i__carry__4_i_1__3_n_0;
  wire i__carry__4_i_1__4_n_0;
  wire i__carry__4_i_1__5_n_0;
  wire i__carry__4_i_1__6_n_0;
  wire i__carry__4_i_1_n_0;
  wire i__carry__4_i_2__0_n_0;
  wire i__carry__4_i_2__1_n_0;
  wire i__carry__4_i_2__2_n_0;
  wire i__carry__4_i_2__3_n_0;
  wire i__carry__4_i_2__4_n_0;
  wire i__carry__4_i_2__5_n_0;
  wire i__carry__4_i_2__6_n_0;
  wire i__carry__4_i_2_n_0;
  wire i__carry__4_i_3__0_n_0;
  wire i__carry__4_i_3__1_n_0;
  wire i__carry__4_i_3__2_n_0;
  wire i__carry__4_i_3__3_n_0;
  wire i__carry__4_i_3__4_n_0;
  wire i__carry__4_i_3__5_n_0;
  wire i__carry__4_i_3__6_n_0;
  wire i__carry__4_i_3_n_0;
  wire i__carry__4_i_4__0_n_0;
  wire i__carry__4_i_4__1_n_0;
  wire i__carry__4_i_4__2_n_0;
  wire i__carry__4_i_4__3_n_0;
  wire i__carry__4_i_4__4_n_0;
  wire i__carry__4_i_4__5_n_0;
  wire i__carry__4_i_4__6_n_0;
  wire i__carry__4_i_4_n_0;
  wire i__carry__4_i_5_n_0;
  wire i__carry__5_i_1__0_n_0;
  wire i__carry__5_i_1__1_n_0;
  wire i__carry__5_i_1__2_n_0;
  wire i__carry__5_i_1__3_n_0;
  wire i__carry__5_i_1__4_n_0;
  wire i__carry__5_i_1__5_n_0;
  wire i__carry__5_i_1_n_0;
  wire i__carry__5_i_2__0_n_0;
  wire i__carry__5_i_2__1_n_0;
  wire i__carry__5_i_2__2_n_0;
  wire i__carry__5_i_2__3_n_0;
  wire i__carry__5_i_2__4_n_0;
  wire i__carry__5_i_2__5_n_0;
  wire i__carry__5_i_2_n_0;
  wire i__carry__5_i_3__0_n_0;
  wire i__carry__5_i_3__1_n_0;
  wire i__carry__5_i_3__2_n_0;
  wire i__carry__5_i_3__3_n_0;
  wire i__carry__5_i_3__4_n_0;
  wire i__carry__5_i_3__5_n_0;
  wire i__carry__5_i_3_n_0;
  wire i__carry__5_i_4__0_n_0;
  wire i__carry__5_i_4__1_n_0;
  wire i__carry__5_i_4__2_n_0;
  wire i__carry__5_i_4__3_n_0;
  wire i__carry__5_i_4__4_n_0;
  wire i__carry__5_i_4__5_n_0;
  wire i__carry__5_i_4_n_0;
  wire i__carry__5_i_5__0_n_0;
  wire i__carry__5_i_5__1_n_0;
  wire i__carry__5_i_5_n_0;
  wire i__carry__6_i_1__0_n_0;
  wire i__carry__6_i_1__1_n_0;
  wire i__carry__6_i_1__2_n_0;
  wire i__carry__6_i_1__3_n_0;
  wire i__carry__6_i_1__4_n_0;
  wire i__carry__6_i_1_n_0;
  wire i__carry__6_i_2__0_n_0;
  wire i__carry__6_i_2__1_n_0;
  wire i__carry__6_i_2__2_n_0;
  wire i__carry__6_i_2__3_n_0;
  wire i__carry__6_i_2__4_n_0;
  wire i__carry__6_i_2_n_0;
  wire i__carry__6_i_3__0_n_0;
  wire i__carry__6_i_3__1_n_0;
  wire i__carry__6_i_3__2_n_0;
  wire i__carry__6_i_3__3_n_0;
  wire i__carry__6_i_3_n_0;
  wire i__carry__6_i_4__0_n_0;
  wire i__carry__6_i_4__1_n_0;
  wire i__carry__6_i_4__2_n_0;
  wire i__carry__6_i_4__3_n_0;
  wire i__carry__6_i_4_n_0;
  wire i__carry_i_1__0_n_0;
  wire i__carry_i_1__1_n_0;
  wire i__carry_i_1__2_n_0;
  wire i__carry_i_1__3_n_0;
  wire i__carry_i_1__4_n_0;
  wire i__carry_i_1__5_n_0;
  wire i__carry_i_1__6_n_0;
  wire i__carry_i_1__7_n_0;
  wire i__carry_i_1_n_0;
  wire i__carry_i_2__0_n_0;
  wire i__carry_i_2__1_n_0;
  wire i__carry_i_2__2_n_0;
  wire i__carry_i_2__3_n_0;
  wire i__carry_i_2__4_n_0;
  wire i__carry_i_2__5_n_0;
  wire i__carry_i_2__6_n_0;
  wire i__carry_i_2__7_n_0;
  wire i__carry_i_2_n_0;
  wire i__carry_i_3__0_n_0;
  wire i__carry_i_3__1_n_0;
  wire i__carry_i_3__2_n_0;
  wire i__carry_i_3__3_n_0;
  wire i__carry_i_3__4_n_0;
  wire i__carry_i_3__5_n_0;
  wire i__carry_i_3__6_n_0;
  wire i__carry_i_3__7_n_0;
  wire i__carry_i_3_n_0;
  wire i__carry_i_4__0_n_0;
  wire i__carry_i_4__1_n_0;
  wire i__carry_i_4__2_n_0;
  wire i__carry_i_4__3_n_0;
  wire i__carry_i_4__4_n_0;
  wire i__carry_i_4__5_n_0;
  wire i__carry_i_4__6_n_0;
  wire i__carry_i_4_n_0;
  wire p_0_in;
  wire \p_0_out_inferred__0/i___0_carry__0_n_0 ;
  wire \p_0_out_inferred__0/i___0_carry__0_n_1 ;
  wire \p_0_out_inferred__0/i___0_carry__0_n_2 ;
  wire \p_0_out_inferred__0/i___0_carry__0_n_3 ;
  wire \p_0_out_inferred__0/i___0_carry__0_n_4 ;
  wire \p_0_out_inferred__0/i___0_carry__0_n_5 ;
  wire \p_0_out_inferred__0/i___0_carry__0_n_6 ;
  wire \p_0_out_inferred__0/i___0_carry__0_n_7 ;
  wire \p_0_out_inferred__0/i___0_carry__1_n_0 ;
  wire \p_0_out_inferred__0/i___0_carry__1_n_1 ;
  wire \p_0_out_inferred__0/i___0_carry__1_n_2 ;
  wire \p_0_out_inferred__0/i___0_carry__1_n_3 ;
  wire \p_0_out_inferred__0/i___0_carry__1_n_4 ;
  wire \p_0_out_inferred__0/i___0_carry__1_n_5 ;
  wire \p_0_out_inferred__0/i___0_carry__1_n_6 ;
  wire \p_0_out_inferred__0/i___0_carry__1_n_7 ;
  wire \p_0_out_inferred__0/i___0_carry__2_n_0 ;
  wire \p_0_out_inferred__0/i___0_carry__2_n_1 ;
  wire \p_0_out_inferred__0/i___0_carry__2_n_2 ;
  wire \p_0_out_inferred__0/i___0_carry__2_n_3 ;
  wire \p_0_out_inferred__0/i___0_carry__2_n_4 ;
  wire \p_0_out_inferred__0/i___0_carry__2_n_5 ;
  wire \p_0_out_inferred__0/i___0_carry__2_n_6 ;
  wire \p_0_out_inferred__0/i___0_carry__2_n_7 ;
  wire \p_0_out_inferred__0/i___0_carry__3_n_0 ;
  wire \p_0_out_inferred__0/i___0_carry__3_n_2 ;
  wire \p_0_out_inferred__0/i___0_carry__3_n_3 ;
  wire \p_0_out_inferred__0/i___0_carry__3_n_5 ;
  wire \p_0_out_inferred__0/i___0_carry__3_n_6 ;
  wire \p_0_out_inferred__0/i___0_carry__3_n_7 ;
  wire \p_0_out_inferred__0/i___0_carry_n_0 ;
  wire \p_0_out_inferred__0/i___0_carry_n_1 ;
  wire \p_0_out_inferred__0/i___0_carry_n_2 ;
  wire \p_0_out_inferred__0/i___0_carry_n_3 ;
  wire \p_0_out_inferred__0/i___0_carry_n_4 ;
  wire \p_0_out_inferred__0/i___0_carry_n_5 ;
  wire \p_0_out_inferred__0/i___0_carry_n_6 ;
  wire \p_0_out_inferred__0/i___106_carry_n_0 ;
  wire \p_0_out_inferred__0/i___106_carry_n_2 ;
  wire \p_0_out_inferred__0/i___106_carry_n_3 ;
  wire \p_0_out_inferred__0/i___106_carry_n_5 ;
  wire \p_0_out_inferred__0/i___106_carry_n_6 ;
  wire \p_0_out_inferred__0/i___112_carry__0_n_0 ;
  wire \p_0_out_inferred__0/i___112_carry__0_n_1 ;
  wire \p_0_out_inferred__0/i___112_carry__0_n_2 ;
  wire \p_0_out_inferred__0/i___112_carry__0_n_3 ;
  wire \p_0_out_inferred__0/i___112_carry__1_n_0 ;
  wire \p_0_out_inferred__0/i___112_carry__1_n_1 ;
  wire \p_0_out_inferred__0/i___112_carry__1_n_2 ;
  wire \p_0_out_inferred__0/i___112_carry__1_n_3 ;
  wire \p_0_out_inferred__0/i___112_carry__2_n_0 ;
  wire \p_0_out_inferred__0/i___112_carry__2_n_1 ;
  wire \p_0_out_inferred__0/i___112_carry__2_n_2 ;
  wire \p_0_out_inferred__0/i___112_carry__2_n_3 ;
  wire \p_0_out_inferred__0/i___112_carry__3_n_0 ;
  wire \p_0_out_inferred__0/i___112_carry__3_n_1 ;
  wire \p_0_out_inferred__0/i___112_carry__3_n_2 ;
  wire \p_0_out_inferred__0/i___112_carry__3_n_3 ;
  wire \p_0_out_inferred__0/i___112_carry__4_n_2 ;
  wire \p_0_out_inferred__0/i___112_carry__4_n_3 ;
  wire \p_0_out_inferred__0/i___112_carry_n_0 ;
  wire \p_0_out_inferred__0/i___112_carry_n_1 ;
  wire \p_0_out_inferred__0/i___112_carry_n_2 ;
  wire \p_0_out_inferred__0/i___112_carry_n_3 ;
  wire \p_0_out_inferred__0/i___38_carry__0_n_0 ;
  wire \p_0_out_inferred__0/i___38_carry__0_n_1 ;
  wire \p_0_out_inferred__0/i___38_carry__0_n_2 ;
  wire \p_0_out_inferred__0/i___38_carry__0_n_3 ;
  wire \p_0_out_inferred__0/i___38_carry__0_n_4 ;
  wire \p_0_out_inferred__0/i___38_carry__0_n_5 ;
  wire \p_0_out_inferred__0/i___38_carry__0_n_6 ;
  wire \p_0_out_inferred__0/i___38_carry__0_n_7 ;
  wire \p_0_out_inferred__0/i___38_carry__1_n_0 ;
  wire \p_0_out_inferred__0/i___38_carry__1_n_1 ;
  wire \p_0_out_inferred__0/i___38_carry__1_n_2 ;
  wire \p_0_out_inferred__0/i___38_carry__1_n_3 ;
  wire \p_0_out_inferred__0/i___38_carry__1_n_4 ;
  wire \p_0_out_inferred__0/i___38_carry__1_n_5 ;
  wire \p_0_out_inferred__0/i___38_carry__1_n_6 ;
  wire \p_0_out_inferred__0/i___38_carry__1_n_7 ;
  wire \p_0_out_inferred__0/i___38_carry__2_n_0 ;
  wire \p_0_out_inferred__0/i___38_carry__2_n_1 ;
  wire \p_0_out_inferred__0/i___38_carry__2_n_2 ;
  wire \p_0_out_inferred__0/i___38_carry__2_n_3 ;
  wire \p_0_out_inferred__0/i___38_carry__2_n_4 ;
  wire \p_0_out_inferred__0/i___38_carry__2_n_5 ;
  wire \p_0_out_inferred__0/i___38_carry__2_n_6 ;
  wire \p_0_out_inferred__0/i___38_carry__2_n_7 ;
  wire \p_0_out_inferred__0/i___38_carry__3_n_1 ;
  wire \p_0_out_inferred__0/i___38_carry__3_n_3 ;
  wire \p_0_out_inferred__0/i___38_carry__3_n_6 ;
  wire \p_0_out_inferred__0/i___38_carry__3_n_7 ;
  wire \p_0_out_inferred__0/i___38_carry_n_0 ;
  wire \p_0_out_inferred__0/i___38_carry_n_1 ;
  wire \p_0_out_inferred__0/i___38_carry_n_2 ;
  wire \p_0_out_inferred__0/i___38_carry_n_3 ;
  wire \p_0_out_inferred__0/i___38_carry_n_4 ;
  wire \p_0_out_inferred__0/i___38_carry_n_5 ;
  wire \p_0_out_inferred__0/i___38_carry_n_6 ;
  wire \p_0_out_inferred__0/i___74_carry__0_n_0 ;
  wire \p_0_out_inferred__0/i___74_carry__0_n_1 ;
  wire \p_0_out_inferred__0/i___74_carry__0_n_2 ;
  wire \p_0_out_inferred__0/i___74_carry__0_n_3 ;
  wire \p_0_out_inferred__0/i___74_carry__0_n_4 ;
  wire \p_0_out_inferred__0/i___74_carry__0_n_5 ;
  wire \p_0_out_inferred__0/i___74_carry__0_n_6 ;
  wire \p_0_out_inferred__0/i___74_carry__0_n_7 ;
  wire \p_0_out_inferred__0/i___74_carry__1_n_0 ;
  wire \p_0_out_inferred__0/i___74_carry__1_n_1 ;
  wire \p_0_out_inferred__0/i___74_carry__1_n_2 ;
  wire \p_0_out_inferred__0/i___74_carry__1_n_3 ;
  wire \p_0_out_inferred__0/i___74_carry__1_n_4 ;
  wire \p_0_out_inferred__0/i___74_carry__1_n_5 ;
  wire \p_0_out_inferred__0/i___74_carry__1_n_6 ;
  wire \p_0_out_inferred__0/i___74_carry__1_n_7 ;
  wire \p_0_out_inferred__0/i___74_carry__2_n_0 ;
  wire \p_0_out_inferred__0/i___74_carry__2_n_1 ;
  wire \p_0_out_inferred__0/i___74_carry__2_n_2 ;
  wire \p_0_out_inferred__0/i___74_carry__2_n_3 ;
  wire \p_0_out_inferred__0/i___74_carry__2_n_4 ;
  wire \p_0_out_inferred__0/i___74_carry__2_n_5 ;
  wire \p_0_out_inferred__0/i___74_carry__2_n_6 ;
  wire \p_0_out_inferred__0/i___74_carry__2_n_7 ;
  wire \p_0_out_inferred__0/i___74_carry_n_0 ;
  wire \p_0_out_inferred__0/i___74_carry_n_1 ;
  wire \p_0_out_inferred__0/i___74_carry_n_2 ;
  wire \p_0_out_inferred__0/i___74_carry_n_3 ;
  wire \p_0_out_inferred__0/i___74_carry_n_4 ;
  wire \p_0_out_inferred__0/i___74_carry_n_5 ;
  wire \p_0_out_inferred__0/i___74_carry_n_6 ;
  wire \p_0_out_inferred__1/i___119_carry__0_n_0 ;
  wire \p_0_out_inferred__1/i___119_carry__0_n_1 ;
  wire \p_0_out_inferred__1/i___119_carry__0_n_2 ;
  wire \p_0_out_inferred__1/i___119_carry__0_n_3 ;
  wire \p_0_out_inferred__1/i___119_carry__0_n_4 ;
  wire \p_0_out_inferred__1/i___119_carry__0_n_5 ;
  wire \p_0_out_inferred__1/i___119_carry__0_n_6 ;
  wire \p_0_out_inferred__1/i___119_carry__0_n_7 ;
  wire \p_0_out_inferred__1/i___119_carry__1_n_0 ;
  wire \p_0_out_inferred__1/i___119_carry__1_n_1 ;
  wire \p_0_out_inferred__1/i___119_carry__1_n_2 ;
  wire \p_0_out_inferred__1/i___119_carry__1_n_3 ;
  wire \p_0_out_inferred__1/i___119_carry__1_n_4 ;
  wire \p_0_out_inferred__1/i___119_carry__1_n_5 ;
  wire \p_0_out_inferred__1/i___119_carry__1_n_6 ;
  wire \p_0_out_inferred__1/i___119_carry__1_n_7 ;
  wire \p_0_out_inferred__1/i___119_carry__2_n_0 ;
  wire \p_0_out_inferred__1/i___119_carry__2_n_1 ;
  wire \p_0_out_inferred__1/i___119_carry__2_n_2 ;
  wire \p_0_out_inferred__1/i___119_carry__2_n_3 ;
  wire \p_0_out_inferred__1/i___119_carry__2_n_4 ;
  wire \p_0_out_inferred__1/i___119_carry__2_n_5 ;
  wire \p_0_out_inferred__1/i___119_carry__2_n_6 ;
  wire \p_0_out_inferred__1/i___119_carry__2_n_7 ;
  wire \p_0_out_inferred__1/i___119_carry__3_n_1 ;
  wire \p_0_out_inferred__1/i___119_carry__3_n_3 ;
  wire \p_0_out_inferred__1/i___119_carry__3_n_6 ;
  wire \p_0_out_inferred__1/i___119_carry__3_n_7 ;
  wire \p_0_out_inferred__1/i___119_carry_n_0 ;
  wire \p_0_out_inferred__1/i___119_carry_n_1 ;
  wire \p_0_out_inferred__1/i___119_carry_n_2 ;
  wire \p_0_out_inferred__1/i___119_carry_n_3 ;
  wire \p_0_out_inferred__1/i___119_carry_n_4 ;
  wire \p_0_out_inferred__1/i___119_carry_n_5 ;
  wire \p_0_out_inferred__1/i___119_carry_n_6 ;
  wire \p_0_out_inferred__1/i___169_carry__0_n_0 ;
  wire \p_0_out_inferred__1/i___169_carry__0_n_1 ;
  wire \p_0_out_inferred__1/i___169_carry__0_n_2 ;
  wire \p_0_out_inferred__1/i___169_carry__0_n_3 ;
  wire \p_0_out_inferred__1/i___169_carry__0_n_4 ;
  wire \p_0_out_inferred__1/i___169_carry__0_n_5 ;
  wire \p_0_out_inferred__1/i___169_carry__0_n_6 ;
  wire \p_0_out_inferred__1/i___169_carry__0_n_7 ;
  wire \p_0_out_inferred__1/i___169_carry__1_n_0 ;
  wire \p_0_out_inferred__1/i___169_carry__1_n_1 ;
  wire \p_0_out_inferred__1/i___169_carry__1_n_2 ;
  wire \p_0_out_inferred__1/i___169_carry__1_n_3 ;
  wire \p_0_out_inferred__1/i___169_carry__1_n_4 ;
  wire \p_0_out_inferred__1/i___169_carry__1_n_5 ;
  wire \p_0_out_inferred__1/i___169_carry__1_n_6 ;
  wire \p_0_out_inferred__1/i___169_carry__1_n_7 ;
  wire \p_0_out_inferred__1/i___169_carry__2_n_0 ;
  wire \p_0_out_inferred__1/i___169_carry__2_n_1 ;
  wire \p_0_out_inferred__1/i___169_carry__2_n_2 ;
  wire \p_0_out_inferred__1/i___169_carry__2_n_3 ;
  wire \p_0_out_inferred__1/i___169_carry__2_n_4 ;
  wire \p_0_out_inferred__1/i___169_carry__2_n_5 ;
  wire \p_0_out_inferred__1/i___169_carry__2_n_6 ;
  wire \p_0_out_inferred__1/i___169_carry__2_n_7 ;
  wire \p_0_out_inferred__1/i___169_carry__3_n_1 ;
  wire \p_0_out_inferred__1/i___169_carry__3_n_3 ;
  wire \p_0_out_inferred__1/i___169_carry__3_n_6 ;
  wire \p_0_out_inferred__1/i___169_carry__3_n_7 ;
  wire \p_0_out_inferred__1/i___169_carry_n_0 ;
  wire \p_0_out_inferred__1/i___169_carry_n_1 ;
  wire \p_0_out_inferred__1/i___169_carry_n_2 ;
  wire \p_0_out_inferred__1/i___169_carry_n_3 ;
  wire \p_0_out_inferred__1/i___169_carry_n_4 ;
  wire \p_0_out_inferred__1/i___169_carry_n_5 ;
  wire \p_0_out_inferred__1/i___169_carry_n_6 ;
  wire \p_0_out_inferred__1/i___169_carry_n_7 ;
  wire \p_0_out_inferred__1/i___221_carry__0_n_0 ;
  wire \p_0_out_inferred__1/i___221_carry__0_n_1 ;
  wire \p_0_out_inferred__1/i___221_carry__0_n_2 ;
  wire \p_0_out_inferred__1/i___221_carry__0_n_3 ;
  wire \p_0_out_inferred__1/i___221_carry__0_n_4 ;
  wire \p_0_out_inferred__1/i___221_carry__0_n_5 ;
  wire \p_0_out_inferred__1/i___221_carry__0_n_6 ;
  wire \p_0_out_inferred__1/i___221_carry__0_n_7 ;
  wire \p_0_out_inferred__1/i___221_carry__1_n_0 ;
  wire \p_0_out_inferred__1/i___221_carry__1_n_1 ;
  wire \p_0_out_inferred__1/i___221_carry__1_n_2 ;
  wire \p_0_out_inferred__1/i___221_carry__1_n_3 ;
  wire \p_0_out_inferred__1/i___221_carry__1_n_4 ;
  wire \p_0_out_inferred__1/i___221_carry__1_n_5 ;
  wire \p_0_out_inferred__1/i___221_carry__1_n_6 ;
  wire \p_0_out_inferred__1/i___221_carry__1_n_7 ;
  wire \p_0_out_inferred__1/i___221_carry__2_n_0 ;
  wire \p_0_out_inferred__1/i___221_carry__2_n_1 ;
  wire \p_0_out_inferred__1/i___221_carry__2_n_2 ;
  wire \p_0_out_inferred__1/i___221_carry__2_n_3 ;
  wire \p_0_out_inferred__1/i___221_carry__2_n_4 ;
  wire \p_0_out_inferred__1/i___221_carry__2_n_5 ;
  wire \p_0_out_inferred__1/i___221_carry__2_n_6 ;
  wire \p_0_out_inferred__1/i___221_carry__2_n_7 ;
  wire \p_0_out_inferred__1/i___221_carry__3_n_0 ;
  wire \p_0_out_inferred__1/i___221_carry__3_n_1 ;
  wire \p_0_out_inferred__1/i___221_carry__3_n_2 ;
  wire \p_0_out_inferred__1/i___221_carry__3_n_3 ;
  wire \p_0_out_inferred__1/i___221_carry__3_n_4 ;
  wire \p_0_out_inferred__1/i___221_carry__3_n_5 ;
  wire \p_0_out_inferred__1/i___221_carry__3_n_6 ;
  wire \p_0_out_inferred__1/i___221_carry__3_n_7 ;
  wire \p_0_out_inferred__1/i___221_carry__4_n_1 ;
  wire \p_0_out_inferred__1/i___221_carry__4_n_2 ;
  wire \p_0_out_inferred__1/i___221_carry__4_n_3 ;
  wire \p_0_out_inferred__1/i___221_carry__4_n_4 ;
  wire \p_0_out_inferred__1/i___221_carry__4_n_5 ;
  wire \p_0_out_inferred__1/i___221_carry__4_n_6 ;
  wire \p_0_out_inferred__1/i___221_carry__4_n_7 ;
  wire \p_0_out_inferred__1/i___221_carry_n_0 ;
  wire \p_0_out_inferred__1/i___221_carry_n_1 ;
  wire \p_0_out_inferred__1/i___221_carry_n_2 ;
  wire \p_0_out_inferred__1/i___221_carry_n_3 ;
  wire \p_0_out_inferred__1/i___221_carry_n_4 ;
  wire \p_0_out_inferred__1/i___221_carry_n_5 ;
  wire \p_0_out_inferred__1/i___221_carry_n_6 ;
  wire \p_0_out_inferred__1/i___221_carry_n_7 ;
  wire \p_0_out_inferred__1/i___36_carry_n_0 ;
  wire \p_0_out_inferred__1/i___36_carry_n_2 ;
  wire \p_0_out_inferred__1/i___36_carry_n_3 ;
  wire \p_0_out_inferred__1/i___36_carry_n_5 ;
  wire \p_0_out_inferred__1/i___36_carry_n_6 ;
  wire \p_0_out_inferred__1/i___42_carry__0_n_0 ;
  wire \p_0_out_inferred__1/i___42_carry__0_n_1 ;
  wire \p_0_out_inferred__1/i___42_carry__0_n_2 ;
  wire \p_0_out_inferred__1/i___42_carry__0_n_3 ;
  wire \p_0_out_inferred__1/i___42_carry__0_n_4 ;
  wire \p_0_out_inferred__1/i___42_carry__0_n_5 ;
  wire \p_0_out_inferred__1/i___42_carry__0_n_6 ;
  wire \p_0_out_inferred__1/i___42_carry__0_n_7 ;
  wire \p_0_out_inferred__1/i___42_carry__1_n_0 ;
  wire \p_0_out_inferred__1/i___42_carry__1_n_1 ;
  wire \p_0_out_inferred__1/i___42_carry__1_n_2 ;
  wire \p_0_out_inferred__1/i___42_carry__1_n_3 ;
  wire \p_0_out_inferred__1/i___42_carry__1_n_4 ;
  wire \p_0_out_inferred__1/i___42_carry__1_n_5 ;
  wire \p_0_out_inferred__1/i___42_carry__1_n_6 ;
  wire \p_0_out_inferred__1/i___42_carry__1_n_7 ;
  wire \p_0_out_inferred__1/i___42_carry__2_n_0 ;
  wire \p_0_out_inferred__1/i___42_carry__2_n_1 ;
  wire \p_0_out_inferred__1/i___42_carry__2_n_2 ;
  wire \p_0_out_inferred__1/i___42_carry__2_n_3 ;
  wire \p_0_out_inferred__1/i___42_carry__2_n_4 ;
  wire \p_0_out_inferred__1/i___42_carry__2_n_5 ;
  wire \p_0_out_inferred__1/i___42_carry__2_n_6 ;
  wire \p_0_out_inferred__1/i___42_carry__2_n_7 ;
  wire \p_0_out_inferred__1/i___42_carry__3_n_0 ;
  wire \p_0_out_inferred__1/i___42_carry__3_n_2 ;
  wire \p_0_out_inferred__1/i___42_carry__3_n_3 ;
  wire \p_0_out_inferred__1/i___42_carry__3_n_5 ;
  wire \p_0_out_inferred__1/i___42_carry__3_n_6 ;
  wire \p_0_out_inferred__1/i___42_carry__3_n_7 ;
  wire \p_0_out_inferred__1/i___42_carry_n_0 ;
  wire \p_0_out_inferred__1/i___42_carry_n_1 ;
  wire \p_0_out_inferred__1/i___42_carry_n_2 ;
  wire \p_0_out_inferred__1/i___42_carry_n_3 ;
  wire \p_0_out_inferred__1/i___42_carry_n_4 ;
  wire \p_0_out_inferred__1/i___42_carry_n_5 ;
  wire \p_0_out_inferred__1/i___42_carry_n_6 ;
  wire \p_0_out_inferred__1/i___80_carry__0_n_0 ;
  wire \p_0_out_inferred__1/i___80_carry__0_n_1 ;
  wire \p_0_out_inferred__1/i___80_carry__0_n_2 ;
  wire \p_0_out_inferred__1/i___80_carry__0_n_3 ;
  wire \p_0_out_inferred__1/i___80_carry__0_n_4 ;
  wire \p_0_out_inferred__1/i___80_carry__0_n_5 ;
  wire \p_0_out_inferred__1/i___80_carry__0_n_6 ;
  wire \p_0_out_inferred__1/i___80_carry__0_n_7 ;
  wire \p_0_out_inferred__1/i___80_carry__1_n_0 ;
  wire \p_0_out_inferred__1/i___80_carry__1_n_1 ;
  wire \p_0_out_inferred__1/i___80_carry__1_n_2 ;
  wire \p_0_out_inferred__1/i___80_carry__1_n_3 ;
  wire \p_0_out_inferred__1/i___80_carry__1_n_4 ;
  wire \p_0_out_inferred__1/i___80_carry__1_n_5 ;
  wire \p_0_out_inferred__1/i___80_carry__1_n_6 ;
  wire \p_0_out_inferred__1/i___80_carry__1_n_7 ;
  wire \p_0_out_inferred__1/i___80_carry__2_n_0 ;
  wire \p_0_out_inferred__1/i___80_carry__2_n_1 ;
  wire \p_0_out_inferred__1/i___80_carry__2_n_2 ;
  wire \p_0_out_inferred__1/i___80_carry__2_n_3 ;
  wire \p_0_out_inferred__1/i___80_carry__2_n_4 ;
  wire \p_0_out_inferred__1/i___80_carry__2_n_5 ;
  wire \p_0_out_inferred__1/i___80_carry__2_n_6 ;
  wire \p_0_out_inferred__1/i___80_carry__2_n_7 ;
  wire \p_0_out_inferred__1/i___80_carry__3_n_0 ;
  wire \p_0_out_inferred__1/i___80_carry__3_n_2 ;
  wire \p_0_out_inferred__1/i___80_carry__3_n_3 ;
  wire \p_0_out_inferred__1/i___80_carry__3_n_5 ;
  wire \p_0_out_inferred__1/i___80_carry__3_n_6 ;
  wire \p_0_out_inferred__1/i___80_carry__3_n_7 ;
  wire \p_0_out_inferred__1/i___80_carry_n_0 ;
  wire \p_0_out_inferred__1/i___80_carry_n_1 ;
  wire \p_0_out_inferred__1/i___80_carry_n_2 ;
  wire \p_0_out_inferred__1/i___80_carry_n_3 ;
  wire \p_0_out_inferred__1/i___80_carry_n_4 ;
  wire \p_0_out_inferred__1/i___80_carry_n_5 ;
  wire \p_0_out_inferred__1/i___80_carry_n_6 ;
  wire \p_0_out_inferred__1/i__carry__0_n_0 ;
  wire \p_0_out_inferred__1/i__carry__0_n_1 ;
  wire \p_0_out_inferred__1/i__carry__0_n_2 ;
  wire \p_0_out_inferred__1/i__carry__0_n_3 ;
  wire \p_0_out_inferred__1/i__carry__0_n_4 ;
  wire \p_0_out_inferred__1/i__carry__0_n_5 ;
  wire \p_0_out_inferred__1/i__carry__0_n_6 ;
  wire \p_0_out_inferred__1/i__carry__0_n_7 ;
  wire \p_0_out_inferred__1/i__carry__1_n_0 ;
  wire \p_0_out_inferred__1/i__carry__1_n_1 ;
  wire \p_0_out_inferred__1/i__carry__1_n_2 ;
  wire \p_0_out_inferred__1/i__carry__1_n_3 ;
  wire \p_0_out_inferred__1/i__carry__1_n_4 ;
  wire \p_0_out_inferred__1/i__carry__1_n_5 ;
  wire \p_0_out_inferred__1/i__carry__1_n_6 ;
  wire \p_0_out_inferred__1/i__carry__1_n_7 ;
  wire \p_0_out_inferred__1/i__carry__2_n_0 ;
  wire \p_0_out_inferred__1/i__carry__2_n_1 ;
  wire \p_0_out_inferred__1/i__carry__2_n_2 ;
  wire \p_0_out_inferred__1/i__carry__2_n_3 ;
  wire \p_0_out_inferred__1/i__carry__2_n_4 ;
  wire \p_0_out_inferred__1/i__carry__2_n_5 ;
  wire \p_0_out_inferred__1/i__carry__2_n_6 ;
  wire \p_0_out_inferred__1/i__carry__2_n_7 ;
  wire \p_0_out_inferred__1/i__carry__3_n_1 ;
  wire \p_0_out_inferred__1/i__carry__3_n_3 ;
  wire \p_0_out_inferred__1/i__carry__3_n_6 ;
  wire \p_0_out_inferred__1/i__carry__3_n_7 ;
  wire \p_0_out_inferred__1/i__carry_n_0 ;
  wire \p_0_out_inferred__1/i__carry_n_1 ;
  wire \p_0_out_inferred__1/i__carry_n_2 ;
  wire \p_0_out_inferred__1/i__carry_n_3 ;
  wire \p_0_out_inferred__1/i__carry_n_4 ;
  wire \p_0_out_inferred__1/i__carry_n_5 ;
  wire \p_0_out_inferred__1/i__carry_n_6 ;
  wire \p_0_out_inferred__34/i__carry__0_n_0 ;
  wire \p_0_out_inferred__34/i__carry__0_n_1 ;
  wire \p_0_out_inferred__34/i__carry__0_n_2 ;
  wire \p_0_out_inferred__34/i__carry__0_n_3 ;
  wire \p_0_out_inferred__34/i__carry__0_n_4 ;
  wire \p_0_out_inferred__34/i__carry__0_n_5 ;
  wire \p_0_out_inferred__34/i__carry__0_n_6 ;
  wire \p_0_out_inferred__34/i__carry__0_n_7 ;
  wire \p_0_out_inferred__34/i__carry__1_n_0 ;
  wire \p_0_out_inferred__34/i__carry__1_n_1 ;
  wire \p_0_out_inferred__34/i__carry__1_n_2 ;
  wire \p_0_out_inferred__34/i__carry__1_n_3 ;
  wire \p_0_out_inferred__34/i__carry__1_n_4 ;
  wire \p_0_out_inferred__34/i__carry__1_n_5 ;
  wire \p_0_out_inferred__34/i__carry__1_n_6 ;
  wire \p_0_out_inferred__34/i__carry__1_n_7 ;
  wire \p_0_out_inferred__34/i__carry__2_n_0 ;
  wire \p_0_out_inferred__34/i__carry__2_n_1 ;
  wire \p_0_out_inferred__34/i__carry__2_n_2 ;
  wire \p_0_out_inferred__34/i__carry__2_n_3 ;
  wire \p_0_out_inferred__34/i__carry__2_n_4 ;
  wire \p_0_out_inferred__34/i__carry__2_n_5 ;
  wire \p_0_out_inferred__34/i__carry__2_n_6 ;
  wire \p_0_out_inferred__34/i__carry__2_n_7 ;
  wire \p_0_out_inferred__34/i__carry__3_n_0 ;
  wire \p_0_out_inferred__34/i__carry__3_n_1 ;
  wire \p_0_out_inferred__34/i__carry__3_n_2 ;
  wire \p_0_out_inferred__34/i__carry__3_n_3 ;
  wire \p_0_out_inferred__34/i__carry__3_n_4 ;
  wire \p_0_out_inferred__34/i__carry__3_n_5 ;
  wire \p_0_out_inferred__34/i__carry__3_n_6 ;
  wire \p_0_out_inferred__34/i__carry__3_n_7 ;
  wire \p_0_out_inferred__34/i__carry__4_n_0 ;
  wire \p_0_out_inferred__34/i__carry__4_n_1 ;
  wire \p_0_out_inferred__34/i__carry__4_n_2 ;
  wire \p_0_out_inferred__34/i__carry__4_n_3 ;
  wire \p_0_out_inferred__34/i__carry__4_n_4 ;
  wire \p_0_out_inferred__34/i__carry__4_n_5 ;
  wire \p_0_out_inferred__34/i__carry__4_n_6 ;
  wire \p_0_out_inferred__34/i__carry__4_n_7 ;
  wire \p_0_out_inferred__34/i__carry__5_n_7 ;
  wire \p_0_out_inferred__34/i__carry_n_0 ;
  wire \p_0_out_inferred__34/i__carry_n_1 ;
  wire \p_0_out_inferred__34/i__carry_n_2 ;
  wire \p_0_out_inferred__34/i__carry_n_3 ;
  wire \p_0_out_inferred__34/i__carry_n_4 ;
  wire \p_0_out_inferred__34/i__carry_n_5 ;
  wire \p_0_out_inferred__34/i__carry_n_6 ;
  wire \p_0_out_inferred__34/i__carry_n_7 ;
  wire \p_0_out_inferred__36/i__carry__0_n_0 ;
  wire \p_0_out_inferred__36/i__carry__0_n_1 ;
  wire \p_0_out_inferred__36/i__carry__0_n_2 ;
  wire \p_0_out_inferred__36/i__carry__0_n_3 ;
  wire \p_0_out_inferred__36/i__carry__0_n_4 ;
  wire \p_0_out_inferred__36/i__carry__0_n_5 ;
  wire \p_0_out_inferred__36/i__carry__0_n_6 ;
  wire \p_0_out_inferred__36/i__carry__0_n_7 ;
  wire \p_0_out_inferred__36/i__carry__1_n_0 ;
  wire \p_0_out_inferred__36/i__carry__1_n_1 ;
  wire \p_0_out_inferred__36/i__carry__1_n_2 ;
  wire \p_0_out_inferred__36/i__carry__1_n_3 ;
  wire \p_0_out_inferred__36/i__carry__1_n_4 ;
  wire \p_0_out_inferred__36/i__carry__1_n_5 ;
  wire \p_0_out_inferred__36/i__carry__1_n_6 ;
  wire \p_0_out_inferred__36/i__carry__1_n_7 ;
  wire \p_0_out_inferred__36/i__carry__2_n_0 ;
  wire \p_0_out_inferred__36/i__carry__2_n_1 ;
  wire \p_0_out_inferred__36/i__carry__2_n_2 ;
  wire \p_0_out_inferred__36/i__carry__2_n_3 ;
  wire \p_0_out_inferred__36/i__carry__2_n_4 ;
  wire \p_0_out_inferred__36/i__carry__2_n_5 ;
  wire \p_0_out_inferred__36/i__carry__2_n_6 ;
  wire \p_0_out_inferred__36/i__carry__2_n_7 ;
  wire \p_0_out_inferred__36/i__carry__3_n_0 ;
  wire \p_0_out_inferred__36/i__carry__3_n_1 ;
  wire \p_0_out_inferred__36/i__carry__3_n_2 ;
  wire \p_0_out_inferred__36/i__carry__3_n_3 ;
  wire \p_0_out_inferred__36/i__carry__3_n_4 ;
  wire \p_0_out_inferred__36/i__carry__3_n_5 ;
  wire \p_0_out_inferred__36/i__carry__3_n_6 ;
  wire \p_0_out_inferred__36/i__carry__3_n_7 ;
  wire \p_0_out_inferred__36/i__carry__4_n_0 ;
  wire \p_0_out_inferred__36/i__carry__4_n_1 ;
  wire \p_0_out_inferred__36/i__carry__4_n_2 ;
  wire \p_0_out_inferred__36/i__carry__4_n_3 ;
  wire \p_0_out_inferred__36/i__carry__4_n_4 ;
  wire \p_0_out_inferred__36/i__carry__4_n_5 ;
  wire \p_0_out_inferred__36/i__carry__4_n_6 ;
  wire \p_0_out_inferred__36/i__carry__4_n_7 ;
  wire \p_0_out_inferred__36/i__carry__5_n_0 ;
  wire \p_0_out_inferred__36/i__carry__5_n_1 ;
  wire \p_0_out_inferred__36/i__carry__5_n_2 ;
  wire \p_0_out_inferred__36/i__carry__5_n_3 ;
  wire \p_0_out_inferred__36/i__carry__5_n_4 ;
  wire \p_0_out_inferred__36/i__carry__5_n_5 ;
  wire \p_0_out_inferred__36/i__carry__5_n_6 ;
  wire \p_0_out_inferred__36/i__carry__5_n_7 ;
  wire \p_0_out_inferred__36/i__carry__6_n_7 ;
  wire \p_0_out_inferred__36/i__carry_n_0 ;
  wire \p_0_out_inferred__36/i__carry_n_1 ;
  wire \p_0_out_inferred__36/i__carry_n_2 ;
  wire \p_0_out_inferred__36/i__carry_n_3 ;
  wire \p_0_out_inferred__36/i__carry_n_4 ;
  wire \p_0_out_inferred__36/i__carry_n_5 ;
  wire \p_0_out_inferred__36/i__carry_n_6 ;
  wire \p_0_out_inferred__36/i__carry_n_7 ;
  wire \p_0_out_inferred__38/i__carry__0_n_0 ;
  wire \p_0_out_inferred__38/i__carry__0_n_1 ;
  wire \p_0_out_inferred__38/i__carry__0_n_2 ;
  wire \p_0_out_inferred__38/i__carry__0_n_3 ;
  wire \p_0_out_inferred__38/i__carry__0_n_4 ;
  wire \p_0_out_inferred__38/i__carry__0_n_5 ;
  wire \p_0_out_inferred__38/i__carry__0_n_6 ;
  wire \p_0_out_inferred__38/i__carry__0_n_7 ;
  wire \p_0_out_inferred__38/i__carry__1_n_0 ;
  wire \p_0_out_inferred__38/i__carry__1_n_1 ;
  wire \p_0_out_inferred__38/i__carry__1_n_2 ;
  wire \p_0_out_inferred__38/i__carry__1_n_3 ;
  wire \p_0_out_inferred__38/i__carry__1_n_4 ;
  wire \p_0_out_inferred__38/i__carry__1_n_5 ;
  wire \p_0_out_inferred__38/i__carry__1_n_6 ;
  wire \p_0_out_inferred__38/i__carry__1_n_7 ;
  wire \p_0_out_inferred__38/i__carry__2_n_0 ;
  wire \p_0_out_inferred__38/i__carry__2_n_1 ;
  wire \p_0_out_inferred__38/i__carry__2_n_2 ;
  wire \p_0_out_inferred__38/i__carry__2_n_3 ;
  wire \p_0_out_inferred__38/i__carry__2_n_4 ;
  wire \p_0_out_inferred__38/i__carry__2_n_5 ;
  wire \p_0_out_inferred__38/i__carry__2_n_6 ;
  wire \p_0_out_inferred__38/i__carry__2_n_7 ;
  wire \p_0_out_inferred__38/i__carry__3_n_0 ;
  wire \p_0_out_inferred__38/i__carry__3_n_1 ;
  wire \p_0_out_inferred__38/i__carry__3_n_2 ;
  wire \p_0_out_inferred__38/i__carry__3_n_3 ;
  wire \p_0_out_inferred__38/i__carry__3_n_4 ;
  wire \p_0_out_inferred__38/i__carry__3_n_5 ;
  wire \p_0_out_inferred__38/i__carry__3_n_6 ;
  wire \p_0_out_inferred__38/i__carry__3_n_7 ;
  wire \p_0_out_inferred__38/i__carry__4_n_0 ;
  wire \p_0_out_inferred__38/i__carry__4_n_1 ;
  wire \p_0_out_inferred__38/i__carry__4_n_2 ;
  wire \p_0_out_inferred__38/i__carry__4_n_3 ;
  wire \p_0_out_inferred__38/i__carry__4_n_4 ;
  wire \p_0_out_inferred__38/i__carry__4_n_5 ;
  wire \p_0_out_inferred__38/i__carry__4_n_6 ;
  wire \p_0_out_inferred__38/i__carry__4_n_7 ;
  wire \p_0_out_inferred__38/i__carry__5_n_0 ;
  wire \p_0_out_inferred__38/i__carry__5_n_1 ;
  wire \p_0_out_inferred__38/i__carry__5_n_2 ;
  wire \p_0_out_inferred__38/i__carry__5_n_3 ;
  wire \p_0_out_inferred__38/i__carry__5_n_4 ;
  wire \p_0_out_inferred__38/i__carry__5_n_5 ;
  wire \p_0_out_inferred__38/i__carry__5_n_6 ;
  wire \p_0_out_inferred__38/i__carry__5_n_7 ;
  wire \p_0_out_inferred__38/i__carry__6_n_3 ;
  wire \p_0_out_inferred__38/i__carry__6_n_6 ;
  wire \p_0_out_inferred__38/i__carry__6_n_7 ;
  wire \p_0_out_inferred__38/i__carry_n_0 ;
  wire \p_0_out_inferred__38/i__carry_n_1 ;
  wire \p_0_out_inferred__38/i__carry_n_2 ;
  wire \p_0_out_inferred__38/i__carry_n_3 ;
  wire \p_0_out_inferred__38/i__carry_n_4 ;
  wire \p_0_out_inferred__38/i__carry_n_5 ;
  wire \p_0_out_inferred__38/i__carry_n_6 ;
  wire \p_0_out_inferred__38/i__carry_n_7 ;
  wire \p_0_out_inferred__40/i__carry__0_n_0 ;
  wire \p_0_out_inferred__40/i__carry__0_n_1 ;
  wire \p_0_out_inferred__40/i__carry__0_n_2 ;
  wire \p_0_out_inferred__40/i__carry__0_n_3 ;
  wire \p_0_out_inferred__40/i__carry__0_n_4 ;
  wire \p_0_out_inferred__40/i__carry__0_n_5 ;
  wire \p_0_out_inferred__40/i__carry__0_n_6 ;
  wire \p_0_out_inferred__40/i__carry__0_n_7 ;
  wire \p_0_out_inferred__40/i__carry__1_n_0 ;
  wire \p_0_out_inferred__40/i__carry__1_n_1 ;
  wire \p_0_out_inferred__40/i__carry__1_n_2 ;
  wire \p_0_out_inferred__40/i__carry__1_n_3 ;
  wire \p_0_out_inferred__40/i__carry__1_n_4 ;
  wire \p_0_out_inferred__40/i__carry__1_n_5 ;
  wire \p_0_out_inferred__40/i__carry__1_n_6 ;
  wire \p_0_out_inferred__40/i__carry__1_n_7 ;
  wire \p_0_out_inferred__40/i__carry__2_n_0 ;
  wire \p_0_out_inferred__40/i__carry__2_n_1 ;
  wire \p_0_out_inferred__40/i__carry__2_n_2 ;
  wire \p_0_out_inferred__40/i__carry__2_n_3 ;
  wire \p_0_out_inferred__40/i__carry__2_n_4 ;
  wire \p_0_out_inferred__40/i__carry__2_n_5 ;
  wire \p_0_out_inferred__40/i__carry__2_n_6 ;
  wire \p_0_out_inferred__40/i__carry__2_n_7 ;
  wire \p_0_out_inferred__40/i__carry__3_n_0 ;
  wire \p_0_out_inferred__40/i__carry__3_n_1 ;
  wire \p_0_out_inferred__40/i__carry__3_n_2 ;
  wire \p_0_out_inferred__40/i__carry__3_n_3 ;
  wire \p_0_out_inferred__40/i__carry__3_n_4 ;
  wire \p_0_out_inferred__40/i__carry__3_n_5 ;
  wire \p_0_out_inferred__40/i__carry__3_n_6 ;
  wire \p_0_out_inferred__40/i__carry__3_n_7 ;
  wire \p_0_out_inferred__40/i__carry__4_n_0 ;
  wire \p_0_out_inferred__40/i__carry__4_n_1 ;
  wire \p_0_out_inferred__40/i__carry__4_n_2 ;
  wire \p_0_out_inferred__40/i__carry__4_n_3 ;
  wire \p_0_out_inferred__40/i__carry__4_n_4 ;
  wire \p_0_out_inferred__40/i__carry__4_n_5 ;
  wire \p_0_out_inferred__40/i__carry__4_n_6 ;
  wire \p_0_out_inferred__40/i__carry__4_n_7 ;
  wire \p_0_out_inferred__40/i__carry__5_n_0 ;
  wire \p_0_out_inferred__40/i__carry__5_n_1 ;
  wire \p_0_out_inferred__40/i__carry__5_n_2 ;
  wire \p_0_out_inferred__40/i__carry__5_n_3 ;
  wire \p_0_out_inferred__40/i__carry__5_n_4 ;
  wire \p_0_out_inferred__40/i__carry__5_n_5 ;
  wire \p_0_out_inferred__40/i__carry__5_n_6 ;
  wire \p_0_out_inferred__40/i__carry__5_n_7 ;
  wire \p_0_out_inferred__40/i__carry__6_n_1 ;
  wire \p_0_out_inferred__40/i__carry__6_n_2 ;
  wire \p_0_out_inferred__40/i__carry__6_n_3 ;
  wire \p_0_out_inferred__40/i__carry__6_n_4 ;
  wire \p_0_out_inferred__40/i__carry__6_n_5 ;
  wire \p_0_out_inferred__40/i__carry__6_n_6 ;
  wire \p_0_out_inferred__40/i__carry__6_n_7 ;
  wire \p_0_out_inferred__40/i__carry_n_0 ;
  wire \p_0_out_inferred__40/i__carry_n_1 ;
  wire \p_0_out_inferred__40/i__carry_n_2 ;
  wire \p_0_out_inferred__40/i__carry_n_3 ;
  wire \p_0_out_inferred__40/i__carry_n_4 ;
  wire \p_0_out_inferred__40/i__carry_n_5 ;
  wire \p_0_out_inferred__40/i__carry_n_6 ;
  wire \p_0_out_inferred__40/i__carry_n_7 ;
  wire \p_0_out_inferred__42/i__carry__0_n_0 ;
  wire \p_0_out_inferred__42/i__carry__0_n_1 ;
  wire \p_0_out_inferred__42/i__carry__0_n_2 ;
  wire \p_0_out_inferred__42/i__carry__0_n_3 ;
  wire \p_0_out_inferred__42/i__carry__0_n_4 ;
  wire \p_0_out_inferred__42/i__carry__0_n_5 ;
  wire \p_0_out_inferred__42/i__carry__0_n_6 ;
  wire \p_0_out_inferred__42/i__carry__0_n_7 ;
  wire \p_0_out_inferred__42/i__carry__1_n_0 ;
  wire \p_0_out_inferred__42/i__carry__1_n_1 ;
  wire \p_0_out_inferred__42/i__carry__1_n_2 ;
  wire \p_0_out_inferred__42/i__carry__1_n_3 ;
  wire \p_0_out_inferred__42/i__carry__1_n_4 ;
  wire \p_0_out_inferred__42/i__carry__1_n_5 ;
  wire \p_0_out_inferred__42/i__carry__1_n_6 ;
  wire \p_0_out_inferred__42/i__carry__1_n_7 ;
  wire \p_0_out_inferred__42/i__carry__2_n_0 ;
  wire \p_0_out_inferred__42/i__carry__2_n_1 ;
  wire \p_0_out_inferred__42/i__carry__2_n_2 ;
  wire \p_0_out_inferred__42/i__carry__2_n_3 ;
  wire \p_0_out_inferred__42/i__carry__2_n_4 ;
  wire \p_0_out_inferred__42/i__carry__2_n_5 ;
  wire \p_0_out_inferred__42/i__carry__2_n_6 ;
  wire \p_0_out_inferred__42/i__carry__2_n_7 ;
  wire \p_0_out_inferred__42/i__carry__3_n_0 ;
  wire \p_0_out_inferred__42/i__carry__3_n_1 ;
  wire \p_0_out_inferred__42/i__carry__3_n_2 ;
  wire \p_0_out_inferred__42/i__carry__3_n_3 ;
  wire \p_0_out_inferred__42/i__carry__3_n_4 ;
  wire \p_0_out_inferred__42/i__carry__3_n_5 ;
  wire \p_0_out_inferred__42/i__carry__3_n_6 ;
  wire \p_0_out_inferred__42/i__carry__3_n_7 ;
  wire \p_0_out_inferred__42/i__carry__4_n_0 ;
  wire \p_0_out_inferred__42/i__carry__4_n_1 ;
  wire \p_0_out_inferred__42/i__carry__4_n_2 ;
  wire \p_0_out_inferred__42/i__carry__4_n_3 ;
  wire \p_0_out_inferred__42/i__carry__4_n_4 ;
  wire \p_0_out_inferred__42/i__carry__4_n_5 ;
  wire \p_0_out_inferred__42/i__carry__4_n_6 ;
  wire \p_0_out_inferred__42/i__carry__4_n_7 ;
  wire \p_0_out_inferred__42/i__carry__5_n_0 ;
  wire \p_0_out_inferred__42/i__carry__5_n_1 ;
  wire \p_0_out_inferred__42/i__carry__5_n_2 ;
  wire \p_0_out_inferred__42/i__carry__5_n_3 ;
  wire \p_0_out_inferred__42/i__carry__5_n_4 ;
  wire \p_0_out_inferred__42/i__carry__5_n_5 ;
  wire \p_0_out_inferred__42/i__carry__5_n_6 ;
  wire \p_0_out_inferred__42/i__carry__5_n_7 ;
  wire \p_0_out_inferred__42/i__carry__6_n_1 ;
  wire \p_0_out_inferred__42/i__carry__6_n_2 ;
  wire \p_0_out_inferred__42/i__carry__6_n_3 ;
  wire \p_0_out_inferred__42/i__carry__6_n_4 ;
  wire \p_0_out_inferred__42/i__carry__6_n_5 ;
  wire \p_0_out_inferred__42/i__carry__6_n_6 ;
  wire \p_0_out_inferred__42/i__carry__6_n_7 ;
  wire \p_0_out_inferred__42/i__carry_n_0 ;
  wire \p_0_out_inferred__42/i__carry_n_1 ;
  wire \p_0_out_inferred__42/i__carry_n_2 ;
  wire \p_0_out_inferred__42/i__carry_n_3 ;
  wire \p_0_out_inferred__42/i__carry_n_4 ;
  wire \p_0_out_inferred__42/i__carry_n_5 ;
  wire \p_0_out_inferred__42/i__carry_n_6 ;
  wire \p_0_out_inferred__42/i__carry_n_7 ;
  wire \p_0_out_inferred__44/i__carry__0_n_0 ;
  wire \p_0_out_inferred__44/i__carry__0_n_1 ;
  wire \p_0_out_inferred__44/i__carry__0_n_2 ;
  wire \p_0_out_inferred__44/i__carry__0_n_3 ;
  wire \p_0_out_inferred__44/i__carry__0_n_4 ;
  wire \p_0_out_inferred__44/i__carry__0_n_5 ;
  wire \p_0_out_inferred__44/i__carry__0_n_6 ;
  wire \p_0_out_inferred__44/i__carry__0_n_7 ;
  wire \p_0_out_inferred__44/i__carry__1_n_0 ;
  wire \p_0_out_inferred__44/i__carry__1_n_1 ;
  wire \p_0_out_inferred__44/i__carry__1_n_2 ;
  wire \p_0_out_inferred__44/i__carry__1_n_3 ;
  wire \p_0_out_inferred__44/i__carry__1_n_4 ;
  wire \p_0_out_inferred__44/i__carry__1_n_5 ;
  wire \p_0_out_inferred__44/i__carry__1_n_6 ;
  wire \p_0_out_inferred__44/i__carry__1_n_7 ;
  wire \p_0_out_inferred__44/i__carry__2_n_0 ;
  wire \p_0_out_inferred__44/i__carry__2_n_1 ;
  wire \p_0_out_inferred__44/i__carry__2_n_2 ;
  wire \p_0_out_inferred__44/i__carry__2_n_3 ;
  wire \p_0_out_inferred__44/i__carry__2_n_4 ;
  wire \p_0_out_inferred__44/i__carry__2_n_5 ;
  wire \p_0_out_inferred__44/i__carry__2_n_6 ;
  wire \p_0_out_inferred__44/i__carry__2_n_7 ;
  wire \p_0_out_inferred__44/i__carry__3_n_0 ;
  wire \p_0_out_inferred__44/i__carry__3_n_1 ;
  wire \p_0_out_inferred__44/i__carry__3_n_2 ;
  wire \p_0_out_inferred__44/i__carry__3_n_3 ;
  wire \p_0_out_inferred__44/i__carry__3_n_4 ;
  wire \p_0_out_inferred__44/i__carry__3_n_5 ;
  wire \p_0_out_inferred__44/i__carry__3_n_6 ;
  wire \p_0_out_inferred__44/i__carry__3_n_7 ;
  wire \p_0_out_inferred__44/i__carry__4_n_0 ;
  wire \p_0_out_inferred__44/i__carry__4_n_1 ;
  wire \p_0_out_inferred__44/i__carry__4_n_2 ;
  wire \p_0_out_inferred__44/i__carry__4_n_3 ;
  wire \p_0_out_inferred__44/i__carry__4_n_4 ;
  wire \p_0_out_inferred__44/i__carry__4_n_5 ;
  wire \p_0_out_inferred__44/i__carry__4_n_6 ;
  wire \p_0_out_inferred__44/i__carry__4_n_7 ;
  wire \p_0_out_inferred__44/i__carry__5_n_0 ;
  wire \p_0_out_inferred__44/i__carry__5_n_1 ;
  wire \p_0_out_inferred__44/i__carry__5_n_2 ;
  wire \p_0_out_inferred__44/i__carry__5_n_3 ;
  wire \p_0_out_inferred__44/i__carry__5_n_4 ;
  wire \p_0_out_inferred__44/i__carry__5_n_5 ;
  wire \p_0_out_inferred__44/i__carry__5_n_6 ;
  wire \p_0_out_inferred__44/i__carry__5_n_7 ;
  wire \p_0_out_inferred__44/i__carry__6_n_2 ;
  wire \p_0_out_inferred__44/i__carry__6_n_3 ;
  wire \p_0_out_inferred__44/i__carry__6_n_5 ;
  wire \p_0_out_inferred__44/i__carry__6_n_6 ;
  wire \p_0_out_inferred__44/i__carry__6_n_7 ;
  wire \p_0_out_inferred__44/i__carry_n_0 ;
  wire \p_0_out_inferred__44/i__carry_n_1 ;
  wire \p_0_out_inferred__44/i__carry_n_2 ;
  wire \p_0_out_inferred__44/i__carry_n_3 ;
  wire \p_0_out_inferred__44/i__carry_n_4 ;
  wire \p_0_out_inferred__44/i__carry_n_5 ;
  wire \p_0_out_inferred__44/i__carry_n_6 ;
  wire \p_0_out_inferred__44/i__carry_n_7 ;
  wire \p_0_out_inferred__46/i__carry__0_n_0 ;
  wire \p_0_out_inferred__46/i__carry__0_n_1 ;
  wire \p_0_out_inferred__46/i__carry__0_n_2 ;
  wire \p_0_out_inferred__46/i__carry__0_n_3 ;
  wire \p_0_out_inferred__46/i__carry__0_n_4 ;
  wire \p_0_out_inferred__46/i__carry__0_n_5 ;
  wire \p_0_out_inferred__46/i__carry__0_n_6 ;
  wire \p_0_out_inferred__46/i__carry__0_n_7 ;
  wire \p_0_out_inferred__46/i__carry__1_n_0 ;
  wire \p_0_out_inferred__46/i__carry__1_n_1 ;
  wire \p_0_out_inferred__46/i__carry__1_n_2 ;
  wire \p_0_out_inferred__46/i__carry__1_n_3 ;
  wire \p_0_out_inferred__46/i__carry__1_n_4 ;
  wire \p_0_out_inferred__46/i__carry__1_n_5 ;
  wire \p_0_out_inferred__46/i__carry__1_n_6 ;
  wire \p_0_out_inferred__46/i__carry__1_n_7 ;
  wire \p_0_out_inferred__46/i__carry__2_n_0 ;
  wire \p_0_out_inferred__46/i__carry__2_n_1 ;
  wire \p_0_out_inferred__46/i__carry__2_n_2 ;
  wire \p_0_out_inferred__46/i__carry__2_n_3 ;
  wire \p_0_out_inferred__46/i__carry__2_n_4 ;
  wire \p_0_out_inferred__46/i__carry__2_n_5 ;
  wire \p_0_out_inferred__46/i__carry__2_n_6 ;
  wire \p_0_out_inferred__46/i__carry__2_n_7 ;
  wire \p_0_out_inferred__46/i__carry__3_n_0 ;
  wire \p_0_out_inferred__46/i__carry__3_n_1 ;
  wire \p_0_out_inferred__46/i__carry__3_n_2 ;
  wire \p_0_out_inferred__46/i__carry__3_n_3 ;
  wire \p_0_out_inferred__46/i__carry__3_n_4 ;
  wire \p_0_out_inferred__46/i__carry__3_n_5 ;
  wire \p_0_out_inferred__46/i__carry__3_n_6 ;
  wire \p_0_out_inferred__46/i__carry__3_n_7 ;
  wire \p_0_out_inferred__46/i__carry__4_n_0 ;
  wire \p_0_out_inferred__46/i__carry__4_n_1 ;
  wire \p_0_out_inferred__46/i__carry__4_n_2 ;
  wire \p_0_out_inferred__46/i__carry__4_n_3 ;
  wire \p_0_out_inferred__46/i__carry__4_n_4 ;
  wire \p_0_out_inferred__46/i__carry__4_n_5 ;
  wire \p_0_out_inferred__46/i__carry__4_n_6 ;
  wire \p_0_out_inferred__46/i__carry__4_n_7 ;
  wire \p_0_out_inferred__46/i__carry__5_n_0 ;
  wire \p_0_out_inferred__46/i__carry__5_n_1 ;
  wire \p_0_out_inferred__46/i__carry__5_n_2 ;
  wire \p_0_out_inferred__46/i__carry__5_n_3 ;
  wire \p_0_out_inferred__46/i__carry__5_n_4 ;
  wire \p_0_out_inferred__46/i__carry__5_n_5 ;
  wire \p_0_out_inferred__46/i__carry__5_n_6 ;
  wire \p_0_out_inferred__46/i__carry__5_n_7 ;
  wire \p_0_out_inferred__46/i__carry__6_n_1 ;
  wire \p_0_out_inferred__46/i__carry__6_n_2 ;
  wire \p_0_out_inferred__46/i__carry__6_n_3 ;
  wire \p_0_out_inferred__46/i__carry__6_n_4 ;
  wire \p_0_out_inferred__46/i__carry__6_n_5 ;
  wire \p_0_out_inferred__46/i__carry__6_n_6 ;
  wire \p_0_out_inferred__46/i__carry__6_n_7 ;
  wire \p_0_out_inferred__46/i__carry_n_0 ;
  wire \p_0_out_inferred__46/i__carry_n_1 ;
  wire \p_0_out_inferred__46/i__carry_n_2 ;
  wire \p_0_out_inferred__46/i__carry_n_3 ;
  wire \p_0_out_inferred__46/i__carry_n_4 ;
  wire \p_0_out_inferred__46/i__carry_n_5 ;
  wire \p_0_out_inferred__46/i__carry_n_6 ;
  wire \p_0_out_inferred__46/i__carry_n_7 ;
  wire \p_0_out_inferred__48/i__carry__0_n_0 ;
  wire \p_0_out_inferred__48/i__carry__0_n_1 ;
  wire \p_0_out_inferred__48/i__carry__0_n_2 ;
  wire \p_0_out_inferred__48/i__carry__0_n_3 ;
  wire \p_0_out_inferred__48/i__carry__0_n_4 ;
  wire \p_0_out_inferred__48/i__carry__0_n_5 ;
  wire \p_0_out_inferred__48/i__carry__0_n_6 ;
  wire \p_0_out_inferred__48/i__carry__0_n_7 ;
  wire \p_0_out_inferred__48/i__carry__1_n_0 ;
  wire \p_0_out_inferred__48/i__carry__1_n_1 ;
  wire \p_0_out_inferred__48/i__carry__1_n_2 ;
  wire \p_0_out_inferred__48/i__carry__1_n_3 ;
  wire \p_0_out_inferred__48/i__carry__1_n_4 ;
  wire \p_0_out_inferred__48/i__carry__1_n_5 ;
  wire \p_0_out_inferred__48/i__carry__1_n_6 ;
  wire \p_0_out_inferred__48/i__carry__1_n_7 ;
  wire \p_0_out_inferred__48/i__carry__2_n_0 ;
  wire \p_0_out_inferred__48/i__carry__2_n_1 ;
  wire \p_0_out_inferred__48/i__carry__2_n_2 ;
  wire \p_0_out_inferred__48/i__carry__2_n_3 ;
  wire \p_0_out_inferred__48/i__carry__2_n_4 ;
  wire \p_0_out_inferred__48/i__carry__2_n_5 ;
  wire \p_0_out_inferred__48/i__carry__2_n_6 ;
  wire \p_0_out_inferred__48/i__carry__2_n_7 ;
  wire \p_0_out_inferred__48/i__carry__3_n_0 ;
  wire \p_0_out_inferred__48/i__carry__3_n_1 ;
  wire \p_0_out_inferred__48/i__carry__3_n_2 ;
  wire \p_0_out_inferred__48/i__carry__3_n_3 ;
  wire \p_0_out_inferred__48/i__carry__3_n_4 ;
  wire \p_0_out_inferred__48/i__carry__3_n_5 ;
  wire \p_0_out_inferred__48/i__carry__3_n_6 ;
  wire \p_0_out_inferred__48/i__carry__3_n_7 ;
  wire \p_0_out_inferred__48/i__carry__4_n_0 ;
  wire \p_0_out_inferred__48/i__carry__4_n_1 ;
  wire \p_0_out_inferred__48/i__carry__4_n_2 ;
  wire \p_0_out_inferred__48/i__carry__4_n_3 ;
  wire \p_0_out_inferred__48/i__carry__4_n_4 ;
  wire \p_0_out_inferred__48/i__carry__4_n_5 ;
  wire \p_0_out_inferred__48/i__carry__4_n_6 ;
  wire \p_0_out_inferred__48/i__carry__4_n_7 ;
  wire \p_0_out_inferred__48/i__carry__5_n_0 ;
  wire \p_0_out_inferred__48/i__carry__5_n_1 ;
  wire \p_0_out_inferred__48/i__carry__5_n_2 ;
  wire \p_0_out_inferred__48/i__carry__5_n_3 ;
  wire \p_0_out_inferred__48/i__carry__5_n_4 ;
  wire \p_0_out_inferred__48/i__carry__5_n_5 ;
  wire \p_0_out_inferred__48/i__carry__5_n_6 ;
  wire \p_0_out_inferred__48/i__carry__5_n_7 ;
  wire \p_0_out_inferred__48/i__carry__6_n_1 ;
  wire \p_0_out_inferred__48/i__carry__6_n_2 ;
  wire \p_0_out_inferred__48/i__carry__6_n_3 ;
  wire \p_0_out_inferred__48/i__carry__6_n_4 ;
  wire \p_0_out_inferred__48/i__carry__6_n_5 ;
  wire \p_0_out_inferred__48/i__carry__6_n_6 ;
  wire \p_0_out_inferred__48/i__carry__6_n_7 ;
  wire \p_0_out_inferred__48/i__carry_n_0 ;
  wire \p_0_out_inferred__48/i__carry_n_1 ;
  wire \p_0_out_inferred__48/i__carry_n_2 ;
  wire \p_0_out_inferred__48/i__carry_n_3 ;
  wire \p_0_out_inferred__48/i__carry_n_4 ;
  wire \p_0_out_inferred__48/i__carry_n_5 ;
  wire [28:5]p_179_out;
  wire p_179_out__12_carry__0_i_1_n_0;
  wire p_179_out__12_carry__0_i_2_n_0;
  wire p_179_out__12_carry__0_i_3_n_0;
  wire p_179_out__12_carry__0_i_4_n_0;
  wire p_179_out__12_carry__0_n_0;
  wire p_179_out__12_carry__0_n_1;
  wire p_179_out__12_carry__0_n_2;
  wire p_179_out__12_carry__0_n_3;
  wire p_179_out__12_carry__0_n_4;
  wire p_179_out__12_carry__0_n_5;
  wire p_179_out__12_carry__0_n_6;
  wire p_179_out__12_carry__0_n_7;
  wire p_179_out__12_carry__1_i_1_n_0;
  wire p_179_out__12_carry__1_i_2_n_0;
  wire p_179_out__12_carry__1_i_3_n_0;
  wire p_179_out__12_carry__1_i_4_n_0;
  wire p_179_out__12_carry__1_n_0;
  wire p_179_out__12_carry__1_n_1;
  wire p_179_out__12_carry__1_n_2;
  wire p_179_out__12_carry__1_n_3;
  wire p_179_out__12_carry__1_n_4;
  wire p_179_out__12_carry__1_n_5;
  wire p_179_out__12_carry__1_n_6;
  wire p_179_out__12_carry__1_n_7;
  wire p_179_out__12_carry__2_i_1_n_0;
  wire p_179_out__12_carry__2_i_2_n_0;
  wire p_179_out__12_carry__2_i_3_n_0;
  wire p_179_out__12_carry__2_i_4_n_0;
  wire p_179_out__12_carry__2_i_5_n_0;
  wire p_179_out__12_carry__2_n_0;
  wire p_179_out__12_carry__2_n_1;
  wire p_179_out__12_carry__2_n_2;
  wire p_179_out__12_carry__2_n_3;
  wire p_179_out__12_carry__2_n_4;
  wire p_179_out__12_carry__2_n_5;
  wire p_179_out__12_carry__2_n_6;
  wire p_179_out__12_carry__2_n_7;
  wire p_179_out__12_carry__3_i_1_n_0;
  wire p_179_out__12_carry__3_i_2_n_0;
  wire p_179_out__12_carry__3_i_3_n_0;
  wire p_179_out__12_carry__3_i_4_n_0;
  wire p_179_out__12_carry__3_n_0;
  wire p_179_out__12_carry__3_n_2;
  wire p_179_out__12_carry__3_n_3;
  wire p_179_out__12_carry__3_n_5;
  wire p_179_out__12_carry__3_n_6;
  wire p_179_out__12_carry__3_n_7;
  wire p_179_out__12_carry_i_1_n_0;
  wire p_179_out__12_carry_i_2_n_0;
  wire p_179_out__12_carry_i_3_n_0;
  wire p_179_out__12_carry_n_0;
  wire p_179_out__12_carry_n_1;
  wire p_179_out__12_carry_n_2;
  wire p_179_out__12_carry_n_3;
  wire p_179_out__12_carry_n_4;
  wire p_179_out__12_carry_n_5;
  wire p_179_out__12_carry_n_6;
  wire p_179_out__51_carry_i_1_n_0;
  wire p_179_out__51_carry_i_2_n_0;
  wire p_179_out__51_carry_n_0;
  wire p_179_out__51_carry_n_2;
  wire p_179_out__51_carry_n_3;
  wire p_179_out__51_carry_n_5;
  wire p_179_out__51_carry_n_6;
  wire p_179_out__60_carry__0_i_1_n_0;
  wire p_179_out__60_carry__0_i_2_n_0;
  wire p_179_out__60_carry__0_i_3_n_0;
  wire p_179_out__60_carry__0_i_4_n_0;
  wire p_179_out__60_carry__0_i_5_n_0;
  wire p_179_out__60_carry__0_i_6_n_0;
  wire p_179_out__60_carry__0_i_7_n_0;
  wire p_179_out__60_carry__0_i_8_n_0;
  wire p_179_out__60_carry__0_n_0;
  wire p_179_out__60_carry__0_n_1;
  wire p_179_out__60_carry__0_n_2;
  wire p_179_out__60_carry__0_n_3;
  wire p_179_out__60_carry__0_n_4;
  wire p_179_out__60_carry__0_n_5;
  wire p_179_out__60_carry__0_n_6;
  wire p_179_out__60_carry__0_n_7;
  wire p_179_out__60_carry__1_i_1_n_0;
  wire p_179_out__60_carry__1_i_2_n_0;
  wire p_179_out__60_carry__1_i_3_n_0;
  wire p_179_out__60_carry__1_i_4_n_0;
  wire p_179_out__60_carry__1_n_0;
  wire p_179_out__60_carry__1_n_1;
  wire p_179_out__60_carry__1_n_2;
  wire p_179_out__60_carry__1_n_3;
  wire p_179_out__60_carry__1_n_4;
  wire p_179_out__60_carry__1_n_5;
  wire p_179_out__60_carry__1_n_6;
  wire p_179_out__60_carry__1_n_7;
  wire p_179_out__60_carry__2_i_1_n_0;
  wire p_179_out__60_carry__2_i_2_n_0;
  wire p_179_out__60_carry__2_i_3_n_0;
  wire p_179_out__60_carry__2_n_0;
  wire p_179_out__60_carry__2_n_1;
  wire p_179_out__60_carry__2_n_2;
  wire p_179_out__60_carry__2_n_3;
  wire p_179_out__60_carry__2_n_4;
  wire p_179_out__60_carry__2_n_5;
  wire p_179_out__60_carry__2_n_6;
  wire p_179_out__60_carry__2_n_7;
  wire p_179_out__60_carry_i_1_n_0;
  wire p_179_out__60_carry_i_2_n_0;
  wire p_179_out__60_carry_i_3_n_0;
  wire p_179_out__60_carry_i_4_n_0;
  wire p_179_out__60_carry_i_5_n_0;
  wire p_179_out__60_carry_i_6_n_0;
  wire p_179_out__60_carry_i_7_n_0;
  wire p_179_out__60_carry_n_0;
  wire p_179_out__60_carry_n_1;
  wire p_179_out__60_carry_n_2;
  wire p_179_out__60_carry_n_3;
  wire p_179_out__60_carry_n_4;
  wire p_179_out__60_carry_n_5;
  wire p_179_out__60_carry_n_6;
  wire p_179_out__60_carry_n_7;
  wire p_179_out__6_carry_i_1_n_0;
  wire p_179_out__6_carry_i_2_n_0;
  wire p_179_out__6_carry_n_0;
  wire p_179_out__6_carry_n_2;
  wire p_179_out__6_carry_n_3;
  wire p_179_out__6_carry_n_5;
  wire p_179_out__6_carry_n_6;
  wire p_179_out__99_carry__0_i_10_n_0;
  wire p_179_out__99_carry__0_i_11_n_0;
  wire p_179_out__99_carry__0_i_1_n_0;
  wire p_179_out__99_carry__0_i_2_n_0;
  wire p_179_out__99_carry__0_i_3_n_0;
  wire p_179_out__99_carry__0_i_4_n_0;
  wire p_179_out__99_carry__0_i_5_n_0;
  wire p_179_out__99_carry__0_i_6_n_0;
  wire p_179_out__99_carry__0_i_7_n_0;
  wire p_179_out__99_carry__0_i_8_n_0;
  wire p_179_out__99_carry__0_i_9_n_0;
  wire p_179_out__99_carry__0_n_0;
  wire p_179_out__99_carry__0_n_1;
  wire p_179_out__99_carry__0_n_2;
  wire p_179_out__99_carry__0_n_3;
  wire p_179_out__99_carry__1_i_10_n_0;
  wire p_179_out__99_carry__1_i_11_n_0;
  wire p_179_out__99_carry__1_i_12_n_0;
  wire p_179_out__99_carry__1_i_1_n_0;
  wire p_179_out__99_carry__1_i_2_n_0;
  wire p_179_out__99_carry__1_i_3_n_0;
  wire p_179_out__99_carry__1_i_4_n_0;
  wire p_179_out__99_carry__1_i_5_n_0;
  wire p_179_out__99_carry__1_i_6_n_0;
  wire p_179_out__99_carry__1_i_7_n_0;
  wire p_179_out__99_carry__1_i_8_n_0;
  wire p_179_out__99_carry__1_i_9_n_0;
  wire p_179_out__99_carry__1_n_0;
  wire p_179_out__99_carry__1_n_1;
  wire p_179_out__99_carry__1_n_2;
  wire p_179_out__99_carry__1_n_3;
  wire p_179_out__99_carry__2_i_10_n_0;
  wire p_179_out__99_carry__2_i_11_n_0;
  wire p_179_out__99_carry__2_i_12_n_0;
  wire p_179_out__99_carry__2_i_1_n_0;
  wire p_179_out__99_carry__2_i_2_n_0;
  wire p_179_out__99_carry__2_i_3_n_0;
  wire p_179_out__99_carry__2_i_4_n_0;
  wire p_179_out__99_carry__2_i_5_n_0;
  wire p_179_out__99_carry__2_i_6_n_0;
  wire p_179_out__99_carry__2_i_7_n_0;
  wire p_179_out__99_carry__2_i_8_n_0;
  wire p_179_out__99_carry__2_i_9_n_0;
  wire p_179_out__99_carry__2_n_0;
  wire p_179_out__99_carry__2_n_1;
  wire p_179_out__99_carry__2_n_2;
  wire p_179_out__99_carry__2_n_3;
  wire p_179_out__99_carry__3_i_10_n_0;
  wire p_179_out__99_carry__3_i_11_n_0;
  wire p_179_out__99_carry__3_i_12_n_0;
  wire p_179_out__99_carry__3_i_1_n_0;
  wire p_179_out__99_carry__3_i_2_n_0;
  wire p_179_out__99_carry__3_i_3_n_0;
  wire p_179_out__99_carry__3_i_4_n_0;
  wire p_179_out__99_carry__3_i_5_n_0;
  wire p_179_out__99_carry__3_i_6_n_0;
  wire p_179_out__99_carry__3_i_7_n_0;
  wire p_179_out__99_carry__3_i_8_n_0;
  wire p_179_out__99_carry__3_i_9_n_0;
  wire p_179_out__99_carry__3_n_0;
  wire p_179_out__99_carry__3_n_1;
  wire p_179_out__99_carry__3_n_2;
  wire p_179_out__99_carry__3_n_3;
  wire p_179_out__99_carry__4_i_10_n_0;
  wire p_179_out__99_carry__4_i_1_n_0;
  wire p_179_out__99_carry__4_i_2_n_0;
  wire p_179_out__99_carry__4_i_3_n_0;
  wire p_179_out__99_carry__4_i_4_n_0;
  wire p_179_out__99_carry__4_i_5_n_0;
  wire p_179_out__99_carry__4_i_6_n_0;
  wire p_179_out__99_carry__4_i_7_n_0;
  wire p_179_out__99_carry__4_i_8_n_3;
  wire p_179_out__99_carry__4_i_9_n_0;
  wire p_179_out__99_carry__4_n_1;
  wire p_179_out__99_carry__4_n_2;
  wire p_179_out__99_carry__4_n_3;
  wire p_179_out__99_carry_i_1_n_0;
  wire p_179_out__99_carry_i_2_n_0;
  wire p_179_out__99_carry_i_3_n_0;
  wire p_179_out__99_carry_i_4_n_0;
  wire p_179_out__99_carry_i_5_n_0;
  wire p_179_out__99_carry_i_6_n_0;
  wire p_179_out__99_carry_i_7_n_0;
  wire p_179_out__99_carry_i_8_n_0;
  wire p_179_out__99_carry_n_0;
  wire p_179_out__99_carry_n_1;
  wire p_179_out__99_carry_n_2;
  wire p_179_out__99_carry_n_3;
  wire p_179_out_carry_i_1_n_0;
  wire p_179_out_carry_i_2_n_0;
  wire p_179_out_carry_n_0;
  wire p_179_out_carry_n_2;
  wire p_179_out_carry_n_3;
  wire p_179_out_carry_n_5;
  wire p_179_out_carry_n_6;
  wire p_179_out_carry_n_7;
  wire [26:2]p_180_out;
  wire p_180_out__0_carry__0_i_1_n_0;
  wire p_180_out__0_carry__0_i_2_n_0;
  wire p_180_out__0_carry__0_i_3_n_0;
  wire p_180_out__0_carry__0_i_4_n_0;
  wire p_180_out__0_carry__0_n_0;
  wire p_180_out__0_carry__0_n_1;
  wire p_180_out__0_carry__0_n_2;
  wire p_180_out__0_carry__0_n_3;
  wire p_180_out__0_carry__0_n_4;
  wire p_180_out__0_carry__0_n_5;
  wire p_180_out__0_carry__0_n_6;
  wire p_180_out__0_carry__0_n_7;
  wire p_180_out__0_carry__1_i_1_n_0;
  wire p_180_out__0_carry__1_i_2_n_0;
  wire p_180_out__0_carry__1_i_3_n_0;
  wire p_180_out__0_carry__1_i_4_n_0;
  wire p_180_out__0_carry__1_n_0;
  wire p_180_out__0_carry__1_n_1;
  wire p_180_out__0_carry__1_n_2;
  wire p_180_out__0_carry__1_n_3;
  wire p_180_out__0_carry__1_n_4;
  wire p_180_out__0_carry__1_n_5;
  wire p_180_out__0_carry__1_n_6;
  wire p_180_out__0_carry__1_n_7;
  wire p_180_out__0_carry__2_i_1_n_0;
  wire p_180_out__0_carry__2_i_2_n_0;
  wire p_180_out__0_carry__2_i_3_n_0;
  wire p_180_out__0_carry__2_i_4_n_0;
  wire p_180_out__0_carry__2_n_0;
  wire p_180_out__0_carry__2_n_1;
  wire p_180_out__0_carry__2_n_2;
  wire p_180_out__0_carry__2_n_3;
  wire p_180_out__0_carry__2_n_4;
  wire p_180_out__0_carry__2_n_5;
  wire p_180_out__0_carry__2_n_6;
  wire p_180_out__0_carry__2_n_7;
  wire p_180_out__0_carry__3_i_1_n_0;
  wire p_180_out__0_carry__3_n_2;
  wire p_180_out__0_carry__3_n_7;
  wire p_180_out__0_carry_i_1_n_0;
  wire p_180_out__0_carry_i_2_n_0;
  wire p_180_out__0_carry_i_3_n_0;
  wire p_180_out__0_carry_n_0;
  wire p_180_out__0_carry_n_1;
  wire p_180_out__0_carry_n_2;
  wire p_180_out__0_carry_n_3;
  wire p_180_out__0_carry_n_4;
  wire p_180_out__0_carry_n_5;
  wire p_180_out__112_carry__0_n_0;
  wire p_180_out__112_carry__0_n_1;
  wire p_180_out__112_carry__0_n_2;
  wire p_180_out__112_carry__0_n_3;
  wire p_180_out__112_carry__0_n_4;
  wire p_180_out__112_carry__0_n_5;
  wire p_180_out__112_carry__0_n_6;
  wire p_180_out__112_carry__0_n_7;
  wire p_180_out__112_carry__1_i_1_n_0;
  wire p_180_out__112_carry__1_n_0;
  wire p_180_out__112_carry__1_n_2;
  wire p_180_out__112_carry__1_n_3;
  wire p_180_out__112_carry__1_n_5;
  wire p_180_out__112_carry__1_n_6;
  wire p_180_out__112_carry__1_n_7;
  wire p_180_out__112_carry_i_1_n_0;
  wire p_180_out__112_carry_n_0;
  wire p_180_out__112_carry_n_1;
  wire p_180_out__112_carry_n_2;
  wire p_180_out__112_carry_n_3;
  wire p_180_out__112_carry_n_4;
  wire p_180_out__112_carry_n_5;
  wire p_180_out__112_carry_n_6;
  wire p_180_out__112_carry_n_7;
  wire p_180_out__134_carry__0_i_10_n_0;
  wire p_180_out__134_carry__0_i_11_n_0;
  wire p_180_out__134_carry__0_i_1_n_0;
  wire p_180_out__134_carry__0_i_2_n_0;
  wire p_180_out__134_carry__0_i_3_n_0;
  wire p_180_out__134_carry__0_i_4_n_0;
  wire p_180_out__134_carry__0_i_5_n_0;
  wire p_180_out__134_carry__0_i_6_n_0;
  wire p_180_out__134_carry__0_i_7_n_0;
  wire p_180_out__134_carry__0_i_8_n_0;
  wire p_180_out__134_carry__0_i_9_n_0;
  wire p_180_out__134_carry__0_n_0;
  wire p_180_out__134_carry__0_n_1;
  wire p_180_out__134_carry__0_n_2;
  wire p_180_out__134_carry__0_n_3;
  wire p_180_out__134_carry__1_i_10_n_0;
  wire p_180_out__134_carry__1_i_11_n_0;
  wire p_180_out__134_carry__1_i_12_n_0;
  wire p_180_out__134_carry__1_i_13_n_0;
  wire p_180_out__134_carry__1_i_14_n_0;
  wire p_180_out__134_carry__1_i_1_n_0;
  wire p_180_out__134_carry__1_i_2_n_0;
  wire p_180_out__134_carry__1_i_3_n_0;
  wire p_180_out__134_carry__1_i_4_n_0;
  wire p_180_out__134_carry__1_i_5_n_0;
  wire p_180_out__134_carry__1_i_6_n_0;
  wire p_180_out__134_carry__1_i_7_n_0;
  wire p_180_out__134_carry__1_i_8_n_0;
  wire p_180_out__134_carry__1_i_9_n_0;
  wire p_180_out__134_carry__1_n_0;
  wire p_180_out__134_carry__1_n_1;
  wire p_180_out__134_carry__1_n_2;
  wire p_180_out__134_carry__1_n_3;
  wire p_180_out__134_carry__2_i_10_n_0;
  wire p_180_out__134_carry__2_i_11_n_0;
  wire p_180_out__134_carry__2_i_12_n_0;
  wire p_180_out__134_carry__2_i_1_n_0;
  wire p_180_out__134_carry__2_i_2_n_0;
  wire p_180_out__134_carry__2_i_3_n_0;
  wire p_180_out__134_carry__2_i_4_n_0;
  wire p_180_out__134_carry__2_i_5_n_0;
  wire p_180_out__134_carry__2_i_6_n_0;
  wire p_180_out__134_carry__2_i_7_n_0;
  wire p_180_out__134_carry__2_i_8_n_0;
  wire p_180_out__134_carry__2_i_9_n_0;
  wire p_180_out__134_carry__2_n_0;
  wire p_180_out__134_carry__2_n_1;
  wire p_180_out__134_carry__2_n_2;
  wire p_180_out__134_carry__2_n_3;
  wire p_180_out__134_carry__3_i_10_n_0;
  wire p_180_out__134_carry__3_i_11_n_0;
  wire p_180_out__134_carry__3_i_1_n_0;
  wire p_180_out__134_carry__3_i_2_n_0;
  wire p_180_out__134_carry__3_i_3_n_0;
  wire p_180_out__134_carry__3_i_4_n_0;
  wire p_180_out__134_carry__3_i_5_n_0;
  wire p_180_out__134_carry__3_i_6_n_0;
  wire p_180_out__134_carry__3_i_7_n_0;
  wire p_180_out__134_carry__3_i_8_n_0;
  wire p_180_out__134_carry__3_i_9_n_0;
  wire p_180_out__134_carry__3_n_0;
  wire p_180_out__134_carry__3_n_1;
  wire p_180_out__134_carry__3_n_2;
  wire p_180_out__134_carry__3_n_3;
  wire p_180_out__134_carry__4_i_1_n_0;
  wire p_180_out__134_carry__4_i_2_n_0;
  wire p_180_out__134_carry__4_i_3_n_0;
  wire p_180_out__134_carry__4_i_4_n_0;
  wire p_180_out__134_carry__4_i_5_n_0;
  wire p_180_out__134_carry__4_n_2;
  wire p_180_out__134_carry__4_n_3;
  wire p_180_out__134_carry_i_1_n_0;
  wire p_180_out__134_carry_i_2_n_0;
  wire p_180_out__134_carry_i_3_n_0;
  wire p_180_out__134_carry_i_4_n_0;
  wire p_180_out__134_carry_i_5_n_0;
  wire p_180_out__134_carry_i_6_n_0;
  wire p_180_out__134_carry_i_7_n_0;
  wire p_180_out__134_carry_i_8_n_0;
  wire p_180_out__134_carry_n_0;
  wire p_180_out__134_carry_n_1;
  wire p_180_out__134_carry_n_2;
  wire p_180_out__134_carry_n_3;
  wire p_180_out__34_carry__0_i_1_n_0;
  wire p_180_out__34_carry__0_i_2_n_0;
  wire p_180_out__34_carry__0_i_3_n_0;
  wire p_180_out__34_carry__0_i_4_n_0;
  wire p_180_out__34_carry__0_n_0;
  wire p_180_out__34_carry__0_n_1;
  wire p_180_out__34_carry__0_n_2;
  wire p_180_out__34_carry__0_n_3;
  wire p_180_out__34_carry__0_n_4;
  wire p_180_out__34_carry__0_n_5;
  wire p_180_out__34_carry__0_n_6;
  wire p_180_out__34_carry__0_n_7;
  wire p_180_out__34_carry__1_i_1_n_0;
  wire p_180_out__34_carry__1_i_2_n_0;
  wire p_180_out__34_carry__1_i_3_n_0;
  wire p_180_out__34_carry__1_i_4_n_0;
  wire p_180_out__34_carry__1_n_0;
  wire p_180_out__34_carry__1_n_1;
  wire p_180_out__34_carry__1_n_2;
  wire p_180_out__34_carry__1_n_3;
  wire p_180_out__34_carry__1_n_4;
  wire p_180_out__34_carry__1_n_5;
  wire p_180_out__34_carry__1_n_6;
  wire p_180_out__34_carry__1_n_7;
  wire p_180_out__34_carry__2_i_1_n_0;
  wire p_180_out__34_carry__2_i_2_n_0;
  wire p_180_out__34_carry__2_i_3_n_0;
  wire p_180_out__34_carry__2_i_4_n_0;
  wire p_180_out__34_carry__2_n_0;
  wire p_180_out__34_carry__2_n_1;
  wire p_180_out__34_carry__2_n_2;
  wire p_180_out__34_carry__2_n_3;
  wire p_180_out__34_carry__2_n_4;
  wire p_180_out__34_carry__2_n_5;
  wire p_180_out__34_carry__2_n_6;
  wire p_180_out__34_carry__2_n_7;
  wire p_180_out__34_carry__3_i_1_n_0;
  wire p_180_out__34_carry__3_i_2_n_0;
  wire p_180_out__34_carry__3_n_0;
  wire p_180_out__34_carry__3_n_2;
  wire p_180_out__34_carry__3_n_3;
  wire p_180_out__34_carry__3_n_5;
  wire p_180_out__34_carry__3_n_6;
  wire p_180_out__34_carry__3_n_7;
  wire p_180_out__34_carry_i_1_n_0;
  wire p_180_out__34_carry_i_2_n_0;
  wire p_180_out__34_carry_i_3_n_0;
  wire p_180_out__34_carry_n_0;
  wire p_180_out__34_carry_n_1;
  wire p_180_out__34_carry_n_2;
  wire p_180_out__34_carry_n_3;
  wire p_180_out__34_carry_n_4;
  wire p_180_out__34_carry_n_5;
  wire p_180_out__34_carry_n_6;
  wire p_180_out__72_carry__0_i_1_n_0;
  wire p_180_out__72_carry__0_i_2_n_0;
  wire p_180_out__72_carry__0_i_3_n_0;
  wire p_180_out__72_carry__0_i_4_n_0;
  wire p_180_out__72_carry__0_n_0;
  wire p_180_out__72_carry__0_n_1;
  wire p_180_out__72_carry__0_n_2;
  wire p_180_out__72_carry__0_n_3;
  wire p_180_out__72_carry__0_n_4;
  wire p_180_out__72_carry__0_n_5;
  wire p_180_out__72_carry__0_n_6;
  wire p_180_out__72_carry__0_n_7;
  wire p_180_out__72_carry__1_i_1_n_0;
  wire p_180_out__72_carry__1_i_2_n_0;
  wire p_180_out__72_carry__1_i_3_n_0;
  wire p_180_out__72_carry__1_i_4_n_0;
  wire p_180_out__72_carry__1_n_0;
  wire p_180_out__72_carry__1_n_1;
  wire p_180_out__72_carry__1_n_2;
  wire p_180_out__72_carry__1_n_3;
  wire p_180_out__72_carry__1_n_4;
  wire p_180_out__72_carry__1_n_5;
  wire p_180_out__72_carry__1_n_6;
  wire p_180_out__72_carry__1_n_7;
  wire p_180_out__72_carry__2_i_1_n_0;
  wire p_180_out__72_carry__2_i_2_n_0;
  wire p_180_out__72_carry__2_i_3_n_0;
  wire p_180_out__72_carry__2_i_4_n_0;
  wire p_180_out__72_carry__2_i_5_n_0;
  wire p_180_out__72_carry__2_n_0;
  wire p_180_out__72_carry__2_n_1;
  wire p_180_out__72_carry__2_n_2;
  wire p_180_out__72_carry__2_n_3;
  wire p_180_out__72_carry__2_n_4;
  wire p_180_out__72_carry__2_n_5;
  wire p_180_out__72_carry__2_n_6;
  wire p_180_out__72_carry__2_n_7;
  wire p_180_out__72_carry__3_i_1_n_0;
  wire p_180_out__72_carry__3_i_2_n_0;
  wire p_180_out__72_carry__3_i_3_n_0;
  wire p_180_out__72_carry__3_i_4_n_0;
  wire p_180_out__72_carry__3_n_0;
  wire p_180_out__72_carry__3_n_2;
  wire p_180_out__72_carry__3_n_3;
  wire p_180_out__72_carry__3_n_5;
  wire p_180_out__72_carry__3_n_6;
  wire p_180_out__72_carry__3_n_7;
  wire p_180_out__72_carry_i_1_n_0;
  wire p_180_out__72_carry_i_2_n_0;
  wire p_180_out__72_carry_i_3_n_0;
  wire p_180_out__72_carry_n_0;
  wire p_180_out__72_carry_n_1;
  wire p_180_out__72_carry_n_2;
  wire p_180_out__72_carry_n_3;
  wire p_180_out__72_carry_n_4;
  wire p_180_out__72_carry_n_5;
  wire p_180_out__72_carry_n_6;
  wire [25:0]p_181_out;
  wire p_181_out__0_carry__0_i_1_n_0;
  wire p_181_out__0_carry__0_i_2_n_0;
  wire p_181_out__0_carry__0_i_3_n_0;
  wire p_181_out__0_carry__0_i_4_n_0;
  wire p_181_out__0_carry__0_n_0;
  wire p_181_out__0_carry__0_n_1;
  wire p_181_out__0_carry__0_n_2;
  wire p_181_out__0_carry__0_n_3;
  wire p_181_out__0_carry__0_n_4;
  wire p_181_out__0_carry__0_n_5;
  wire p_181_out__0_carry__0_n_6;
  wire p_181_out__0_carry__0_n_7;
  wire p_181_out__0_carry__1_i_1_n_0;
  wire p_181_out__0_carry__1_i_2_n_0;
  wire p_181_out__0_carry__1_i_3_n_0;
  wire p_181_out__0_carry__1_i_4_n_0;
  wire p_181_out__0_carry__1_n_0;
  wire p_181_out__0_carry__1_n_1;
  wire p_181_out__0_carry__1_n_2;
  wire p_181_out__0_carry__1_n_3;
  wire p_181_out__0_carry__1_n_4;
  wire p_181_out__0_carry__1_n_5;
  wire p_181_out__0_carry__1_n_6;
  wire p_181_out__0_carry__1_n_7;
  wire p_181_out__0_carry__2_i_1_n_0;
  wire p_181_out__0_carry__2_i_2_n_0;
  wire p_181_out__0_carry__2_i_3_n_0;
  wire p_181_out__0_carry__2_i_4_n_0;
  wire p_181_out__0_carry__2_n_0;
  wire p_181_out__0_carry__2_n_1;
  wire p_181_out__0_carry__2_n_2;
  wire p_181_out__0_carry__2_n_3;
  wire p_181_out__0_carry__2_n_4;
  wire p_181_out__0_carry__2_n_5;
  wire p_181_out__0_carry__2_n_6;
  wire p_181_out__0_carry__2_n_7;
  wire p_181_out__0_carry__3_i_1_n_0;
  wire p_181_out__0_carry__3_n_2;
  wire p_181_out__0_carry__3_n_7;
  wire p_181_out__0_carry_i_1_n_0;
  wire p_181_out__0_carry_i_2_n_0;
  wire p_181_out__0_carry_i_3_n_0;
  wire p_181_out__0_carry_n_0;
  wire p_181_out__0_carry_n_1;
  wire p_181_out__0_carry_n_2;
  wire p_181_out__0_carry_n_3;
  wire p_181_out__0_carry_n_4;
  wire p_181_out__0_carry_n_5;
  wire p_181_out__0_carry_n_6;
  wire p_181_out__115_carry__0_i_1_n_0;
  wire p_181_out__115_carry__0_i_2_n_0;
  wire p_181_out__115_carry__0_i_3_n_0;
  wire p_181_out__115_carry__0_i_4_n_0;
  wire p_181_out__115_carry__0_i_5_n_0;
  wire p_181_out__115_carry__0_i_6_n_0;
  wire p_181_out__115_carry__0_i_7_n_0;
  wire p_181_out__115_carry__0_i_8_n_0;
  wire p_181_out__115_carry__0_n_0;
  wire p_181_out__115_carry__0_n_1;
  wire p_181_out__115_carry__0_n_2;
  wire p_181_out__115_carry__0_n_3;
  wire p_181_out__115_carry__1_i_1_n_0;
  wire p_181_out__115_carry__1_i_2_n_0;
  wire p_181_out__115_carry__1_i_3_n_0;
  wire p_181_out__115_carry__1_i_4_n_0;
  wire p_181_out__115_carry__1_i_5_n_0;
  wire p_181_out__115_carry__1_i_6_n_0;
  wire p_181_out__115_carry__1_i_7_n_0;
  wire p_181_out__115_carry__1_i_8_n_0;
  wire p_181_out__115_carry__1_n_0;
  wire p_181_out__115_carry__1_n_1;
  wire p_181_out__115_carry__1_n_2;
  wire p_181_out__115_carry__1_n_3;
  wire p_181_out__115_carry__2_i_1_n_0;
  wire p_181_out__115_carry__2_i_2_n_0;
  wire p_181_out__115_carry__2_i_3_n_0;
  wire p_181_out__115_carry__2_i_4_n_0;
  wire p_181_out__115_carry__2_i_5_n_0;
  wire p_181_out__115_carry__2_i_6_n_0;
  wire p_181_out__115_carry__2_i_7_n_0;
  wire p_181_out__115_carry__2_i_8_n_0;
  wire p_181_out__115_carry__2_n_0;
  wire p_181_out__115_carry__2_n_1;
  wire p_181_out__115_carry__2_n_2;
  wire p_181_out__115_carry__2_n_3;
  wire p_181_out__115_carry__3_i_1_n_0;
  wire p_181_out__115_carry__3_i_2_n_0;
  wire p_181_out__115_carry__3_i_3_n_0;
  wire p_181_out__115_carry__3_i_4_n_0;
  wire p_181_out__115_carry__3_i_5_n_0;
  wire p_181_out__115_carry__3_i_6_n_0;
  wire p_181_out__115_carry__3_i_7_n_0;
  wire p_181_out__115_carry__3_i_8_n_0;
  wire p_181_out__115_carry__3_n_0;
  wire p_181_out__115_carry__3_n_1;
  wire p_181_out__115_carry__3_n_2;
  wire p_181_out__115_carry__3_n_3;
  wire p_181_out__115_carry__4_i_1_n_0;
  wire p_181_out__115_carry__4_i_2_n_0;
  wire p_181_out__115_carry__4_i_3_n_0;
  wire p_181_out__115_carry__4_i_4_n_3;
  wire p_181_out__115_carry__4_n_3;
  wire p_181_out__115_carry_i_1_n_0;
  wire p_181_out__115_carry_i_2_n_0;
  wire p_181_out__115_carry_i_3_n_0;
  wire p_181_out__115_carry_i_4_n_0;
  wire p_181_out__115_carry_i_5_n_0;
  wire p_181_out__115_carry_i_6_n_0;
  wire p_181_out__115_carry_i_7_n_0;
  wire p_181_out__115_carry_i_8_n_0;
  wire p_181_out__115_carry_n_0;
  wire p_181_out__115_carry_n_1;
  wire p_181_out__115_carry_n_2;
  wire p_181_out__115_carry_n_3;
  wire p_181_out__34_carry__0_i_1_n_0;
  wire p_181_out__34_carry__0_i_2_n_0;
  wire p_181_out__34_carry__0_i_3_n_0;
  wire p_181_out__34_carry__0_i_4_n_0;
  wire p_181_out__34_carry__0_n_0;
  wire p_181_out__34_carry__0_n_1;
  wire p_181_out__34_carry__0_n_2;
  wire p_181_out__34_carry__0_n_3;
  wire p_181_out__34_carry__0_n_4;
  wire p_181_out__34_carry__0_n_5;
  wire p_181_out__34_carry__0_n_6;
  wire p_181_out__34_carry__0_n_7;
  wire p_181_out__34_carry__1_i_1_n_0;
  wire p_181_out__34_carry__1_i_2_n_0;
  wire p_181_out__34_carry__1_i_3_n_0;
  wire p_181_out__34_carry__1_i_4_n_0;
  wire p_181_out__34_carry__1_n_0;
  wire p_181_out__34_carry__1_n_1;
  wire p_181_out__34_carry__1_n_2;
  wire p_181_out__34_carry__1_n_3;
  wire p_181_out__34_carry__1_n_4;
  wire p_181_out__34_carry__1_n_5;
  wire p_181_out__34_carry__1_n_6;
  wire p_181_out__34_carry__1_n_7;
  wire p_181_out__34_carry__2_i_1_n_0;
  wire p_181_out__34_carry__2_i_2_n_0;
  wire p_181_out__34_carry__2_i_3_n_0;
  wire p_181_out__34_carry__2_i_4_n_0;
  wire p_181_out__34_carry__2_n_0;
  wire p_181_out__34_carry__2_n_1;
  wire p_181_out__34_carry__2_n_2;
  wire p_181_out__34_carry__2_n_3;
  wire p_181_out__34_carry__2_n_4;
  wire p_181_out__34_carry__2_n_5;
  wire p_181_out__34_carry__2_n_6;
  wire p_181_out__34_carry__2_n_7;
  wire p_181_out__34_carry__3_i_1_n_0;
  wire p_181_out__34_carry__3_i_2_n_0;
  wire p_181_out__34_carry__3_n_1;
  wire p_181_out__34_carry__3_n_3;
  wire p_181_out__34_carry__3_n_6;
  wire p_181_out__34_carry__3_n_7;
  wire p_181_out__34_carry_i_1_n_0;
  wire p_181_out__34_carry_i_2_n_0;
  wire p_181_out__34_carry_i_3_n_0;
  wire p_181_out__34_carry_n_0;
  wire p_181_out__34_carry_n_1;
  wire p_181_out__34_carry_n_2;
  wire p_181_out__34_carry_n_3;
  wire p_181_out__34_carry_n_4;
  wire p_181_out__34_carry_n_5;
  wire p_181_out__34_carry_n_6;
  wire p_181_out__74_carry__0_i_1_n_0;
  wire p_181_out__74_carry__0_i_2_n_0;
  wire p_181_out__74_carry__0_i_3_n_0;
  wire p_181_out__74_carry__0_i_4_n_0;
  wire p_181_out__74_carry__0_i_5_n_0;
  wire p_181_out__74_carry__0_i_6_n_0;
  wire p_181_out__74_carry__0_i_7_n_0;
  wire p_181_out__74_carry__0_n_0;
  wire p_181_out__74_carry__0_n_1;
  wire p_181_out__74_carry__0_n_2;
  wire p_181_out__74_carry__0_n_3;
  wire p_181_out__74_carry__0_n_4;
  wire p_181_out__74_carry__0_n_5;
  wire p_181_out__74_carry__0_n_6;
  wire p_181_out__74_carry__0_n_7;
  wire p_181_out__74_carry__1_i_1_n_0;
  wire p_181_out__74_carry__1_i_2_n_0;
  wire p_181_out__74_carry__1_i_3_n_0;
  wire p_181_out__74_carry__1_i_4_n_0;
  wire p_181_out__74_carry__1_i_5_n_0;
  wire p_181_out__74_carry__1_i_6_n_0;
  wire p_181_out__74_carry__1_n_0;
  wire p_181_out__74_carry__1_n_1;
  wire p_181_out__74_carry__1_n_2;
  wire p_181_out__74_carry__1_n_3;
  wire p_181_out__74_carry__1_n_4;
  wire p_181_out__74_carry__1_n_5;
  wire p_181_out__74_carry__1_n_6;
  wire p_181_out__74_carry__1_n_7;
  wire p_181_out__74_carry__2_i_1_n_0;
  wire p_181_out__74_carry__2_i_2_n_0;
  wire p_181_out__74_carry__2_i_3_n_0;
  wire p_181_out__74_carry__2_n_0;
  wire p_181_out__74_carry__2_n_1;
  wire p_181_out__74_carry__2_n_2;
  wire p_181_out__74_carry__2_n_3;
  wire p_181_out__74_carry__2_n_4;
  wire p_181_out__74_carry__2_n_5;
  wire p_181_out__74_carry__2_n_6;
  wire p_181_out__74_carry__2_n_7;
  wire p_181_out__74_carry_i_1_n_0;
  wire p_181_out__74_carry_i_2_n_0;
  wire p_181_out__74_carry_i_3_n_0;
  wire p_181_out__74_carry_i_4_n_0;
  wire p_181_out__74_carry_i_5_n_0;
  wire p_181_out__74_carry_i_6_n_0;
  wire p_181_out__74_carry_i_7_n_0;
  wire p_181_out__74_carry_n_0;
  wire p_181_out__74_carry_n_1;
  wire p_181_out__74_carry_n_2;
  wire p_181_out__74_carry_n_3;
  wire p_181_out__74_carry_n_4;
  wire p_181_out__74_carry_n_5;
  wire p_181_out__74_carry_n_6;
  wire p_181_out__74_carry_n_7;
  wire [23:3]p_182_out;
  wire p_182_out__11_carry__0_i_1_n_0;
  wire p_182_out__11_carry__0_i_2_n_0;
  wire p_182_out__11_carry__0_i_3_n_0;
  wire p_182_out__11_carry__0_i_4_n_0;
  wire p_182_out__11_carry__0_n_0;
  wire p_182_out__11_carry__0_n_1;
  wire p_182_out__11_carry__0_n_2;
  wire p_182_out__11_carry__0_n_3;
  wire p_182_out__11_carry__0_n_4;
  wire p_182_out__11_carry__0_n_5;
  wire p_182_out__11_carry__0_n_6;
  wire p_182_out__11_carry__0_n_7;
  wire p_182_out__11_carry__1_i_1_n_0;
  wire p_182_out__11_carry__1_i_2_n_0;
  wire p_182_out__11_carry__1_i_3_n_0;
  wire p_182_out__11_carry__1_i_4_n_0;
  wire p_182_out__11_carry__1_n_0;
  wire p_182_out__11_carry__1_n_1;
  wire p_182_out__11_carry__1_n_2;
  wire p_182_out__11_carry__1_n_3;
  wire p_182_out__11_carry__1_n_4;
  wire p_182_out__11_carry__1_n_5;
  wire p_182_out__11_carry__1_n_6;
  wire p_182_out__11_carry__1_n_7;
  wire p_182_out__11_carry__2_i_1_n_0;
  wire p_182_out__11_carry__2_i_2_n_0;
  wire p_182_out__11_carry__2_i_3_n_0;
  wire p_182_out__11_carry__2_i_4_n_0;
  wire p_182_out__11_carry__2_n_0;
  wire p_182_out__11_carry__2_n_1;
  wire p_182_out__11_carry__2_n_2;
  wire p_182_out__11_carry__2_n_3;
  wire p_182_out__11_carry__2_n_4;
  wire p_182_out__11_carry__2_n_5;
  wire p_182_out__11_carry__2_n_6;
  wire p_182_out__11_carry__2_n_7;
  wire p_182_out__11_carry__3_i_1_n_0;
  wire p_182_out__11_carry__3_i_2_n_0;
  wire p_182_out__11_carry__3_n_1;
  wire p_182_out__11_carry__3_n_3;
  wire p_182_out__11_carry__3_n_6;
  wire p_182_out__11_carry__3_n_7;
  wire p_182_out__11_carry_i_1_n_0;
  wire p_182_out__11_carry_i_2_n_0;
  wire p_182_out__11_carry_i_3_n_0;
  wire p_182_out__11_carry_n_0;
  wire p_182_out__11_carry_n_1;
  wire p_182_out__11_carry_n_2;
  wire p_182_out__11_carry_n_3;
  wire p_182_out__11_carry_n_4;
  wire p_182_out__11_carry_n_5;
  wire p_182_out__11_carry_n_6;
  wire p_182_out__3_carry_i_1_n_0;
  wire p_182_out__3_carry_i_2_n_0;
  wire p_182_out__3_carry_i_3_n_0;
  wire p_182_out__3_carry_n_0;
  wire p_182_out__3_carry_n_1;
  wire p_182_out__3_carry_n_2;
  wire p_182_out__3_carry_n_3;
  wire p_182_out__3_carry_n_4;
  wire p_182_out__3_carry_n_5;
  wire p_182_out__3_carry_n_6;
  wire p_182_out__3_carry_n_7;
  wire p_182_out__48_carry__0_i_1_n_0;
  wire p_182_out__48_carry__0_n_0;
  wire p_182_out__48_carry__0_n_1;
  wire p_182_out__48_carry__0_n_2;
  wire p_182_out__48_carry__0_n_3;
  wire p_182_out__48_carry__0_n_4;
  wire p_182_out__48_carry__0_n_5;
  wire p_182_out__48_carry__0_n_6;
  wire p_182_out__48_carry__0_n_7;
  wire p_182_out__48_carry__1_n_7;
  wire p_182_out__48_carry_i_1_n_0;
  wire p_182_out__48_carry_n_0;
  wire p_182_out__48_carry_n_1;
  wire p_182_out__48_carry_n_2;
  wire p_182_out__48_carry_n_3;
  wire p_182_out__48_carry_n_4;
  wire p_182_out__48_carry_n_5;
  wire p_182_out__48_carry_n_6;
  wire p_182_out__48_carry_n_7;
  wire p_182_out__64_carry__0_i_1_n_0;
  wire p_182_out__64_carry__0_i_2_n_0;
  wire p_182_out__64_carry__0_i_3_n_0;
  wire p_182_out__64_carry__0_i_4_n_0;
  wire p_182_out__64_carry__0_i_5_n_0;
  wire p_182_out__64_carry__0_i_6_n_0;
  wire p_182_out__64_carry__0_i_7_n_0;
  wire p_182_out__64_carry__0_i_8_n_0;
  wire p_182_out__64_carry__0_n_0;
  wire p_182_out__64_carry__0_n_1;
  wire p_182_out__64_carry__0_n_2;
  wire p_182_out__64_carry__0_n_3;
  wire p_182_out__64_carry__1_i_1_n_0;
  wire p_182_out__64_carry__1_i_2_n_0;
  wire p_182_out__64_carry__1_i_3_n_0;
  wire p_182_out__64_carry__1_i_4_n_0;
  wire p_182_out__64_carry__1_i_5_n_0;
  wire p_182_out__64_carry__1_i_6_n_0;
  wire p_182_out__64_carry__1_i_7_n_0;
  wire p_182_out__64_carry__1_i_8_n_0;
  wire p_182_out__64_carry__1_n_0;
  wire p_182_out__64_carry__1_n_1;
  wire p_182_out__64_carry__1_n_2;
  wire p_182_out__64_carry__1_n_3;
  wire p_182_out__64_carry__2_i_1_n_0;
  wire p_182_out__64_carry__2_i_2_n_0;
  wire p_182_out__64_carry__2_i_3_n_0;
  wire p_182_out__64_carry__2_i_4_n_0;
  wire p_182_out__64_carry__2_i_5_n_0;
  wire p_182_out__64_carry__2_i_6_n_0;
  wire p_182_out__64_carry__2_i_7_n_0;
  wire p_182_out__64_carry__2_i_8_n_0;
  wire p_182_out__64_carry__2_i_9_n_3;
  wire p_182_out__64_carry__2_n_0;
  wire p_182_out__64_carry__2_n_1;
  wire p_182_out__64_carry__2_n_2;
  wire p_182_out__64_carry__2_n_3;
  wire p_182_out__64_carry__3_i_1_n_0;
  wire p_182_out__64_carry__3_i_2_n_0;
  wire p_182_out__64_carry__3_i_3_n_0;
  wire p_182_out__64_carry__3_i_4_n_0;
  wire p_182_out__64_carry__3_i_5_n_0;
  wire p_182_out__64_carry__3_i_6_n_0;
  wire p_182_out__64_carry__3_n_1;
  wire p_182_out__64_carry__3_n_2;
  wire p_182_out__64_carry__3_n_3;
  wire p_182_out__64_carry_i_1_n_0;
  wire p_182_out__64_carry_i_2_n_0;
  wire p_182_out__64_carry_i_3_n_0;
  wire p_182_out__64_carry_i_4_n_0;
  wire p_182_out__64_carry_i_5_n_0;
  wire p_182_out__64_carry_i_6_n_0;
  wire p_182_out__64_carry_i_7_n_0;
  wire p_182_out__64_carry_i_8_n_0;
  wire p_182_out__64_carry_n_0;
  wire p_182_out__64_carry_n_1;
  wire p_182_out__64_carry_n_2;
  wire p_182_out__64_carry_n_3;
  wire [30:7]p_1_in;
  wire reset_n;
  wire \samples[9][6]_i_1_n_0 ;
  wire [23:2]\samples_reg[0]_6 ;
  wire [25:0]\samples_reg[2]_9 ;
  wire [26:1]\samples_reg[4]_2 ;
  wire [28:5]\samples_reg[6]_3 ;
  wire [30:3]\samples_reg[8]_4 ;
  wire [30:1]\samples_reg[9]_5 ;
  wire \sum[0][17]_i_10_n_0 ;
  wire \sum[0][17]_i_11_n_0 ;
  wire \sum[0][17]_i_13_n_0 ;
  wire \sum[0][17]_i_14_n_0 ;
  wire \sum[0][17]_i_15_n_0 ;
  wire \sum[0][17]_i_16_n_0 ;
  wire \sum[0][17]_i_17_n_0 ;
  wire \sum[0][17]_i_18_n_0 ;
  wire \sum[0][17]_i_19_n_0 ;
  wire \sum[0][17]_i_20_n_0 ;
  wire \sum[0][17]_i_3_n_0 ;
  wire \sum[0][17]_i_4_n_0 ;
  wire \sum[0][17]_i_5_n_0 ;
  wire \sum[0][17]_i_6_n_0 ;
  wire \sum[0][17]_i_8_n_0 ;
  wire \sum[0][17]_i_9_n_0 ;
  wire \sum[0][21]_i_2_n_0 ;
  wire \sum[0][21]_i_3_n_0 ;
  wire \sum[0][21]_i_4_n_0 ;
  wire \sum[0][21]_i_5_n_0 ;
  wire \sum[0][25]_i_2_n_0 ;
  wire \sum[0][25]_i_3_n_0 ;
  wire \sum[0][25]_i_4_n_0 ;
  wire \sum[0][25]_i_5_n_0 ;
  wire \sum[0][25]_i_6_n_0 ;
  wire \sum[0][29]_i_2_n_0 ;
  wire \sum[0][29]_i_3_n_0 ;
  wire \sum[0][29]_i_4_n_0 ;
  wire \sum[0][29]_i_5_n_0 ;
  wire \sum[0][31]_i_2_n_0 ;
  wire \sum[0][31]_i_3_n_0 ;
  wire \sum[9][11]_i_2_n_0 ;
  wire \sum[9][11]_i_3_n_0 ;
  wire \sum[9][11]_i_4_n_0 ;
  wire \sum[9][11]_i_5_n_0 ;
  wire \sum[9][15]_i_2_n_0 ;
  wire \sum[9][15]_i_3_n_0 ;
  wire \sum[9][15]_i_4_n_0 ;
  wire \sum[9][15]_i_5_n_0 ;
  wire \sum[9][19]_i_2_n_0 ;
  wire \sum[9][19]_i_3_n_0 ;
  wire \sum[9][19]_i_4_n_0 ;
  wire \sum[9][19]_i_5_n_0 ;
  wire \sum[9][23]_i_2_n_0 ;
  wire \sum[9][23]_i_3_n_0 ;
  wire \sum[9][23]_i_4_n_0 ;
  wire \sum[9][23]_i_5_n_0 ;
  wire \sum[9][27]_i_2_n_0 ;
  wire \sum[9][27]_i_3_n_0 ;
  wire \sum[9][27]_i_4_n_0 ;
  wire \sum[9][27]_i_5_n_0 ;
  wire \sum[9][31]_i_2_n_0 ;
  wire \sum[9][31]_i_3_n_0 ;
  wire \sum[9][31]_i_4_n_0 ;
  wire \sum[9][31]_i_5_n_0 ;
  wire \sum[9][3]_i_2_n_0 ;
  wire \sum[9][3]_i_3_n_0 ;
  wire \sum[9][3]_i_4_n_0 ;
  wire \sum[9][3]_i_5_n_0 ;
  wire \sum[9][7]_i_2_n_0 ;
  wire \sum[9][7]_i_3_n_0 ;
  wire \sum[9][7]_i_4_n_0 ;
  wire \sum[9][7]_i_5_n_0 ;
  wire \sum_reg[0][17]_i_12_n_0 ;
  wire \sum_reg[0][17]_i_12_n_1 ;
  wire \sum_reg[0][17]_i_12_n_2 ;
  wire \sum_reg[0][17]_i_12_n_3 ;
  wire \sum_reg[0][17]_i_1_n_0 ;
  wire \sum_reg[0][17]_i_1_n_1 ;
  wire \sum_reg[0][17]_i_1_n_2 ;
  wire \sum_reg[0][17]_i_1_n_3 ;
  wire \sum_reg[0][17]_i_1_n_4 ;
  wire \sum_reg[0][17]_i_1_n_5 ;
  wire \sum_reg[0][17]_i_2_n_0 ;
  wire \sum_reg[0][17]_i_2_n_1 ;
  wire \sum_reg[0][17]_i_2_n_2 ;
  wire \sum_reg[0][17]_i_2_n_3 ;
  wire \sum_reg[0][17]_i_7_n_0 ;
  wire \sum_reg[0][17]_i_7_n_1 ;
  wire \sum_reg[0][17]_i_7_n_2 ;
  wire \sum_reg[0][17]_i_7_n_3 ;
  wire \sum_reg[0][21]_i_1_n_0 ;
  wire \sum_reg[0][21]_i_1_n_1 ;
  wire \sum_reg[0][21]_i_1_n_2 ;
  wire \sum_reg[0][21]_i_1_n_3 ;
  wire \sum_reg[0][21]_i_1_n_4 ;
  wire \sum_reg[0][21]_i_1_n_5 ;
  wire \sum_reg[0][21]_i_1_n_6 ;
  wire \sum_reg[0][21]_i_1_n_7 ;
  wire \sum_reg[0][25]_i_1_n_0 ;
  wire \sum_reg[0][25]_i_1_n_1 ;
  wire \sum_reg[0][25]_i_1_n_2 ;
  wire \sum_reg[0][25]_i_1_n_3 ;
  wire \sum_reg[0][25]_i_1_n_4 ;
  wire \sum_reg[0][25]_i_1_n_5 ;
  wire \sum_reg[0][25]_i_1_n_6 ;
  wire \sum_reg[0][25]_i_1_n_7 ;
  wire \sum_reg[0][29]_i_1_n_0 ;
  wire \sum_reg[0][29]_i_1_n_1 ;
  wire \sum_reg[0][29]_i_1_n_2 ;
  wire \sum_reg[0][29]_i_1_n_3 ;
  wire \sum_reg[0][29]_i_1_n_4 ;
  wire \sum_reg[0][29]_i_1_n_5 ;
  wire \sum_reg[0][29]_i_1_n_6 ;
  wire \sum_reg[0][29]_i_1_n_7 ;
  wire \sum_reg[0][31]_i_1_n_3 ;
  wire \sum_reg[0][31]_i_1_n_6 ;
  wire \sum_reg[0][31]_i_1_n_7 ;
  wire [31:0]\sum_reg[10]_15 ;
  wire [30:0]\sum_reg[11]_0 ;
  wire \sum_reg[12][0]_inst_fir_filter_inst_sum_reg_r_1_n_0 ;
  wire [30:1]\sum_reg[12]_14 ;
  wire \sum_reg[13][0]_srl2___inst_fir_filter_inst_sum_reg_r_0_n_0 ;
  wire [28:1]\sum_reg[13]_13 ;
  wire [28:1]\sum_reg[14]_12 ;
  wire [26:0]\sum_reg[15]_11 ;
  wire [26:0]\sum_reg[16]_10 ;
  wire [23:2]\sum_reg[17]_8 ;
  wire [23:2]\sum_reg[18]_7 ;
  wire [31:2]\sum_reg[1]_23 ;
  wire [31:2]\sum_reg[2]_22 ;
  wire [31:0]\sum_reg[3]_21 ;
  wire [31:0]\sum_reg[4]_20 ;
  wire [31:0]\sum_reg[5]_1 ;
  wire \sum_reg[6][0]_inst_fir_filter_inst_sum_reg_r_1_n_0 ;
  wire [31:1]\sum_reg[6]_19 ;
  wire \sum_reg[7][0]_srl2___inst_fir_filter_inst_sum_reg_r_0_n_0 ;
  wire [31:1]\sum_reg[7]_18 ;
  wire [31:1]\sum_reg[8]_17 ;
  wire \sum_reg[9][11]_i_1_n_0 ;
  wire \sum_reg[9][11]_i_1_n_1 ;
  wire \sum_reg[9][11]_i_1_n_2 ;
  wire \sum_reg[9][11]_i_1_n_3 ;
  wire \sum_reg[9][11]_i_1_n_4 ;
  wire \sum_reg[9][11]_i_1_n_5 ;
  wire \sum_reg[9][11]_i_1_n_6 ;
  wire \sum_reg[9][11]_i_1_n_7 ;
  wire \sum_reg[9][15]_i_1_n_0 ;
  wire \sum_reg[9][15]_i_1_n_1 ;
  wire \sum_reg[9][15]_i_1_n_2 ;
  wire \sum_reg[9][15]_i_1_n_3 ;
  wire \sum_reg[9][15]_i_1_n_4 ;
  wire \sum_reg[9][15]_i_1_n_5 ;
  wire \sum_reg[9][15]_i_1_n_6 ;
  wire \sum_reg[9][15]_i_1_n_7 ;
  wire \sum_reg[9][19]_i_1_n_0 ;
  wire \sum_reg[9][19]_i_1_n_1 ;
  wire \sum_reg[9][19]_i_1_n_2 ;
  wire \sum_reg[9][19]_i_1_n_3 ;
  wire \sum_reg[9][19]_i_1_n_4 ;
  wire \sum_reg[9][19]_i_1_n_5 ;
  wire \sum_reg[9][19]_i_1_n_6 ;
  wire \sum_reg[9][19]_i_1_n_7 ;
  wire \sum_reg[9][23]_i_1_n_0 ;
  wire \sum_reg[9][23]_i_1_n_1 ;
  wire \sum_reg[9][23]_i_1_n_2 ;
  wire \sum_reg[9][23]_i_1_n_3 ;
  wire \sum_reg[9][23]_i_1_n_4 ;
  wire \sum_reg[9][23]_i_1_n_5 ;
  wire \sum_reg[9][23]_i_1_n_6 ;
  wire \sum_reg[9][23]_i_1_n_7 ;
  wire \sum_reg[9][27]_i_1_n_0 ;
  wire \sum_reg[9][27]_i_1_n_1 ;
  wire \sum_reg[9][27]_i_1_n_2 ;
  wire \sum_reg[9][27]_i_1_n_3 ;
  wire \sum_reg[9][27]_i_1_n_4 ;
  wire \sum_reg[9][27]_i_1_n_5 ;
  wire \sum_reg[9][27]_i_1_n_6 ;
  wire \sum_reg[9][27]_i_1_n_7 ;
  wire \sum_reg[9][31]_i_1_n_1 ;
  wire \sum_reg[9][31]_i_1_n_2 ;
  wire \sum_reg[9][31]_i_1_n_3 ;
  wire \sum_reg[9][31]_i_1_n_4 ;
  wire \sum_reg[9][31]_i_1_n_5 ;
  wire \sum_reg[9][31]_i_1_n_6 ;
  wire \sum_reg[9][31]_i_1_n_7 ;
  wire \sum_reg[9][3]_i_1_n_0 ;
  wire \sum_reg[9][3]_i_1_n_1 ;
  wire \sum_reg[9][3]_i_1_n_2 ;
  wire \sum_reg[9][3]_i_1_n_3 ;
  wire \sum_reg[9][3]_i_1_n_4 ;
  wire \sum_reg[9][3]_i_1_n_5 ;
  wire \sum_reg[9][3]_i_1_n_6 ;
  wire \sum_reg[9][3]_i_1_n_7 ;
  wire \sum_reg[9][7]_i_1_n_0 ;
  wire \sum_reg[9][7]_i_1_n_1 ;
  wire \sum_reg[9][7]_i_1_n_2 ;
  wire \sum_reg[9][7]_i_1_n_3 ;
  wire \sum_reg[9][7]_i_1_n_4 ;
  wire \sum_reg[9][7]_i_1_n_5 ;
  wire \sum_reg[9][7]_i_1_n_6 ;
  wire \sum_reg[9][7]_i_1_n_7 ;
  wire [31:0]\sum_reg[9]_16 ;
  wire sum_reg_gate__0_n_0;
  wire sum_reg_gate_n_0;
  wire sum_reg_r_0_n_0;
  wire sum_reg_r_1_n_0;
  wire sum_reg_r_n_0;
  wire [3:1]NLW_i___112_carry__4_i_6_CO_UNCONNECTED;
  wire [3:0]NLW_i___112_carry__4_i_6_O_UNCONNECTED;
  wire [0:0]\NLW_p_0_out_inferred__0/i___0_carry_O_UNCONNECTED ;
  wire [2:2]\NLW_p_0_out_inferred__0/i___0_carry__3_CO_UNCONNECTED ;
  wire [3:3]\NLW_p_0_out_inferred__0/i___0_carry__3_O_UNCONNECTED ;
  wire [2:2]\NLW_p_0_out_inferred__0/i___106_carry_CO_UNCONNECTED ;
  wire [3:0]\NLW_p_0_out_inferred__0/i___106_carry_O_UNCONNECTED ;
  wire [3:2]\NLW_p_0_out_inferred__0/i___112_carry__4_CO_UNCONNECTED ;
  wire [3:3]\NLW_p_0_out_inferred__0/i___112_carry__4_O_UNCONNECTED ;
  wire [0:0]\NLW_p_0_out_inferred__0/i___38_carry_O_UNCONNECTED ;
  wire [3:1]\NLW_p_0_out_inferred__0/i___38_carry__3_CO_UNCONNECTED ;
  wire [3:2]\NLW_p_0_out_inferred__0/i___38_carry__3_O_UNCONNECTED ;
  wire [0:0]\NLW_p_0_out_inferred__0/i___74_carry_O_UNCONNECTED ;
  wire [0:0]\NLW_p_0_out_inferred__1/i___119_carry_O_UNCONNECTED ;
  wire [3:1]\NLW_p_0_out_inferred__1/i___119_carry__3_CO_UNCONNECTED ;
  wire [3:2]\NLW_p_0_out_inferred__1/i___119_carry__3_O_UNCONNECTED ;
  wire [3:1]\NLW_p_0_out_inferred__1/i___169_carry__3_CO_UNCONNECTED ;
  wire [3:2]\NLW_p_0_out_inferred__1/i___169_carry__3_O_UNCONNECTED ;
  wire [3:3]\NLW_p_0_out_inferred__1/i___221_carry__4_CO_UNCONNECTED ;
  wire [2:2]\NLW_p_0_out_inferred__1/i___36_carry_CO_UNCONNECTED ;
  wire [3:0]\NLW_p_0_out_inferred__1/i___36_carry_O_UNCONNECTED ;
  wire [0:0]\NLW_p_0_out_inferred__1/i___42_carry_O_UNCONNECTED ;
  wire [2:2]\NLW_p_0_out_inferred__1/i___42_carry__3_CO_UNCONNECTED ;
  wire [3:3]\NLW_p_0_out_inferred__1/i___42_carry__3_O_UNCONNECTED ;
  wire [0:0]\NLW_p_0_out_inferred__1/i___80_carry_O_UNCONNECTED ;
  wire [2:2]\NLW_p_0_out_inferred__1/i___80_carry__3_CO_UNCONNECTED ;
  wire [3:3]\NLW_p_0_out_inferred__1/i___80_carry__3_O_UNCONNECTED ;
  wire [0:0]\NLW_p_0_out_inferred__1/i__carry_O_UNCONNECTED ;
  wire [3:1]\NLW_p_0_out_inferred__1/i__carry__3_CO_UNCONNECTED ;
  wire [3:2]\NLW_p_0_out_inferred__1/i__carry__3_O_UNCONNECTED ;
  wire [3:0]\NLW_p_0_out_inferred__34/i__carry__5_CO_UNCONNECTED ;
  wire [3:1]\NLW_p_0_out_inferred__34/i__carry__5_O_UNCONNECTED ;
  wire [3:0]\NLW_p_0_out_inferred__36/i__carry__6_CO_UNCONNECTED ;
  wire [3:1]\NLW_p_0_out_inferred__36/i__carry__6_O_UNCONNECTED ;
  wire [3:1]\NLW_p_0_out_inferred__38/i__carry__6_CO_UNCONNECTED ;
  wire [3:2]\NLW_p_0_out_inferred__38/i__carry__6_O_UNCONNECTED ;
  wire [3:3]\NLW_p_0_out_inferred__40/i__carry__6_CO_UNCONNECTED ;
  wire [3:3]\NLW_p_0_out_inferred__42/i__carry__6_CO_UNCONNECTED ;
  wire [3:2]\NLW_p_0_out_inferred__44/i__carry__6_CO_UNCONNECTED ;
  wire [3:3]\NLW_p_0_out_inferred__44/i__carry__6_O_UNCONNECTED ;
  wire [3:3]\NLW_p_0_out_inferred__46/i__carry__6_CO_UNCONNECTED ;
  wire [1:0]\NLW_p_0_out_inferred__48/i__carry_O_UNCONNECTED ;
  wire [3:3]\NLW_p_0_out_inferred__48/i__carry__6_CO_UNCONNECTED ;
  wire [0:0]NLW_p_179_out__12_carry_O_UNCONNECTED;
  wire [2:2]NLW_p_179_out__12_carry__3_CO_UNCONNECTED;
  wire [3:3]NLW_p_179_out__12_carry__3_O_UNCONNECTED;
  wire [2:2]NLW_p_179_out__51_carry_CO_UNCONNECTED;
  wire [3:0]NLW_p_179_out__51_carry_O_UNCONNECTED;
  wire [2:2]NLW_p_179_out__6_carry_CO_UNCONNECTED;
  wire [3:0]NLW_p_179_out__6_carry_O_UNCONNECTED;
  wire [3:3]NLW_p_179_out__99_carry__4_CO_UNCONNECTED;
  wire [3:1]NLW_p_179_out__99_carry__4_i_8_CO_UNCONNECTED;
  wire [3:0]NLW_p_179_out__99_carry__4_i_8_O_UNCONNECTED;
  wire [2:2]NLW_p_179_out_carry_CO_UNCONNECTED;
  wire [3:3]NLW_p_179_out_carry_O_UNCONNECTED;
  wire [3:0]NLW_p_180_out__0_carry__3_CO_UNCONNECTED;
  wire [3:1]NLW_p_180_out__0_carry__3_O_UNCONNECTED;
  wire [2:2]NLW_p_180_out__112_carry__1_CO_UNCONNECTED;
  wire [3:3]NLW_p_180_out__112_carry__1_O_UNCONNECTED;
  wire [3:2]NLW_p_180_out__134_carry__4_CO_UNCONNECTED;
  wire [3:3]NLW_p_180_out__134_carry__4_O_UNCONNECTED;
  wire [2:2]NLW_p_180_out__34_carry__3_CO_UNCONNECTED;
  wire [3:3]NLW_p_180_out__34_carry__3_O_UNCONNECTED;
  wire [0:0]NLW_p_180_out__72_carry_O_UNCONNECTED;
  wire [2:2]NLW_p_180_out__72_carry__3_CO_UNCONNECTED;
  wire [3:3]NLW_p_180_out__72_carry__3_O_UNCONNECTED;
  wire [0:0]NLW_p_181_out__0_carry_O_UNCONNECTED;
  wire [3:0]NLW_p_181_out__0_carry__3_CO_UNCONNECTED;
  wire [3:1]NLW_p_181_out__0_carry__3_O_UNCONNECTED;
  wire [3:1]NLW_p_181_out__115_carry__4_CO_UNCONNECTED;
  wire [3:2]NLW_p_181_out__115_carry__4_O_UNCONNECTED;
  wire [3:1]NLW_p_181_out__115_carry__4_i_4_CO_UNCONNECTED;
  wire [3:0]NLW_p_181_out__115_carry__4_i_4_O_UNCONNECTED;
  wire [0:0]NLW_p_181_out__34_carry_O_UNCONNECTED;
  wire [3:1]NLW_p_181_out__34_carry__3_CO_UNCONNECTED;
  wire [3:2]NLW_p_181_out__34_carry__3_O_UNCONNECTED;
  wire [0:0]NLW_p_182_out__11_carry_O_UNCONNECTED;
  wire [3:1]NLW_p_182_out__11_carry__3_CO_UNCONNECTED;
  wire [3:2]NLW_p_182_out__11_carry__3_O_UNCONNECTED;
  wire [3:0]NLW_p_182_out__48_carry__1_CO_UNCONNECTED;
  wire [3:1]NLW_p_182_out__48_carry__1_O_UNCONNECTED;
  wire [3:1]NLW_p_182_out__64_carry__2_i_9_CO_UNCONNECTED;
  wire [3:0]NLW_p_182_out__64_carry__2_i_9_O_UNCONNECTED;
  wire [3:3]NLW_p_182_out__64_carry__3_CO_UNCONNECTED;
  wire [1:0]\NLW_sum_reg[0][17]_i_1_O_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[0][17]_i_12_O_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[0][17]_i_2_O_UNCONNECTED ;
  wire [3:0]\NLW_sum_reg[0][17]_i_7_O_UNCONNECTED ;
  wire [3:1]\NLW_sum_reg[0][31]_i_1_CO_UNCONNECTED ;
  wire [3:2]\NLW_sum_reg[0][31]_i_1_O_UNCONNECTED ;
  wire [3:3]\NLW_sum_reg[9][31]_i_1_CO_UNCONNECTED ;

  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[0]_INST_0 
       (.I0(filtered_data[0]),
        .I1(en),
        .I2(data_in[0]),
        .O(data_out[0]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[10]_INST_0 
       (.I0(filtered_data[10]),
        .I1(en),
        .I2(data_in[10]),
        .O(data_out[10]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[11]_INST_0 
       (.I0(filtered_data[11]),
        .I1(en),
        .I2(data_in[11]),
        .O(data_out[11]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[12]_INST_0 
       (.I0(filtered_data[12]),
        .I1(en),
        .I2(data_in[12]),
        .O(data_out[12]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[13]_INST_0 
       (.I0(filtered_data[13]),
        .I1(en),
        .I2(data_in[13]),
        .O(data_out[13]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[14]_INST_0 
       (.I0(filtered_data[14]),
        .I1(en),
        .I2(data_in[14]),
        .O(data_out[14]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[15]_INST_0 
       (.I0(filtered_data[15]),
        .I1(en),
        .I2(data_in[15]),
        .O(data_out[15]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[1]_INST_0 
       (.I0(filtered_data[1]),
        .I1(en),
        .I2(data_in[1]),
        .O(data_out[1]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[2]_INST_0 
       (.I0(filtered_data[2]),
        .I1(en),
        .I2(data_in[2]),
        .O(data_out[2]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[3]_INST_0 
       (.I0(filtered_data[3]),
        .I1(en),
        .I2(data_in[3]),
        .O(data_out[3]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[4]_INST_0 
       (.I0(filtered_data[4]),
        .I1(en),
        .I2(data_in[4]),
        .O(data_out[4]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[5]_INST_0 
       (.I0(filtered_data[5]),
        .I1(en),
        .I2(data_in[5]),
        .O(data_out[5]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[6]_INST_0 
       (.I0(filtered_data[6]),
        .I1(en),
        .I2(data_in[6]),
        .O(data_out[6]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[7]_INST_0 
       (.I0(filtered_data[7]),
        .I1(en),
        .I2(data_in[7]),
        .O(data_out[7]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[8]_INST_0 
       (.I0(filtered_data[8]),
        .I1(en),
        .I2(data_in[8]),
        .O(data_out[8]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \data_out[9]_INST_0 
       (.I0(filtered_data[9]),
        .I1(en),
        .I2(data_in[9]),
        .O(data_out[9]));
  LUT2 #(
    .INIT(4'h9)) 
    i___0_carry__0_i_1
       (.I0(data_in[5]),
        .I1(data_in[7]),
        .O(i___0_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___0_carry__0_i_2
       (.I0(data_in[4]),
        .I1(data_in[6]),
        .O(i___0_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___0_carry__0_i_3
       (.I0(data_in[3]),
        .I1(data_in[5]),
        .O(i___0_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___0_carry__0_i_4
       (.I0(data_in[2]),
        .I1(data_in[4]),
        .O(i___0_carry__0_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___0_carry__1_i_1
       (.I0(data_in[9]),
        .I1(data_in[11]),
        .O(i___0_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___0_carry__1_i_2
       (.I0(data_in[8]),
        .I1(data_in[10]),
        .O(i___0_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___0_carry__1_i_3
       (.I0(data_in[7]),
        .I1(data_in[9]),
        .O(i___0_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___0_carry__1_i_4
       (.I0(data_in[6]),
        .I1(data_in[8]),
        .O(i___0_carry__1_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___0_carry__2_i_1
       (.I0(data_in[14]),
        .O(i___0_carry__2_i_1_n_0));
  LUT3 #(
    .INIT(8'h69)) 
    i___0_carry__2_i_2
       (.I0(data_in[14]),
        .I1(data_in[15]),
        .I2(data_in[13]),
        .O(i___0_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i___0_carry__2_i_3
       (.I0(data_in[14]),
        .I1(data_in[12]),
        .O(i___0_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___0_carry__2_i_4
       (.I0(data_in[11]),
        .I1(data_in[13]),
        .O(i___0_carry__2_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___0_carry__2_i_5
       (.I0(data_in[10]),
        .I1(data_in[12]),
        .O(i___0_carry__2_i_5_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___0_carry__3_i_1
       (.I0(data_in[15]),
        .O(i___0_carry__3_i_1_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    i___0_carry__3_i_2
       (.I0(data_in[13]),
        .I1(data_in[15]),
        .O(i___0_carry__3_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i___0_carry__3_i_3
       (.I0(data_in[14]),
        .I1(data_in[15]),
        .O(i___0_carry__3_i_3_n_0));
  LUT3 #(
    .INIT(8'h87)) 
    i___0_carry__3_i_4
       (.I0(data_in[15]),
        .I1(data_in[13]),
        .I2(data_in[14]),
        .O(i___0_carry__3_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___0_carry_i_1
       (.I0(data_in[1]),
        .I1(data_in[3]),
        .O(i___0_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___0_carry_i_2
       (.I0(data_in[0]),
        .I1(data_in[2]),
        .O(i___0_carry_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___0_carry_i_3
       (.I0(data_in[1]),
        .O(i___0_carry_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___106_carry_i_1
       (.I0(data_in[15]),
        .O(i___106_carry_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___106_carry_i_2
       (.I0(data_in[14]),
        .O(i___106_carry_i_2_n_0));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    i___112_carry__0_i_1
       (.I0(data_in[0]),
        .I1(\p_0_out_inferred__0/i___38_carry__0_n_7 ),
        .I2(data_in[13]),
        .I3(\p_0_out_inferred__0/i___0_carry__0_n_4 ),
        .I4(i___112_carry__0_i_9_n_0),
        .O(i___112_carry__0_i_1_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    i___112_carry__0_i_10
       (.I0(\p_0_out_inferred__0/i___74_carry_n_5 ),
        .I1(\p_0_out_inferred__0/i___38_carry__0_n_5 ),
        .I2(\p_0_out_inferred__0/i___106_carry_n_5 ),
        .O(i___112_carry__0_i_10_n_0));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'h96)) 
    i___112_carry__0_i_11
       (.I0(data_in[0]),
        .I1(\p_0_out_inferred__0/i___38_carry__0_n_7 ),
        .I2(data_in[13]),
        .O(i___112_carry__0_i_11_n_0));
  LUT6 #(
    .INIT(64'hEBBE822882288228)) 
    i___112_carry__0_i_2
       (.I0(\p_0_out_inferred__0/i___0_carry__0_n_5 ),
        .I1(data_in[13]),
        .I2(\p_0_out_inferred__0/i___38_carry__0_n_7 ),
        .I3(data_in[0]),
        .I4(data_in[12]),
        .I5(\p_0_out_inferred__0/i___38_carry_n_4 ),
        .O(i___112_carry__0_i_2_n_0));
  LUT5 #(
    .INIT(32'hBE282828)) 
    i___112_carry__0_i_3
       (.I0(\p_0_out_inferred__0/i___0_carry__0_n_6 ),
        .I1(\p_0_out_inferred__0/i___38_carry_n_4 ),
        .I2(data_in[12]),
        .I3(data_in[11]),
        .I4(\p_0_out_inferred__0/i___38_carry_n_5 ),
        .O(i___112_carry__0_i_3_n_0));
  LUT5 #(
    .INIT(32'hBE282828)) 
    i___112_carry__0_i_4
       (.I0(\p_0_out_inferred__0/i___0_carry__0_n_7 ),
        .I1(\p_0_out_inferred__0/i___38_carry_n_5 ),
        .I2(data_in[11]),
        .I3(data_in[10]),
        .I4(\p_0_out_inferred__0/i___38_carry_n_6 ),
        .O(i___112_carry__0_i_4_n_0));
  LUT6 #(
    .INIT(64'h566AA995A995566A)) 
    i___112_carry__0_i_5
       (.I0(i___112_carry__0_i_1_n_0),
        .I1(\p_0_out_inferred__0/i___74_carry_n_6 ),
        .I2(\p_0_out_inferred__0/i___38_carry__0_n_6 ),
        .I3(\p_0_out_inferred__0/i___106_carry_n_6 ),
        .I4(\p_0_out_inferred__0/i___0_carry__1_n_7 ),
        .I5(i___112_carry__0_i_10_n_0),
        .O(i___112_carry__0_i_5_n_0));
  LUT6 #(
    .INIT(64'h566AA995A995566A)) 
    i___112_carry__0_i_6
       (.I0(i___112_carry__0_i_2_n_0),
        .I1(data_in[0]),
        .I2(\p_0_out_inferred__0/i___38_carry__0_n_7 ),
        .I3(data_in[13]),
        .I4(\p_0_out_inferred__0/i___0_carry__0_n_4 ),
        .I5(i___112_carry__0_i_9_n_0),
        .O(i___112_carry__0_i_6_n_0));
  LUT5 #(
    .INIT(32'h69969696)) 
    i___112_carry__0_i_7
       (.I0(i___112_carry__0_i_3_n_0),
        .I1(\p_0_out_inferred__0/i___0_carry__0_n_5 ),
        .I2(i___112_carry__0_i_11_n_0),
        .I3(data_in[12]),
        .I4(\p_0_out_inferred__0/i___38_carry_n_4 ),
        .O(i___112_carry__0_i_7_n_0));
  LUT6 #(
    .INIT(64'h9669699669966996)) 
    i___112_carry__0_i_8
       (.I0(i___112_carry__0_i_4_n_0),
        .I1(\p_0_out_inferred__0/i___0_carry__0_n_6 ),
        .I2(\p_0_out_inferred__0/i___38_carry_n_4 ),
        .I3(data_in[12]),
        .I4(data_in[11]),
        .I5(\p_0_out_inferred__0/i___38_carry_n_5 ),
        .O(i___112_carry__0_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'h96)) 
    i___112_carry__0_i_9
       (.I0(\p_0_out_inferred__0/i___74_carry_n_6 ),
        .I1(\p_0_out_inferred__0/i___38_carry__0_n_6 ),
        .I2(\p_0_out_inferred__0/i___106_carry_n_6 ),
        .O(i___112_carry__0_i_9_n_0));
  LUT6 #(
    .INIT(64'h8FFEFE8F0E80800E)) 
    i___112_carry__1_i_1
       (.I0(\p_0_out_inferred__0/i___74_carry__0_n_7 ),
        .I1(\p_0_out_inferred__0/i___38_carry__1_n_7 ),
        .I2(\p_0_out_inferred__0/i___106_carry_n_0 ),
        .I3(\p_0_out_inferred__0/i___38_carry__1_n_6 ),
        .I4(\p_0_out_inferred__0/i___74_carry__0_n_6 ),
        .I5(\p_0_out_inferred__0/i___0_carry__1_n_4 ),
        .O(i___112_carry__1_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'h96)) 
    i___112_carry__1_i_10
       (.I0(\p_0_out_inferred__0/i___74_carry__0_n_5 ),
        .I1(\p_0_out_inferred__0/i___106_carry_n_0 ),
        .I2(\p_0_out_inferred__0/i___38_carry__1_n_5 ),
        .O(i___112_carry__1_i_10_n_0));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'h8E)) 
    i___112_carry__1_i_11
       (.I0(\p_0_out_inferred__0/i___74_carry__0_n_7 ),
        .I1(\p_0_out_inferred__0/i___38_carry__1_n_7 ),
        .I2(\p_0_out_inferred__0/i___106_carry_n_0 ),
        .O(i___112_carry__1_i_11_n_0));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'h96)) 
    i___112_carry__1_i_12
       (.I0(\p_0_out_inferred__0/i___74_carry__0_n_7 ),
        .I1(\p_0_out_inferred__0/i___106_carry_n_0 ),
        .I2(\p_0_out_inferred__0/i___38_carry__1_n_7 ),
        .O(i___112_carry__1_i_12_n_0));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    i___112_carry__1_i_13
       (.I0(\p_0_out_inferred__0/i___74_carry_n_6 ),
        .I1(\p_0_out_inferred__0/i___38_carry__0_n_6 ),
        .I2(\p_0_out_inferred__0/i___106_carry_n_6 ),
        .O(i___112_carry__1_i_13_n_0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    i___112_carry__1_i_14
       (.I0(\p_0_out_inferred__0/i___74_carry_n_4 ),
        .I1(\p_0_out_inferred__0/i___106_carry_n_0 ),
        .I2(\p_0_out_inferred__0/i___38_carry__0_n_4 ),
        .I3(\p_0_out_inferred__0/i___0_carry__1_n_6 ),
        .O(i___112_carry__1_i_14_n_0));
  LUT6 #(
    .INIT(64'hD554FE80FE80D554)) 
    i___112_carry__1_i_2
       (.I0(\p_0_out_inferred__0/i___106_carry_n_0 ),
        .I1(\p_0_out_inferred__0/i___38_carry__0_n_4 ),
        .I2(\p_0_out_inferred__0/i___74_carry_n_4 ),
        .I3(\p_0_out_inferred__0/i___0_carry__1_n_5 ),
        .I4(\p_0_out_inferred__0/i___38_carry__1_n_7 ),
        .I5(\p_0_out_inferred__0/i___74_carry__0_n_7 ),
        .O(i___112_carry__1_i_2_n_0));
  LUT5 #(
    .INIT(32'hE8FF00E8)) 
    i___112_carry__1_i_3
       (.I0(\p_0_out_inferred__0/i___74_carry_n_5 ),
        .I1(\p_0_out_inferred__0/i___38_carry__0_n_5 ),
        .I2(\p_0_out_inferred__0/i___106_carry_n_5 ),
        .I3(i___112_carry__1_i_9_n_0),
        .I4(\p_0_out_inferred__0/i___0_carry__1_n_6 ),
        .O(i___112_carry__1_i_3_n_0));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    i___112_carry__1_i_4
       (.I0(\p_0_out_inferred__0/i___74_carry_n_6 ),
        .I1(\p_0_out_inferred__0/i___38_carry__0_n_6 ),
        .I2(\p_0_out_inferred__0/i___106_carry_n_6 ),
        .I3(\p_0_out_inferred__0/i___0_carry__1_n_7 ),
        .I4(i___112_carry__0_i_10_n_0),
        .O(i___112_carry__1_i_4_n_0));
  LUT6 #(
    .INIT(64'hA665599A599AA665)) 
    i___112_carry__1_i_5
       (.I0(i___112_carry__1_i_1_n_0),
        .I1(\p_0_out_inferred__0/i___106_carry_n_0 ),
        .I2(\p_0_out_inferred__0/i___38_carry__1_n_6 ),
        .I3(\p_0_out_inferred__0/i___74_carry__0_n_6 ),
        .I4(\p_0_out_inferred__0/i___0_carry__2_n_7 ),
        .I5(i___112_carry__1_i_10_n_0),
        .O(i___112_carry__1_i_5_n_0));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    i___112_carry__1_i_6
       (.I0(i___112_carry__1_i_2_n_0),
        .I1(i___112_carry__1_i_11_n_0),
        .I2(\p_0_out_inferred__0/i___74_carry__0_n_6 ),
        .I3(\p_0_out_inferred__0/i___106_carry_n_0 ),
        .I4(\p_0_out_inferred__0/i___38_carry__1_n_6 ),
        .I5(\p_0_out_inferred__0/i___0_carry__1_n_4 ),
        .O(i___112_carry__1_i_6_n_0));
  LUT6 #(
    .INIT(64'hA665599A599AA665)) 
    i___112_carry__1_i_7
       (.I0(i___112_carry__1_i_3_n_0),
        .I1(\p_0_out_inferred__0/i___106_carry_n_0 ),
        .I2(\p_0_out_inferred__0/i___38_carry__0_n_4 ),
        .I3(\p_0_out_inferred__0/i___74_carry_n_4 ),
        .I4(\p_0_out_inferred__0/i___0_carry__1_n_5 ),
        .I5(i___112_carry__1_i_12_n_0),
        .O(i___112_carry__1_i_7_n_0));
  LUT6 #(
    .INIT(64'hE8818117177E7EE8)) 
    i___112_carry__1_i_8
       (.I0(\p_0_out_inferred__0/i___0_carry__1_n_7 ),
        .I1(i___112_carry__1_i_13_n_0),
        .I2(\p_0_out_inferred__0/i___74_carry_n_5 ),
        .I3(\p_0_out_inferred__0/i___38_carry__0_n_5 ),
        .I4(\p_0_out_inferred__0/i___106_carry_n_5 ),
        .I5(i___112_carry__1_i_14_n_0),
        .O(i___112_carry__1_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h96)) 
    i___112_carry__1_i_9
       (.I0(\p_0_out_inferred__0/i___74_carry_n_4 ),
        .I1(\p_0_out_inferred__0/i___106_carry_n_0 ),
        .I2(\p_0_out_inferred__0/i___38_carry__0_n_4 ),
        .O(i___112_carry__1_i_9_n_0));
  LUT6 #(
    .INIT(64'hE800FFE8FFE8E800)) 
    i___112_carry__2_i_1
       (.I0(\p_0_out_inferred__0/i___74_carry__1_n_7 ),
        .I1(\p_0_out_inferred__0/i___38_carry__2_n_7 ),
        .I2(\p_0_out_inferred__0/i___106_carry_n_0 ),
        .I3(\p_0_out_inferred__0/i___0_carry__2_n_4 ),
        .I4(\p_0_out_inferred__0/i___38_carry__2_n_6 ),
        .I5(\p_0_out_inferred__0/i___74_carry__1_n_6 ),
        .O(i___112_carry__2_i_1_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    i___112_carry__2_i_10
       (.I0(\p_0_out_inferred__0/i___74_carry__1_n_7 ),
        .I1(\p_0_out_inferred__0/i___38_carry__2_n_7 ),
        .I2(\p_0_out_inferred__0/i___106_carry_n_0 ),
        .O(i___112_carry__2_i_10_n_0));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'h96)) 
    i___112_carry__2_i_11
       (.I0(\p_0_out_inferred__0/i___74_carry__0_n_4 ),
        .I1(\p_0_out_inferred__0/i___106_carry_n_0 ),
        .I2(\p_0_out_inferred__0/i___38_carry__1_n_4 ),
        .O(i___112_carry__2_i_11_n_0));
  LUT6 #(
    .INIT(64'hFE808F0E8F0EFE80)) 
    i___112_carry__2_i_2
       (.I0(\p_0_out_inferred__0/i___74_carry__0_n_4 ),
        .I1(\p_0_out_inferred__0/i___38_carry__1_n_4 ),
        .I2(\p_0_out_inferred__0/i___106_carry_n_0 ),
        .I3(\p_0_out_inferred__0/i___0_carry__2_n_5 ),
        .I4(\p_0_out_inferred__0/i___38_carry__2_n_7 ),
        .I5(\p_0_out_inferred__0/i___74_carry__1_n_7 ),
        .O(i___112_carry__2_i_2_n_0));
  LUT6 #(
    .INIT(64'hD554FE80FE80D554)) 
    i___112_carry__2_i_3
       (.I0(\p_0_out_inferred__0/i___106_carry_n_0 ),
        .I1(\p_0_out_inferred__0/i___38_carry__1_n_5 ),
        .I2(\p_0_out_inferred__0/i___74_carry__0_n_5 ),
        .I3(\p_0_out_inferred__0/i___0_carry__2_n_6 ),
        .I4(\p_0_out_inferred__0/i___38_carry__1_n_4 ),
        .I5(\p_0_out_inferred__0/i___74_carry__0_n_4 ),
        .O(i___112_carry__2_i_3_n_0));
  LUT6 #(
    .INIT(64'hD554FE80FE80D554)) 
    i___112_carry__2_i_4
       (.I0(\p_0_out_inferred__0/i___106_carry_n_0 ),
        .I1(\p_0_out_inferred__0/i___38_carry__1_n_6 ),
        .I2(\p_0_out_inferred__0/i___74_carry__0_n_6 ),
        .I3(\p_0_out_inferred__0/i___0_carry__2_n_7 ),
        .I4(\p_0_out_inferred__0/i___38_carry__1_n_5 ),
        .I5(\p_0_out_inferred__0/i___74_carry__0_n_5 ),
        .O(i___112_carry__2_i_4_n_0));
  LUT6 #(
    .INIT(64'h9669699669966996)) 
    i___112_carry__2_i_5
       (.I0(i___112_carry__2_i_1_n_0),
        .I1(\p_0_out_inferred__0/i___0_carry__3_n_7 ),
        .I2(\p_0_out_inferred__0/i___38_carry__2_n_5 ),
        .I3(\p_0_out_inferred__0/i___74_carry__1_n_5 ),
        .I4(\p_0_out_inferred__0/i___74_carry__1_n_6 ),
        .I5(\p_0_out_inferred__0/i___38_carry__2_n_6 ),
        .O(i___112_carry__2_i_5_n_0));
  LUT6 #(
    .INIT(64'h566AA995A995566A)) 
    i___112_carry__2_i_6
       (.I0(i___112_carry__2_i_2_n_0),
        .I1(\p_0_out_inferred__0/i___74_carry__1_n_7 ),
        .I2(\p_0_out_inferred__0/i___38_carry__2_n_7 ),
        .I3(\p_0_out_inferred__0/i___106_carry_n_0 ),
        .I4(\p_0_out_inferred__0/i___0_carry__2_n_4 ),
        .I5(i___112_carry__2_i_9_n_0),
        .O(i___112_carry__2_i_6_n_0));
  LUT6 #(
    .INIT(64'h6A5695A995A96A56)) 
    i___112_carry__2_i_7
       (.I0(i___112_carry__2_i_3_n_0),
        .I1(\p_0_out_inferred__0/i___74_carry__0_n_4 ),
        .I2(\p_0_out_inferred__0/i___38_carry__1_n_4 ),
        .I3(\p_0_out_inferred__0/i___106_carry_n_0 ),
        .I4(\p_0_out_inferred__0/i___0_carry__2_n_5 ),
        .I5(i___112_carry__2_i_10_n_0),
        .O(i___112_carry__2_i_7_n_0));
  LUT6 #(
    .INIT(64'hA665599A599AA665)) 
    i___112_carry__2_i_8
       (.I0(i___112_carry__2_i_4_n_0),
        .I1(\p_0_out_inferred__0/i___106_carry_n_0 ),
        .I2(\p_0_out_inferred__0/i___38_carry__1_n_5 ),
        .I3(\p_0_out_inferred__0/i___74_carry__0_n_5 ),
        .I4(\p_0_out_inferred__0/i___0_carry__2_n_6 ),
        .I5(i___112_carry__2_i_11_n_0),
        .O(i___112_carry__2_i_8_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i___112_carry__2_i_9
       (.I0(\p_0_out_inferred__0/i___74_carry__1_n_6 ),
        .I1(\p_0_out_inferred__0/i___38_carry__2_n_6 ),
        .O(i___112_carry__2_i_9_n_0));
  LUT5 #(
    .INIT(32'h40D5D540)) 
    i___112_carry__3_i_1
       (.I0(\p_0_out_inferred__0/i___0_carry__3_n_0 ),
        .I1(\p_0_out_inferred__0/i___38_carry__3_n_7 ),
        .I2(\p_0_out_inferred__0/i___74_carry__2_n_7 ),
        .I3(\p_0_out_inferred__0/i___74_carry__2_n_6 ),
        .I4(\p_0_out_inferred__0/i___38_carry__3_n_6 ),
        .O(i___112_carry__3_i_1_n_0));
  LUT5 #(
    .INIT(32'hBE282828)) 
    i___112_carry__3_i_2
       (.I0(\p_0_out_inferred__0/i___0_carry__3_n_5 ),
        .I1(\p_0_out_inferred__0/i___38_carry__3_n_7 ),
        .I2(\p_0_out_inferred__0/i___74_carry__2_n_7 ),
        .I3(\p_0_out_inferred__0/i___74_carry__1_n_4 ),
        .I4(\p_0_out_inferred__0/i___38_carry__2_n_4 ),
        .O(i___112_carry__3_i_2_n_0));
  LUT5 #(
    .INIT(32'hBE282828)) 
    i___112_carry__3_i_3
       (.I0(\p_0_out_inferred__0/i___0_carry__3_n_6 ),
        .I1(\p_0_out_inferred__0/i___38_carry__2_n_4 ),
        .I2(\p_0_out_inferred__0/i___74_carry__1_n_4 ),
        .I3(\p_0_out_inferred__0/i___74_carry__1_n_5 ),
        .I4(\p_0_out_inferred__0/i___38_carry__2_n_5 ),
        .O(i___112_carry__3_i_3_n_0));
  LUT5 #(
    .INIT(32'hBE282828)) 
    i___112_carry__3_i_4
       (.I0(\p_0_out_inferred__0/i___0_carry__3_n_7 ),
        .I1(\p_0_out_inferred__0/i___38_carry__2_n_5 ),
        .I2(\p_0_out_inferred__0/i___74_carry__1_n_5 ),
        .I3(\p_0_out_inferred__0/i___74_carry__1_n_6 ),
        .I4(\p_0_out_inferred__0/i___38_carry__2_n_6 ),
        .O(i___112_carry__3_i_4_n_0));
  LUT6 #(
    .INIT(64'h6999966696666999)) 
    i___112_carry__3_i_5
       (.I0(i___112_carry__3_i_1_n_0),
        .I1(\p_0_out_inferred__0/i___0_carry__3_n_0 ),
        .I2(\p_0_out_inferred__0/i___38_carry__3_n_6 ),
        .I3(\p_0_out_inferred__0/i___74_carry__2_n_6 ),
        .I4(\p_0_out_inferred__0/i___74_carry__2_n_5 ),
        .I5(\p_0_out_inferred__0/i___38_carry__3_n_1 ),
        .O(i___112_carry__3_i_5_n_0));
  LUT6 #(
    .INIT(64'h6999966696666999)) 
    i___112_carry__3_i_6
       (.I0(i___112_carry__3_i_2_n_0),
        .I1(\p_0_out_inferred__0/i___0_carry__3_n_0 ),
        .I2(\p_0_out_inferred__0/i___38_carry__3_n_7 ),
        .I3(\p_0_out_inferred__0/i___74_carry__2_n_7 ),
        .I4(\p_0_out_inferred__0/i___74_carry__2_n_6 ),
        .I5(\p_0_out_inferred__0/i___38_carry__3_n_6 ),
        .O(i___112_carry__3_i_6_n_0));
  LUT6 #(
    .INIT(64'h9669699669966996)) 
    i___112_carry__3_i_7
       (.I0(i___112_carry__3_i_3_n_0),
        .I1(\p_0_out_inferred__0/i___0_carry__3_n_5 ),
        .I2(\p_0_out_inferred__0/i___38_carry__3_n_7 ),
        .I3(\p_0_out_inferred__0/i___74_carry__2_n_7 ),
        .I4(\p_0_out_inferred__0/i___74_carry__1_n_4 ),
        .I5(\p_0_out_inferred__0/i___38_carry__2_n_4 ),
        .O(i___112_carry__3_i_7_n_0));
  LUT6 #(
    .INIT(64'h9669699669966996)) 
    i___112_carry__3_i_8
       (.I0(i___112_carry__3_i_4_n_0),
        .I1(\p_0_out_inferred__0/i___0_carry__3_n_6 ),
        .I2(\p_0_out_inferred__0/i___38_carry__2_n_4 ),
        .I3(\p_0_out_inferred__0/i___74_carry__1_n_4 ),
        .I4(\p_0_out_inferred__0/i___74_carry__1_n_5 ),
        .I5(\p_0_out_inferred__0/i___38_carry__2_n_5 ),
        .O(i___112_carry__3_i_8_n_0));
  LUT4 #(
    .INIT(16'hD444)) 
    i___112_carry__4_i_1
       (.I0(\p_0_out_inferred__0/i___0_carry__3_n_0 ),
        .I1(\p_0_out_inferred__0/i___74_carry__2_n_4 ),
        .I2(\p_0_out_inferred__0/i___74_carry__2_n_5 ),
        .I3(\p_0_out_inferred__0/i___38_carry__3_n_1 ),
        .O(i___112_carry__4_i_1_n_0));
  LUT5 #(
    .INIT(32'h40D5D540)) 
    i___112_carry__4_i_2
       (.I0(\p_0_out_inferred__0/i___0_carry__3_n_0 ),
        .I1(\p_0_out_inferred__0/i___38_carry__3_n_6 ),
        .I2(\p_0_out_inferred__0/i___74_carry__2_n_6 ),
        .I3(\p_0_out_inferred__0/i___74_carry__2_n_5 ),
        .I4(\p_0_out_inferred__0/i___38_carry__3_n_1 ),
        .O(i___112_carry__4_i_2_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    i___112_carry__4_i_3
       (.I0(\p_0_out_inferred__0/i___0_carry__3_n_0 ),
        .I1(i___112_carry__4_i_6_n_3),
        .O(i___112_carry__4_i_3_n_0));
  LUT5 #(
    .INIT(32'h807F07F8)) 
    i___112_carry__4_i_4
       (.I0(\p_0_out_inferred__0/i___38_carry__3_n_1 ),
        .I1(\p_0_out_inferred__0/i___74_carry__2_n_5 ),
        .I2(\p_0_out_inferred__0/i___74_carry__2_n_4 ),
        .I3(i___112_carry__4_i_6_n_3),
        .I4(\p_0_out_inferred__0/i___0_carry__3_n_0 ),
        .O(i___112_carry__4_i_4_n_0));
  LUT5 #(
    .INIT(32'h96696969)) 
    i___112_carry__4_i_5
       (.I0(i___112_carry__4_i_2_n_0),
        .I1(\p_0_out_inferred__0/i___74_carry__2_n_4 ),
        .I2(\p_0_out_inferred__0/i___0_carry__3_n_0 ),
        .I3(\p_0_out_inferred__0/i___74_carry__2_n_5 ),
        .I4(\p_0_out_inferred__0/i___38_carry__3_n_1 ),
        .O(i___112_carry__4_i_5_n_0));
  CARRY4 i___112_carry__4_i_6
       (.CI(\p_0_out_inferred__0/i___74_carry__2_n_0 ),
        .CO({NLW_i___112_carry__4_i_6_CO_UNCONNECTED[3:1],i___112_carry__4_i_6_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_i___112_carry__4_i_6_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,1'b0,1'b1}));
  LUT5 #(
    .INIT(32'hBE282828)) 
    i___112_carry_i_1
       (.I0(\p_0_out_inferred__0/i___0_carry_n_4 ),
        .I1(\p_0_out_inferred__0/i___38_carry_n_6 ),
        .I2(data_in[10]),
        .I3(data_in[9]),
        .I4(data_in[0]),
        .O(i___112_carry_i_1_n_0));
  (* HLUTNM = "lutpair5" *) 
  LUT3 #(
    .INIT(8'h28)) 
    i___112_carry_i_2
       (.I0(\p_0_out_inferred__0/i___0_carry_n_5 ),
        .I1(data_in[0]),
        .I2(data_in[9]),
        .O(i___112_carry_i_2_n_0));
  (* HLUTNM = "lutpair4" *) 
  LUT2 #(
    .INIT(4'h8)) 
    i___112_carry_i_3
       (.I0(data_in[8]),
        .I1(\p_0_out_inferred__0/i___0_carry_n_6 ),
        .O(i___112_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    i___112_carry_i_4
       (.I0(data_in[7]),
        .I1(data_in[0]),
        .O(i___112_carry_i_4_n_0));
  LUT6 #(
    .INIT(64'h9669699669966996)) 
    i___112_carry_i_5
       (.I0(i___112_carry_i_1_n_0),
        .I1(\p_0_out_inferred__0/i___0_carry__0_n_7 ),
        .I2(\p_0_out_inferred__0/i___38_carry_n_5 ),
        .I3(data_in[11]),
        .I4(data_in[10]),
        .I5(\p_0_out_inferred__0/i___38_carry_n_6 ),
        .O(i___112_carry_i_5_n_0));
  LUT6 #(
    .INIT(64'h9669699669966996)) 
    i___112_carry_i_6
       (.I0(i___112_carry_i_2_n_0),
        .I1(\p_0_out_inferred__0/i___0_carry_n_4 ),
        .I2(\p_0_out_inferred__0/i___38_carry_n_6 ),
        .I3(data_in[10]),
        .I4(data_in[9]),
        .I5(data_in[0]),
        .O(i___112_carry_i_6_n_0));
  (* HLUTNM = "lutpair5" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    i___112_carry_i_7
       (.I0(\p_0_out_inferred__0/i___0_carry_n_5 ),
        .I1(data_in[0]),
        .I2(data_in[9]),
        .I3(i___112_carry_i_3_n_0),
        .O(i___112_carry_i_7_n_0));
  (* HLUTNM = "lutpair4" *) 
  LUT4 #(
    .INIT(16'h9666)) 
    i___112_carry_i_8
       (.I0(data_in[8]),
        .I1(\p_0_out_inferred__0/i___0_carry_n_6 ),
        .I2(data_in[0]),
        .I3(data_in[7]),
        .O(i___112_carry_i_8_n_0));
  LUT2 #(
    .INIT(4'hB)) 
    i___119_carry__0_i_1
       (.I0(data_in[4]),
        .I1(data_in[6]),
        .O(i___119_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'hB)) 
    i___119_carry__0_i_2
       (.I0(data_in[3]),
        .I1(data_in[5]),
        .O(i___119_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'hB)) 
    i___119_carry__0_i_3
       (.I0(data_in[2]),
        .I1(data_in[4]),
        .O(i___119_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'hB)) 
    i___119_carry__0_i_4
       (.I0(data_in[1]),
        .I1(data_in[3]),
        .O(i___119_carry__0_i_4_n_0));
  LUT4 #(
    .INIT(16'hD22D)) 
    i___119_carry__0_i_5
       (.I0(data_in[6]),
        .I1(data_in[4]),
        .I2(data_in[5]),
        .I3(data_in[7]),
        .O(i___119_carry__0_i_5_n_0));
  LUT4 #(
    .INIT(16'hD22D)) 
    i___119_carry__0_i_6
       (.I0(data_in[5]),
        .I1(data_in[3]),
        .I2(data_in[4]),
        .I3(data_in[6]),
        .O(i___119_carry__0_i_6_n_0));
  LUT4 #(
    .INIT(16'hD22D)) 
    i___119_carry__0_i_7
       (.I0(data_in[4]),
        .I1(data_in[2]),
        .I2(data_in[3]),
        .I3(data_in[5]),
        .O(i___119_carry__0_i_7_n_0));
  LUT4 #(
    .INIT(16'hD22D)) 
    i___119_carry__0_i_8
       (.I0(data_in[3]),
        .I1(data_in[1]),
        .I2(data_in[2]),
        .I3(data_in[4]),
        .O(i___119_carry__0_i_8_n_0));
  LUT2 #(
    .INIT(4'hB)) 
    i___119_carry__1_i_1
       (.I0(data_in[8]),
        .I1(data_in[10]),
        .O(i___119_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'hB)) 
    i___119_carry__1_i_2
       (.I0(data_in[7]),
        .I1(data_in[9]),
        .O(i___119_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'hB)) 
    i___119_carry__1_i_3
       (.I0(data_in[6]),
        .I1(data_in[8]),
        .O(i___119_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'hB)) 
    i___119_carry__1_i_4
       (.I0(data_in[5]),
        .I1(data_in[7]),
        .O(i___119_carry__1_i_4_n_0));
  LUT4 #(
    .INIT(16'hD22D)) 
    i___119_carry__1_i_5
       (.I0(data_in[10]),
        .I1(data_in[8]),
        .I2(data_in[9]),
        .I3(data_in[11]),
        .O(i___119_carry__1_i_5_n_0));
  LUT4 #(
    .INIT(16'hD22D)) 
    i___119_carry__1_i_6
       (.I0(data_in[9]),
        .I1(data_in[7]),
        .I2(data_in[8]),
        .I3(data_in[10]),
        .O(i___119_carry__1_i_6_n_0));
  LUT4 #(
    .INIT(16'hD22D)) 
    i___119_carry__1_i_7
       (.I0(data_in[8]),
        .I1(data_in[6]),
        .I2(data_in[7]),
        .I3(data_in[9]),
        .O(i___119_carry__1_i_7_n_0));
  LUT4 #(
    .INIT(16'hD22D)) 
    i___119_carry__1_i_8
       (.I0(data_in[7]),
        .I1(data_in[5]),
        .I2(data_in[6]),
        .I3(data_in[8]),
        .O(i___119_carry__1_i_8_n_0));
  LUT2 #(
    .INIT(4'hB)) 
    i___119_carry__2_i_1
       (.I0(data_in[12]),
        .I1(data_in[14]),
        .O(i___119_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'hB)) 
    i___119_carry__2_i_2
       (.I0(data_in[11]),
        .I1(data_in[13]),
        .O(i___119_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'hB)) 
    i___119_carry__2_i_3
       (.I0(data_in[10]),
        .I1(data_in[12]),
        .O(i___119_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'hB)) 
    i___119_carry__2_i_4
       (.I0(data_in[9]),
        .I1(data_in[11]),
        .O(i___119_carry__2_i_4_n_0));
  LUT4 #(
    .INIT(16'h2DD2)) 
    i___119_carry__2_i_5
       (.I0(data_in[14]),
        .I1(data_in[12]),
        .I2(data_in[15]),
        .I3(data_in[13]),
        .O(i___119_carry__2_i_5_n_0));
  LUT4 #(
    .INIT(16'hD22D)) 
    i___119_carry__2_i_6
       (.I0(data_in[13]),
        .I1(data_in[11]),
        .I2(data_in[12]),
        .I3(data_in[14]),
        .O(i___119_carry__2_i_6_n_0));
  LUT4 #(
    .INIT(16'hD22D)) 
    i___119_carry__2_i_7
       (.I0(data_in[12]),
        .I1(data_in[10]),
        .I2(data_in[11]),
        .I3(data_in[13]),
        .O(i___119_carry__2_i_7_n_0));
  LUT4 #(
    .INIT(16'hD22D)) 
    i___119_carry__2_i_8
       (.I0(data_in[11]),
        .I1(data_in[9]),
        .I2(data_in[10]),
        .I3(data_in[12]),
        .O(i___119_carry__2_i_8_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___119_carry__3_i_1
       (.I0(data_in[15]),
        .O(i___119_carry__3_i_1_n_0));
  LUT3 #(
    .INIT(8'h1E)) 
    i___119_carry__3_i_2
       (.I0(data_in[15]),
        .I1(data_in[13]),
        .I2(data_in[14]),
        .O(i___119_carry__3_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___119_carry_i_1
       (.I0(data_in[2]),
        .O(i___119_carry_i_1_n_0));
  LUT3 #(
    .INIT(8'h69)) 
    i___119_carry_i_2
       (.I0(data_in[1]),
        .I1(data_in[3]),
        .I2(data_in[2]),
        .O(i___119_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i___119_carry_i_3
       (.I0(data_in[2]),
        .I1(data_in[0]),
        .O(i___119_carry_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___119_carry_i_4
       (.I0(data_in[1]),
        .O(i___119_carry_i_4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i___169_carry__0_i_1
       (.I0(\p_0_out_inferred__1/i__carry__1_n_4 ),
        .I1(data_in[7]),
        .O(i___169_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i___169_carry__0_i_2
       (.I0(\p_0_out_inferred__1/i__carry__1_n_5 ),
        .I1(data_in[6]),
        .O(i___169_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i___169_carry__0_i_3
       (.I0(\p_0_out_inferred__1/i__carry__1_n_6 ),
        .I1(data_in[5]),
        .O(i___169_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i___169_carry__0_i_4
       (.I0(\p_0_out_inferred__1/i__carry__1_n_7 ),
        .I1(data_in[4]),
        .O(i___169_carry__0_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___169_carry__1_i_1
       (.I0(data_in[10]),
        .O(i___169_carry__1_i_1_n_0));
  LUT3 #(
    .INIT(8'h69)) 
    i___169_carry__1_i_2
       (.I0(\p_0_out_inferred__1/i__carry__2_n_4 ),
        .I1(data_in[11]),
        .I2(data_in[10]),
        .O(i___169_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___169_carry__1_i_3
       (.I0(data_in[10]),
        .I1(\p_0_out_inferred__1/i__carry__2_n_5 ),
        .O(i___169_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i___169_carry__1_i_4
       (.I0(\p_0_out_inferred__1/i__carry__2_n_6 ),
        .I1(data_in[9]),
        .O(i___169_carry__1_i_4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i___169_carry__1_i_5
       (.I0(\p_0_out_inferred__1/i__carry__2_n_7 ),
        .I1(data_in[8]),
        .O(i___169_carry__1_i_5_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    i___169_carry__2_i_1
       (.I0(p_179_out_carry_n_7),
        .I1(\p_0_out_inferred__1/i__carry__3_n_6 ),
        .O(i___169_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    i___169_carry__2_i_2
       (.I0(data_in[12]),
        .I1(\p_0_out_inferred__1/i__carry__3_n_7 ),
        .O(i___169_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    i___169_carry__2_i_3
       (.I0(data_in[11]),
        .I1(\p_0_out_inferred__1/i__carry__2_n_4 ),
        .O(i___169_carry__2_i_3_n_0));
  LUT3 #(
    .INIT(8'h78)) 
    i___169_carry__2_i_4
       (.I0(\p_0_out_inferred__1/i__carry__3_n_1 ),
        .I1(\p_0_out_inferred__1/i___36_carry_n_6 ),
        .I2(\p_0_out_inferred__1/i___36_carry_n_5 ),
        .O(i___169_carry__2_i_4_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    i___169_carry__2_i_5
       (.I0(\p_0_out_inferred__1/i__carry__3_n_6 ),
        .I1(p_179_out_carry_n_7),
        .I2(\p_0_out_inferred__1/i__carry__3_n_1 ),
        .I3(\p_0_out_inferred__1/i___36_carry_n_6 ),
        .O(i___169_carry__2_i_5_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    i___169_carry__2_i_6
       (.I0(\p_0_out_inferred__1/i__carry__3_n_7 ),
        .I1(data_in[12]),
        .I2(\p_0_out_inferred__1/i__carry__3_n_6 ),
        .I3(p_179_out_carry_n_7),
        .O(i___169_carry__2_i_6_n_0));
  LUT4 #(
    .INIT(16'hE11E)) 
    i___169_carry__2_i_7
       (.I0(\p_0_out_inferred__1/i__carry__2_n_4 ),
        .I1(data_in[11]),
        .I2(\p_0_out_inferred__1/i__carry__3_n_7 ),
        .I3(data_in[12]),
        .O(i___169_carry__2_i_7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___169_carry__3_i_1
       (.I0(\p_0_out_inferred__1/i___36_carry_n_0 ),
        .O(i___169_carry__3_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i___169_carry_i_1
       (.I0(\p_0_out_inferred__1/i__carry__0_n_4 ),
        .I1(data_in[3]),
        .O(i___169_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i___169_carry_i_2
       (.I0(\p_0_out_inferred__1/i__carry__0_n_5 ),
        .I1(data_in[2]),
        .O(i___169_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i___169_carry_i_3
       (.I0(\p_0_out_inferred__1/i__carry__0_n_6 ),
        .I1(data_in[1]),
        .O(i___169_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i___169_carry_i_4
       (.I0(\p_0_out_inferred__1/i__carry__0_n_7 ),
        .I1(data_in[0]),
        .O(i___169_carry_i_4_n_0));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    i___221_carry__0_i_1
       (.I0(\p_0_out_inferred__1/i___169_carry__1_n_7 ),
        .I1(\p_0_out_inferred__1/i___80_carry_n_4 ),
        .I2(data_in[0]),
        .I3(i___221_carry__0_i_9_n_0),
        .I4(\p_0_out_inferred__1/i___42_carry__0_n_4 ),
        .O(i___221_carry__0_i_1_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    i___221_carry__0_i_10
       (.I0(\p_0_out_inferred__1/i___119_carry_n_5 ),
        .I1(\p_0_out_inferred__1/i___80_carry__0_n_6 ),
        .I2(\p_0_out_inferred__1/i___169_carry__1_n_5 ),
        .O(i___221_carry__0_i_10_n_0));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'h96)) 
    i___221_carry__0_i_11
       (.I0(data_in[0]),
        .I1(\p_0_out_inferred__1/i___80_carry_n_4 ),
        .I2(\p_0_out_inferred__1/i___169_carry__1_n_7 ),
        .O(i___221_carry__0_i_11_n_0));
  LUT6 #(
    .INIT(64'hEBBE822882288228)) 
    i___221_carry__0_i_2
       (.I0(\p_0_out_inferred__1/i___42_carry__0_n_5 ),
        .I1(\p_0_out_inferred__1/i___169_carry__1_n_7 ),
        .I2(\p_0_out_inferred__1/i___80_carry_n_4 ),
        .I3(data_in[0]),
        .I4(\p_0_out_inferred__1/i___169_carry__0_n_4 ),
        .I5(\p_0_out_inferred__1/i___80_carry_n_5 ),
        .O(i___221_carry__0_i_2_n_0));
  LUT5 #(
    .INIT(32'hBE282828)) 
    i___221_carry__0_i_3
       (.I0(\p_0_out_inferred__1/i___42_carry__0_n_6 ),
        .I1(\p_0_out_inferred__1/i___80_carry_n_5 ),
        .I2(\p_0_out_inferred__1/i___169_carry__0_n_4 ),
        .I3(\p_0_out_inferred__1/i___169_carry__0_n_5 ),
        .I4(\p_0_out_inferred__1/i___80_carry_n_6 ),
        .O(i___221_carry__0_i_3_n_0));
  LUT5 #(
    .INIT(32'hBE282828)) 
    i___221_carry__0_i_4
       (.I0(\p_0_out_inferred__1/i___42_carry__0_n_7 ),
        .I1(\p_0_out_inferred__1/i___80_carry_n_6 ),
        .I2(\p_0_out_inferred__1/i___169_carry__0_n_5 ),
        .I3(\p_0_out_inferred__1/i___169_carry__0_n_6 ),
        .I4(data_in[0]),
        .O(i___221_carry__0_i_4_n_0));
  LUT6 #(
    .INIT(64'h566AA995A995566A)) 
    i___221_carry__0_i_5
       (.I0(i___221_carry__0_i_1_n_0),
        .I1(\p_0_out_inferred__1/i___119_carry_n_6 ),
        .I2(\p_0_out_inferred__1/i___80_carry__0_n_7 ),
        .I3(\p_0_out_inferred__1/i___169_carry__1_n_6 ),
        .I4(\p_0_out_inferred__1/i___42_carry__1_n_7 ),
        .I5(i___221_carry__0_i_10_n_0),
        .O(i___221_carry__0_i_5_n_0));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    i___221_carry__0_i_6
       (.I0(i___221_carry__0_i_2_n_0),
        .I1(\p_0_out_inferred__1/i___42_carry__0_n_4 ),
        .I2(i___221_carry__0_i_9_n_0),
        .I3(\p_0_out_inferred__1/i___169_carry__1_n_7 ),
        .I4(\p_0_out_inferred__1/i___80_carry_n_4 ),
        .I5(data_in[0]),
        .O(i___221_carry__0_i_6_n_0));
  LUT5 #(
    .INIT(32'h69969696)) 
    i___221_carry__0_i_7
       (.I0(i___221_carry__0_i_3_n_0),
        .I1(\p_0_out_inferred__1/i___42_carry__0_n_5 ),
        .I2(i___221_carry__0_i_11_n_0),
        .I3(\p_0_out_inferred__1/i___169_carry__0_n_4 ),
        .I4(\p_0_out_inferred__1/i___80_carry_n_5 ),
        .O(i___221_carry__0_i_7_n_0));
  LUT6 #(
    .INIT(64'h9669699669966996)) 
    i___221_carry__0_i_8
       (.I0(i___221_carry__0_i_4_n_0),
        .I1(\p_0_out_inferred__1/i___42_carry__0_n_6 ),
        .I2(\p_0_out_inferred__1/i___80_carry_n_5 ),
        .I3(\p_0_out_inferred__1/i___169_carry__0_n_4 ),
        .I4(\p_0_out_inferred__1/i___169_carry__0_n_5 ),
        .I5(\p_0_out_inferred__1/i___80_carry_n_6 ),
        .O(i___221_carry__0_i_8_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    i___221_carry__0_i_9
       (.I0(\p_0_out_inferred__1/i___119_carry_n_6 ),
        .I1(\p_0_out_inferred__1/i___80_carry__0_n_7 ),
        .I2(\p_0_out_inferred__1/i___169_carry__1_n_6 ),
        .O(i___221_carry__0_i_9_n_0));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    i___221_carry__1_i_1
       (.I0(\p_0_out_inferred__1/i___119_carry__0_n_7 ),
        .I1(\p_0_out_inferred__1/i___80_carry__0_n_4 ),
        .I2(\p_0_out_inferred__1/i___169_carry__2_n_7 ),
        .I3(\p_0_out_inferred__1/i___42_carry__1_n_4 ),
        .I4(i___221_carry__1_i_9_n_0),
        .O(i___221_carry__1_i_1_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    i___221_carry__1_i_10
       (.I0(\p_0_out_inferred__1/i___119_carry__0_n_7 ),
        .I1(\p_0_out_inferred__1/i___80_carry__0_n_4 ),
        .I2(\p_0_out_inferred__1/i___169_carry__2_n_7 ),
        .O(i___221_carry__1_i_10_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    i___221_carry__1_i_11
       (.I0(\p_0_out_inferred__1/i___119_carry_n_4 ),
        .I1(\p_0_out_inferred__1/i___80_carry__0_n_5 ),
        .I2(\p_0_out_inferred__1/i___169_carry__1_n_4 ),
        .O(i___221_carry__1_i_11_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    i___221_carry__1_i_12
       (.I0(\p_0_out_inferred__1/i___119_carry__0_n_5 ),
        .I1(\p_0_out_inferred__1/i___80_carry__1_n_6 ),
        .I2(\p_0_out_inferred__1/i___169_carry__2_n_5 ),
        .O(i___221_carry__1_i_12_n_0));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    i___221_carry__1_i_2
       (.I0(\p_0_out_inferred__1/i___119_carry_n_4 ),
        .I1(\p_0_out_inferred__1/i___80_carry__0_n_5 ),
        .I2(\p_0_out_inferred__1/i___169_carry__1_n_4 ),
        .I3(\p_0_out_inferred__1/i___42_carry__1_n_5 ),
        .I4(i___221_carry__1_i_10_n_0),
        .O(i___221_carry__1_i_2_n_0));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    i___221_carry__1_i_3
       (.I0(\p_0_out_inferred__1/i___169_carry__1_n_5 ),
        .I1(\p_0_out_inferred__1/i___80_carry__0_n_6 ),
        .I2(\p_0_out_inferred__1/i___119_carry_n_5 ),
        .I3(i___221_carry__1_i_11_n_0),
        .I4(\p_0_out_inferred__1/i___42_carry__1_n_6 ),
        .O(i___221_carry__1_i_3_n_0));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    i___221_carry__1_i_4
       (.I0(\p_0_out_inferred__1/i___119_carry_n_6 ),
        .I1(\p_0_out_inferred__1/i___80_carry__0_n_7 ),
        .I2(\p_0_out_inferred__1/i___169_carry__1_n_6 ),
        .I3(\p_0_out_inferred__1/i___42_carry__1_n_7 ),
        .I4(i___221_carry__0_i_10_n_0),
        .O(i___221_carry__1_i_4_n_0));
  LUT6 #(
    .INIT(64'h566AA995A995566A)) 
    i___221_carry__1_i_5
       (.I0(i___221_carry__1_i_1_n_0),
        .I1(\p_0_out_inferred__1/i___119_carry__0_n_6 ),
        .I2(\p_0_out_inferred__1/i___80_carry__1_n_7 ),
        .I3(\p_0_out_inferred__1/i___169_carry__2_n_6 ),
        .I4(\p_0_out_inferred__1/i___42_carry__2_n_7 ),
        .I5(i___221_carry__1_i_12_n_0),
        .O(i___221_carry__1_i_5_n_0));
  LUT6 #(
    .INIT(64'h566AA995A995566A)) 
    i___221_carry__1_i_6
       (.I0(i___221_carry__1_i_2_n_0),
        .I1(\p_0_out_inferred__1/i___119_carry__0_n_7 ),
        .I2(\p_0_out_inferred__1/i___80_carry__0_n_4 ),
        .I3(\p_0_out_inferred__1/i___169_carry__2_n_7 ),
        .I4(\p_0_out_inferred__1/i___42_carry__1_n_4 ),
        .I5(i___221_carry__1_i_9_n_0),
        .O(i___221_carry__1_i_6_n_0));
  LUT6 #(
    .INIT(64'h566AA995A995566A)) 
    i___221_carry__1_i_7
       (.I0(i___221_carry__1_i_3_n_0),
        .I1(\p_0_out_inferred__1/i___119_carry_n_4 ),
        .I2(\p_0_out_inferred__1/i___80_carry__0_n_5 ),
        .I3(\p_0_out_inferred__1/i___169_carry__1_n_4 ),
        .I4(\p_0_out_inferred__1/i___42_carry__1_n_5 ),
        .I5(i___221_carry__1_i_10_n_0),
        .O(i___221_carry__1_i_7_n_0));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    i___221_carry__1_i_8
       (.I0(i___221_carry__1_i_4_n_0),
        .I1(\p_0_out_inferred__1/i___42_carry__1_n_6 ),
        .I2(i___221_carry__1_i_11_n_0),
        .I3(\p_0_out_inferred__1/i___169_carry__1_n_5 ),
        .I4(\p_0_out_inferred__1/i___80_carry__0_n_6 ),
        .I5(\p_0_out_inferred__1/i___119_carry_n_5 ),
        .O(i___221_carry__1_i_8_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    i___221_carry__1_i_9
       (.I0(\p_0_out_inferred__1/i___119_carry__0_n_6 ),
        .I1(\p_0_out_inferred__1/i___80_carry__1_n_7 ),
        .I2(\p_0_out_inferred__1/i___169_carry__2_n_6 ),
        .O(i___221_carry__1_i_9_n_0));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    i___221_carry__2_i_1
       (.I0(\p_0_out_inferred__1/i___169_carry__3_n_7 ),
        .I1(\p_0_out_inferred__1/i___80_carry__1_n_4 ),
        .I2(\p_0_out_inferred__1/i___119_carry__1_n_7 ),
        .I3(i___221_carry__2_i_9_n_0),
        .I4(\p_0_out_inferred__1/i___42_carry__2_n_4 ),
        .O(i___221_carry__2_i_1_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    i___221_carry__2_i_10
       (.I0(\p_0_out_inferred__1/i___119_carry__1_n_7 ),
        .I1(\p_0_out_inferred__1/i___80_carry__1_n_4 ),
        .I2(\p_0_out_inferred__1/i___169_carry__3_n_7 ),
        .O(i___221_carry__2_i_10_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    i___221_carry__2_i_11
       (.I0(\p_0_out_inferred__1/i___119_carry__0_n_4 ),
        .I1(\p_0_out_inferred__1/i___80_carry__1_n_5 ),
        .I2(\p_0_out_inferred__1/i___169_carry__2_n_4 ),
        .O(i___221_carry__2_i_11_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    i___221_carry__2_i_12
       (.I0(\p_0_out_inferred__1/i___119_carry__1_n_5 ),
        .I1(\p_0_out_inferred__1/i___80_carry__2_n_6 ),
        .I2(\p_0_out_inferred__1/i___169_carry__3_n_1 ),
        .O(i___221_carry__2_i_12_n_0));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    i___221_carry__2_i_2
       (.I0(\p_0_out_inferred__1/i___119_carry__0_n_4 ),
        .I1(\p_0_out_inferred__1/i___80_carry__1_n_5 ),
        .I2(\p_0_out_inferred__1/i___169_carry__2_n_4 ),
        .I3(\p_0_out_inferred__1/i___42_carry__2_n_5 ),
        .I4(i___221_carry__2_i_10_n_0),
        .O(i___221_carry__2_i_2_n_0));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    i___221_carry__2_i_3
       (.I0(\p_0_out_inferred__1/i___119_carry__0_n_5 ),
        .I1(\p_0_out_inferred__1/i___80_carry__1_n_6 ),
        .I2(\p_0_out_inferred__1/i___169_carry__2_n_5 ),
        .I3(\p_0_out_inferred__1/i___42_carry__2_n_6 ),
        .I4(i___221_carry__2_i_11_n_0),
        .O(i___221_carry__2_i_3_n_0));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    i___221_carry__2_i_4
       (.I0(\p_0_out_inferred__1/i___119_carry__0_n_6 ),
        .I1(\p_0_out_inferred__1/i___80_carry__1_n_7 ),
        .I2(\p_0_out_inferred__1/i___169_carry__2_n_6 ),
        .I3(\p_0_out_inferred__1/i___42_carry__2_n_7 ),
        .I4(i___221_carry__1_i_12_n_0),
        .O(i___221_carry__2_i_4_n_0));
  LUT6 #(
    .INIT(64'h566AA995A995566A)) 
    i___221_carry__2_i_5
       (.I0(i___221_carry__2_i_1_n_0),
        .I1(\p_0_out_inferred__1/i___119_carry__1_n_6 ),
        .I2(\p_0_out_inferred__1/i___80_carry__2_n_7 ),
        .I3(\p_0_out_inferred__1/i___169_carry__3_n_6 ),
        .I4(\p_0_out_inferred__1/i___42_carry__3_n_7 ),
        .I5(i___221_carry__2_i_12_n_0),
        .O(i___221_carry__2_i_5_n_0));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    i___221_carry__2_i_6
       (.I0(i___221_carry__2_i_2_n_0),
        .I1(\p_0_out_inferred__1/i___42_carry__2_n_4 ),
        .I2(i___221_carry__2_i_9_n_0),
        .I3(\p_0_out_inferred__1/i___169_carry__3_n_7 ),
        .I4(\p_0_out_inferred__1/i___80_carry__1_n_4 ),
        .I5(\p_0_out_inferred__1/i___119_carry__1_n_7 ),
        .O(i___221_carry__2_i_6_n_0));
  LUT6 #(
    .INIT(64'h566AA995A995566A)) 
    i___221_carry__2_i_7
       (.I0(i___221_carry__2_i_3_n_0),
        .I1(\p_0_out_inferred__1/i___119_carry__0_n_4 ),
        .I2(\p_0_out_inferred__1/i___80_carry__1_n_5 ),
        .I3(\p_0_out_inferred__1/i___169_carry__2_n_4 ),
        .I4(\p_0_out_inferred__1/i___42_carry__2_n_5 ),
        .I5(i___221_carry__2_i_10_n_0),
        .O(i___221_carry__2_i_7_n_0));
  LUT6 #(
    .INIT(64'h566AA995A995566A)) 
    i___221_carry__2_i_8
       (.I0(i___221_carry__2_i_4_n_0),
        .I1(\p_0_out_inferred__1/i___119_carry__0_n_5 ),
        .I2(\p_0_out_inferred__1/i___80_carry__1_n_6 ),
        .I3(\p_0_out_inferred__1/i___169_carry__2_n_5 ),
        .I4(\p_0_out_inferred__1/i___42_carry__2_n_6 ),
        .I5(i___221_carry__2_i_11_n_0),
        .O(i___221_carry__2_i_8_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    i___221_carry__2_i_9
       (.I0(\p_0_out_inferred__1/i___119_carry__1_n_6 ),
        .I1(\p_0_out_inferred__1/i___80_carry__2_n_7 ),
        .I2(\p_0_out_inferred__1/i___169_carry__3_n_6 ),
        .O(i___221_carry__2_i_9_n_0));
  LUT5 #(
    .INIT(32'h40D5D540)) 
    i___221_carry__3_i_1
       (.I0(\p_0_out_inferred__1/i___42_carry__3_n_0 ),
        .I1(\p_0_out_inferred__1/i___80_carry__2_n_4 ),
        .I2(\p_0_out_inferred__1/i___119_carry__2_n_7 ),
        .I3(\p_0_out_inferred__1/i___119_carry__2_n_6 ),
        .I4(\p_0_out_inferred__1/i___80_carry__3_n_7 ),
        .O(i___221_carry__3_i_1_n_0));
  LUT5 #(
    .INIT(32'hBE282828)) 
    i___221_carry__3_i_2
       (.I0(\p_0_out_inferred__1/i___42_carry__3_n_5 ),
        .I1(\p_0_out_inferred__1/i___80_carry__2_n_4 ),
        .I2(\p_0_out_inferred__1/i___119_carry__2_n_7 ),
        .I3(\p_0_out_inferred__1/i___119_carry__1_n_4 ),
        .I4(\p_0_out_inferred__1/i___80_carry__2_n_5 ),
        .O(i___221_carry__3_i_2_n_0));
  LUT6 #(
    .INIT(64'hE800FFE8FFE8E800)) 
    i___221_carry__3_i_3
       (.I0(\p_0_out_inferred__1/i___119_carry__1_n_5 ),
        .I1(\p_0_out_inferred__1/i___80_carry__2_n_6 ),
        .I2(\p_0_out_inferred__1/i___169_carry__3_n_1 ),
        .I3(\p_0_out_inferred__1/i___42_carry__3_n_6 ),
        .I4(\p_0_out_inferred__1/i___80_carry__2_n_5 ),
        .I5(\p_0_out_inferred__1/i___119_carry__1_n_4 ),
        .O(i___221_carry__3_i_3_n_0));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    i___221_carry__3_i_4
       (.I0(\p_0_out_inferred__1/i___119_carry__1_n_6 ),
        .I1(\p_0_out_inferred__1/i___80_carry__2_n_7 ),
        .I2(\p_0_out_inferred__1/i___169_carry__3_n_6 ),
        .I3(\p_0_out_inferred__1/i___42_carry__3_n_7 ),
        .I4(i___221_carry__2_i_12_n_0),
        .O(i___221_carry__3_i_4_n_0));
  LUT6 #(
    .INIT(64'h6999966696666999)) 
    i___221_carry__3_i_5
       (.I0(i___221_carry__3_i_1_n_0),
        .I1(\p_0_out_inferred__1/i___42_carry__3_n_0 ),
        .I2(\p_0_out_inferred__1/i___80_carry__3_n_7 ),
        .I3(\p_0_out_inferred__1/i___119_carry__2_n_6 ),
        .I4(\p_0_out_inferred__1/i___119_carry__2_n_5 ),
        .I5(\p_0_out_inferred__1/i___80_carry__3_n_6 ),
        .O(i___221_carry__3_i_5_n_0));
  LUT6 #(
    .INIT(64'h6999966696666999)) 
    i___221_carry__3_i_6
       (.I0(i___221_carry__3_i_2_n_0),
        .I1(\p_0_out_inferred__1/i___42_carry__3_n_0 ),
        .I2(\p_0_out_inferred__1/i___80_carry__2_n_4 ),
        .I3(\p_0_out_inferred__1/i___119_carry__2_n_7 ),
        .I4(\p_0_out_inferred__1/i___119_carry__2_n_6 ),
        .I5(\p_0_out_inferred__1/i___80_carry__3_n_7 ),
        .O(i___221_carry__3_i_6_n_0));
  LUT6 #(
    .INIT(64'h9669699669966996)) 
    i___221_carry__3_i_7
       (.I0(i___221_carry__3_i_3_n_0),
        .I1(\p_0_out_inferred__1/i___42_carry__3_n_5 ),
        .I2(\p_0_out_inferred__1/i___80_carry__2_n_4 ),
        .I3(\p_0_out_inferred__1/i___119_carry__2_n_7 ),
        .I4(\p_0_out_inferred__1/i___119_carry__1_n_4 ),
        .I5(\p_0_out_inferred__1/i___80_carry__2_n_5 ),
        .O(i___221_carry__3_i_7_n_0));
  LUT6 #(
    .INIT(64'h566AA995A995566A)) 
    i___221_carry__3_i_8
       (.I0(i___221_carry__3_i_4_n_0),
        .I1(\p_0_out_inferred__1/i___119_carry__1_n_5 ),
        .I2(\p_0_out_inferred__1/i___80_carry__2_n_6 ),
        .I3(\p_0_out_inferred__1/i___169_carry__3_n_1 ),
        .I4(\p_0_out_inferred__1/i___42_carry__3_n_6 ),
        .I5(i___221_carry__3_i_9_n_0),
        .O(i___221_carry__3_i_8_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i___221_carry__3_i_9
       (.I0(\p_0_out_inferred__1/i___119_carry__1_n_4 ),
        .I1(\p_0_out_inferred__1/i___80_carry__2_n_5 ),
        .O(i___221_carry__3_i_9_n_0));
  LUT5 #(
    .INIT(32'h9F090909)) 
    i___221_carry__4_i_1
       (.I0(\p_0_out_inferred__1/i___80_carry__3_n_0 ),
        .I1(\p_0_out_inferred__1/i___119_carry__3_n_7 ),
        .I2(\p_0_out_inferred__1/i___42_carry__3_n_0 ),
        .I3(\p_0_out_inferred__1/i___80_carry__3_n_5 ),
        .I4(\p_0_out_inferred__1/i___119_carry__2_n_4 ),
        .O(i___221_carry__4_i_1_n_0));
  LUT5 #(
    .INIT(32'h40D5D540)) 
    i___221_carry__4_i_2
       (.I0(\p_0_out_inferred__1/i___42_carry__3_n_0 ),
        .I1(\p_0_out_inferred__1/i___80_carry__3_n_6 ),
        .I2(\p_0_out_inferred__1/i___119_carry__2_n_5 ),
        .I3(\p_0_out_inferred__1/i___119_carry__2_n_4 ),
        .I4(\p_0_out_inferred__1/i___80_carry__3_n_5 ),
        .O(i___221_carry__4_i_2_n_0));
  LUT5 #(
    .INIT(32'h40D5D540)) 
    i___221_carry__4_i_3
       (.I0(\p_0_out_inferred__1/i___42_carry__3_n_0 ),
        .I1(\p_0_out_inferred__1/i___80_carry__3_n_7 ),
        .I2(\p_0_out_inferred__1/i___119_carry__2_n_6 ),
        .I3(\p_0_out_inferred__1/i___119_carry__2_n_5 ),
        .I4(\p_0_out_inferred__1/i___80_carry__3_n_6 ),
        .O(i___221_carry__4_i_3_n_0));
  LUT5 #(
    .INIT(32'h5656566A)) 
    i___221_carry__4_i_4
       (.I0(\p_0_out_inferred__1/i___119_carry__3_n_1 ),
        .I1(\p_0_out_inferred__1/i___119_carry__3_n_6 ),
        .I2(\p_0_out_inferred__1/i___42_carry__3_n_0 ),
        .I3(\p_0_out_inferred__1/i___119_carry__3_n_7 ),
        .I4(\p_0_out_inferred__1/i___80_carry__3_n_0 ),
        .O(i___221_carry__4_i_4_n_0));
  LUT5 #(
    .INIT(32'h66699996)) 
    i___221_carry__4_i_5
       (.I0(i___221_carry__4_i_1_n_0),
        .I1(\p_0_out_inferred__1/i___42_carry__3_n_0 ),
        .I2(\p_0_out_inferred__1/i___80_carry__3_n_0 ),
        .I3(\p_0_out_inferred__1/i___119_carry__3_n_7 ),
        .I4(\p_0_out_inferred__1/i___119_carry__3_n_6 ),
        .O(i___221_carry__4_i_5_n_0));
  LUT6 #(
    .INIT(64'h9669699669966996)) 
    i___221_carry__4_i_6
       (.I0(i___221_carry__4_i_2_n_0),
        .I1(\p_0_out_inferred__1/i___80_carry__3_n_0 ),
        .I2(\p_0_out_inferred__1/i___119_carry__3_n_7 ),
        .I3(\p_0_out_inferred__1/i___42_carry__3_n_0 ),
        .I4(\p_0_out_inferred__1/i___80_carry__3_n_5 ),
        .I5(\p_0_out_inferred__1/i___119_carry__2_n_4 ),
        .O(i___221_carry__4_i_6_n_0));
  LUT6 #(
    .INIT(64'h6999966696666999)) 
    i___221_carry__4_i_7
       (.I0(i___221_carry__4_i_3_n_0),
        .I1(\p_0_out_inferred__1/i___42_carry__3_n_0 ),
        .I2(\p_0_out_inferred__1/i___80_carry__3_n_6 ),
        .I3(\p_0_out_inferred__1/i___119_carry__2_n_5 ),
        .I4(\p_0_out_inferred__1/i___119_carry__2_n_4 ),
        .I5(\p_0_out_inferred__1/i___80_carry__3_n_5 ),
        .O(i___221_carry__4_i_7_n_0));
  LUT3 #(
    .INIT(8'h28)) 
    i___221_carry_i_1
       (.I0(\p_0_out_inferred__1/i___42_carry_n_4 ),
        .I1(data_in[0]),
        .I2(\p_0_out_inferred__1/i___169_carry__0_n_6 ),
        .O(i___221_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    i___221_carry_i_2
       (.I0(\p_0_out_inferred__1/i___42_carry_n_5 ),
        .I1(\p_0_out_inferred__1/i___169_carry__0_n_7 ),
        .O(i___221_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    i___221_carry_i_3
       (.I0(\p_0_out_inferred__1/i___42_carry_n_6 ),
        .I1(\p_0_out_inferred__1/i___169_carry_n_4 ),
        .O(i___221_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    i___221_carry_i_4
       (.I0(data_in[0]),
        .I1(\p_0_out_inferred__1/i___169_carry_n_5 ),
        .O(i___221_carry_i_4_n_0));
  LUT6 #(
    .INIT(64'h9669699669966996)) 
    i___221_carry_i_5
       (.I0(i___221_carry_i_1_n_0),
        .I1(\p_0_out_inferred__1/i___42_carry__0_n_7 ),
        .I2(\p_0_out_inferred__1/i___80_carry_n_6 ),
        .I3(\p_0_out_inferred__1/i___169_carry__0_n_5 ),
        .I4(\p_0_out_inferred__1/i___169_carry__0_n_6 ),
        .I5(data_in[0]),
        .O(i___221_carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    i___221_carry_i_6
       (.I0(\p_0_out_inferred__1/i___42_carry_n_4 ),
        .I1(data_in[0]),
        .I2(\p_0_out_inferred__1/i___169_carry__0_n_6 ),
        .I3(i___221_carry_i_2_n_0),
        .O(i___221_carry_i_6_n_0));
  LUT4 #(
    .INIT(16'h9666)) 
    i___221_carry_i_7
       (.I0(\p_0_out_inferred__1/i___42_carry_n_5 ),
        .I1(\p_0_out_inferred__1/i___169_carry__0_n_7 ),
        .I2(\p_0_out_inferred__1/i___169_carry_n_4 ),
        .I3(\p_0_out_inferred__1/i___42_carry_n_6 ),
        .O(i___221_carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    i___221_carry_i_8
       (.I0(\p_0_out_inferred__1/i___169_carry_n_5 ),
        .I1(data_in[0]),
        .I2(\p_0_out_inferred__1/i___169_carry_n_4 ),
        .I3(\p_0_out_inferred__1/i___42_carry_n_6 ),
        .O(i___221_carry_i_8_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___36_carry_i_1
       (.I0(data_in[15]),
        .O(i___36_carry_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___36_carry_i_2
       (.I0(data_in[14]),
        .O(i___36_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___38_carry__0_i_1
       (.I0(data_in[5]),
        .I1(data_in[7]),
        .O(i___38_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___38_carry__0_i_2
       (.I0(data_in[4]),
        .I1(data_in[6]),
        .O(i___38_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___38_carry__0_i_3
       (.I0(data_in[3]),
        .I1(data_in[5]),
        .O(i___38_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___38_carry__0_i_4
       (.I0(data_in[2]),
        .I1(data_in[4]),
        .O(i___38_carry__0_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___38_carry__1_i_1
       (.I0(data_in[9]),
        .I1(data_in[11]),
        .O(i___38_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___38_carry__1_i_2
       (.I0(data_in[8]),
        .I1(data_in[10]),
        .O(i___38_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___38_carry__1_i_3
       (.I0(data_in[7]),
        .I1(data_in[9]),
        .O(i___38_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___38_carry__1_i_4
       (.I0(data_in[6]),
        .I1(data_in[8]),
        .O(i___38_carry__1_i_4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i___38_carry__2_i_1
       (.I0(data_in[13]),
        .I1(data_in[15]),
        .O(i___38_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___38_carry__2_i_2
       (.I0(data_in[12]),
        .I1(data_in[14]),
        .O(i___38_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___38_carry__2_i_3
       (.I0(data_in[11]),
        .I1(data_in[13]),
        .O(i___38_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___38_carry__2_i_4
       (.I0(data_in[10]),
        .I1(data_in[12]),
        .O(i___38_carry__2_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___38_carry__3_i_1
       (.I0(data_in[15]),
        .O(i___38_carry__3_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___38_carry__3_i_2
       (.I0(data_in[14]),
        .O(i___38_carry__3_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___38_carry_i_1
       (.I0(data_in[1]),
        .I1(data_in[3]),
        .O(i___38_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___38_carry_i_2
       (.I0(data_in[0]),
        .I1(data_in[2]),
        .O(i___38_carry_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___38_carry_i_3
       (.I0(data_in[1]),
        .O(i___38_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___42_carry__0_i_1
       (.I0(data_in[4]),
        .I1(data_in[7]),
        .O(i___42_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___42_carry__0_i_2
       (.I0(data_in[3]),
        .I1(data_in[6]),
        .O(i___42_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___42_carry__0_i_3
       (.I0(data_in[2]),
        .I1(data_in[5]),
        .O(i___42_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___42_carry__0_i_4
       (.I0(data_in[1]),
        .I1(data_in[4]),
        .O(i___42_carry__0_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___42_carry__1_i_1
       (.I0(data_in[8]),
        .I1(data_in[11]),
        .O(i___42_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___42_carry__1_i_2
       (.I0(data_in[7]),
        .I1(data_in[10]),
        .O(i___42_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___42_carry__1_i_3
       (.I0(data_in[6]),
        .I1(data_in[9]),
        .O(i___42_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___42_carry__1_i_4
       (.I0(data_in[5]),
        .I1(data_in[8]),
        .O(i___42_carry__1_i_4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i___42_carry__2_i_1
       (.I0(data_in[15]),
        .I1(data_in[12]),
        .O(i___42_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___42_carry__2_i_2
       (.I0(data_in[11]),
        .I1(data_in[14]),
        .O(i___42_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___42_carry__2_i_3
       (.I0(data_in[10]),
        .I1(data_in[13]),
        .O(i___42_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___42_carry__2_i_4
       (.I0(data_in[9]),
        .I1(data_in[12]),
        .O(i___42_carry__2_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___42_carry__3_i_1
       (.I0(data_in[14]),
        .O(i___42_carry__3_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___42_carry__3_i_2
       (.I0(data_in[13]),
        .O(i___42_carry__3_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___42_carry_i_1
       (.I0(data_in[0]),
        .I1(data_in[3]),
        .O(i___42_carry_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___42_carry_i_2
       (.I0(data_in[2]),
        .O(i___42_carry_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___42_carry_i_3
       (.I0(data_in[1]),
        .O(i___42_carry_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___74_carry__0_i_1
       (.I0(data_in[7]),
        .O(i___74_carry__0_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___74_carry__0_i_2
       (.I0(data_in[6]),
        .O(i___74_carry__0_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___74_carry__0_i_3
       (.I0(data_in[5]),
        .O(i___74_carry__0_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___74_carry__0_i_4
       (.I0(data_in[4]),
        .O(i___74_carry__0_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___74_carry__1_i_1
       (.I0(data_in[11]),
        .O(i___74_carry__1_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___74_carry__1_i_2
       (.I0(data_in[10]),
        .O(i___74_carry__1_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___74_carry__1_i_3
       (.I0(data_in[9]),
        .O(i___74_carry__1_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___74_carry__1_i_4
       (.I0(data_in[8]),
        .O(i___74_carry__1_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___74_carry__2_i_1
       (.I0(data_in[15]),
        .O(i___74_carry__2_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___74_carry__2_i_2
       (.I0(data_in[13]),
        .O(i___74_carry__2_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___74_carry__2_i_3
       (.I0(data_in[12]),
        .O(i___74_carry__2_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___74_carry_i_1
       (.I0(data_in[3]),
        .O(i___74_carry_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___74_carry_i_2
       (.I0(data_in[2]),
        .O(i___74_carry_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___74_carry_i_3
       (.I0(data_in[1]),
        .O(i___74_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___80_carry__0_i_1
       (.I0(data_in[4]),
        .I1(data_in[7]),
        .O(i___80_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___80_carry__0_i_2
       (.I0(data_in[3]),
        .I1(data_in[6]),
        .O(i___80_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___80_carry__0_i_3
       (.I0(data_in[2]),
        .I1(data_in[5]),
        .O(i___80_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___80_carry__0_i_4
       (.I0(data_in[1]),
        .I1(data_in[4]),
        .O(i___80_carry__0_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___80_carry__1_i_1
       (.I0(data_in[8]),
        .I1(data_in[11]),
        .O(i___80_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___80_carry__1_i_2
       (.I0(data_in[7]),
        .I1(data_in[10]),
        .O(i___80_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___80_carry__1_i_3
       (.I0(data_in[6]),
        .I1(data_in[9]),
        .O(i___80_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___80_carry__1_i_4
       (.I0(data_in[5]),
        .I1(data_in[8]),
        .O(i___80_carry__1_i_4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i___80_carry__2_i_1
       (.I0(data_in[15]),
        .I1(data_in[12]),
        .O(i___80_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___80_carry__2_i_2
       (.I0(data_in[11]),
        .I1(data_in[14]),
        .O(i___80_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___80_carry__2_i_3
       (.I0(data_in[10]),
        .I1(data_in[13]),
        .O(i___80_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___80_carry__2_i_4
       (.I0(data_in[9]),
        .I1(data_in[12]),
        .O(i___80_carry__2_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___80_carry__3_i_1
       (.I0(data_in[14]),
        .O(i___80_carry__3_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___80_carry__3_i_2
       (.I0(data_in[13]),
        .O(i___80_carry__3_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i___80_carry_i_1
       (.I0(data_in[0]),
        .I1(data_in[3]),
        .O(i___80_carry_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___80_carry_i_2
       (.I0(data_in[2]),
        .O(i___80_carry_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i___80_carry_i_3
       (.I0(data_in[1]),
        .O(i___80_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_1
       (.I0(\samples_reg[2]_9 [9]),
        .I1(\sum_reg[17]_8 [9]),
        .O(i__carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_1__0
       (.I0(\sum_reg[13]_13 [8]),
        .I1(\samples_reg[6]_3 [8]),
        .O(i__carry__0_i_1__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_1__1
       (.I0(\sum_reg[11]_0 [7]),
        .I1(\samples_reg[8]_4 [7]),
        .O(i__carry__0_i_1__1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_1__2
       (.I0(\sum_reg[9]_16 [7]),
        .I1(\samples_reg[8]_4 [7]),
        .O(i__carry__0_i_1__2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_1__3
       (.I0(\sum_reg[7]_18 [8]),
        .I1(\samples_reg[6]_3 [8]),
        .O(i__carry__0_i_1__3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_1__4
       (.I0(\samples_reg[2]_9 [7]),
        .I1(\sum_reg[3]_21 [7]),
        .O(i__carry__0_i_1__4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_1__5
       (.I0(\sum_reg[15]_11 [7]),
        .I1(\samples_reg[4]_2 [7]),
        .O(i__carry__0_i_1__5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_1__6
       (.I0(\sum_reg[5]_1 [7]),
        .I1(\samples_reg[4]_2 [7]),
        .O(i__carry__0_i_1__6_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__0_i_1__7
       (.I0(data_in[5]),
        .I1(data_in[7]),
        .O(i__carry__0_i_1__7_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_2
       (.I0(\samples_reg[2]_9 [8]),
        .I1(\sum_reg[17]_8 [8]),
        .O(i__carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_2__0
       (.I0(\sum_reg[13]_13 [7]),
        .I1(\samples_reg[6]_3 [7]),
        .O(i__carry__0_i_2__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_2__1
       (.I0(\sum_reg[11]_0 [6]),
        .I1(\samples_reg[8]_4 [6]),
        .O(i__carry__0_i_2__1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_2__2
       (.I0(\sum_reg[9]_16 [6]),
        .I1(\samples_reg[8]_4 [6]),
        .O(i__carry__0_i_2__2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_2__3
       (.I0(\sum_reg[7]_18 [7]),
        .I1(\samples_reg[6]_3 [7]),
        .O(i__carry__0_i_2__3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_2__4
       (.I0(\samples_reg[2]_9 [6]),
        .I1(\sum_reg[3]_21 [6]),
        .O(i__carry__0_i_2__4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_2__5
       (.I0(\sum_reg[15]_11 [6]),
        .I1(\samples_reg[4]_2 [6]),
        .O(i__carry__0_i_2__5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_2__6
       (.I0(\sum_reg[5]_1 [6]),
        .I1(\samples_reg[4]_2 [6]),
        .O(i__carry__0_i_2__6_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__0_i_2__7
       (.I0(data_in[4]),
        .I1(data_in[6]),
        .O(i__carry__0_i_2__7_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_3
       (.I0(\samples_reg[2]_9 [7]),
        .I1(\sum_reg[17]_8 [7]),
        .O(i__carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_3__0
       (.I0(\sum_reg[13]_13 [6]),
        .I1(\samples_reg[6]_3 [6]),
        .O(i__carry__0_i_3__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_3__1
       (.I0(\sum_reg[11]_0 [5]),
        .I1(\samples_reg[8]_4 [5]),
        .O(i__carry__0_i_3__1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_3__2
       (.I0(\sum_reg[9]_16 [5]),
        .I1(\samples_reg[8]_4 [5]),
        .O(i__carry__0_i_3__2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_3__3
       (.I0(\sum_reg[7]_18 [6]),
        .I1(\samples_reg[6]_3 [6]),
        .O(i__carry__0_i_3__3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_3__4
       (.I0(\samples_reg[2]_9 [5]),
        .I1(\sum_reg[3]_21 [5]),
        .O(i__carry__0_i_3__4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_3__5
       (.I0(\sum_reg[15]_11 [5]),
        .I1(\samples_reg[4]_2 [5]),
        .O(i__carry__0_i_3__5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_3__6
       (.I0(\sum_reg[5]_1 [5]),
        .I1(\samples_reg[4]_2 [5]),
        .O(i__carry__0_i_3__6_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__0_i_3__7
       (.I0(data_in[3]),
        .I1(data_in[5]),
        .O(i__carry__0_i_3__7_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_4
       (.I0(\samples_reg[2]_9 [6]),
        .I1(\sum_reg[17]_8 [6]),
        .O(i__carry__0_i_4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_4__0
       (.I0(\sum_reg[13]_13 [5]),
        .I1(\samples_reg[6]_3 [5]),
        .O(i__carry__0_i_4__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_4__1
       (.I0(\sum_reg[11]_0 [4]),
        .I1(\samples_reg[8]_4 [4]),
        .O(i__carry__0_i_4__1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_4__2
       (.I0(\sum_reg[9]_16 [4]),
        .I1(\samples_reg[8]_4 [4]),
        .O(i__carry__0_i_4__2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_4__3
       (.I0(\sum_reg[7]_18 [5]),
        .I1(\samples_reg[6]_3 [5]),
        .O(i__carry__0_i_4__3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_4__4
       (.I0(\samples_reg[2]_9 [4]),
        .I1(\sum_reg[3]_21 [4]),
        .O(i__carry__0_i_4__4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_4__5
       (.I0(\sum_reg[15]_11 [4]),
        .I1(\samples_reg[4]_2 [4]),
        .O(i__carry__0_i_4__5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__0_i_4__6
       (.I0(\sum_reg[5]_1 [4]),
        .I1(\samples_reg[4]_2 [4]),
        .O(i__carry__0_i_4__6_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__0_i_4__7
       (.I0(data_in[2]),
        .I1(data_in[4]),
        .O(i__carry__0_i_4__7_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_1
       (.I0(\samples_reg[2]_9 [13]),
        .I1(\sum_reg[17]_8 [13]),
        .O(i__carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_1__0
       (.I0(\sum_reg[13]_13 [12]),
        .I1(\samples_reg[6]_3 [12]),
        .O(i__carry__1_i_1__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_1__1
       (.I0(\sum_reg[11]_0 [11]),
        .I1(\samples_reg[8]_4 [11]),
        .O(i__carry__1_i_1__1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_1__2
       (.I0(\sum_reg[9]_16 [11]),
        .I1(\samples_reg[8]_4 [11]),
        .O(i__carry__1_i_1__2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_1__3
       (.I0(\sum_reg[7]_18 [12]),
        .I1(\samples_reg[6]_3 [12]),
        .O(i__carry__1_i_1__3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_1__4
       (.I0(\samples_reg[2]_9 [11]),
        .I1(\sum_reg[3]_21 [11]),
        .O(i__carry__1_i_1__4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_1__5
       (.I0(\sum_reg[15]_11 [11]),
        .I1(\samples_reg[4]_2 [11]),
        .O(i__carry__1_i_1__5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_1__6
       (.I0(\sum_reg[5]_1 [11]),
        .I1(\samples_reg[4]_2 [11]),
        .O(i__carry__1_i_1__6_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__1_i_1__7
       (.I0(data_in[9]),
        .I1(data_in[11]),
        .O(i__carry__1_i_1__7_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_2
       (.I0(\samples_reg[2]_9 [12]),
        .I1(\sum_reg[17]_8 [12]),
        .O(i__carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_2__0
       (.I0(\sum_reg[13]_13 [11]),
        .I1(\samples_reg[6]_3 [11]),
        .O(i__carry__1_i_2__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_2__1
       (.I0(\sum_reg[11]_0 [10]),
        .I1(\samples_reg[8]_4 [10]),
        .O(i__carry__1_i_2__1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_2__2
       (.I0(\sum_reg[9]_16 [10]),
        .I1(\samples_reg[8]_4 [10]),
        .O(i__carry__1_i_2__2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_2__3
       (.I0(\sum_reg[7]_18 [11]),
        .I1(\samples_reg[6]_3 [11]),
        .O(i__carry__1_i_2__3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_2__4
       (.I0(\samples_reg[2]_9 [10]),
        .I1(\sum_reg[3]_21 [10]),
        .O(i__carry__1_i_2__4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_2__5
       (.I0(\sum_reg[15]_11 [10]),
        .I1(\samples_reg[4]_2 [10]),
        .O(i__carry__1_i_2__5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_2__6
       (.I0(\sum_reg[5]_1 [10]),
        .I1(\samples_reg[4]_2 [10]),
        .O(i__carry__1_i_2__6_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__1_i_2__7
       (.I0(data_in[8]),
        .I1(data_in[10]),
        .O(i__carry__1_i_2__7_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_3
       (.I0(\samples_reg[2]_9 [11]),
        .I1(\sum_reg[17]_8 [11]),
        .O(i__carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_3__0
       (.I0(\sum_reg[13]_13 [10]),
        .I1(\samples_reg[6]_3 [10]),
        .O(i__carry__1_i_3__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_3__1
       (.I0(\sum_reg[11]_0 [9]),
        .I1(\samples_reg[8]_4 [9]),
        .O(i__carry__1_i_3__1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_3__2
       (.I0(\sum_reg[9]_16 [9]),
        .I1(\samples_reg[8]_4 [9]),
        .O(i__carry__1_i_3__2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_3__3
       (.I0(\sum_reg[7]_18 [10]),
        .I1(\samples_reg[6]_3 [10]),
        .O(i__carry__1_i_3__3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_3__4
       (.I0(\samples_reg[2]_9 [9]),
        .I1(\sum_reg[3]_21 [9]),
        .O(i__carry__1_i_3__4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_3__5
       (.I0(\sum_reg[15]_11 [9]),
        .I1(\samples_reg[4]_2 [9]),
        .O(i__carry__1_i_3__5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_3__6
       (.I0(\sum_reg[5]_1 [9]),
        .I1(\samples_reg[4]_2 [9]),
        .O(i__carry__1_i_3__6_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__1_i_3__7
       (.I0(data_in[7]),
        .I1(data_in[9]),
        .O(i__carry__1_i_3__7_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_4
       (.I0(\samples_reg[2]_9 [10]),
        .I1(\sum_reg[17]_8 [10]),
        .O(i__carry__1_i_4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_4__0
       (.I0(\sum_reg[13]_13 [9]),
        .I1(\samples_reg[6]_3 [9]),
        .O(i__carry__1_i_4__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_4__1
       (.I0(\sum_reg[11]_0 [8]),
        .I1(\samples_reg[8]_4 [8]),
        .O(i__carry__1_i_4__1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_4__2
       (.I0(\sum_reg[9]_16 [8]),
        .I1(\samples_reg[8]_4 [8]),
        .O(i__carry__1_i_4__2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_4__3
       (.I0(\sum_reg[7]_18 [9]),
        .I1(\samples_reg[6]_3 [9]),
        .O(i__carry__1_i_4__3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_4__4
       (.I0(\samples_reg[2]_9 [8]),
        .I1(\sum_reg[3]_21 [8]),
        .O(i__carry__1_i_4__4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_4__5
       (.I0(\sum_reg[15]_11 [8]),
        .I1(\samples_reg[4]_2 [8]),
        .O(i__carry__1_i_4__5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__1_i_4__6
       (.I0(\sum_reg[5]_1 [8]),
        .I1(\samples_reg[4]_2 [8]),
        .O(i__carry__1_i_4__6_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__1_i_4__7
       (.I0(data_in[6]),
        .I1(data_in[8]),
        .O(i__carry__1_i_4__7_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_1
       (.I0(data_in[13]),
        .I1(data_in[15]),
        .O(i__carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_1__0
       (.I0(\samples_reg[2]_9 [17]),
        .I1(\sum_reg[17]_8 [17]),
        .O(i__carry__2_i_1__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_1__1
       (.I0(\sum_reg[13]_13 [16]),
        .I1(\samples_reg[6]_3 [16]),
        .O(i__carry__2_i_1__1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_1__2
       (.I0(\sum_reg[11]_0 [15]),
        .I1(\samples_reg[8]_4 [15]),
        .O(i__carry__2_i_1__2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_1__3
       (.I0(\sum_reg[9]_16 [15]),
        .I1(\samples_reg[8]_4 [15]),
        .O(i__carry__2_i_1__3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_1__4
       (.I0(\sum_reg[7]_18 [16]),
        .I1(\samples_reg[6]_3 [16]),
        .O(i__carry__2_i_1__4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_1__5
       (.I0(\samples_reg[2]_9 [15]),
        .I1(\sum_reg[3]_21 [15]),
        .O(i__carry__2_i_1__5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_1__6
       (.I0(\sum_reg[15]_11 [15]),
        .I1(\samples_reg[4]_2 [15]),
        .O(i__carry__2_i_1__6_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_1__7
       (.I0(\sum_reg[5]_1 [15]),
        .I1(\samples_reg[4]_2 [15]),
        .O(i__carry__2_i_1__7_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_2
       (.I0(\samples_reg[2]_9 [16]),
        .I1(\sum_reg[17]_8 [16]),
        .O(i__carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_2__0
       (.I0(\sum_reg[13]_13 [15]),
        .I1(\samples_reg[6]_3 [15]),
        .O(i__carry__2_i_2__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_2__1
       (.I0(\sum_reg[11]_0 [14]),
        .I1(\samples_reg[8]_4 [14]),
        .O(i__carry__2_i_2__1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_2__2
       (.I0(\sum_reg[9]_16 [14]),
        .I1(\samples_reg[8]_4 [14]),
        .O(i__carry__2_i_2__2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_2__3
       (.I0(\sum_reg[7]_18 [15]),
        .I1(\samples_reg[6]_3 [15]),
        .O(i__carry__2_i_2__3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_2__4
       (.I0(\samples_reg[2]_9 [14]),
        .I1(\sum_reg[3]_21 [14]),
        .O(i__carry__2_i_2__4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_2__5
       (.I0(\sum_reg[15]_11 [14]),
        .I1(\samples_reg[4]_2 [14]),
        .O(i__carry__2_i_2__5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_2__6
       (.I0(\sum_reg[5]_1 [14]),
        .I1(\samples_reg[4]_2 [14]),
        .O(i__carry__2_i_2__6_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__2_i_2__7
       (.I0(data_in[12]),
        .I1(data_in[14]),
        .O(i__carry__2_i_2__7_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_3
       (.I0(\samples_reg[2]_9 [15]),
        .I1(\sum_reg[17]_8 [15]),
        .O(i__carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_3__0
       (.I0(\sum_reg[13]_13 [14]),
        .I1(\samples_reg[6]_3 [14]),
        .O(i__carry__2_i_3__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_3__1
       (.I0(\sum_reg[11]_0 [13]),
        .I1(\samples_reg[8]_4 [13]),
        .O(i__carry__2_i_3__1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_3__2
       (.I0(\sum_reg[9]_16 [13]),
        .I1(\samples_reg[8]_4 [13]),
        .O(i__carry__2_i_3__2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_3__3
       (.I0(\sum_reg[7]_18 [14]),
        .I1(\samples_reg[6]_3 [14]),
        .O(i__carry__2_i_3__3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_3__4
       (.I0(\samples_reg[2]_9 [13]),
        .I1(\sum_reg[3]_21 [13]),
        .O(i__carry__2_i_3__4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_3__5
       (.I0(\sum_reg[15]_11 [13]),
        .I1(\samples_reg[4]_2 [13]),
        .O(i__carry__2_i_3__5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_3__6
       (.I0(\sum_reg[5]_1 [13]),
        .I1(\samples_reg[4]_2 [13]),
        .O(i__carry__2_i_3__6_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__2_i_3__7
       (.I0(data_in[11]),
        .I1(data_in[13]),
        .O(i__carry__2_i_3__7_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_4
       (.I0(\samples_reg[2]_9 [14]),
        .I1(\sum_reg[17]_8 [14]),
        .O(i__carry__2_i_4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_4__0
       (.I0(\sum_reg[13]_13 [13]),
        .I1(\samples_reg[6]_3 [13]),
        .O(i__carry__2_i_4__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_4__1
       (.I0(\sum_reg[11]_0 [12]),
        .I1(\samples_reg[8]_4 [12]),
        .O(i__carry__2_i_4__1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_4__2
       (.I0(\sum_reg[9]_16 [12]),
        .I1(\samples_reg[8]_4 [12]),
        .O(i__carry__2_i_4__2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_4__3
       (.I0(\sum_reg[7]_18 [13]),
        .I1(\samples_reg[6]_3 [13]),
        .O(i__carry__2_i_4__3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_4__4
       (.I0(\samples_reg[2]_9 [12]),
        .I1(\sum_reg[3]_21 [12]),
        .O(i__carry__2_i_4__4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_4__5
       (.I0(\sum_reg[15]_11 [12]),
        .I1(\samples_reg[4]_2 [12]),
        .O(i__carry__2_i_4__5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__2_i_4__6
       (.I0(\sum_reg[5]_1 [12]),
        .I1(\samples_reg[4]_2 [12]),
        .O(i__carry__2_i_4__6_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__2_i_4__7
       (.I0(data_in[10]),
        .I1(data_in[12]),
        .O(i__carry__2_i_4__7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__3_i_1
       (.I0(data_in[15]),
        .O(i__carry__3_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_1__0
       (.I0(\samples_reg[2]_9 [21]),
        .I1(\sum_reg[17]_8 [21]),
        .O(i__carry__3_i_1__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_1__1
       (.I0(\sum_reg[13]_13 [20]),
        .I1(\samples_reg[6]_3 [20]),
        .O(i__carry__3_i_1__1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_1__2
       (.I0(\sum_reg[11]_0 [19]),
        .I1(\samples_reg[8]_4 [19]),
        .O(i__carry__3_i_1__2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_1__3
       (.I0(\sum_reg[9]_16 [19]),
        .I1(\samples_reg[8]_4 [19]),
        .O(i__carry__3_i_1__3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_1__4
       (.I0(\sum_reg[7]_18 [20]),
        .I1(\samples_reg[6]_3 [20]),
        .O(i__carry__3_i_1__4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_1__5
       (.I0(\samples_reg[2]_9 [19]),
        .I1(\sum_reg[3]_21 [19]),
        .O(i__carry__3_i_1__5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_1__6
       (.I0(\sum_reg[15]_11 [19]),
        .I1(\samples_reg[4]_2 [19]),
        .O(i__carry__3_i_1__6_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_1__7
       (.I0(\sum_reg[5]_1 [19]),
        .I1(\samples_reg[4]_2 [19]),
        .O(i__carry__3_i_1__7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__3_i_2
       (.I0(data_in[14]),
        .O(i__carry__3_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_2__0
       (.I0(\samples_reg[2]_9 [20]),
        .I1(\sum_reg[17]_8 [20]),
        .O(i__carry__3_i_2__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_2__1
       (.I0(\sum_reg[13]_13 [19]),
        .I1(\samples_reg[6]_3 [19]),
        .O(i__carry__3_i_2__1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_2__2
       (.I0(\sum_reg[11]_0 [18]),
        .I1(\samples_reg[8]_4 [18]),
        .O(i__carry__3_i_2__2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_2__3
       (.I0(\sum_reg[9]_16 [18]),
        .I1(\samples_reg[8]_4 [18]),
        .O(i__carry__3_i_2__3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_2__4
       (.I0(\sum_reg[7]_18 [19]),
        .I1(\samples_reg[6]_3 [19]),
        .O(i__carry__3_i_2__4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_2__5
       (.I0(\samples_reg[2]_9 [18]),
        .I1(\sum_reg[3]_21 [18]),
        .O(i__carry__3_i_2__5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_2__6
       (.I0(\sum_reg[15]_11 [18]),
        .I1(\samples_reg[4]_2 [18]),
        .O(i__carry__3_i_2__6_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_2__7
       (.I0(\sum_reg[5]_1 [18]),
        .I1(\samples_reg[4]_2 [18]),
        .O(i__carry__3_i_2__7_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_3
       (.I0(\samples_reg[2]_9 [19]),
        .I1(\sum_reg[17]_8 [19]),
        .O(i__carry__3_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_3__0
       (.I0(\sum_reg[13]_13 [18]),
        .I1(\samples_reg[6]_3 [18]),
        .O(i__carry__3_i_3__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_3__1
       (.I0(\sum_reg[11]_0 [17]),
        .I1(\samples_reg[8]_4 [17]),
        .O(i__carry__3_i_3__1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_3__2
       (.I0(\sum_reg[9]_16 [17]),
        .I1(\samples_reg[8]_4 [17]),
        .O(i__carry__3_i_3__2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_3__3
       (.I0(\sum_reg[7]_18 [18]),
        .I1(\samples_reg[6]_3 [18]),
        .O(i__carry__3_i_3__3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_3__4
       (.I0(\samples_reg[2]_9 [17]),
        .I1(\sum_reg[3]_21 [17]),
        .O(i__carry__3_i_3__4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_3__5
       (.I0(\sum_reg[15]_11 [17]),
        .I1(\samples_reg[4]_2 [17]),
        .O(i__carry__3_i_3__5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_3__6
       (.I0(\sum_reg[5]_1 [17]),
        .I1(\samples_reg[4]_2 [17]),
        .O(i__carry__3_i_3__6_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_4
       (.I0(\samples_reg[2]_9 [18]),
        .I1(\sum_reg[17]_8 [18]),
        .O(i__carry__3_i_4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_4__0
       (.I0(\sum_reg[13]_13 [17]),
        .I1(\samples_reg[6]_3 [17]),
        .O(i__carry__3_i_4__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_4__1
       (.I0(\sum_reg[11]_0 [16]),
        .I1(\samples_reg[8]_4 [16]),
        .O(i__carry__3_i_4__1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_4__2
       (.I0(\sum_reg[9]_16 [16]),
        .I1(\samples_reg[8]_4 [16]),
        .O(i__carry__3_i_4__2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_4__3
       (.I0(\sum_reg[7]_18 [17]),
        .I1(\samples_reg[6]_3 [17]),
        .O(i__carry__3_i_4__3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_4__4
       (.I0(\samples_reg[2]_9 [16]),
        .I1(\sum_reg[3]_21 [16]),
        .O(i__carry__3_i_4__4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_4__5
       (.I0(\sum_reg[15]_11 [16]),
        .I1(\samples_reg[4]_2 [16]),
        .O(i__carry__3_i_4__5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__3_i_4__6
       (.I0(\sum_reg[5]_1 [16]),
        .I1(\samples_reg[4]_2 [16]),
        .O(i__carry__3_i_4__6_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_1
       (.I0(\sum_reg[13]_13 [24]),
        .I1(\samples_reg[6]_3 [24]),
        .O(i__carry__4_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_1__0
       (.I0(\sum_reg[11]_0 [23]),
        .I1(\samples_reg[8]_4 [23]),
        .O(i__carry__4_i_1__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_1__1
       (.I0(\sum_reg[9]_16 [23]),
        .I1(\samples_reg[8]_4 [23]),
        .O(i__carry__4_i_1__1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_1__2
       (.I0(\sum_reg[7]_18 [24]),
        .I1(\samples_reg[6]_3 [24]),
        .O(i__carry__4_i_1__2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_1__3
       (.I0(\samples_reg[2]_9 [23]),
        .I1(\sum_reg[3]_21 [23]),
        .O(i__carry__4_i_1__3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__4_i_1__4
       (.I0(\sum_reg[17]_8 [23]),
        .O(i__carry__4_i_1__4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_1__5
       (.I0(\sum_reg[15]_11 [23]),
        .I1(\samples_reg[4]_2 [23]),
        .O(i__carry__4_i_1__5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_1__6
       (.I0(\sum_reg[5]_1 [23]),
        .I1(\samples_reg[4]_2 [23]),
        .O(i__carry__4_i_1__6_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_2
       (.I0(\sum_reg[13]_13 [23]),
        .I1(\samples_reg[6]_3 [23]),
        .O(i__carry__4_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_2__0
       (.I0(\sum_reg[11]_0 [22]),
        .I1(\samples_reg[8]_4 [22]),
        .O(i__carry__4_i_2__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_2__1
       (.I0(\sum_reg[9]_16 [22]),
        .I1(\samples_reg[8]_4 [22]),
        .O(i__carry__4_i_2__1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_2__2
       (.I0(\sum_reg[7]_18 [23]),
        .I1(\samples_reg[6]_3 [23]),
        .O(i__carry__4_i_2__2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_2__3
       (.I0(\samples_reg[2]_9 [22]),
        .I1(\sum_reg[3]_21 [22]),
        .O(i__carry__4_i_2__3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_2__4
       (.I0(\sum_reg[15]_11 [22]),
        .I1(\samples_reg[4]_2 [22]),
        .O(i__carry__4_i_2__4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_2__5
       (.I0(\sum_reg[5]_1 [22]),
        .I1(\samples_reg[4]_2 [22]),
        .O(i__carry__4_i_2__5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_2__6
       (.I0(\sum_reg[17]_8 [23]),
        .I1(\samples_reg[2]_9 [25]),
        .O(i__carry__4_i_2__6_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_3
       (.I0(\samples_reg[2]_9 [24]),
        .I1(\sum_reg[17]_8 [23]),
        .O(i__carry__4_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_3__0
       (.I0(\sum_reg[13]_13 [22]),
        .I1(\samples_reg[6]_3 [22]),
        .O(i__carry__4_i_3__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_3__1
       (.I0(\sum_reg[11]_0 [21]),
        .I1(\samples_reg[8]_4 [21]),
        .O(i__carry__4_i_3__1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_3__2
       (.I0(\sum_reg[9]_16 [21]),
        .I1(\samples_reg[8]_4 [21]),
        .O(i__carry__4_i_3__2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_3__3
       (.I0(\sum_reg[7]_18 [22]),
        .I1(\samples_reg[6]_3 [22]),
        .O(i__carry__4_i_3__3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_3__4
       (.I0(\samples_reg[2]_9 [21]),
        .I1(\sum_reg[3]_21 [21]),
        .O(i__carry__4_i_3__4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_3__5
       (.I0(\sum_reg[15]_11 [21]),
        .I1(\samples_reg[4]_2 [21]),
        .O(i__carry__4_i_3__5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_3__6
       (.I0(\sum_reg[5]_1 [21]),
        .I1(\samples_reg[4]_2 [21]),
        .O(i__carry__4_i_3__6_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_4
       (.I0(\samples_reg[2]_9 [23]),
        .I1(\sum_reg[17]_8 [23]),
        .O(i__carry__4_i_4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_4__0
       (.I0(\sum_reg[13]_13 [21]),
        .I1(\samples_reg[6]_3 [21]),
        .O(i__carry__4_i_4__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_4__1
       (.I0(\sum_reg[11]_0 [20]),
        .I1(\samples_reg[8]_4 [20]),
        .O(i__carry__4_i_4__1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_4__2
       (.I0(\sum_reg[9]_16 [20]),
        .I1(\samples_reg[8]_4 [20]),
        .O(i__carry__4_i_4__2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_4__3
       (.I0(\sum_reg[7]_18 [21]),
        .I1(\samples_reg[6]_3 [21]),
        .O(i__carry__4_i_4__3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_4__4
       (.I0(\samples_reg[2]_9 [20]),
        .I1(\sum_reg[3]_21 [20]),
        .O(i__carry__4_i_4__4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_4__5
       (.I0(\sum_reg[15]_11 [20]),
        .I1(\samples_reg[4]_2 [20]),
        .O(i__carry__4_i_4__5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_4__6
       (.I0(\sum_reg[5]_1 [20]),
        .I1(\samples_reg[4]_2 [20]),
        .O(i__carry__4_i_4__6_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__4_i_5
       (.I0(\samples_reg[2]_9 [22]),
        .I1(\sum_reg[17]_8 [22]),
        .O(i__carry__4_i_5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_1
       (.I0(\sum_reg[11]_0 [27]),
        .I1(\samples_reg[8]_4 [27]),
        .O(i__carry__5_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_1__0
       (.I0(\sum_reg[9]_16 [27]),
        .I1(\samples_reg[8]_4 [27]),
        .O(i__carry__5_i_1__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_1__1
       (.I0(\samples_reg[6]_3 [28]),
        .I1(\sum_reg[7]_18 [28]),
        .O(i__carry__5_i_1__1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__5_i_1__2
       (.I0(\sum_reg[3]_21 [25]),
        .O(i__carry__5_i_1__2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__5_i_1__3
       (.I0(\samples_reg[4]_2 [26]),
        .O(i__carry__5_i_1__3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__5_i_1__4
       (.I0(\samples_reg[4]_2 [26]),
        .O(i__carry__5_i_1__4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_1__5
       (.I0(\samples_reg[6]_3 [28]),
        .I1(\sum_reg[13]_13 [28]),
        .O(i__carry__5_i_1__5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_2
       (.I0(\sum_reg[13]_13 [27]),
        .I1(\samples_reg[6]_3 [27]),
        .O(i__carry__5_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_2__0
       (.I0(\sum_reg[11]_0 [26]),
        .I1(\samples_reg[8]_4 [26]),
        .O(i__carry__5_i_2__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_2__1
       (.I0(\sum_reg[9]_16 [26]),
        .I1(\samples_reg[8]_4 [26]),
        .O(i__carry__5_i_2__1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_2__2
       (.I0(\sum_reg[7]_18 [27]),
        .I1(\samples_reg[6]_3 [27]),
        .O(i__carry__5_i_2__2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__5_i_2__3
       (.I0(\sum_reg[3]_21 [26]),
        .I1(\sum_reg[3]_21 [27]),
        .O(i__carry__5_i_2__3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_2__4
       (.I0(\samples_reg[4]_2 [26]),
        .I1(\sum_reg[5]_1 [27]),
        .O(i__carry__5_i_2__4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_2__5
       (.I0(\samples_reg[4]_2 [26]),
        .I1(\sum_reg[15]_11 [26]),
        .O(i__carry__5_i_2__5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_3
       (.I0(\sum_reg[13]_13 [26]),
        .I1(\samples_reg[6]_3 [26]),
        .O(i__carry__5_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_3__0
       (.I0(\sum_reg[11]_0 [25]),
        .I1(\samples_reg[8]_4 [25]),
        .O(i__carry__5_i_3__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_3__1
       (.I0(\sum_reg[9]_16 [25]),
        .I1(\samples_reg[8]_4 [25]),
        .O(i__carry__5_i_3__1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_3__2
       (.I0(\sum_reg[7]_18 [26]),
        .I1(\samples_reg[6]_3 [26]),
        .O(i__carry__5_i_3__2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_3__3
       (.I0(\samples_reg[4]_2 [26]),
        .I1(\sum_reg[5]_1 [26]),
        .O(i__carry__5_i_3__3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__5_i_3__4
       (.I0(\sum_reg[3]_21 [25]),
        .I1(\sum_reg[3]_21 [26]),
        .O(i__carry__5_i_3__4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_3__5
       (.I0(\samples_reg[4]_2 [26]),
        .I1(\sum_reg[15]_11 [26]),
        .O(i__carry__5_i_3__5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_4
       (.I0(\sum_reg[13]_13 [25]),
        .I1(\samples_reg[6]_3 [25]),
        .O(i__carry__5_i_4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_4__0
       (.I0(\sum_reg[11]_0 [24]),
        .I1(\samples_reg[8]_4 [24]),
        .O(i__carry__5_i_4__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_4__1
       (.I0(\sum_reg[9]_16 [24]),
        .I1(\samples_reg[8]_4 [24]),
        .O(i__carry__5_i_4__1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_4__2
       (.I0(\sum_reg[7]_18 [25]),
        .I1(\samples_reg[6]_3 [25]),
        .O(i__carry__5_i_4__2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_4__3
       (.I0(\sum_reg[15]_11 [25]),
        .I1(\samples_reg[4]_2 [25]),
        .O(i__carry__5_i_4__3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_4__4
       (.I0(\sum_reg[5]_1 [25]),
        .I1(\samples_reg[4]_2 [25]),
        .O(i__carry__5_i_4__4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_4__5
       (.I0(\sum_reg[3]_21 [25]),
        .I1(\samples_reg[2]_9 [25]),
        .O(i__carry__5_i_4__5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_5
       (.I0(\samples_reg[2]_9 [24]),
        .I1(\sum_reg[3]_21 [24]),
        .O(i__carry__5_i_5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_5__0
       (.I0(\sum_reg[15]_11 [24]),
        .I1(\samples_reg[4]_2 [24]),
        .O(i__carry__5_i_5__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__5_i_5__1
       (.I0(\sum_reg[5]_1 [24]),
        .I1(\samples_reg[4]_2 [24]),
        .O(i__carry__5_i_5__1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__6_i_1
       (.I0(\samples_reg[6]_3 [28]),
        .O(i__carry__6_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry__6_i_1__0
       (.I0(\samples_reg[6]_3 [28]),
        .O(i__carry__6_i_1__0_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__6_i_1__1
       (.I0(\sum_reg[3]_21 [30]),
        .I1(\sum_reg[3]_21 [31]),
        .O(i__carry__6_i_1__1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__6_i_1__2
       (.I0(\samples_reg[8]_4 [30]),
        .I1(\sum_reg[9]_16 [31]),
        .O(i__carry__6_i_1__2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__6_i_1__3
       (.I0(\samples_reg[8]_4 [30]),
        .I1(\sum_reg[11]_0 [30]),
        .O(i__carry__6_i_1__3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__6_i_1__4
       (.I0(\sum_reg[5]_1 [30]),
        .I1(\sum_reg[5]_1 [31]),
        .O(i__carry__6_i_1__4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__6_i_2
       (.I0(\samples_reg[8]_4 [30]),
        .I1(\sum_reg[9]_16 [30]),
        .O(i__carry__6_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__6_i_2__0
       (.I0(\sum_reg[7]_18 [30]),
        .I1(\sum_reg[7]_18 [31]),
        .O(i__carry__6_i_2__0_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__6_i_2__1
       (.I0(\sum_reg[3]_21 [29]),
        .I1(\sum_reg[3]_21 [30]),
        .O(i__carry__6_i_2__1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__6_i_2__2
       (.I0(\samples_reg[6]_3 [28]),
        .I1(\sum_reg[13]_13 [28]),
        .O(i__carry__6_i_2__2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__6_i_2__3
       (.I0(\sum_reg[5]_1 [29]),
        .I1(\sum_reg[5]_1 [30]),
        .O(i__carry__6_i_2__3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__6_i_2__4
       (.I0(\samples_reg[8]_4 [30]),
        .I1(\sum_reg[11]_0 [30]),
        .O(i__carry__6_i_2__4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__6_i_3
       (.I0(\sum_reg[11]_0 [29]),
        .I1(\samples_reg[8]_4 [29]),
        .O(i__carry__6_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__6_i_3__0
       (.I0(\sum_reg[9]_16 [29]),
        .I1(\samples_reg[8]_4 [29]),
        .O(i__carry__6_i_3__0_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__6_i_3__1
       (.I0(\sum_reg[7]_18 [29]),
        .I1(\sum_reg[7]_18 [30]),
        .O(i__carry__6_i_3__1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__6_i_3__2
       (.I0(\sum_reg[3]_21 [28]),
        .I1(\sum_reg[3]_21 [29]),
        .O(i__carry__6_i_3__2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__6_i_3__3
       (.I0(\sum_reg[5]_1 [28]),
        .I1(\sum_reg[5]_1 [29]),
        .O(i__carry__6_i_3__3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__6_i_4
       (.I0(\sum_reg[11]_0 [28]),
        .I1(\samples_reg[8]_4 [28]),
        .O(i__carry__6_i_4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__6_i_4__0
       (.I0(\sum_reg[9]_16 [28]),
        .I1(\samples_reg[8]_4 [28]),
        .O(i__carry__6_i_4__0_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__6_i_4__1
       (.I0(\sum_reg[3]_21 [27]),
        .I1(\sum_reg[3]_21 [28]),
        .O(i__carry__6_i_4__1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry__6_i_4__2
       (.I0(\samples_reg[6]_3 [28]),
        .I1(\sum_reg[7]_18 [29]),
        .O(i__carry__6_i_4__2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry__6_i_4__3
       (.I0(\sum_reg[5]_1 [27]),
        .I1(\sum_reg[5]_1 [28]),
        .O(i__carry__6_i_4__3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_1
       (.I0(\samples_reg[2]_9 [5]),
        .I1(\sum_reg[17]_8 [5]),
        .O(i__carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_1__0
       (.I0(\sum_reg[13]_13 [4]),
        .I1(\samples_reg[2]_9 [3]),
        .O(i__carry_i_1__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_1__1
       (.I0(\sum_reg[11]_0 [3]),
        .I1(\samples_reg[8]_4 [3]),
        .O(i__carry_i_1__1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_1__2
       (.I0(\sum_reg[9]_16 [3]),
        .I1(\samples_reg[8]_4 [3]),
        .O(i__carry_i_1__2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_1__3
       (.I0(\sum_reg[7]_18 [4]),
        .I1(\samples_reg[2]_9 [3]),
        .O(i__carry_i_1__3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_1__4
       (.I0(\samples_reg[2]_9 [3]),
        .I1(\sum_reg[3]_21 [3]),
        .O(i__carry_i_1__4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_1__5
       (.I0(\sum_reg[15]_11 [3]),
        .I1(\samples_reg[4]_2 [3]),
        .O(i__carry_i_1__5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_1__6
       (.I0(\sum_reg[5]_1 [3]),
        .I1(\samples_reg[4]_2 [3]),
        .O(i__carry_i_1__6_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry_i_1__7
       (.I0(data_in[1]),
        .I1(data_in[3]),
        .O(i__carry_i_1__7_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_2
       (.I0(\samples_reg[2]_9 [4]),
        .I1(\sum_reg[17]_8 [4]),
        .O(i__carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_2__0
       (.I0(\sum_reg[13]_13 [3]),
        .I1(\samples_reg[2]_9 [2]),
        .O(i__carry_i_2__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_2__1
       (.I0(\sum_reg[11]_0 [2]),
        .I1(\samples_reg[2]_9 [2]),
        .O(i__carry_i_2__1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_2__2
       (.I0(\sum_reg[9]_16 [2]),
        .I1(\samples_reg[2]_9 [2]),
        .O(i__carry_i_2__2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_2__3
       (.I0(\sum_reg[7]_18 [3]),
        .I1(\samples_reg[2]_9 [2]),
        .O(i__carry_i_2__3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_2__4
       (.I0(\samples_reg[2]_9 [2]),
        .I1(\sum_reg[3]_21 [2]),
        .O(i__carry_i_2__4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_2__5
       (.I0(\sum_reg[15]_11 [2]),
        .I1(\samples_reg[4]_2 [2]),
        .O(i__carry_i_2__5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_2__6
       (.I0(\sum_reg[5]_1 [2]),
        .I1(\samples_reg[4]_2 [2]),
        .O(i__carry_i_2__6_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    i__carry_i_2__7
       (.I0(data_in[0]),
        .I1(data_in[2]),
        .O(i__carry_i_2__7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    i__carry_i_3
       (.I0(data_in[1]),
        .O(i__carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_3__0
       (.I0(\samples_reg[2]_9 [3]),
        .I1(\sum_reg[17]_8 [3]),
        .O(i__carry_i_3__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_3__1
       (.I0(\sum_reg[13]_13 [2]),
        .I1(\samples_reg[4]_2 [1]),
        .O(i__carry_i_3__1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_3__2
       (.I0(\sum_reg[11]_0 [1]),
        .I1(\samples_reg[4]_2 [1]),
        .O(i__carry_i_3__2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_3__3
       (.I0(\sum_reg[9]_16 [1]),
        .I1(\samples_reg[4]_2 [1]),
        .O(i__carry_i_3__3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_3__4
       (.I0(\sum_reg[7]_18 [2]),
        .I1(\samples_reg[4]_2 [1]),
        .O(i__carry_i_3__4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_3__5
       (.I0(\samples_reg[2]_9 [1]),
        .I1(\sum_reg[3]_21 [1]),
        .O(i__carry_i_3__5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_3__6
       (.I0(\sum_reg[15]_11 [1]),
        .I1(\samples_reg[4]_2 [1]),
        .O(i__carry_i_3__6_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_3__7
       (.I0(\sum_reg[5]_1 [1]),
        .I1(\samples_reg[4]_2 [1]),
        .O(i__carry_i_3__7_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_4
       (.I0(\samples_reg[2]_9 [2]),
        .I1(\sum_reg[17]_8 [2]),
        .O(i__carry_i_4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_4__0
       (.I0(\sum_reg[13]_13 [1]),
        .I1(\samples_reg[0]_6 [2]),
        .O(i__carry_i_4__0_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_4__1
       (.I0(\sum_reg[11]_0 [0]),
        .I1(\samples_reg[0]_6 [2]),
        .O(i__carry_i_4__1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_4__2
       (.I0(\sum_reg[9]_16 [0]),
        .I1(\samples_reg[0]_6 [2]),
        .O(i__carry_i_4__2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_4__3
       (.I0(\sum_reg[7]_18 [1]),
        .I1(\samples_reg[0]_6 [2]),
        .O(i__carry_i_4__3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_4__4
       (.I0(\samples_reg[2]_9 [0]),
        .I1(\sum_reg[3]_21 [0]),
        .O(i__carry_i_4__4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_4__5
       (.I0(\sum_reg[15]_11 [0]),
        .I1(\samples_reg[0]_6 [2]),
        .O(i__carry_i_4__5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    i__carry_i_4__6
       (.I0(\sum_reg[5]_1 [0]),
        .I1(\samples_reg[0]_6 [2]),
        .O(i__carry_i_4__6_n_0));
  CARRY4 \p_0_out_inferred__0/i___0_carry 
       (.CI(1'b0),
        .CO({\p_0_out_inferred__0/i___0_carry_n_0 ,\p_0_out_inferred__0/i___0_carry_n_1 ,\p_0_out_inferred__0/i___0_carry_n_2 ,\p_0_out_inferred__0/i___0_carry_n_3 }),
        .CYINIT(1'b0),
        .DI({data_in[1:0],1'b0,1'b1}),
        .O({\p_0_out_inferred__0/i___0_carry_n_4 ,\p_0_out_inferred__0/i___0_carry_n_5 ,\p_0_out_inferred__0/i___0_carry_n_6 ,\NLW_p_0_out_inferred__0/i___0_carry_O_UNCONNECTED [0]}),
        .S({i___0_carry_i_1_n_0,i___0_carry_i_2_n_0,i___0_carry_i_3_n_0,data_in[0]}));
  CARRY4 \p_0_out_inferred__0/i___0_carry__0 
       (.CI(\p_0_out_inferred__0/i___0_carry_n_0 ),
        .CO({\p_0_out_inferred__0/i___0_carry__0_n_0 ,\p_0_out_inferred__0/i___0_carry__0_n_1 ,\p_0_out_inferred__0/i___0_carry__0_n_2 ,\p_0_out_inferred__0/i___0_carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI(data_in[5:2]),
        .O({\p_0_out_inferred__0/i___0_carry__0_n_4 ,\p_0_out_inferred__0/i___0_carry__0_n_5 ,\p_0_out_inferred__0/i___0_carry__0_n_6 ,\p_0_out_inferred__0/i___0_carry__0_n_7 }),
        .S({i___0_carry__0_i_1_n_0,i___0_carry__0_i_2_n_0,i___0_carry__0_i_3_n_0,i___0_carry__0_i_4_n_0}));
  CARRY4 \p_0_out_inferred__0/i___0_carry__1 
       (.CI(\p_0_out_inferred__0/i___0_carry__0_n_0 ),
        .CO({\p_0_out_inferred__0/i___0_carry__1_n_0 ,\p_0_out_inferred__0/i___0_carry__1_n_1 ,\p_0_out_inferred__0/i___0_carry__1_n_2 ,\p_0_out_inferred__0/i___0_carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI(data_in[9:6]),
        .O({\p_0_out_inferred__0/i___0_carry__1_n_4 ,\p_0_out_inferred__0/i___0_carry__1_n_5 ,\p_0_out_inferred__0/i___0_carry__1_n_6 ,\p_0_out_inferred__0/i___0_carry__1_n_7 }),
        .S({i___0_carry__1_i_1_n_0,i___0_carry__1_i_2_n_0,i___0_carry__1_i_3_n_0,i___0_carry__1_i_4_n_0}));
  CARRY4 \p_0_out_inferred__0/i___0_carry__2 
       (.CI(\p_0_out_inferred__0/i___0_carry__1_n_0 ),
        .CO({\p_0_out_inferred__0/i___0_carry__2_n_0 ,\p_0_out_inferred__0/i___0_carry__2_n_1 ,\p_0_out_inferred__0/i___0_carry__2_n_2 ,\p_0_out_inferred__0/i___0_carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI({i___0_carry__2_i_1_n_0,data_in[14],data_in[11:10]}),
        .O({\p_0_out_inferred__0/i___0_carry__2_n_4 ,\p_0_out_inferred__0/i___0_carry__2_n_5 ,\p_0_out_inferred__0/i___0_carry__2_n_6 ,\p_0_out_inferred__0/i___0_carry__2_n_7 }),
        .S({i___0_carry__2_i_2_n_0,i___0_carry__2_i_3_n_0,i___0_carry__2_i_4_n_0,i___0_carry__2_i_5_n_0}));
  CARRY4 \p_0_out_inferred__0/i___0_carry__3 
       (.CI(\p_0_out_inferred__0/i___0_carry__2_n_0 ),
        .CO({\p_0_out_inferred__0/i___0_carry__3_n_0 ,\NLW_p_0_out_inferred__0/i___0_carry__3_CO_UNCONNECTED [2],\p_0_out_inferred__0/i___0_carry__3_n_2 ,\p_0_out_inferred__0/i___0_carry__3_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,i___0_carry__3_i_1_n_0,data_in[14],i___0_carry__3_i_2_n_0}),
        .O({\NLW_p_0_out_inferred__0/i___0_carry__3_O_UNCONNECTED [3],\p_0_out_inferred__0/i___0_carry__3_n_5 ,\p_0_out_inferred__0/i___0_carry__3_n_6 ,\p_0_out_inferred__0/i___0_carry__3_n_7 }),
        .S({1'b1,data_in[15],i___0_carry__3_i_3_n_0,i___0_carry__3_i_4_n_0}));
  CARRY4 \p_0_out_inferred__0/i___106_carry 
       (.CI(1'b0),
        .CO({\p_0_out_inferred__0/i___106_carry_n_0 ,\NLW_p_0_out_inferred__0/i___106_carry_CO_UNCONNECTED [2],\p_0_out_inferred__0/i___106_carry_n_2 ,\p_0_out_inferred__0/i___106_carry_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,i___106_carry_i_1_n_0,data_in[14],1'b0}),
        .O({\NLW_p_0_out_inferred__0/i___106_carry_O_UNCONNECTED [3],\p_0_out_inferred__0/i___106_carry_n_5 ,\p_0_out_inferred__0/i___106_carry_n_6 ,\NLW_p_0_out_inferred__0/i___106_carry_O_UNCONNECTED [0]}),
        .S({1'b1,data_in[15],i___106_carry_i_2_n_0,data_in[13]}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__0/i___112_carry 
       (.CI(1'b0),
        .CO({\p_0_out_inferred__0/i___112_carry_n_0 ,\p_0_out_inferred__0/i___112_carry_n_1 ,\p_0_out_inferred__0/i___112_carry_n_2 ,\p_0_out_inferred__0/i___112_carry_n_3 }),
        .CYINIT(1'b0),
        .DI({i___112_carry_i_1_n_0,i___112_carry_i_2_n_0,i___112_carry_i_3_n_0,i___112_carry_i_4_n_0}),
        .O(p_1_in[11:8]),
        .S({i___112_carry_i_5_n_0,i___112_carry_i_6_n_0,i___112_carry_i_7_n_0,i___112_carry_i_8_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__0/i___112_carry__0 
       (.CI(\p_0_out_inferred__0/i___112_carry_n_0 ),
        .CO({\p_0_out_inferred__0/i___112_carry__0_n_0 ,\p_0_out_inferred__0/i___112_carry__0_n_1 ,\p_0_out_inferred__0/i___112_carry__0_n_2 ,\p_0_out_inferred__0/i___112_carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({i___112_carry__0_i_1_n_0,i___112_carry__0_i_2_n_0,i___112_carry__0_i_3_n_0,i___112_carry__0_i_4_n_0}),
        .O(p_1_in[15:12]),
        .S({i___112_carry__0_i_5_n_0,i___112_carry__0_i_6_n_0,i___112_carry__0_i_7_n_0,i___112_carry__0_i_8_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__0/i___112_carry__1 
       (.CI(\p_0_out_inferred__0/i___112_carry__0_n_0 ),
        .CO({\p_0_out_inferred__0/i___112_carry__1_n_0 ,\p_0_out_inferred__0/i___112_carry__1_n_1 ,\p_0_out_inferred__0/i___112_carry__1_n_2 ,\p_0_out_inferred__0/i___112_carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI({i___112_carry__1_i_1_n_0,i___112_carry__1_i_2_n_0,i___112_carry__1_i_3_n_0,i___112_carry__1_i_4_n_0}),
        .O(p_1_in[19:16]),
        .S({i___112_carry__1_i_5_n_0,i___112_carry__1_i_6_n_0,i___112_carry__1_i_7_n_0,i___112_carry__1_i_8_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__0/i___112_carry__2 
       (.CI(\p_0_out_inferred__0/i___112_carry__1_n_0 ),
        .CO({\p_0_out_inferred__0/i___112_carry__2_n_0 ,\p_0_out_inferred__0/i___112_carry__2_n_1 ,\p_0_out_inferred__0/i___112_carry__2_n_2 ,\p_0_out_inferred__0/i___112_carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI({i___112_carry__2_i_1_n_0,i___112_carry__2_i_2_n_0,i___112_carry__2_i_3_n_0,i___112_carry__2_i_4_n_0}),
        .O(p_1_in[23:20]),
        .S({i___112_carry__2_i_5_n_0,i___112_carry__2_i_6_n_0,i___112_carry__2_i_7_n_0,i___112_carry__2_i_8_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__0/i___112_carry__3 
       (.CI(\p_0_out_inferred__0/i___112_carry__2_n_0 ),
        .CO({\p_0_out_inferred__0/i___112_carry__3_n_0 ,\p_0_out_inferred__0/i___112_carry__3_n_1 ,\p_0_out_inferred__0/i___112_carry__3_n_2 ,\p_0_out_inferred__0/i___112_carry__3_n_3 }),
        .CYINIT(1'b0),
        .DI({i___112_carry__3_i_1_n_0,i___112_carry__3_i_2_n_0,i___112_carry__3_i_3_n_0,i___112_carry__3_i_4_n_0}),
        .O(p_1_in[27:24]),
        .S({i___112_carry__3_i_5_n_0,i___112_carry__3_i_6_n_0,i___112_carry__3_i_7_n_0,i___112_carry__3_i_8_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__0/i___112_carry__4 
       (.CI(\p_0_out_inferred__0/i___112_carry__3_n_0 ),
        .CO({\NLW_p_0_out_inferred__0/i___112_carry__4_CO_UNCONNECTED [3:2],\p_0_out_inferred__0/i___112_carry__4_n_2 ,\p_0_out_inferred__0/i___112_carry__4_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,i___112_carry__4_i_1_n_0,i___112_carry__4_i_2_n_0}),
        .O({\NLW_p_0_out_inferred__0/i___112_carry__4_O_UNCONNECTED [3],p_1_in[30:28]}),
        .S({1'b0,i___112_carry__4_i_3_n_0,i___112_carry__4_i_4_n_0,i___112_carry__4_i_5_n_0}));
  CARRY4 \p_0_out_inferred__0/i___38_carry 
       (.CI(1'b0),
        .CO({\p_0_out_inferred__0/i___38_carry_n_0 ,\p_0_out_inferred__0/i___38_carry_n_1 ,\p_0_out_inferred__0/i___38_carry_n_2 ,\p_0_out_inferred__0/i___38_carry_n_3 }),
        .CYINIT(1'b0),
        .DI({data_in[1:0],1'b0,1'b1}),
        .O({\p_0_out_inferred__0/i___38_carry_n_4 ,\p_0_out_inferred__0/i___38_carry_n_5 ,\p_0_out_inferred__0/i___38_carry_n_6 ,\NLW_p_0_out_inferred__0/i___38_carry_O_UNCONNECTED [0]}),
        .S({i___38_carry_i_1_n_0,i___38_carry_i_2_n_0,i___38_carry_i_3_n_0,data_in[0]}));
  CARRY4 \p_0_out_inferred__0/i___38_carry__0 
       (.CI(\p_0_out_inferred__0/i___38_carry_n_0 ),
        .CO({\p_0_out_inferred__0/i___38_carry__0_n_0 ,\p_0_out_inferred__0/i___38_carry__0_n_1 ,\p_0_out_inferred__0/i___38_carry__0_n_2 ,\p_0_out_inferred__0/i___38_carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI(data_in[5:2]),
        .O({\p_0_out_inferred__0/i___38_carry__0_n_4 ,\p_0_out_inferred__0/i___38_carry__0_n_5 ,\p_0_out_inferred__0/i___38_carry__0_n_6 ,\p_0_out_inferred__0/i___38_carry__0_n_7 }),
        .S({i___38_carry__0_i_1_n_0,i___38_carry__0_i_2_n_0,i___38_carry__0_i_3_n_0,i___38_carry__0_i_4_n_0}));
  CARRY4 \p_0_out_inferred__0/i___38_carry__1 
       (.CI(\p_0_out_inferred__0/i___38_carry__0_n_0 ),
        .CO({\p_0_out_inferred__0/i___38_carry__1_n_0 ,\p_0_out_inferred__0/i___38_carry__1_n_1 ,\p_0_out_inferred__0/i___38_carry__1_n_2 ,\p_0_out_inferred__0/i___38_carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI(data_in[9:6]),
        .O({\p_0_out_inferred__0/i___38_carry__1_n_4 ,\p_0_out_inferred__0/i___38_carry__1_n_5 ,\p_0_out_inferred__0/i___38_carry__1_n_6 ,\p_0_out_inferred__0/i___38_carry__1_n_7 }),
        .S({i___38_carry__1_i_1_n_0,i___38_carry__1_i_2_n_0,i___38_carry__1_i_3_n_0,i___38_carry__1_i_4_n_0}));
  CARRY4 \p_0_out_inferred__0/i___38_carry__2 
       (.CI(\p_0_out_inferred__0/i___38_carry__1_n_0 ),
        .CO({\p_0_out_inferred__0/i___38_carry__2_n_0 ,\p_0_out_inferred__0/i___38_carry__2_n_1 ,\p_0_out_inferred__0/i___38_carry__2_n_2 ,\p_0_out_inferred__0/i___38_carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI(data_in[13:10]),
        .O({\p_0_out_inferred__0/i___38_carry__2_n_4 ,\p_0_out_inferred__0/i___38_carry__2_n_5 ,\p_0_out_inferred__0/i___38_carry__2_n_6 ,\p_0_out_inferred__0/i___38_carry__2_n_7 }),
        .S({i___38_carry__2_i_1_n_0,i___38_carry__2_i_2_n_0,i___38_carry__2_i_3_n_0,i___38_carry__2_i_4_n_0}));
  CARRY4 \p_0_out_inferred__0/i___38_carry__3 
       (.CI(\p_0_out_inferred__0/i___38_carry__2_n_0 ),
        .CO({\NLW_p_0_out_inferred__0/i___38_carry__3_CO_UNCONNECTED [3],\p_0_out_inferred__0/i___38_carry__3_n_1 ,\NLW_p_0_out_inferred__0/i___38_carry__3_CO_UNCONNECTED [1],\p_0_out_inferred__0/i___38_carry__3_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,data_in[14]}),
        .O({\NLW_p_0_out_inferred__0/i___38_carry__3_O_UNCONNECTED [3:2],\p_0_out_inferred__0/i___38_carry__3_n_6 ,\p_0_out_inferred__0/i___38_carry__3_n_7 }),
        .S({1'b0,1'b1,i___38_carry__3_i_1_n_0,i___38_carry__3_i_2_n_0}));
  CARRY4 \p_0_out_inferred__0/i___74_carry 
       (.CI(1'b0),
        .CO({\p_0_out_inferred__0/i___74_carry_n_0 ,\p_0_out_inferred__0/i___74_carry_n_1 ,\p_0_out_inferred__0/i___74_carry_n_2 ,\p_0_out_inferred__0/i___74_carry_n_3 }),
        .CYINIT(1'b0),
        .DI({data_in[3:1],1'b0}),
        .O({\p_0_out_inferred__0/i___74_carry_n_4 ,\p_0_out_inferred__0/i___74_carry_n_5 ,\p_0_out_inferred__0/i___74_carry_n_6 ,\NLW_p_0_out_inferred__0/i___74_carry_O_UNCONNECTED [0]}),
        .S({i___74_carry_i_1_n_0,i___74_carry_i_2_n_0,i___74_carry_i_3_n_0,data_in[0]}));
  CARRY4 \p_0_out_inferred__0/i___74_carry__0 
       (.CI(\p_0_out_inferred__0/i___74_carry_n_0 ),
        .CO({\p_0_out_inferred__0/i___74_carry__0_n_0 ,\p_0_out_inferred__0/i___74_carry__0_n_1 ,\p_0_out_inferred__0/i___74_carry__0_n_2 ,\p_0_out_inferred__0/i___74_carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI(data_in[7:4]),
        .O({\p_0_out_inferred__0/i___74_carry__0_n_4 ,\p_0_out_inferred__0/i___74_carry__0_n_5 ,\p_0_out_inferred__0/i___74_carry__0_n_6 ,\p_0_out_inferred__0/i___74_carry__0_n_7 }),
        .S({i___74_carry__0_i_1_n_0,i___74_carry__0_i_2_n_0,i___74_carry__0_i_3_n_0,i___74_carry__0_i_4_n_0}));
  CARRY4 \p_0_out_inferred__0/i___74_carry__1 
       (.CI(\p_0_out_inferred__0/i___74_carry__0_n_0 ),
        .CO({\p_0_out_inferred__0/i___74_carry__1_n_0 ,\p_0_out_inferred__0/i___74_carry__1_n_1 ,\p_0_out_inferred__0/i___74_carry__1_n_2 ,\p_0_out_inferred__0/i___74_carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI(data_in[11:8]),
        .O({\p_0_out_inferred__0/i___74_carry__1_n_4 ,\p_0_out_inferred__0/i___74_carry__1_n_5 ,\p_0_out_inferred__0/i___74_carry__1_n_6 ,\p_0_out_inferred__0/i___74_carry__1_n_7 }),
        .S({i___74_carry__1_i_1_n_0,i___74_carry__1_i_2_n_0,i___74_carry__1_i_3_n_0,i___74_carry__1_i_4_n_0}));
  CARRY4 \p_0_out_inferred__0/i___74_carry__2 
       (.CI(\p_0_out_inferred__0/i___74_carry__1_n_0 ),
        .CO({\p_0_out_inferred__0/i___74_carry__2_n_0 ,\p_0_out_inferred__0/i___74_carry__2_n_1 ,\p_0_out_inferred__0/i___74_carry__2_n_2 ,\p_0_out_inferred__0/i___74_carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,data_in[13:12]}),
        .O({\p_0_out_inferred__0/i___74_carry__2_n_4 ,\p_0_out_inferred__0/i___74_carry__2_n_5 ,\p_0_out_inferred__0/i___74_carry__2_n_6 ,\p_0_out_inferred__0/i___74_carry__2_n_7 }),
        .S({i___74_carry__2_i_1_n_0,data_in[14],i___74_carry__2_i_2_n_0,i___74_carry__2_i_3_n_0}));
  CARRY4 \p_0_out_inferred__1/i___119_carry 
       (.CI(1'b0),
        .CO({\p_0_out_inferred__1/i___119_carry_n_0 ,\p_0_out_inferred__1/i___119_carry_n_1 ,\p_0_out_inferred__1/i___119_carry_n_2 ,\p_0_out_inferred__1/i___119_carry_n_3 }),
        .CYINIT(1'b0),
        .DI({i___119_carry_i_1_n_0,data_in[2],1'b0,1'b1}),
        .O({\p_0_out_inferred__1/i___119_carry_n_4 ,\p_0_out_inferred__1/i___119_carry_n_5 ,\p_0_out_inferred__1/i___119_carry_n_6 ,\NLW_p_0_out_inferred__1/i___119_carry_O_UNCONNECTED [0]}),
        .S({i___119_carry_i_2_n_0,i___119_carry_i_3_n_0,i___119_carry_i_4_n_0,data_in[0]}));
  CARRY4 \p_0_out_inferred__1/i___119_carry__0 
       (.CI(\p_0_out_inferred__1/i___119_carry_n_0 ),
        .CO({\p_0_out_inferred__1/i___119_carry__0_n_0 ,\p_0_out_inferred__1/i___119_carry__0_n_1 ,\p_0_out_inferred__1/i___119_carry__0_n_2 ,\p_0_out_inferred__1/i___119_carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({i___119_carry__0_i_1_n_0,i___119_carry__0_i_2_n_0,i___119_carry__0_i_3_n_0,i___119_carry__0_i_4_n_0}),
        .O({\p_0_out_inferred__1/i___119_carry__0_n_4 ,\p_0_out_inferred__1/i___119_carry__0_n_5 ,\p_0_out_inferred__1/i___119_carry__0_n_6 ,\p_0_out_inferred__1/i___119_carry__0_n_7 }),
        .S({i___119_carry__0_i_5_n_0,i___119_carry__0_i_6_n_0,i___119_carry__0_i_7_n_0,i___119_carry__0_i_8_n_0}));
  CARRY4 \p_0_out_inferred__1/i___119_carry__1 
       (.CI(\p_0_out_inferred__1/i___119_carry__0_n_0 ),
        .CO({\p_0_out_inferred__1/i___119_carry__1_n_0 ,\p_0_out_inferred__1/i___119_carry__1_n_1 ,\p_0_out_inferred__1/i___119_carry__1_n_2 ,\p_0_out_inferred__1/i___119_carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI({i___119_carry__1_i_1_n_0,i___119_carry__1_i_2_n_0,i___119_carry__1_i_3_n_0,i___119_carry__1_i_4_n_0}),
        .O({\p_0_out_inferred__1/i___119_carry__1_n_4 ,\p_0_out_inferred__1/i___119_carry__1_n_5 ,\p_0_out_inferred__1/i___119_carry__1_n_6 ,\p_0_out_inferred__1/i___119_carry__1_n_7 }),
        .S({i___119_carry__1_i_5_n_0,i___119_carry__1_i_6_n_0,i___119_carry__1_i_7_n_0,i___119_carry__1_i_8_n_0}));
  CARRY4 \p_0_out_inferred__1/i___119_carry__2 
       (.CI(\p_0_out_inferred__1/i___119_carry__1_n_0 ),
        .CO({\p_0_out_inferred__1/i___119_carry__2_n_0 ,\p_0_out_inferred__1/i___119_carry__2_n_1 ,\p_0_out_inferred__1/i___119_carry__2_n_2 ,\p_0_out_inferred__1/i___119_carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI({i___119_carry__2_i_1_n_0,i___119_carry__2_i_2_n_0,i___119_carry__2_i_3_n_0,i___119_carry__2_i_4_n_0}),
        .O({\p_0_out_inferred__1/i___119_carry__2_n_4 ,\p_0_out_inferred__1/i___119_carry__2_n_5 ,\p_0_out_inferred__1/i___119_carry__2_n_6 ,\p_0_out_inferred__1/i___119_carry__2_n_7 }),
        .S({i___119_carry__2_i_5_n_0,i___119_carry__2_i_6_n_0,i___119_carry__2_i_7_n_0,i___119_carry__2_i_8_n_0}));
  CARRY4 \p_0_out_inferred__1/i___119_carry__3 
       (.CI(\p_0_out_inferred__1/i___119_carry__2_n_0 ),
        .CO({\NLW_p_0_out_inferred__1/i___119_carry__3_CO_UNCONNECTED [3],\p_0_out_inferred__1/i___119_carry__3_n_1 ,\NLW_p_0_out_inferred__1/i___119_carry__3_CO_UNCONNECTED [1],\p_0_out_inferred__1/i___119_carry__3_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,data_in[14]}),
        .O({\NLW_p_0_out_inferred__1/i___119_carry__3_O_UNCONNECTED [3:2],\p_0_out_inferred__1/i___119_carry__3_n_6 ,\p_0_out_inferred__1/i___119_carry__3_n_7 }),
        .S({1'b0,1'b1,i___119_carry__3_i_1_n_0,i___119_carry__3_i_2_n_0}));
  CARRY4 \p_0_out_inferred__1/i___169_carry 
       (.CI(1'b0),
        .CO({\p_0_out_inferred__1/i___169_carry_n_0 ,\p_0_out_inferred__1/i___169_carry_n_1 ,\p_0_out_inferred__1/i___169_carry_n_2 ,\p_0_out_inferred__1/i___169_carry_n_3 }),
        .CYINIT(1'b0),
        .DI({\p_0_out_inferred__1/i__carry__0_n_4 ,\p_0_out_inferred__1/i__carry__0_n_5 ,\p_0_out_inferred__1/i__carry__0_n_6 ,\p_0_out_inferred__1/i__carry__0_n_7 }),
        .O({\p_0_out_inferred__1/i___169_carry_n_4 ,\p_0_out_inferred__1/i___169_carry_n_5 ,\p_0_out_inferred__1/i___169_carry_n_6 ,\p_0_out_inferred__1/i___169_carry_n_7 }),
        .S({i___169_carry_i_1_n_0,i___169_carry_i_2_n_0,i___169_carry_i_3_n_0,i___169_carry_i_4_n_0}));
  CARRY4 \p_0_out_inferred__1/i___169_carry__0 
       (.CI(\p_0_out_inferred__1/i___169_carry_n_0 ),
        .CO({\p_0_out_inferred__1/i___169_carry__0_n_0 ,\p_0_out_inferred__1/i___169_carry__0_n_1 ,\p_0_out_inferred__1/i___169_carry__0_n_2 ,\p_0_out_inferred__1/i___169_carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({\p_0_out_inferred__1/i__carry__1_n_4 ,\p_0_out_inferred__1/i__carry__1_n_5 ,\p_0_out_inferred__1/i__carry__1_n_6 ,\p_0_out_inferred__1/i__carry__1_n_7 }),
        .O({\p_0_out_inferred__1/i___169_carry__0_n_4 ,\p_0_out_inferred__1/i___169_carry__0_n_5 ,\p_0_out_inferred__1/i___169_carry__0_n_6 ,\p_0_out_inferred__1/i___169_carry__0_n_7 }),
        .S({i___169_carry__0_i_1_n_0,i___169_carry__0_i_2_n_0,i___169_carry__0_i_3_n_0,i___169_carry__0_i_4_n_0}));
  CARRY4 \p_0_out_inferred__1/i___169_carry__1 
       (.CI(\p_0_out_inferred__1/i___169_carry__0_n_0 ),
        .CO({\p_0_out_inferred__1/i___169_carry__1_n_0 ,\p_0_out_inferred__1/i___169_carry__1_n_1 ,\p_0_out_inferred__1/i___169_carry__1_n_2 ,\p_0_out_inferred__1/i___169_carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI({data_in[10],i___169_carry__1_i_1_n_0,\p_0_out_inferred__1/i__carry__2_n_6 ,\p_0_out_inferred__1/i__carry__2_n_7 }),
        .O({\p_0_out_inferred__1/i___169_carry__1_n_4 ,\p_0_out_inferred__1/i___169_carry__1_n_5 ,\p_0_out_inferred__1/i___169_carry__1_n_6 ,\p_0_out_inferred__1/i___169_carry__1_n_7 }),
        .S({i___169_carry__1_i_2_n_0,i___169_carry__1_i_3_n_0,i___169_carry__1_i_4_n_0,i___169_carry__1_i_5_n_0}));
  CARRY4 \p_0_out_inferred__1/i___169_carry__2 
       (.CI(\p_0_out_inferred__1/i___169_carry__1_n_0 ),
        .CO({\p_0_out_inferred__1/i___169_carry__2_n_0 ,\p_0_out_inferred__1/i___169_carry__2_n_1 ,\p_0_out_inferred__1/i___169_carry__2_n_2 ,\p_0_out_inferred__1/i___169_carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI({\p_0_out_inferred__1/i___36_carry_n_5 ,i___169_carry__2_i_1_n_0,i___169_carry__2_i_2_n_0,i___169_carry__2_i_3_n_0}),
        .O({\p_0_out_inferred__1/i___169_carry__2_n_4 ,\p_0_out_inferred__1/i___169_carry__2_n_5 ,\p_0_out_inferred__1/i___169_carry__2_n_6 ,\p_0_out_inferred__1/i___169_carry__2_n_7 }),
        .S({i___169_carry__2_i_4_n_0,i___169_carry__2_i_5_n_0,i___169_carry__2_i_6_n_0,i___169_carry__2_i_7_n_0}));
  CARRY4 \p_0_out_inferred__1/i___169_carry__3 
       (.CI(\p_0_out_inferred__1/i___169_carry__2_n_0 ),
        .CO({\NLW_p_0_out_inferred__1/i___169_carry__3_CO_UNCONNECTED [3],\p_0_out_inferred__1/i___169_carry__3_n_1 ,\NLW_p_0_out_inferred__1/i___169_carry__3_CO_UNCONNECTED [1],\p_0_out_inferred__1/i___169_carry__3_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_p_0_out_inferred__1/i___169_carry__3_O_UNCONNECTED [3:2],\p_0_out_inferred__1/i___169_carry__3_n_6 ,\p_0_out_inferred__1/i___169_carry__3_n_7 }),
        .S({1'b0,1'b1,\p_0_out_inferred__1/i___36_carry_n_0 ,i___169_carry__3_i_1_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__1/i___221_carry 
       (.CI(1'b0),
        .CO({\p_0_out_inferred__1/i___221_carry_n_0 ,\p_0_out_inferred__1/i___221_carry_n_1 ,\p_0_out_inferred__1/i___221_carry_n_2 ,\p_0_out_inferred__1/i___221_carry_n_3 }),
        .CYINIT(1'b0),
        .DI({i___221_carry_i_1_n_0,i___221_carry_i_2_n_0,i___221_carry_i_3_n_0,i___221_carry_i_4_n_0}),
        .O({\p_0_out_inferred__1/i___221_carry_n_4 ,\p_0_out_inferred__1/i___221_carry_n_5 ,\p_0_out_inferred__1/i___221_carry_n_6 ,\p_0_out_inferred__1/i___221_carry_n_7 }),
        .S({i___221_carry_i_5_n_0,i___221_carry_i_6_n_0,i___221_carry_i_7_n_0,i___221_carry_i_8_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__1/i___221_carry__0 
       (.CI(\p_0_out_inferred__1/i___221_carry_n_0 ),
        .CO({\p_0_out_inferred__1/i___221_carry__0_n_0 ,\p_0_out_inferred__1/i___221_carry__0_n_1 ,\p_0_out_inferred__1/i___221_carry__0_n_2 ,\p_0_out_inferred__1/i___221_carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI({i___221_carry__0_i_1_n_0,i___221_carry__0_i_2_n_0,i___221_carry__0_i_3_n_0,i___221_carry__0_i_4_n_0}),
        .O({\p_0_out_inferred__1/i___221_carry__0_n_4 ,\p_0_out_inferred__1/i___221_carry__0_n_5 ,\p_0_out_inferred__1/i___221_carry__0_n_6 ,\p_0_out_inferred__1/i___221_carry__0_n_7 }),
        .S({i___221_carry__0_i_5_n_0,i___221_carry__0_i_6_n_0,i___221_carry__0_i_7_n_0,i___221_carry__0_i_8_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__1/i___221_carry__1 
       (.CI(\p_0_out_inferred__1/i___221_carry__0_n_0 ),
        .CO({\p_0_out_inferred__1/i___221_carry__1_n_0 ,\p_0_out_inferred__1/i___221_carry__1_n_1 ,\p_0_out_inferred__1/i___221_carry__1_n_2 ,\p_0_out_inferred__1/i___221_carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI({i___221_carry__1_i_1_n_0,i___221_carry__1_i_2_n_0,i___221_carry__1_i_3_n_0,i___221_carry__1_i_4_n_0}),
        .O({\p_0_out_inferred__1/i___221_carry__1_n_4 ,\p_0_out_inferred__1/i___221_carry__1_n_5 ,\p_0_out_inferred__1/i___221_carry__1_n_6 ,\p_0_out_inferred__1/i___221_carry__1_n_7 }),
        .S({i___221_carry__1_i_5_n_0,i___221_carry__1_i_6_n_0,i___221_carry__1_i_7_n_0,i___221_carry__1_i_8_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__1/i___221_carry__2 
       (.CI(\p_0_out_inferred__1/i___221_carry__1_n_0 ),
        .CO({\p_0_out_inferred__1/i___221_carry__2_n_0 ,\p_0_out_inferred__1/i___221_carry__2_n_1 ,\p_0_out_inferred__1/i___221_carry__2_n_2 ,\p_0_out_inferred__1/i___221_carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI({i___221_carry__2_i_1_n_0,i___221_carry__2_i_2_n_0,i___221_carry__2_i_3_n_0,i___221_carry__2_i_4_n_0}),
        .O({\p_0_out_inferred__1/i___221_carry__2_n_4 ,\p_0_out_inferred__1/i___221_carry__2_n_5 ,\p_0_out_inferred__1/i___221_carry__2_n_6 ,\p_0_out_inferred__1/i___221_carry__2_n_7 }),
        .S({i___221_carry__2_i_5_n_0,i___221_carry__2_i_6_n_0,i___221_carry__2_i_7_n_0,i___221_carry__2_i_8_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__1/i___221_carry__3 
       (.CI(\p_0_out_inferred__1/i___221_carry__2_n_0 ),
        .CO({\p_0_out_inferred__1/i___221_carry__3_n_0 ,\p_0_out_inferred__1/i___221_carry__3_n_1 ,\p_0_out_inferred__1/i___221_carry__3_n_2 ,\p_0_out_inferred__1/i___221_carry__3_n_3 }),
        .CYINIT(1'b0),
        .DI({i___221_carry__3_i_1_n_0,i___221_carry__3_i_2_n_0,i___221_carry__3_i_3_n_0,i___221_carry__3_i_4_n_0}),
        .O({\p_0_out_inferred__1/i___221_carry__3_n_4 ,\p_0_out_inferred__1/i___221_carry__3_n_5 ,\p_0_out_inferred__1/i___221_carry__3_n_6 ,\p_0_out_inferred__1/i___221_carry__3_n_7 }),
        .S({i___221_carry__3_i_5_n_0,i___221_carry__3_i_6_n_0,i___221_carry__3_i_7_n_0,i___221_carry__3_i_8_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__1/i___221_carry__4 
       (.CI(\p_0_out_inferred__1/i___221_carry__3_n_0 ),
        .CO({\NLW_p_0_out_inferred__1/i___221_carry__4_CO_UNCONNECTED [3],\p_0_out_inferred__1/i___221_carry__4_n_1 ,\p_0_out_inferred__1/i___221_carry__4_n_2 ,\p_0_out_inferred__1/i___221_carry__4_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,i___221_carry__4_i_1_n_0,i___221_carry__4_i_2_n_0,i___221_carry__4_i_3_n_0}),
        .O({\p_0_out_inferred__1/i___221_carry__4_n_4 ,\p_0_out_inferred__1/i___221_carry__4_n_5 ,\p_0_out_inferred__1/i___221_carry__4_n_6 ,\p_0_out_inferred__1/i___221_carry__4_n_7 }),
        .S({i___221_carry__4_i_4_n_0,i___221_carry__4_i_5_n_0,i___221_carry__4_i_6_n_0,i___221_carry__4_i_7_n_0}));
  CARRY4 \p_0_out_inferred__1/i___36_carry 
       (.CI(1'b0),
        .CO({\p_0_out_inferred__1/i___36_carry_n_0 ,\NLW_p_0_out_inferred__1/i___36_carry_CO_UNCONNECTED [2],\p_0_out_inferred__1/i___36_carry_n_2 ,\p_0_out_inferred__1/i___36_carry_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,data_in[14],1'b0}),
        .O({\NLW_p_0_out_inferred__1/i___36_carry_O_UNCONNECTED [3],\p_0_out_inferred__1/i___36_carry_n_5 ,\p_0_out_inferred__1/i___36_carry_n_6 ,\NLW_p_0_out_inferred__1/i___36_carry_O_UNCONNECTED [0]}),
        .S({1'b1,i___36_carry_i_1_n_0,i___36_carry_i_2_n_0,data_in[13]}));
  CARRY4 \p_0_out_inferred__1/i___42_carry 
       (.CI(1'b0),
        .CO({\p_0_out_inferred__1/i___42_carry_n_0 ,\p_0_out_inferred__1/i___42_carry_n_1 ,\p_0_out_inferred__1/i___42_carry_n_2 ,\p_0_out_inferred__1/i___42_carry_n_3 }),
        .CYINIT(1'b0),
        .DI({data_in[0],1'b0,1'b0,1'b1}),
        .O({\p_0_out_inferred__1/i___42_carry_n_4 ,\p_0_out_inferred__1/i___42_carry_n_5 ,\p_0_out_inferred__1/i___42_carry_n_6 ,\NLW_p_0_out_inferred__1/i___42_carry_O_UNCONNECTED [0]}),
        .S({i___42_carry_i_1_n_0,i___42_carry_i_2_n_0,i___42_carry_i_3_n_0,data_in[0]}));
  CARRY4 \p_0_out_inferred__1/i___42_carry__0 
       (.CI(\p_0_out_inferred__1/i___42_carry_n_0 ),
        .CO({\p_0_out_inferred__1/i___42_carry__0_n_0 ,\p_0_out_inferred__1/i___42_carry__0_n_1 ,\p_0_out_inferred__1/i___42_carry__0_n_2 ,\p_0_out_inferred__1/i___42_carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI(data_in[4:1]),
        .O({\p_0_out_inferred__1/i___42_carry__0_n_4 ,\p_0_out_inferred__1/i___42_carry__0_n_5 ,\p_0_out_inferred__1/i___42_carry__0_n_6 ,\p_0_out_inferred__1/i___42_carry__0_n_7 }),
        .S({i___42_carry__0_i_1_n_0,i___42_carry__0_i_2_n_0,i___42_carry__0_i_3_n_0,i___42_carry__0_i_4_n_0}));
  CARRY4 \p_0_out_inferred__1/i___42_carry__1 
       (.CI(\p_0_out_inferred__1/i___42_carry__0_n_0 ),
        .CO({\p_0_out_inferred__1/i___42_carry__1_n_0 ,\p_0_out_inferred__1/i___42_carry__1_n_1 ,\p_0_out_inferred__1/i___42_carry__1_n_2 ,\p_0_out_inferred__1/i___42_carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI(data_in[8:5]),
        .O({\p_0_out_inferred__1/i___42_carry__1_n_4 ,\p_0_out_inferred__1/i___42_carry__1_n_5 ,\p_0_out_inferred__1/i___42_carry__1_n_6 ,\p_0_out_inferred__1/i___42_carry__1_n_7 }),
        .S({i___42_carry__1_i_1_n_0,i___42_carry__1_i_2_n_0,i___42_carry__1_i_3_n_0,i___42_carry__1_i_4_n_0}));
  CARRY4 \p_0_out_inferred__1/i___42_carry__2 
       (.CI(\p_0_out_inferred__1/i___42_carry__1_n_0 ),
        .CO({\p_0_out_inferred__1/i___42_carry__2_n_0 ,\p_0_out_inferred__1/i___42_carry__2_n_1 ,\p_0_out_inferred__1/i___42_carry__2_n_2 ,\p_0_out_inferred__1/i___42_carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI({data_in[15],data_in[11:9]}),
        .O({\p_0_out_inferred__1/i___42_carry__2_n_4 ,\p_0_out_inferred__1/i___42_carry__2_n_5 ,\p_0_out_inferred__1/i___42_carry__2_n_6 ,\p_0_out_inferred__1/i___42_carry__2_n_7 }),
        .S({i___42_carry__2_i_1_n_0,i___42_carry__2_i_2_n_0,i___42_carry__2_i_3_n_0,i___42_carry__2_i_4_n_0}));
  CARRY4 \p_0_out_inferred__1/i___42_carry__3 
       (.CI(\p_0_out_inferred__1/i___42_carry__2_n_0 ),
        .CO({\p_0_out_inferred__1/i___42_carry__3_n_0 ,\NLW_p_0_out_inferred__1/i___42_carry__3_CO_UNCONNECTED [2],\p_0_out_inferred__1/i___42_carry__3_n_2 ,\p_0_out_inferred__1/i___42_carry__3_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b1,data_in[14:13]}),
        .O({\NLW_p_0_out_inferred__1/i___42_carry__3_O_UNCONNECTED [3],\p_0_out_inferred__1/i___42_carry__3_n_5 ,\p_0_out_inferred__1/i___42_carry__3_n_6 ,\p_0_out_inferred__1/i___42_carry__3_n_7 }),
        .S({1'b1,data_in[15],i___42_carry__3_i_1_n_0,i___42_carry__3_i_2_n_0}));
  CARRY4 \p_0_out_inferred__1/i___80_carry 
       (.CI(1'b0),
        .CO({\p_0_out_inferred__1/i___80_carry_n_0 ,\p_0_out_inferred__1/i___80_carry_n_1 ,\p_0_out_inferred__1/i___80_carry_n_2 ,\p_0_out_inferred__1/i___80_carry_n_3 }),
        .CYINIT(1'b0),
        .DI({data_in[0],1'b0,1'b0,1'b1}),
        .O({\p_0_out_inferred__1/i___80_carry_n_4 ,\p_0_out_inferred__1/i___80_carry_n_5 ,\p_0_out_inferred__1/i___80_carry_n_6 ,\NLW_p_0_out_inferred__1/i___80_carry_O_UNCONNECTED [0]}),
        .S({i___80_carry_i_1_n_0,i___80_carry_i_2_n_0,i___80_carry_i_3_n_0,data_in[0]}));
  CARRY4 \p_0_out_inferred__1/i___80_carry__0 
       (.CI(\p_0_out_inferred__1/i___80_carry_n_0 ),
        .CO({\p_0_out_inferred__1/i___80_carry__0_n_0 ,\p_0_out_inferred__1/i___80_carry__0_n_1 ,\p_0_out_inferred__1/i___80_carry__0_n_2 ,\p_0_out_inferred__1/i___80_carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI(data_in[4:1]),
        .O({\p_0_out_inferred__1/i___80_carry__0_n_4 ,\p_0_out_inferred__1/i___80_carry__0_n_5 ,\p_0_out_inferred__1/i___80_carry__0_n_6 ,\p_0_out_inferred__1/i___80_carry__0_n_7 }),
        .S({i___80_carry__0_i_1_n_0,i___80_carry__0_i_2_n_0,i___80_carry__0_i_3_n_0,i___80_carry__0_i_4_n_0}));
  CARRY4 \p_0_out_inferred__1/i___80_carry__1 
       (.CI(\p_0_out_inferred__1/i___80_carry__0_n_0 ),
        .CO({\p_0_out_inferred__1/i___80_carry__1_n_0 ,\p_0_out_inferred__1/i___80_carry__1_n_1 ,\p_0_out_inferred__1/i___80_carry__1_n_2 ,\p_0_out_inferred__1/i___80_carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI(data_in[8:5]),
        .O({\p_0_out_inferred__1/i___80_carry__1_n_4 ,\p_0_out_inferred__1/i___80_carry__1_n_5 ,\p_0_out_inferred__1/i___80_carry__1_n_6 ,\p_0_out_inferred__1/i___80_carry__1_n_7 }),
        .S({i___80_carry__1_i_1_n_0,i___80_carry__1_i_2_n_0,i___80_carry__1_i_3_n_0,i___80_carry__1_i_4_n_0}));
  CARRY4 \p_0_out_inferred__1/i___80_carry__2 
       (.CI(\p_0_out_inferred__1/i___80_carry__1_n_0 ),
        .CO({\p_0_out_inferred__1/i___80_carry__2_n_0 ,\p_0_out_inferred__1/i___80_carry__2_n_1 ,\p_0_out_inferred__1/i___80_carry__2_n_2 ,\p_0_out_inferred__1/i___80_carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI({data_in[15],data_in[11:9]}),
        .O({\p_0_out_inferred__1/i___80_carry__2_n_4 ,\p_0_out_inferred__1/i___80_carry__2_n_5 ,\p_0_out_inferred__1/i___80_carry__2_n_6 ,\p_0_out_inferred__1/i___80_carry__2_n_7 }),
        .S({i___80_carry__2_i_1_n_0,i___80_carry__2_i_2_n_0,i___80_carry__2_i_3_n_0,i___80_carry__2_i_4_n_0}));
  CARRY4 \p_0_out_inferred__1/i___80_carry__3 
       (.CI(\p_0_out_inferred__1/i___80_carry__2_n_0 ),
        .CO({\p_0_out_inferred__1/i___80_carry__3_n_0 ,\NLW_p_0_out_inferred__1/i___80_carry__3_CO_UNCONNECTED [2],\p_0_out_inferred__1/i___80_carry__3_n_2 ,\p_0_out_inferred__1/i___80_carry__3_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b1,data_in[14:13]}),
        .O({\NLW_p_0_out_inferred__1/i___80_carry__3_O_UNCONNECTED [3],\p_0_out_inferred__1/i___80_carry__3_n_5 ,\p_0_out_inferred__1/i___80_carry__3_n_6 ,\p_0_out_inferred__1/i___80_carry__3_n_7 }),
        .S({1'b1,data_in[15],i___80_carry__3_i_1_n_0,i___80_carry__3_i_2_n_0}));
  CARRY4 \p_0_out_inferred__1/i__carry 
       (.CI(1'b0),
        .CO({\p_0_out_inferred__1/i__carry_n_0 ,\p_0_out_inferred__1/i__carry_n_1 ,\p_0_out_inferred__1/i__carry_n_2 ,\p_0_out_inferred__1/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI({data_in[1:0],1'b0,1'b1}),
        .O({\p_0_out_inferred__1/i__carry_n_4 ,\p_0_out_inferred__1/i__carry_n_5 ,\p_0_out_inferred__1/i__carry_n_6 ,\NLW_p_0_out_inferred__1/i__carry_O_UNCONNECTED [0]}),
        .S({i__carry_i_1__7_n_0,i__carry_i_2__7_n_0,i__carry_i_3_n_0,data_in[0]}));
  CARRY4 \p_0_out_inferred__1/i__carry__0 
       (.CI(\p_0_out_inferred__1/i__carry_n_0 ),
        .CO({\p_0_out_inferred__1/i__carry__0_n_0 ,\p_0_out_inferred__1/i__carry__0_n_1 ,\p_0_out_inferred__1/i__carry__0_n_2 ,\p_0_out_inferred__1/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI(data_in[5:2]),
        .O({\p_0_out_inferred__1/i__carry__0_n_4 ,\p_0_out_inferred__1/i__carry__0_n_5 ,\p_0_out_inferred__1/i__carry__0_n_6 ,\p_0_out_inferred__1/i__carry__0_n_7 }),
        .S({i__carry__0_i_1__7_n_0,i__carry__0_i_2__7_n_0,i__carry__0_i_3__7_n_0,i__carry__0_i_4__7_n_0}));
  CARRY4 \p_0_out_inferred__1/i__carry__1 
       (.CI(\p_0_out_inferred__1/i__carry__0_n_0 ),
        .CO({\p_0_out_inferred__1/i__carry__1_n_0 ,\p_0_out_inferred__1/i__carry__1_n_1 ,\p_0_out_inferred__1/i__carry__1_n_2 ,\p_0_out_inferred__1/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI(data_in[9:6]),
        .O({\p_0_out_inferred__1/i__carry__1_n_4 ,\p_0_out_inferred__1/i__carry__1_n_5 ,\p_0_out_inferred__1/i__carry__1_n_6 ,\p_0_out_inferred__1/i__carry__1_n_7 }),
        .S({i__carry__1_i_1__7_n_0,i__carry__1_i_2__7_n_0,i__carry__1_i_3__7_n_0,i__carry__1_i_4__7_n_0}));
  CARRY4 \p_0_out_inferred__1/i__carry__2 
       (.CI(\p_0_out_inferred__1/i__carry__1_n_0 ),
        .CO({\p_0_out_inferred__1/i__carry__2_n_0 ,\p_0_out_inferred__1/i__carry__2_n_1 ,\p_0_out_inferred__1/i__carry__2_n_2 ,\p_0_out_inferred__1/i__carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI(data_in[13:10]),
        .O({\p_0_out_inferred__1/i__carry__2_n_4 ,\p_0_out_inferred__1/i__carry__2_n_5 ,\p_0_out_inferred__1/i__carry__2_n_6 ,\p_0_out_inferred__1/i__carry__2_n_7 }),
        .S({i__carry__2_i_1_n_0,i__carry__2_i_2__7_n_0,i__carry__2_i_3__7_n_0,i__carry__2_i_4__7_n_0}));
  CARRY4 \p_0_out_inferred__1/i__carry__3 
       (.CI(\p_0_out_inferred__1/i__carry__2_n_0 ),
        .CO({\NLW_p_0_out_inferred__1/i__carry__3_CO_UNCONNECTED [3],\p_0_out_inferred__1/i__carry__3_n_1 ,\NLW_p_0_out_inferred__1/i__carry__3_CO_UNCONNECTED [1],\p_0_out_inferred__1/i__carry__3_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,data_in[14]}),
        .O({\NLW_p_0_out_inferred__1/i__carry__3_O_UNCONNECTED [3:2],\p_0_out_inferred__1/i__carry__3_n_6 ,\p_0_out_inferred__1/i__carry__3_n_7 }),
        .S({1'b0,1'b1,i__carry__3_i_1_n_0,i__carry__3_i_2_n_0}));
  CARRY4 \p_0_out_inferred__34/i__carry 
       (.CI(1'b0),
        .CO({\p_0_out_inferred__34/i__carry_n_0 ,\p_0_out_inferred__34/i__carry_n_1 ,\p_0_out_inferred__34/i__carry_n_2 ,\p_0_out_inferred__34/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI(\samples_reg[2]_9 [5:2]),
        .O({\p_0_out_inferred__34/i__carry_n_4 ,\p_0_out_inferred__34/i__carry_n_5 ,\p_0_out_inferred__34/i__carry_n_6 ,\p_0_out_inferred__34/i__carry_n_7 }),
        .S({i__carry_i_1_n_0,i__carry_i_2_n_0,i__carry_i_3__0_n_0,i__carry_i_4_n_0}));
  CARRY4 \p_0_out_inferred__34/i__carry__0 
       (.CI(\p_0_out_inferred__34/i__carry_n_0 ),
        .CO({\p_0_out_inferred__34/i__carry__0_n_0 ,\p_0_out_inferred__34/i__carry__0_n_1 ,\p_0_out_inferred__34/i__carry__0_n_2 ,\p_0_out_inferred__34/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI(\samples_reg[2]_9 [9:6]),
        .O({\p_0_out_inferred__34/i__carry__0_n_4 ,\p_0_out_inferred__34/i__carry__0_n_5 ,\p_0_out_inferred__34/i__carry__0_n_6 ,\p_0_out_inferred__34/i__carry__0_n_7 }),
        .S({i__carry__0_i_1_n_0,i__carry__0_i_2_n_0,i__carry__0_i_3_n_0,i__carry__0_i_4_n_0}));
  CARRY4 \p_0_out_inferred__34/i__carry__1 
       (.CI(\p_0_out_inferred__34/i__carry__0_n_0 ),
        .CO({\p_0_out_inferred__34/i__carry__1_n_0 ,\p_0_out_inferred__34/i__carry__1_n_1 ,\p_0_out_inferred__34/i__carry__1_n_2 ,\p_0_out_inferred__34/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI(\samples_reg[2]_9 [13:10]),
        .O({\p_0_out_inferred__34/i__carry__1_n_4 ,\p_0_out_inferred__34/i__carry__1_n_5 ,\p_0_out_inferred__34/i__carry__1_n_6 ,\p_0_out_inferred__34/i__carry__1_n_7 }),
        .S({i__carry__1_i_1_n_0,i__carry__1_i_2_n_0,i__carry__1_i_3_n_0,i__carry__1_i_4_n_0}));
  CARRY4 \p_0_out_inferred__34/i__carry__2 
       (.CI(\p_0_out_inferred__34/i__carry__1_n_0 ),
        .CO({\p_0_out_inferred__34/i__carry__2_n_0 ,\p_0_out_inferred__34/i__carry__2_n_1 ,\p_0_out_inferred__34/i__carry__2_n_2 ,\p_0_out_inferred__34/i__carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI(\samples_reg[2]_9 [17:14]),
        .O({\p_0_out_inferred__34/i__carry__2_n_4 ,\p_0_out_inferred__34/i__carry__2_n_5 ,\p_0_out_inferred__34/i__carry__2_n_6 ,\p_0_out_inferred__34/i__carry__2_n_7 }),
        .S({i__carry__2_i_1__0_n_0,i__carry__2_i_2_n_0,i__carry__2_i_3_n_0,i__carry__2_i_4_n_0}));
  CARRY4 \p_0_out_inferred__34/i__carry__3 
       (.CI(\p_0_out_inferred__34/i__carry__2_n_0 ),
        .CO({\p_0_out_inferred__34/i__carry__3_n_0 ,\p_0_out_inferred__34/i__carry__3_n_1 ,\p_0_out_inferred__34/i__carry__3_n_2 ,\p_0_out_inferred__34/i__carry__3_n_3 }),
        .CYINIT(1'b0),
        .DI(\samples_reg[2]_9 [21:18]),
        .O({\p_0_out_inferred__34/i__carry__3_n_4 ,\p_0_out_inferred__34/i__carry__3_n_5 ,\p_0_out_inferred__34/i__carry__3_n_6 ,\p_0_out_inferred__34/i__carry__3_n_7 }),
        .S({i__carry__3_i_1__0_n_0,i__carry__3_i_2__0_n_0,i__carry__3_i_3_n_0,i__carry__3_i_4_n_0}));
  CARRY4 \p_0_out_inferred__34/i__carry__4 
       (.CI(\p_0_out_inferred__34/i__carry__3_n_0 ),
        .CO({\p_0_out_inferred__34/i__carry__4_n_0 ,\p_0_out_inferred__34/i__carry__4_n_1 ,\p_0_out_inferred__34/i__carry__4_n_2 ,\p_0_out_inferred__34/i__carry__4_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry__4_i_1__4_n_0,\samples_reg[2]_9 [24:22]}),
        .O({\p_0_out_inferred__34/i__carry__4_n_4 ,\p_0_out_inferred__34/i__carry__4_n_5 ,\p_0_out_inferred__34/i__carry__4_n_6 ,\p_0_out_inferred__34/i__carry__4_n_7 }),
        .S({i__carry__4_i_2__6_n_0,i__carry__4_i_3_n_0,i__carry__4_i_4_n_0,i__carry__4_i_5_n_0}));
  CARRY4 \p_0_out_inferred__34/i__carry__5 
       (.CI(\p_0_out_inferred__34/i__carry__4_n_0 ),
        .CO(\NLW_p_0_out_inferred__34/i__carry__5_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_p_0_out_inferred__34/i__carry__5_O_UNCONNECTED [3:1],\p_0_out_inferred__34/i__carry__5_n_7 }),
        .S({1'b0,1'b0,1'b0,1'b1}));
  CARRY4 \p_0_out_inferred__36/i__carry 
       (.CI(1'b0),
        .CO({\p_0_out_inferred__36/i__carry_n_0 ,\p_0_out_inferred__36/i__carry_n_1 ,\p_0_out_inferred__36/i__carry_n_2 ,\p_0_out_inferred__36/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[15]_11 [3:0]),
        .O({\p_0_out_inferred__36/i__carry_n_4 ,\p_0_out_inferred__36/i__carry_n_5 ,\p_0_out_inferred__36/i__carry_n_6 ,\p_0_out_inferred__36/i__carry_n_7 }),
        .S({i__carry_i_1__5_n_0,i__carry_i_2__5_n_0,i__carry_i_3__6_n_0,i__carry_i_4__5_n_0}));
  CARRY4 \p_0_out_inferred__36/i__carry__0 
       (.CI(\p_0_out_inferred__36/i__carry_n_0 ),
        .CO({\p_0_out_inferred__36/i__carry__0_n_0 ,\p_0_out_inferred__36/i__carry__0_n_1 ,\p_0_out_inferred__36/i__carry__0_n_2 ,\p_0_out_inferred__36/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[15]_11 [7:4]),
        .O({\p_0_out_inferred__36/i__carry__0_n_4 ,\p_0_out_inferred__36/i__carry__0_n_5 ,\p_0_out_inferred__36/i__carry__0_n_6 ,\p_0_out_inferred__36/i__carry__0_n_7 }),
        .S({i__carry__0_i_1__5_n_0,i__carry__0_i_2__5_n_0,i__carry__0_i_3__5_n_0,i__carry__0_i_4__5_n_0}));
  CARRY4 \p_0_out_inferred__36/i__carry__1 
       (.CI(\p_0_out_inferred__36/i__carry__0_n_0 ),
        .CO({\p_0_out_inferred__36/i__carry__1_n_0 ,\p_0_out_inferred__36/i__carry__1_n_1 ,\p_0_out_inferred__36/i__carry__1_n_2 ,\p_0_out_inferred__36/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[15]_11 [11:8]),
        .O({\p_0_out_inferred__36/i__carry__1_n_4 ,\p_0_out_inferred__36/i__carry__1_n_5 ,\p_0_out_inferred__36/i__carry__1_n_6 ,\p_0_out_inferred__36/i__carry__1_n_7 }),
        .S({i__carry__1_i_1__5_n_0,i__carry__1_i_2__5_n_0,i__carry__1_i_3__5_n_0,i__carry__1_i_4__5_n_0}));
  CARRY4 \p_0_out_inferred__36/i__carry__2 
       (.CI(\p_0_out_inferred__36/i__carry__1_n_0 ),
        .CO({\p_0_out_inferred__36/i__carry__2_n_0 ,\p_0_out_inferred__36/i__carry__2_n_1 ,\p_0_out_inferred__36/i__carry__2_n_2 ,\p_0_out_inferred__36/i__carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[15]_11 [15:12]),
        .O({\p_0_out_inferred__36/i__carry__2_n_4 ,\p_0_out_inferred__36/i__carry__2_n_5 ,\p_0_out_inferred__36/i__carry__2_n_6 ,\p_0_out_inferred__36/i__carry__2_n_7 }),
        .S({i__carry__2_i_1__6_n_0,i__carry__2_i_2__5_n_0,i__carry__2_i_3__5_n_0,i__carry__2_i_4__5_n_0}));
  CARRY4 \p_0_out_inferred__36/i__carry__3 
       (.CI(\p_0_out_inferred__36/i__carry__2_n_0 ),
        .CO({\p_0_out_inferred__36/i__carry__3_n_0 ,\p_0_out_inferred__36/i__carry__3_n_1 ,\p_0_out_inferred__36/i__carry__3_n_2 ,\p_0_out_inferred__36/i__carry__3_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[15]_11 [19:16]),
        .O({\p_0_out_inferred__36/i__carry__3_n_4 ,\p_0_out_inferred__36/i__carry__3_n_5 ,\p_0_out_inferred__36/i__carry__3_n_6 ,\p_0_out_inferred__36/i__carry__3_n_7 }),
        .S({i__carry__3_i_1__6_n_0,i__carry__3_i_2__6_n_0,i__carry__3_i_3__5_n_0,i__carry__3_i_4__5_n_0}));
  CARRY4 \p_0_out_inferred__36/i__carry__4 
       (.CI(\p_0_out_inferred__36/i__carry__3_n_0 ),
        .CO({\p_0_out_inferred__36/i__carry__4_n_0 ,\p_0_out_inferred__36/i__carry__4_n_1 ,\p_0_out_inferred__36/i__carry__4_n_2 ,\p_0_out_inferred__36/i__carry__4_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[15]_11 [23:20]),
        .O({\p_0_out_inferred__36/i__carry__4_n_4 ,\p_0_out_inferred__36/i__carry__4_n_5 ,\p_0_out_inferred__36/i__carry__4_n_6 ,\p_0_out_inferred__36/i__carry__4_n_7 }),
        .S({i__carry__4_i_1__5_n_0,i__carry__4_i_2__4_n_0,i__carry__4_i_3__5_n_0,i__carry__4_i_4__5_n_0}));
  CARRY4 \p_0_out_inferred__36/i__carry__5 
       (.CI(\p_0_out_inferred__36/i__carry__4_n_0 ),
        .CO({\p_0_out_inferred__36/i__carry__5_n_0 ,\p_0_out_inferred__36/i__carry__5_n_1 ,\p_0_out_inferred__36/i__carry__5_n_2 ,\p_0_out_inferred__36/i__carry__5_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry__5_i_1__4_n_0,\samples_reg[4]_2 [26],\sum_reg[15]_11 [25:24]}),
        .O({\p_0_out_inferred__36/i__carry__5_n_4 ,\p_0_out_inferred__36/i__carry__5_n_5 ,\p_0_out_inferred__36/i__carry__5_n_6 ,\p_0_out_inferred__36/i__carry__5_n_7 }),
        .S({i__carry__5_i_2__5_n_0,i__carry__5_i_3__5_n_0,i__carry__5_i_4__3_n_0,i__carry__5_i_5__0_n_0}));
  CARRY4 \p_0_out_inferred__36/i__carry__6 
       (.CI(\p_0_out_inferred__36/i__carry__5_n_0 ),
        .CO(\NLW_p_0_out_inferred__36/i__carry__6_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_p_0_out_inferred__36/i__carry__6_O_UNCONNECTED [3:1],\p_0_out_inferred__36/i__carry__6_n_7 }),
        .S({1'b0,1'b0,1'b0,1'b1}));
  CARRY4 \p_0_out_inferred__38/i__carry 
       (.CI(1'b0),
        .CO({\p_0_out_inferred__38/i__carry_n_0 ,\p_0_out_inferred__38/i__carry_n_1 ,\p_0_out_inferred__38/i__carry_n_2 ,\p_0_out_inferred__38/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[13]_13 [4:1]),
        .O({\p_0_out_inferred__38/i__carry_n_4 ,\p_0_out_inferred__38/i__carry_n_5 ,\p_0_out_inferred__38/i__carry_n_6 ,\p_0_out_inferred__38/i__carry_n_7 }),
        .S({i__carry_i_1__0_n_0,i__carry_i_2__0_n_0,i__carry_i_3__1_n_0,i__carry_i_4__0_n_0}));
  CARRY4 \p_0_out_inferred__38/i__carry__0 
       (.CI(\p_0_out_inferred__38/i__carry_n_0 ),
        .CO({\p_0_out_inferred__38/i__carry__0_n_0 ,\p_0_out_inferred__38/i__carry__0_n_1 ,\p_0_out_inferred__38/i__carry__0_n_2 ,\p_0_out_inferred__38/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[13]_13 [8:5]),
        .O({\p_0_out_inferred__38/i__carry__0_n_4 ,\p_0_out_inferred__38/i__carry__0_n_5 ,\p_0_out_inferred__38/i__carry__0_n_6 ,\p_0_out_inferred__38/i__carry__0_n_7 }),
        .S({i__carry__0_i_1__0_n_0,i__carry__0_i_2__0_n_0,i__carry__0_i_3__0_n_0,i__carry__0_i_4__0_n_0}));
  CARRY4 \p_0_out_inferred__38/i__carry__1 
       (.CI(\p_0_out_inferred__38/i__carry__0_n_0 ),
        .CO({\p_0_out_inferred__38/i__carry__1_n_0 ,\p_0_out_inferred__38/i__carry__1_n_1 ,\p_0_out_inferred__38/i__carry__1_n_2 ,\p_0_out_inferred__38/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[13]_13 [12:9]),
        .O({\p_0_out_inferred__38/i__carry__1_n_4 ,\p_0_out_inferred__38/i__carry__1_n_5 ,\p_0_out_inferred__38/i__carry__1_n_6 ,\p_0_out_inferred__38/i__carry__1_n_7 }),
        .S({i__carry__1_i_1__0_n_0,i__carry__1_i_2__0_n_0,i__carry__1_i_3__0_n_0,i__carry__1_i_4__0_n_0}));
  CARRY4 \p_0_out_inferred__38/i__carry__2 
       (.CI(\p_0_out_inferred__38/i__carry__1_n_0 ),
        .CO({\p_0_out_inferred__38/i__carry__2_n_0 ,\p_0_out_inferred__38/i__carry__2_n_1 ,\p_0_out_inferred__38/i__carry__2_n_2 ,\p_0_out_inferred__38/i__carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[13]_13 [16:13]),
        .O({\p_0_out_inferred__38/i__carry__2_n_4 ,\p_0_out_inferred__38/i__carry__2_n_5 ,\p_0_out_inferred__38/i__carry__2_n_6 ,\p_0_out_inferred__38/i__carry__2_n_7 }),
        .S({i__carry__2_i_1__1_n_0,i__carry__2_i_2__0_n_0,i__carry__2_i_3__0_n_0,i__carry__2_i_4__0_n_0}));
  CARRY4 \p_0_out_inferred__38/i__carry__3 
       (.CI(\p_0_out_inferred__38/i__carry__2_n_0 ),
        .CO({\p_0_out_inferred__38/i__carry__3_n_0 ,\p_0_out_inferred__38/i__carry__3_n_1 ,\p_0_out_inferred__38/i__carry__3_n_2 ,\p_0_out_inferred__38/i__carry__3_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[13]_13 [20:17]),
        .O({\p_0_out_inferred__38/i__carry__3_n_4 ,\p_0_out_inferred__38/i__carry__3_n_5 ,\p_0_out_inferred__38/i__carry__3_n_6 ,\p_0_out_inferred__38/i__carry__3_n_7 }),
        .S({i__carry__3_i_1__1_n_0,i__carry__3_i_2__1_n_0,i__carry__3_i_3__0_n_0,i__carry__3_i_4__0_n_0}));
  CARRY4 \p_0_out_inferred__38/i__carry__4 
       (.CI(\p_0_out_inferred__38/i__carry__3_n_0 ),
        .CO({\p_0_out_inferred__38/i__carry__4_n_0 ,\p_0_out_inferred__38/i__carry__4_n_1 ,\p_0_out_inferred__38/i__carry__4_n_2 ,\p_0_out_inferred__38/i__carry__4_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[13]_13 [24:21]),
        .O({\p_0_out_inferred__38/i__carry__4_n_4 ,\p_0_out_inferred__38/i__carry__4_n_5 ,\p_0_out_inferred__38/i__carry__4_n_6 ,\p_0_out_inferred__38/i__carry__4_n_7 }),
        .S({i__carry__4_i_1_n_0,i__carry__4_i_2_n_0,i__carry__4_i_3__0_n_0,i__carry__4_i_4__0_n_0}));
  CARRY4 \p_0_out_inferred__38/i__carry__5 
       (.CI(\p_0_out_inferred__38/i__carry__4_n_0 ),
        .CO({\p_0_out_inferred__38/i__carry__5_n_0 ,\p_0_out_inferred__38/i__carry__5_n_1 ,\p_0_out_inferred__38/i__carry__5_n_2 ,\p_0_out_inferred__38/i__carry__5_n_3 }),
        .CYINIT(1'b0),
        .DI({\samples_reg[6]_3 [28],\sum_reg[13]_13 [27:25]}),
        .O({\p_0_out_inferred__38/i__carry__5_n_4 ,\p_0_out_inferred__38/i__carry__5_n_5 ,\p_0_out_inferred__38/i__carry__5_n_6 ,\p_0_out_inferred__38/i__carry__5_n_7 }),
        .S({i__carry__5_i_1__5_n_0,i__carry__5_i_2_n_0,i__carry__5_i_3_n_0,i__carry__5_i_4_n_0}));
  CARRY4 \p_0_out_inferred__38/i__carry__6 
       (.CI(\p_0_out_inferred__38/i__carry__5_n_0 ),
        .CO({\NLW_p_0_out_inferred__38/i__carry__6_CO_UNCONNECTED [3:1],\p_0_out_inferred__38/i__carry__6_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,i__carry__6_i_1__0_n_0}),
        .O({\NLW_p_0_out_inferred__38/i__carry__6_O_UNCONNECTED [3:2],\p_0_out_inferred__38/i__carry__6_n_6 ,\p_0_out_inferred__38/i__carry__6_n_7 }),
        .S({1'b0,1'b0,1'b1,i__carry__6_i_2__2_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__40/i__carry 
       (.CI(1'b0),
        .CO({\p_0_out_inferred__40/i__carry_n_0 ,\p_0_out_inferred__40/i__carry_n_1 ,\p_0_out_inferred__40/i__carry_n_2 ,\p_0_out_inferred__40/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[11]_0 [3:0]),
        .O({\p_0_out_inferred__40/i__carry_n_4 ,\p_0_out_inferred__40/i__carry_n_5 ,\p_0_out_inferred__40/i__carry_n_6 ,\p_0_out_inferred__40/i__carry_n_7 }),
        .S({i__carry_i_1__1_n_0,i__carry_i_2__1_n_0,i__carry_i_3__2_n_0,i__carry_i_4__1_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__40/i__carry__0 
       (.CI(\p_0_out_inferred__40/i__carry_n_0 ),
        .CO({\p_0_out_inferred__40/i__carry__0_n_0 ,\p_0_out_inferred__40/i__carry__0_n_1 ,\p_0_out_inferred__40/i__carry__0_n_2 ,\p_0_out_inferred__40/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[11]_0 [7:4]),
        .O({\p_0_out_inferred__40/i__carry__0_n_4 ,\p_0_out_inferred__40/i__carry__0_n_5 ,\p_0_out_inferred__40/i__carry__0_n_6 ,\p_0_out_inferred__40/i__carry__0_n_7 }),
        .S({i__carry__0_i_1__1_n_0,i__carry__0_i_2__1_n_0,i__carry__0_i_3__1_n_0,i__carry__0_i_4__1_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__40/i__carry__1 
       (.CI(\p_0_out_inferred__40/i__carry__0_n_0 ),
        .CO({\p_0_out_inferred__40/i__carry__1_n_0 ,\p_0_out_inferred__40/i__carry__1_n_1 ,\p_0_out_inferred__40/i__carry__1_n_2 ,\p_0_out_inferred__40/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[11]_0 [11:8]),
        .O({\p_0_out_inferred__40/i__carry__1_n_4 ,\p_0_out_inferred__40/i__carry__1_n_5 ,\p_0_out_inferred__40/i__carry__1_n_6 ,\p_0_out_inferred__40/i__carry__1_n_7 }),
        .S({i__carry__1_i_1__1_n_0,i__carry__1_i_2__1_n_0,i__carry__1_i_3__1_n_0,i__carry__1_i_4__1_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__40/i__carry__2 
       (.CI(\p_0_out_inferred__40/i__carry__1_n_0 ),
        .CO({\p_0_out_inferred__40/i__carry__2_n_0 ,\p_0_out_inferred__40/i__carry__2_n_1 ,\p_0_out_inferred__40/i__carry__2_n_2 ,\p_0_out_inferred__40/i__carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[11]_0 [15:12]),
        .O({\p_0_out_inferred__40/i__carry__2_n_4 ,\p_0_out_inferred__40/i__carry__2_n_5 ,\p_0_out_inferred__40/i__carry__2_n_6 ,\p_0_out_inferred__40/i__carry__2_n_7 }),
        .S({i__carry__2_i_1__2_n_0,i__carry__2_i_2__1_n_0,i__carry__2_i_3__1_n_0,i__carry__2_i_4__1_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__40/i__carry__3 
       (.CI(\p_0_out_inferred__40/i__carry__2_n_0 ),
        .CO({\p_0_out_inferred__40/i__carry__3_n_0 ,\p_0_out_inferred__40/i__carry__3_n_1 ,\p_0_out_inferred__40/i__carry__3_n_2 ,\p_0_out_inferred__40/i__carry__3_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[11]_0 [19:16]),
        .O({\p_0_out_inferred__40/i__carry__3_n_4 ,\p_0_out_inferred__40/i__carry__3_n_5 ,\p_0_out_inferred__40/i__carry__3_n_6 ,\p_0_out_inferred__40/i__carry__3_n_7 }),
        .S({i__carry__3_i_1__2_n_0,i__carry__3_i_2__2_n_0,i__carry__3_i_3__1_n_0,i__carry__3_i_4__1_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__40/i__carry__4 
       (.CI(\p_0_out_inferred__40/i__carry__3_n_0 ),
        .CO({\p_0_out_inferred__40/i__carry__4_n_0 ,\p_0_out_inferred__40/i__carry__4_n_1 ,\p_0_out_inferred__40/i__carry__4_n_2 ,\p_0_out_inferred__40/i__carry__4_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[11]_0 [23:20]),
        .O({\p_0_out_inferred__40/i__carry__4_n_4 ,\p_0_out_inferred__40/i__carry__4_n_5 ,\p_0_out_inferred__40/i__carry__4_n_6 ,\p_0_out_inferred__40/i__carry__4_n_7 }),
        .S({i__carry__4_i_1__0_n_0,i__carry__4_i_2__0_n_0,i__carry__4_i_3__1_n_0,i__carry__4_i_4__1_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__40/i__carry__5 
       (.CI(\p_0_out_inferred__40/i__carry__4_n_0 ),
        .CO({\p_0_out_inferred__40/i__carry__5_n_0 ,\p_0_out_inferred__40/i__carry__5_n_1 ,\p_0_out_inferred__40/i__carry__5_n_2 ,\p_0_out_inferred__40/i__carry__5_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[11]_0 [27:24]),
        .O({\p_0_out_inferred__40/i__carry__5_n_4 ,\p_0_out_inferred__40/i__carry__5_n_5 ,\p_0_out_inferred__40/i__carry__5_n_6 ,\p_0_out_inferred__40/i__carry__5_n_7 }),
        .S({i__carry__5_i_1_n_0,i__carry__5_i_2__0_n_0,i__carry__5_i_3__0_n_0,i__carry__5_i_4__0_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__40/i__carry__6 
       (.CI(\p_0_out_inferred__40/i__carry__5_n_0 ),
        .CO({\NLW_p_0_out_inferred__40/i__carry__6_CO_UNCONNECTED [3],\p_0_out_inferred__40/i__carry__6_n_1 ,\p_0_out_inferred__40/i__carry__6_n_2 ,\p_0_out_inferred__40/i__carry__6_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,\samples_reg[8]_4 [30],\sum_reg[11]_0 [29:28]}),
        .O({\p_0_out_inferred__40/i__carry__6_n_4 ,\p_0_out_inferred__40/i__carry__6_n_5 ,\p_0_out_inferred__40/i__carry__6_n_6 ,\p_0_out_inferred__40/i__carry__6_n_7 }),
        .S({i__carry__6_i_1__3_n_0,i__carry__6_i_2__4_n_0,i__carry__6_i_3_n_0,i__carry__6_i_4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__42/i__carry 
       (.CI(1'b0),
        .CO({\p_0_out_inferred__42/i__carry_n_0 ,\p_0_out_inferred__42/i__carry_n_1 ,\p_0_out_inferred__42/i__carry_n_2 ,\p_0_out_inferred__42/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[9]_16 [3:0]),
        .O({\p_0_out_inferred__42/i__carry_n_4 ,\p_0_out_inferred__42/i__carry_n_5 ,\p_0_out_inferred__42/i__carry_n_6 ,\p_0_out_inferred__42/i__carry_n_7 }),
        .S({i__carry_i_1__2_n_0,i__carry_i_2__2_n_0,i__carry_i_3__3_n_0,i__carry_i_4__2_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__42/i__carry__0 
       (.CI(\p_0_out_inferred__42/i__carry_n_0 ),
        .CO({\p_0_out_inferred__42/i__carry__0_n_0 ,\p_0_out_inferred__42/i__carry__0_n_1 ,\p_0_out_inferred__42/i__carry__0_n_2 ,\p_0_out_inferred__42/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[9]_16 [7:4]),
        .O({\p_0_out_inferred__42/i__carry__0_n_4 ,\p_0_out_inferred__42/i__carry__0_n_5 ,\p_0_out_inferred__42/i__carry__0_n_6 ,\p_0_out_inferred__42/i__carry__0_n_7 }),
        .S({i__carry__0_i_1__2_n_0,i__carry__0_i_2__2_n_0,i__carry__0_i_3__2_n_0,i__carry__0_i_4__2_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__42/i__carry__1 
       (.CI(\p_0_out_inferred__42/i__carry__0_n_0 ),
        .CO({\p_0_out_inferred__42/i__carry__1_n_0 ,\p_0_out_inferred__42/i__carry__1_n_1 ,\p_0_out_inferred__42/i__carry__1_n_2 ,\p_0_out_inferred__42/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[9]_16 [11:8]),
        .O({\p_0_out_inferred__42/i__carry__1_n_4 ,\p_0_out_inferred__42/i__carry__1_n_5 ,\p_0_out_inferred__42/i__carry__1_n_6 ,\p_0_out_inferred__42/i__carry__1_n_7 }),
        .S({i__carry__1_i_1__2_n_0,i__carry__1_i_2__2_n_0,i__carry__1_i_3__2_n_0,i__carry__1_i_4__2_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__42/i__carry__2 
       (.CI(\p_0_out_inferred__42/i__carry__1_n_0 ),
        .CO({\p_0_out_inferred__42/i__carry__2_n_0 ,\p_0_out_inferred__42/i__carry__2_n_1 ,\p_0_out_inferred__42/i__carry__2_n_2 ,\p_0_out_inferred__42/i__carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[9]_16 [15:12]),
        .O({\p_0_out_inferred__42/i__carry__2_n_4 ,\p_0_out_inferred__42/i__carry__2_n_5 ,\p_0_out_inferred__42/i__carry__2_n_6 ,\p_0_out_inferred__42/i__carry__2_n_7 }),
        .S({i__carry__2_i_1__3_n_0,i__carry__2_i_2__2_n_0,i__carry__2_i_3__2_n_0,i__carry__2_i_4__2_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__42/i__carry__3 
       (.CI(\p_0_out_inferred__42/i__carry__2_n_0 ),
        .CO({\p_0_out_inferred__42/i__carry__3_n_0 ,\p_0_out_inferred__42/i__carry__3_n_1 ,\p_0_out_inferred__42/i__carry__3_n_2 ,\p_0_out_inferred__42/i__carry__3_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[9]_16 [19:16]),
        .O({\p_0_out_inferred__42/i__carry__3_n_4 ,\p_0_out_inferred__42/i__carry__3_n_5 ,\p_0_out_inferred__42/i__carry__3_n_6 ,\p_0_out_inferred__42/i__carry__3_n_7 }),
        .S({i__carry__3_i_1__3_n_0,i__carry__3_i_2__3_n_0,i__carry__3_i_3__2_n_0,i__carry__3_i_4__2_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__42/i__carry__4 
       (.CI(\p_0_out_inferred__42/i__carry__3_n_0 ),
        .CO({\p_0_out_inferred__42/i__carry__4_n_0 ,\p_0_out_inferred__42/i__carry__4_n_1 ,\p_0_out_inferred__42/i__carry__4_n_2 ,\p_0_out_inferred__42/i__carry__4_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[9]_16 [23:20]),
        .O({\p_0_out_inferred__42/i__carry__4_n_4 ,\p_0_out_inferred__42/i__carry__4_n_5 ,\p_0_out_inferred__42/i__carry__4_n_6 ,\p_0_out_inferred__42/i__carry__4_n_7 }),
        .S({i__carry__4_i_1__1_n_0,i__carry__4_i_2__1_n_0,i__carry__4_i_3__2_n_0,i__carry__4_i_4__2_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__42/i__carry__5 
       (.CI(\p_0_out_inferred__42/i__carry__4_n_0 ),
        .CO({\p_0_out_inferred__42/i__carry__5_n_0 ,\p_0_out_inferred__42/i__carry__5_n_1 ,\p_0_out_inferred__42/i__carry__5_n_2 ,\p_0_out_inferred__42/i__carry__5_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[9]_16 [27:24]),
        .O({\p_0_out_inferred__42/i__carry__5_n_4 ,\p_0_out_inferred__42/i__carry__5_n_5 ,\p_0_out_inferred__42/i__carry__5_n_6 ,\p_0_out_inferred__42/i__carry__5_n_7 }),
        .S({i__carry__5_i_1__0_n_0,i__carry__5_i_2__1_n_0,i__carry__5_i_3__1_n_0,i__carry__5_i_4__1_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__42/i__carry__6 
       (.CI(\p_0_out_inferred__42/i__carry__5_n_0 ),
        .CO({\NLW_p_0_out_inferred__42/i__carry__6_CO_UNCONNECTED [3],\p_0_out_inferred__42/i__carry__6_n_1 ,\p_0_out_inferred__42/i__carry__6_n_2 ,\p_0_out_inferred__42/i__carry__6_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,\samples_reg[8]_4 [30],\sum_reg[9]_16 [29:28]}),
        .O({\p_0_out_inferred__42/i__carry__6_n_4 ,\p_0_out_inferred__42/i__carry__6_n_5 ,\p_0_out_inferred__42/i__carry__6_n_6 ,\p_0_out_inferred__42/i__carry__6_n_7 }),
        .S({i__carry__6_i_1__2_n_0,i__carry__6_i_2_n_0,i__carry__6_i_3__0_n_0,i__carry__6_i_4__0_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__44/i__carry 
       (.CI(1'b0),
        .CO({\p_0_out_inferred__44/i__carry_n_0 ,\p_0_out_inferred__44/i__carry_n_1 ,\p_0_out_inferred__44/i__carry_n_2 ,\p_0_out_inferred__44/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[7]_18 [4:1]),
        .O({\p_0_out_inferred__44/i__carry_n_4 ,\p_0_out_inferred__44/i__carry_n_5 ,\p_0_out_inferred__44/i__carry_n_6 ,\p_0_out_inferred__44/i__carry_n_7 }),
        .S({i__carry_i_1__3_n_0,i__carry_i_2__3_n_0,i__carry_i_3__4_n_0,i__carry_i_4__3_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__44/i__carry__0 
       (.CI(\p_0_out_inferred__44/i__carry_n_0 ),
        .CO({\p_0_out_inferred__44/i__carry__0_n_0 ,\p_0_out_inferred__44/i__carry__0_n_1 ,\p_0_out_inferred__44/i__carry__0_n_2 ,\p_0_out_inferred__44/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[7]_18 [8:5]),
        .O({\p_0_out_inferred__44/i__carry__0_n_4 ,\p_0_out_inferred__44/i__carry__0_n_5 ,\p_0_out_inferred__44/i__carry__0_n_6 ,\p_0_out_inferred__44/i__carry__0_n_7 }),
        .S({i__carry__0_i_1__3_n_0,i__carry__0_i_2__3_n_0,i__carry__0_i_3__3_n_0,i__carry__0_i_4__3_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__44/i__carry__1 
       (.CI(\p_0_out_inferred__44/i__carry__0_n_0 ),
        .CO({\p_0_out_inferred__44/i__carry__1_n_0 ,\p_0_out_inferred__44/i__carry__1_n_1 ,\p_0_out_inferred__44/i__carry__1_n_2 ,\p_0_out_inferred__44/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[7]_18 [12:9]),
        .O({\p_0_out_inferred__44/i__carry__1_n_4 ,\p_0_out_inferred__44/i__carry__1_n_5 ,\p_0_out_inferred__44/i__carry__1_n_6 ,\p_0_out_inferred__44/i__carry__1_n_7 }),
        .S({i__carry__1_i_1__3_n_0,i__carry__1_i_2__3_n_0,i__carry__1_i_3__3_n_0,i__carry__1_i_4__3_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__44/i__carry__2 
       (.CI(\p_0_out_inferred__44/i__carry__1_n_0 ),
        .CO({\p_0_out_inferred__44/i__carry__2_n_0 ,\p_0_out_inferred__44/i__carry__2_n_1 ,\p_0_out_inferred__44/i__carry__2_n_2 ,\p_0_out_inferred__44/i__carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[7]_18 [16:13]),
        .O({\p_0_out_inferred__44/i__carry__2_n_4 ,\p_0_out_inferred__44/i__carry__2_n_5 ,\p_0_out_inferred__44/i__carry__2_n_6 ,\p_0_out_inferred__44/i__carry__2_n_7 }),
        .S({i__carry__2_i_1__4_n_0,i__carry__2_i_2__3_n_0,i__carry__2_i_3__3_n_0,i__carry__2_i_4__3_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__44/i__carry__3 
       (.CI(\p_0_out_inferred__44/i__carry__2_n_0 ),
        .CO({\p_0_out_inferred__44/i__carry__3_n_0 ,\p_0_out_inferred__44/i__carry__3_n_1 ,\p_0_out_inferred__44/i__carry__3_n_2 ,\p_0_out_inferred__44/i__carry__3_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[7]_18 [20:17]),
        .O({\p_0_out_inferred__44/i__carry__3_n_4 ,\p_0_out_inferred__44/i__carry__3_n_5 ,\p_0_out_inferred__44/i__carry__3_n_6 ,\p_0_out_inferred__44/i__carry__3_n_7 }),
        .S({i__carry__3_i_1__4_n_0,i__carry__3_i_2__4_n_0,i__carry__3_i_3__3_n_0,i__carry__3_i_4__3_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__44/i__carry__4 
       (.CI(\p_0_out_inferred__44/i__carry__3_n_0 ),
        .CO({\p_0_out_inferred__44/i__carry__4_n_0 ,\p_0_out_inferred__44/i__carry__4_n_1 ,\p_0_out_inferred__44/i__carry__4_n_2 ,\p_0_out_inferred__44/i__carry__4_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[7]_18 [24:21]),
        .O({\p_0_out_inferred__44/i__carry__4_n_4 ,\p_0_out_inferred__44/i__carry__4_n_5 ,\p_0_out_inferred__44/i__carry__4_n_6 ,\p_0_out_inferred__44/i__carry__4_n_7 }),
        .S({i__carry__4_i_1__2_n_0,i__carry__4_i_2__2_n_0,i__carry__4_i_3__3_n_0,i__carry__4_i_4__3_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__44/i__carry__5 
       (.CI(\p_0_out_inferred__44/i__carry__4_n_0 ),
        .CO({\p_0_out_inferred__44/i__carry__5_n_0 ,\p_0_out_inferred__44/i__carry__5_n_1 ,\p_0_out_inferred__44/i__carry__5_n_2 ,\p_0_out_inferred__44/i__carry__5_n_3 }),
        .CYINIT(1'b0),
        .DI({\samples_reg[6]_3 [28],\sum_reg[7]_18 [27:25]}),
        .O({\p_0_out_inferred__44/i__carry__5_n_4 ,\p_0_out_inferred__44/i__carry__5_n_5 ,\p_0_out_inferred__44/i__carry__5_n_6 ,\p_0_out_inferred__44/i__carry__5_n_7 }),
        .S({i__carry__5_i_1__1_n_0,i__carry__5_i_2__2_n_0,i__carry__5_i_3__2_n_0,i__carry__5_i_4__2_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__44/i__carry__6 
       (.CI(\p_0_out_inferred__44/i__carry__5_n_0 ),
        .CO({\NLW_p_0_out_inferred__44/i__carry__6_CO_UNCONNECTED [3:2],\p_0_out_inferred__44/i__carry__6_n_2 ,\p_0_out_inferred__44/i__carry__6_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,\sum_reg[7]_18 [29],i__carry__6_i_1_n_0}),
        .O({\NLW_p_0_out_inferred__44/i__carry__6_O_UNCONNECTED [3],\p_0_out_inferred__44/i__carry__6_n_5 ,\p_0_out_inferred__44/i__carry__6_n_6 ,\p_0_out_inferred__44/i__carry__6_n_7 }),
        .S({1'b0,i__carry__6_i_2__0_n_0,i__carry__6_i_3__1_n_0,i__carry__6_i_4__2_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__46/i__carry 
       (.CI(1'b0),
        .CO({\p_0_out_inferred__46/i__carry_n_0 ,\p_0_out_inferred__46/i__carry_n_1 ,\p_0_out_inferred__46/i__carry_n_2 ,\p_0_out_inferred__46/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[5]_1 [3:0]),
        .O({\p_0_out_inferred__46/i__carry_n_4 ,\p_0_out_inferred__46/i__carry_n_5 ,\p_0_out_inferred__46/i__carry_n_6 ,\p_0_out_inferred__46/i__carry_n_7 }),
        .S({i__carry_i_1__6_n_0,i__carry_i_2__6_n_0,i__carry_i_3__7_n_0,i__carry_i_4__6_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__46/i__carry__0 
       (.CI(\p_0_out_inferred__46/i__carry_n_0 ),
        .CO({\p_0_out_inferred__46/i__carry__0_n_0 ,\p_0_out_inferred__46/i__carry__0_n_1 ,\p_0_out_inferred__46/i__carry__0_n_2 ,\p_0_out_inferred__46/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[5]_1 [7:4]),
        .O({\p_0_out_inferred__46/i__carry__0_n_4 ,\p_0_out_inferred__46/i__carry__0_n_5 ,\p_0_out_inferred__46/i__carry__0_n_6 ,\p_0_out_inferred__46/i__carry__0_n_7 }),
        .S({i__carry__0_i_1__6_n_0,i__carry__0_i_2__6_n_0,i__carry__0_i_3__6_n_0,i__carry__0_i_4__6_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__46/i__carry__1 
       (.CI(\p_0_out_inferred__46/i__carry__0_n_0 ),
        .CO({\p_0_out_inferred__46/i__carry__1_n_0 ,\p_0_out_inferred__46/i__carry__1_n_1 ,\p_0_out_inferred__46/i__carry__1_n_2 ,\p_0_out_inferred__46/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[5]_1 [11:8]),
        .O({\p_0_out_inferred__46/i__carry__1_n_4 ,\p_0_out_inferred__46/i__carry__1_n_5 ,\p_0_out_inferred__46/i__carry__1_n_6 ,\p_0_out_inferred__46/i__carry__1_n_7 }),
        .S({i__carry__1_i_1__6_n_0,i__carry__1_i_2__6_n_0,i__carry__1_i_3__6_n_0,i__carry__1_i_4__6_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__46/i__carry__2 
       (.CI(\p_0_out_inferred__46/i__carry__1_n_0 ),
        .CO({\p_0_out_inferred__46/i__carry__2_n_0 ,\p_0_out_inferred__46/i__carry__2_n_1 ,\p_0_out_inferred__46/i__carry__2_n_2 ,\p_0_out_inferred__46/i__carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[5]_1 [15:12]),
        .O({\p_0_out_inferred__46/i__carry__2_n_4 ,\p_0_out_inferred__46/i__carry__2_n_5 ,\p_0_out_inferred__46/i__carry__2_n_6 ,\p_0_out_inferred__46/i__carry__2_n_7 }),
        .S({i__carry__2_i_1__7_n_0,i__carry__2_i_2__6_n_0,i__carry__2_i_3__6_n_0,i__carry__2_i_4__6_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__46/i__carry__3 
       (.CI(\p_0_out_inferred__46/i__carry__2_n_0 ),
        .CO({\p_0_out_inferred__46/i__carry__3_n_0 ,\p_0_out_inferred__46/i__carry__3_n_1 ,\p_0_out_inferred__46/i__carry__3_n_2 ,\p_0_out_inferred__46/i__carry__3_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[5]_1 [19:16]),
        .O({\p_0_out_inferred__46/i__carry__3_n_4 ,\p_0_out_inferred__46/i__carry__3_n_5 ,\p_0_out_inferred__46/i__carry__3_n_6 ,\p_0_out_inferred__46/i__carry__3_n_7 }),
        .S({i__carry__3_i_1__7_n_0,i__carry__3_i_2__7_n_0,i__carry__3_i_3__6_n_0,i__carry__3_i_4__6_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__46/i__carry__4 
       (.CI(\p_0_out_inferred__46/i__carry__3_n_0 ),
        .CO({\p_0_out_inferred__46/i__carry__4_n_0 ,\p_0_out_inferred__46/i__carry__4_n_1 ,\p_0_out_inferred__46/i__carry__4_n_2 ,\p_0_out_inferred__46/i__carry__4_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[5]_1 [23:20]),
        .O({\p_0_out_inferred__46/i__carry__4_n_4 ,\p_0_out_inferred__46/i__carry__4_n_5 ,\p_0_out_inferred__46/i__carry__4_n_6 ,\p_0_out_inferred__46/i__carry__4_n_7 }),
        .S({i__carry__4_i_1__6_n_0,i__carry__4_i_2__5_n_0,i__carry__4_i_3__6_n_0,i__carry__4_i_4__6_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__46/i__carry__5 
       (.CI(\p_0_out_inferred__46/i__carry__4_n_0 ),
        .CO({\p_0_out_inferred__46/i__carry__5_n_0 ,\p_0_out_inferred__46/i__carry__5_n_1 ,\p_0_out_inferred__46/i__carry__5_n_2 ,\p_0_out_inferred__46/i__carry__5_n_3 }),
        .CYINIT(1'b0),
        .DI({i__carry__5_i_1__3_n_0,\samples_reg[4]_2 [26],\sum_reg[5]_1 [25:24]}),
        .O({\p_0_out_inferred__46/i__carry__5_n_4 ,\p_0_out_inferred__46/i__carry__5_n_5 ,\p_0_out_inferred__46/i__carry__5_n_6 ,\p_0_out_inferred__46/i__carry__5_n_7 }),
        .S({i__carry__5_i_2__4_n_0,i__carry__5_i_3__3_n_0,i__carry__5_i_4__4_n_0,i__carry__5_i_5__1_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__46/i__carry__6 
       (.CI(\p_0_out_inferred__46/i__carry__5_n_0 ),
        .CO({\NLW_p_0_out_inferred__46/i__carry__6_CO_UNCONNECTED [3],\p_0_out_inferred__46/i__carry__6_n_1 ,\p_0_out_inferred__46/i__carry__6_n_2 ,\p_0_out_inferred__46/i__carry__6_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,\sum_reg[5]_1 [29:27]}),
        .O({\p_0_out_inferred__46/i__carry__6_n_4 ,\p_0_out_inferred__46/i__carry__6_n_5 ,\p_0_out_inferred__46/i__carry__6_n_6 ,\p_0_out_inferred__46/i__carry__6_n_7 }),
        .S({i__carry__6_i_1__4_n_0,i__carry__6_i_2__3_n_0,i__carry__6_i_3__3_n_0,i__carry__6_i_4__3_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__48/i__carry 
       (.CI(1'b0),
        .CO({\p_0_out_inferred__48/i__carry_n_0 ,\p_0_out_inferred__48/i__carry_n_1 ,\p_0_out_inferred__48/i__carry_n_2 ,\p_0_out_inferred__48/i__carry_n_3 }),
        .CYINIT(1'b0),
        .DI(\samples_reg[2]_9 [3:0]),
        .O({\p_0_out_inferred__48/i__carry_n_4 ,\p_0_out_inferred__48/i__carry_n_5 ,\NLW_p_0_out_inferred__48/i__carry_O_UNCONNECTED [1:0]}),
        .S({i__carry_i_1__4_n_0,i__carry_i_2__4_n_0,i__carry_i_3__5_n_0,i__carry_i_4__4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__48/i__carry__0 
       (.CI(\p_0_out_inferred__48/i__carry_n_0 ),
        .CO({\p_0_out_inferred__48/i__carry__0_n_0 ,\p_0_out_inferred__48/i__carry__0_n_1 ,\p_0_out_inferred__48/i__carry__0_n_2 ,\p_0_out_inferred__48/i__carry__0_n_3 }),
        .CYINIT(1'b0),
        .DI(\samples_reg[2]_9 [7:4]),
        .O({\p_0_out_inferred__48/i__carry__0_n_4 ,\p_0_out_inferred__48/i__carry__0_n_5 ,\p_0_out_inferred__48/i__carry__0_n_6 ,\p_0_out_inferred__48/i__carry__0_n_7 }),
        .S({i__carry__0_i_1__4_n_0,i__carry__0_i_2__4_n_0,i__carry__0_i_3__4_n_0,i__carry__0_i_4__4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__48/i__carry__1 
       (.CI(\p_0_out_inferred__48/i__carry__0_n_0 ),
        .CO({\p_0_out_inferred__48/i__carry__1_n_0 ,\p_0_out_inferred__48/i__carry__1_n_1 ,\p_0_out_inferred__48/i__carry__1_n_2 ,\p_0_out_inferred__48/i__carry__1_n_3 }),
        .CYINIT(1'b0),
        .DI(\samples_reg[2]_9 [11:8]),
        .O({\p_0_out_inferred__48/i__carry__1_n_4 ,\p_0_out_inferred__48/i__carry__1_n_5 ,\p_0_out_inferred__48/i__carry__1_n_6 ,\p_0_out_inferred__48/i__carry__1_n_7 }),
        .S({i__carry__1_i_1__4_n_0,i__carry__1_i_2__4_n_0,i__carry__1_i_3__4_n_0,i__carry__1_i_4__4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__48/i__carry__2 
       (.CI(\p_0_out_inferred__48/i__carry__1_n_0 ),
        .CO({\p_0_out_inferred__48/i__carry__2_n_0 ,\p_0_out_inferred__48/i__carry__2_n_1 ,\p_0_out_inferred__48/i__carry__2_n_2 ,\p_0_out_inferred__48/i__carry__2_n_3 }),
        .CYINIT(1'b0),
        .DI(\samples_reg[2]_9 [15:12]),
        .O({\p_0_out_inferred__48/i__carry__2_n_4 ,\p_0_out_inferred__48/i__carry__2_n_5 ,\p_0_out_inferred__48/i__carry__2_n_6 ,\p_0_out_inferred__48/i__carry__2_n_7 }),
        .S({i__carry__2_i_1__5_n_0,i__carry__2_i_2__4_n_0,i__carry__2_i_3__4_n_0,i__carry__2_i_4__4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__48/i__carry__3 
       (.CI(\p_0_out_inferred__48/i__carry__2_n_0 ),
        .CO({\p_0_out_inferred__48/i__carry__3_n_0 ,\p_0_out_inferred__48/i__carry__3_n_1 ,\p_0_out_inferred__48/i__carry__3_n_2 ,\p_0_out_inferred__48/i__carry__3_n_3 }),
        .CYINIT(1'b0),
        .DI(\samples_reg[2]_9 [19:16]),
        .O({\p_0_out_inferred__48/i__carry__3_n_4 ,\p_0_out_inferred__48/i__carry__3_n_5 ,\p_0_out_inferred__48/i__carry__3_n_6 ,\p_0_out_inferred__48/i__carry__3_n_7 }),
        .S({i__carry__3_i_1__5_n_0,i__carry__3_i_2__5_n_0,i__carry__3_i_3__4_n_0,i__carry__3_i_4__4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__48/i__carry__4 
       (.CI(\p_0_out_inferred__48/i__carry__3_n_0 ),
        .CO({\p_0_out_inferred__48/i__carry__4_n_0 ,\p_0_out_inferred__48/i__carry__4_n_1 ,\p_0_out_inferred__48/i__carry__4_n_2 ,\p_0_out_inferred__48/i__carry__4_n_3 }),
        .CYINIT(1'b0),
        .DI(\samples_reg[2]_9 [23:20]),
        .O({\p_0_out_inferred__48/i__carry__4_n_4 ,\p_0_out_inferred__48/i__carry__4_n_5 ,\p_0_out_inferred__48/i__carry__4_n_6 ,\p_0_out_inferred__48/i__carry__4_n_7 }),
        .S({i__carry__4_i_1__3_n_0,i__carry__4_i_2__3_n_0,i__carry__4_i_3__4_n_0,i__carry__4_i_4__4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__48/i__carry__5 
       (.CI(\p_0_out_inferred__48/i__carry__4_n_0 ),
        .CO({\p_0_out_inferred__48/i__carry__5_n_0 ,\p_0_out_inferred__48/i__carry__5_n_1 ,\p_0_out_inferred__48/i__carry__5_n_2 ,\p_0_out_inferred__48/i__carry__5_n_3 }),
        .CYINIT(1'b0),
        .DI({\sum_reg[3]_21 [26:25],i__carry__5_i_1__2_n_0,\samples_reg[2]_9 [24]}),
        .O({\p_0_out_inferred__48/i__carry__5_n_4 ,\p_0_out_inferred__48/i__carry__5_n_5 ,\p_0_out_inferred__48/i__carry__5_n_6 ,\p_0_out_inferred__48/i__carry__5_n_7 }),
        .S({i__carry__5_i_2__3_n_0,i__carry__5_i_3__4_n_0,i__carry__5_i_4__5_n_0,i__carry__5_i_5_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \p_0_out_inferred__48/i__carry__6 
       (.CI(\p_0_out_inferred__48/i__carry__5_n_0 ),
        .CO({\NLW_p_0_out_inferred__48/i__carry__6_CO_UNCONNECTED [3],\p_0_out_inferred__48/i__carry__6_n_1 ,\p_0_out_inferred__48/i__carry__6_n_2 ,\p_0_out_inferred__48/i__carry__6_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,\sum_reg[3]_21 [29:27]}),
        .O({\p_0_out_inferred__48/i__carry__6_n_4 ,\p_0_out_inferred__48/i__carry__6_n_5 ,\p_0_out_inferred__48/i__carry__6_n_6 ,\p_0_out_inferred__48/i__carry__6_n_7 }),
        .S({i__carry__6_i_1__1_n_0,i__carry__6_i_2__1_n_0,i__carry__6_i_3__2_n_0,i__carry__6_i_4__1_n_0}));
  CARRY4 p_179_out__12_carry
       (.CI(1'b0),
        .CO({p_179_out__12_carry_n_0,p_179_out__12_carry_n_1,p_179_out__12_carry_n_2,p_179_out__12_carry_n_3}),
        .CYINIT(1'b0),
        .DI({data_in[1:0],1'b0,1'b1}),
        .O({p_179_out__12_carry_n_4,p_179_out__12_carry_n_5,p_179_out__12_carry_n_6,NLW_p_179_out__12_carry_O_UNCONNECTED[0]}),
        .S({p_179_out__12_carry_i_1_n_0,p_179_out__12_carry_i_2_n_0,p_179_out__12_carry_i_3_n_0,data_in[0]}));
  CARRY4 p_179_out__12_carry__0
       (.CI(p_179_out__12_carry_n_0),
        .CO({p_179_out__12_carry__0_n_0,p_179_out__12_carry__0_n_1,p_179_out__12_carry__0_n_2,p_179_out__12_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(data_in[5:2]),
        .O({p_179_out__12_carry__0_n_4,p_179_out__12_carry__0_n_5,p_179_out__12_carry__0_n_6,p_179_out__12_carry__0_n_7}),
        .S({p_179_out__12_carry__0_i_1_n_0,p_179_out__12_carry__0_i_2_n_0,p_179_out__12_carry__0_i_3_n_0,p_179_out__12_carry__0_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    p_179_out__12_carry__0_i_1
       (.I0(data_in[5]),
        .I1(data_in[7]),
        .O(p_179_out__12_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_179_out__12_carry__0_i_2
       (.I0(data_in[4]),
        .I1(data_in[6]),
        .O(p_179_out__12_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_179_out__12_carry__0_i_3
       (.I0(data_in[3]),
        .I1(data_in[5]),
        .O(p_179_out__12_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_179_out__12_carry__0_i_4
       (.I0(data_in[2]),
        .I1(data_in[4]),
        .O(p_179_out__12_carry__0_i_4_n_0));
  CARRY4 p_179_out__12_carry__1
       (.CI(p_179_out__12_carry__0_n_0),
        .CO({p_179_out__12_carry__1_n_0,p_179_out__12_carry__1_n_1,p_179_out__12_carry__1_n_2,p_179_out__12_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(data_in[9:6]),
        .O({p_179_out__12_carry__1_n_4,p_179_out__12_carry__1_n_5,p_179_out__12_carry__1_n_6,p_179_out__12_carry__1_n_7}),
        .S({p_179_out__12_carry__1_i_1_n_0,p_179_out__12_carry__1_i_2_n_0,p_179_out__12_carry__1_i_3_n_0,p_179_out__12_carry__1_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    p_179_out__12_carry__1_i_1
       (.I0(data_in[9]),
        .I1(data_in[11]),
        .O(p_179_out__12_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_179_out__12_carry__1_i_2
       (.I0(data_in[8]),
        .I1(data_in[10]),
        .O(p_179_out__12_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_179_out__12_carry__1_i_3
       (.I0(data_in[7]),
        .I1(data_in[9]),
        .O(p_179_out__12_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_179_out__12_carry__1_i_4
       (.I0(data_in[6]),
        .I1(data_in[8]),
        .O(p_179_out__12_carry__1_i_4_n_0));
  CARRY4 p_179_out__12_carry__2
       (.CI(p_179_out__12_carry__1_n_0),
        .CO({p_179_out__12_carry__2_n_0,p_179_out__12_carry__2_n_1,p_179_out__12_carry__2_n_2,p_179_out__12_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({p_179_out__12_carry__2_i_1_n_0,data_in[14],data_in[11:10]}),
        .O({p_179_out__12_carry__2_n_4,p_179_out__12_carry__2_n_5,p_179_out__12_carry__2_n_6,p_179_out__12_carry__2_n_7}),
        .S({p_179_out__12_carry__2_i_2_n_0,p_179_out__12_carry__2_i_3_n_0,p_179_out__12_carry__2_i_4_n_0,p_179_out__12_carry__2_i_5_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    p_179_out__12_carry__2_i_1
       (.I0(data_in[14]),
        .O(p_179_out__12_carry__2_i_1_n_0));
  LUT3 #(
    .INIT(8'h69)) 
    p_179_out__12_carry__2_i_2
       (.I0(data_in[14]),
        .I1(data_in[15]),
        .I2(data_in[13]),
        .O(p_179_out__12_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_179_out__12_carry__2_i_3
       (.I0(data_in[14]),
        .I1(data_in[12]),
        .O(p_179_out__12_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_179_out__12_carry__2_i_4
       (.I0(data_in[11]),
        .I1(data_in[13]),
        .O(p_179_out__12_carry__2_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_179_out__12_carry__2_i_5
       (.I0(data_in[10]),
        .I1(data_in[12]),
        .O(p_179_out__12_carry__2_i_5_n_0));
  CARRY4 p_179_out__12_carry__3
       (.CI(p_179_out__12_carry__2_n_0),
        .CO({p_179_out__12_carry__3_n_0,NLW_p_179_out__12_carry__3_CO_UNCONNECTED[2],p_179_out__12_carry__3_n_2,p_179_out__12_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,p_179_out__12_carry__3_i_1_n_0,data_in[14],p_179_out__12_carry__3_i_2_n_0}),
        .O({NLW_p_179_out__12_carry__3_O_UNCONNECTED[3],p_179_out__12_carry__3_n_5,p_179_out__12_carry__3_n_6,p_179_out__12_carry__3_n_7}),
        .S({1'b1,data_in[15],p_179_out__12_carry__3_i_3_n_0,p_179_out__12_carry__3_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    p_179_out__12_carry__3_i_1
       (.I0(data_in[15]),
        .O(p_179_out__12_carry__3_i_1_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p_179_out__12_carry__3_i_2
       (.I0(data_in[13]),
        .I1(data_in[15]),
        .O(p_179_out__12_carry__3_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_179_out__12_carry__3_i_3
       (.I0(data_in[14]),
        .I1(data_in[15]),
        .O(p_179_out__12_carry__3_i_3_n_0));
  LUT3 #(
    .INIT(8'h87)) 
    p_179_out__12_carry__3_i_4
       (.I0(data_in[15]),
        .I1(data_in[13]),
        .I2(data_in[14]),
        .O(p_179_out__12_carry__3_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_179_out__12_carry_i_1
       (.I0(data_in[1]),
        .I1(data_in[3]),
        .O(p_179_out__12_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_179_out__12_carry_i_2
       (.I0(data_in[0]),
        .I1(data_in[2]),
        .O(p_179_out__12_carry_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_179_out__12_carry_i_3
       (.I0(data_in[1]),
        .O(p_179_out__12_carry_i_3_n_0));
  CARRY4 p_179_out__51_carry
       (.CI(1'b0),
        .CO({p_179_out__51_carry_n_0,NLW_p_179_out__51_carry_CO_UNCONNECTED[2],p_179_out__51_carry_n_2,p_179_out__51_carry_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,data_in[14],1'b0}),
        .O({NLW_p_179_out__51_carry_O_UNCONNECTED[3],p_179_out__51_carry_n_5,p_179_out__51_carry_n_6,NLW_p_179_out__51_carry_O_UNCONNECTED[0]}),
        .S({1'b1,p_179_out__51_carry_i_1_n_0,p_179_out__51_carry_i_2_n_0,data_in[13]}));
  LUT1 #(
    .INIT(2'h1)) 
    p_179_out__51_carry_i_1
       (.I0(data_in[15]),
        .O(p_179_out__51_carry_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_179_out__51_carry_i_2
       (.I0(data_in[14]),
        .O(p_179_out__51_carry_i_2_n_0));
  CARRY4 p_179_out__60_carry
       (.CI(1'b0),
        .CO({p_179_out__60_carry_n_0,p_179_out__60_carry_n_1,p_179_out__60_carry_n_2,p_179_out__60_carry_n_3}),
        .CYINIT(1'b0),
        .DI({p_179_out__60_carry_i_1_n_0,p_179_out__60_carry_i_2_n_0,p_179_out__60_carry_i_3_n_0,1'b0}),
        .O({p_179_out__60_carry_n_4,p_179_out__60_carry_n_5,p_179_out__60_carry_n_6,p_179_out__60_carry_n_7}),
        .S({p_179_out__60_carry_i_4_n_0,p_179_out__60_carry_i_5_n_0,p_179_out__60_carry_i_6_n_0,p_179_out__60_carry_i_7_n_0}));
  CARRY4 p_179_out__60_carry__0
       (.CI(p_179_out__60_carry_n_0),
        .CO({p_179_out__60_carry__0_n_0,p_179_out__60_carry__0_n_1,p_179_out__60_carry__0_n_2,p_179_out__60_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({p_179_out__60_carry__0_i_1_n_0,p_179_out__60_carry__0_i_2_n_0,p_179_out__60_carry__0_i_3_n_0,p_179_out__60_carry__0_i_4_n_0}),
        .O({p_179_out__60_carry__0_n_4,p_179_out__60_carry__0_n_5,p_179_out__60_carry__0_n_6,p_179_out__60_carry__0_n_7}),
        .S({p_179_out__60_carry__0_i_5_n_0,p_179_out__60_carry__0_i_6_n_0,p_179_out__60_carry__0_i_7_n_0,p_179_out__60_carry__0_i_8_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    p_179_out__60_carry__0_i_1
       (.I0(data_in[7]),
        .O(p_179_out__60_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    p_179_out__60_carry__0_i_2
       (.I0(data_in[5]),
        .I1(p_179_out_carry_n_0),
        .O(p_179_out__60_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    p_179_out__60_carry__0_i_3
       (.I0(p_179_out_carry_n_5),
        .I1(data_in[4]),
        .O(p_179_out__60_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'hB)) 
    p_179_out__60_carry__0_i_4
       (.I0(p_179_out_carry_n_6),
        .I1(data_in[3]),
        .O(p_179_out__60_carry__0_i_4_n_0));
  LUT3 #(
    .INIT(8'h4B)) 
    p_179_out__60_carry__0_i_5
       (.I0(data_in[6]),
        .I1(p_179_out_carry_n_0),
        .I2(data_in[7]),
        .O(p_179_out__60_carry__0_i_5_n_0));
  LUT3 #(
    .INIT(8'hC6)) 
    p_179_out__60_carry__0_i_6
       (.I0(data_in[5]),
        .I1(data_in[6]),
        .I2(p_179_out_carry_n_0),
        .O(p_179_out__60_carry__0_i_6_n_0));
  LUT4 #(
    .INIT(16'h4BB4)) 
    p_179_out__60_carry__0_i_7
       (.I0(data_in[4]),
        .I1(p_179_out_carry_n_5),
        .I2(p_179_out_carry_n_0),
        .I3(data_in[5]),
        .O(p_179_out__60_carry__0_i_7_n_0));
  LUT4 #(
    .INIT(16'h2DD2)) 
    p_179_out__60_carry__0_i_8
       (.I0(data_in[3]),
        .I1(p_179_out_carry_n_6),
        .I2(p_179_out_carry_n_5),
        .I3(data_in[4]),
        .O(p_179_out__60_carry__0_i_8_n_0));
  CARRY4 p_179_out__60_carry__1
       (.CI(p_179_out__60_carry__0_n_0),
        .CO({p_179_out__60_carry__1_n_0,p_179_out__60_carry__1_n_1,p_179_out__60_carry__1_n_2,p_179_out__60_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({p_179_out__60_carry__1_n_4,p_179_out__60_carry__1_n_5,p_179_out__60_carry__1_n_6,p_179_out__60_carry__1_n_7}),
        .S({p_179_out__60_carry__1_i_1_n_0,p_179_out__60_carry__1_i_2_n_0,p_179_out__60_carry__1_i_3_n_0,p_179_out__60_carry__1_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    p_179_out__60_carry__1_i_1
       (.I0(data_in[11]),
        .O(p_179_out__60_carry__1_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_179_out__60_carry__1_i_2
       (.I0(data_in[10]),
        .O(p_179_out__60_carry__1_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_179_out__60_carry__1_i_3
       (.I0(data_in[9]),
        .O(p_179_out__60_carry__1_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_179_out__60_carry__1_i_4
       (.I0(data_in[8]),
        .O(p_179_out__60_carry__1_i_4_n_0));
  CARRY4 p_179_out__60_carry__2
       (.CI(p_179_out__60_carry__1_n_0),
        .CO({p_179_out__60_carry__2_n_0,p_179_out__60_carry__2_n_1,p_179_out__60_carry__2_n_2,p_179_out__60_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({p_179_out__60_carry__2_n_4,p_179_out__60_carry__2_n_5,p_179_out__60_carry__2_n_6,p_179_out__60_carry__2_n_7}),
        .S({data_in[15],p_179_out__60_carry__2_i_1_n_0,p_179_out__60_carry__2_i_2_n_0,p_179_out__60_carry__2_i_3_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    p_179_out__60_carry__2_i_1
       (.I0(data_in[14]),
        .O(p_179_out__60_carry__2_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_179_out__60_carry__2_i_2
       (.I0(data_in[13]),
        .O(p_179_out__60_carry__2_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_179_out__60_carry__2_i_3
       (.I0(data_in[12]),
        .O(p_179_out__60_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_179_out__60_carry_i_1
       (.I0(data_in[3]),
        .I1(p_179_out_carry_n_6),
        .O(p_179_out__60_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    p_179_out__60_carry_i_2
       (.I0(data_in[12]),
        .I1(data_in[1]),
        .O(p_179_out__60_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'hB)) 
    p_179_out__60_carry_i_3
       (.I0(data_in[11]),
        .I1(data_in[0]),
        .O(p_179_out__60_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'h6966)) 
    p_179_out__60_carry_i_4
       (.I0(p_179_out_carry_n_6),
        .I1(data_in[3]),
        .I2(data_in[2]),
        .I3(data_in[13]),
        .O(p_179_out__60_carry_i_4_n_0));
  LUT4 #(
    .INIT(16'hB44B)) 
    p_179_out__60_carry_i_5
       (.I0(data_in[1]),
        .I1(data_in[12]),
        .I2(data_in[13]),
        .I3(data_in[2]),
        .O(p_179_out__60_carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h2DD2)) 
    p_179_out__60_carry_i_6
       (.I0(data_in[0]),
        .I1(data_in[11]),
        .I2(data_in[1]),
        .I3(data_in[12]),
        .O(p_179_out__60_carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_179_out__60_carry_i_7
       (.I0(data_in[0]),
        .I1(data_in[11]),
        .O(p_179_out__60_carry_i_7_n_0));
  CARRY4 p_179_out__6_carry
       (.CI(1'b0),
        .CO({p_179_out__6_carry_n_0,NLW_p_179_out__6_carry_CO_UNCONNECTED[2],p_179_out__6_carry_n_2,p_179_out__6_carry_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,data_in[14],1'b0}),
        .O({NLW_p_179_out__6_carry_O_UNCONNECTED[3],p_179_out__6_carry_n_5,p_179_out__6_carry_n_6,NLW_p_179_out__6_carry_O_UNCONNECTED[0]}),
        .S({1'b1,p_179_out__6_carry_i_1_n_0,p_179_out__6_carry_i_2_n_0,data_in[13]}));
  LUT1 #(
    .INIT(2'h1)) 
    p_179_out__6_carry_i_1
       (.I0(data_in[15]),
        .O(p_179_out__6_carry_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_179_out__6_carry_i_2
       (.I0(data_in[14]),
        .O(p_179_out__6_carry_i_2_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 p_179_out__99_carry
       (.CI(1'b0),
        .CO({p_179_out__99_carry_n_0,p_179_out__99_carry_n_1,p_179_out__99_carry_n_2,p_179_out__99_carry_n_3}),
        .CYINIT(1'b0),
        .DI({p_179_out__99_carry_i_1_n_0,p_179_out__99_carry_i_2_n_0,p_179_out__99_carry_i_3_n_0,p_179_out__99_carry_i_4_n_0}),
        .O(p_179_out[8:5]),
        .S({p_179_out__99_carry_i_5_n_0,p_179_out__99_carry_i_6_n_0,p_179_out__99_carry_i_7_n_0,p_179_out__99_carry_i_8_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 p_179_out__99_carry__0
       (.CI(p_179_out__99_carry_n_0),
        .CO({p_179_out__99_carry__0_n_0,p_179_out__99_carry__0_n_1,p_179_out__99_carry__0_n_2,p_179_out__99_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({p_179_out__99_carry__0_i_1_n_0,p_179_out__99_carry__0_i_2_n_0,p_179_out__99_carry__0_i_3_n_0,p_179_out__99_carry__0_i_4_n_0}),
        .O(p_179_out[12:9]),
        .S({p_179_out__99_carry__0_i_5_n_0,p_179_out__99_carry__0_i_6_n_0,p_179_out__99_carry__0_i_7_n_0,p_179_out__99_carry__0_i_8_n_0}));
  LUT5 #(
    .INIT(32'hD44D4DD4)) 
    p_179_out__99_carry__0_i_1
       (.I0(p_179_out__99_carry__0_i_9_n_0),
        .I1(data_in[7]),
        .I2(p_179_out__12_carry__0_n_7),
        .I3(data_in[10]),
        .I4(data_in[1]),
        .O(p_179_out__99_carry__0_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'h96)) 
    p_179_out__99_carry__0_i_10
       (.I0(p_179_out__12_carry__0_n_6),
        .I1(p_179_out__60_carry_n_7),
        .I2(data_in[2]),
        .O(p_179_out__99_carry__0_i_10_n_0));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'h96)) 
    p_179_out__99_carry__0_i_11
       (.I0(data_in[0]),
        .I1(p_179_out__12_carry_n_4),
        .I2(data_in[9]),
        .O(p_179_out__99_carry__0_i_11_n_0));
  LUT6 #(
    .INIT(64'hEBBE822882288228)) 
    p_179_out__99_carry__0_i_2
       (.I0(data_in[6]),
        .I1(data_in[9]),
        .I2(p_179_out__12_carry_n_4),
        .I3(data_in[0]),
        .I4(data_in[8]),
        .I5(p_179_out__12_carry_n_5),
        .O(p_179_out__99_carry__0_i_2_n_0));
  LUT5 #(
    .INIT(32'hBE282828)) 
    p_179_out__99_carry__0_i_3
       (.I0(data_in[5]),
        .I1(p_179_out__12_carry_n_5),
        .I2(data_in[8]),
        .I3(data_in[7]),
        .I4(p_179_out__12_carry_n_6),
        .O(p_179_out__99_carry__0_i_3_n_0));
  LUT5 #(
    .INIT(32'hBE282828)) 
    p_179_out__99_carry__0_i_4
       (.I0(data_in[4]),
        .I1(p_179_out__12_carry_n_6),
        .I2(data_in[7]),
        .I3(data_in[6]),
        .I4(data_in[0]),
        .O(p_179_out__99_carry__0_i_4_n_0));
  LUT6 #(
    .INIT(64'h566AA995A995566A)) 
    p_179_out__99_carry__0_i_5
       (.I0(p_179_out__99_carry__0_i_1_n_0),
        .I1(p_179_out__12_carry__0_n_7),
        .I2(data_in[10]),
        .I3(data_in[1]),
        .I4(data_in[8]),
        .I5(p_179_out__99_carry__0_i_10_n_0),
        .O(p_179_out__99_carry__0_i_5_n_0));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    p_179_out__99_carry__0_i_6
       (.I0(p_179_out__99_carry__0_i_2_n_0),
        .I1(data_in[7]),
        .I2(data_in[1]),
        .I3(data_in[10]),
        .I4(p_179_out__12_carry__0_n_7),
        .I5(p_179_out__99_carry__0_i_9_n_0),
        .O(p_179_out__99_carry__0_i_6_n_0));
  LUT5 #(
    .INIT(32'h69969696)) 
    p_179_out__99_carry__0_i_7
       (.I0(p_179_out__99_carry__0_i_3_n_0),
        .I1(data_in[6]),
        .I2(p_179_out__99_carry__0_i_11_n_0),
        .I3(data_in[8]),
        .I4(p_179_out__12_carry_n_5),
        .O(p_179_out__99_carry__0_i_7_n_0));
  LUT6 #(
    .INIT(64'h9669699669966996)) 
    p_179_out__99_carry__0_i_8
       (.I0(p_179_out__99_carry__0_i_4_n_0),
        .I1(data_in[5]),
        .I2(p_179_out__12_carry_n_5),
        .I3(data_in[8]),
        .I4(data_in[7]),
        .I5(p_179_out__12_carry_n_6),
        .O(p_179_out__99_carry__0_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'h17)) 
    p_179_out__99_carry__0_i_9
       (.I0(data_in[9]),
        .I1(p_179_out__12_carry_n_4),
        .I2(data_in[0]),
        .O(p_179_out__99_carry__0_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 p_179_out__99_carry__1
       (.CI(p_179_out__99_carry__0_n_0),
        .CO({p_179_out__99_carry__1_n_0,p_179_out__99_carry__1_n_1,p_179_out__99_carry__1_n_2,p_179_out__99_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({p_179_out__99_carry__1_i_1_n_0,p_179_out__99_carry__1_i_2_n_0,p_179_out__99_carry__1_i_3_n_0,p_179_out__99_carry__1_i_4_n_0}),
        .O(p_179_out[16:13]),
        .S({p_179_out__99_carry__1_i_5_n_0,p_179_out__99_carry__1_i_6_n_0,p_179_out__99_carry__1_i_7_n_0,p_179_out__99_carry__1_i_8_n_0}));
  LUT5 #(
    .INIT(32'hEEE8E888)) 
    p_179_out__99_carry__1_i_1
       (.I0(p_179_out__99_carry__1_i_9_n_0),
        .I1(data_in[11]),
        .I2(p_179_out__60_carry_n_5),
        .I3(p_179_out__12_carry__0_n_4),
        .I4(data_in[4]),
        .O(p_179_out__99_carry__1_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h96)) 
    p_179_out__99_carry__1_i_10
       (.I0(p_179_out__12_carry__0_n_4),
        .I1(p_179_out__60_carry_n_5),
        .I2(data_in[4]),
        .O(p_179_out__99_carry__1_i_10_n_0));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'h96)) 
    p_179_out__99_carry__1_i_11
       (.I0(p_179_out__12_carry__0_n_5),
        .I1(p_179_out__60_carry_n_6),
        .I2(data_in[3]),
        .O(p_179_out__99_carry__1_i_11_n_0));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'h96)) 
    p_179_out__99_carry__1_i_12
       (.I0(p_179_out__12_carry__1_n_6),
        .I1(p_179_out__60_carry__0_n_7),
        .I2(data_in[6]),
        .O(p_179_out__99_carry__1_i_12_n_0));
  LUT5 #(
    .INIT(32'hEEE8E888)) 
    p_179_out__99_carry__1_i_2
       (.I0(p_179_out__99_carry__1_i_10_n_0),
        .I1(data_in[10]),
        .I2(p_179_out__60_carry_n_6),
        .I3(p_179_out__12_carry__0_n_5),
        .I4(data_in[3]),
        .O(p_179_out__99_carry__1_i_2_n_0));
  LUT5 #(
    .INIT(32'hEEE8E888)) 
    p_179_out__99_carry__1_i_3
       (.I0(p_179_out__99_carry__1_i_11_n_0),
        .I1(data_in[9]),
        .I2(p_179_out__60_carry_n_7),
        .I3(p_179_out__12_carry__0_n_6),
        .I4(data_in[2]),
        .O(p_179_out__99_carry__1_i_3_n_0));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    p_179_out__99_carry__1_i_4
       (.I0(p_179_out__12_carry__0_n_7),
        .I1(data_in[10]),
        .I2(data_in[1]),
        .I3(data_in[8]),
        .I4(p_179_out__99_carry__0_i_10_n_0),
        .O(p_179_out__99_carry__1_i_4_n_0));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    p_179_out__99_carry__1_i_5
       (.I0(p_179_out__99_carry__1_i_1_n_0),
        .I1(data_in[12]),
        .I2(p_179_out__99_carry__1_i_12_n_0),
        .I3(p_179_out__60_carry_n_4),
        .I4(p_179_out__12_carry__1_n_7),
        .I5(data_in[5]),
        .O(p_179_out__99_carry__1_i_5_n_0));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    p_179_out__99_carry__1_i_6
       (.I0(p_179_out__99_carry__1_i_2_n_0),
        .I1(data_in[11]),
        .I2(p_179_out__99_carry__1_i_9_n_0),
        .I3(p_179_out__60_carry_n_5),
        .I4(p_179_out__12_carry__0_n_4),
        .I5(data_in[4]),
        .O(p_179_out__99_carry__1_i_6_n_0));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    p_179_out__99_carry__1_i_7
       (.I0(p_179_out__99_carry__1_i_3_n_0),
        .I1(data_in[10]),
        .I2(p_179_out__99_carry__1_i_10_n_0),
        .I3(p_179_out__60_carry_n_6),
        .I4(p_179_out__12_carry__0_n_5),
        .I5(data_in[3]),
        .O(p_179_out__99_carry__1_i_7_n_0));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    p_179_out__99_carry__1_i_8
       (.I0(p_179_out__99_carry__1_i_4_n_0),
        .I1(data_in[9]),
        .I2(p_179_out__99_carry__1_i_11_n_0),
        .I3(p_179_out__60_carry_n_7),
        .I4(p_179_out__12_carry__0_n_6),
        .I5(data_in[2]),
        .O(p_179_out__99_carry__1_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'h96)) 
    p_179_out__99_carry__1_i_9
       (.I0(p_179_out__12_carry__1_n_7),
        .I1(p_179_out__60_carry_n_4),
        .I2(data_in[5]),
        .O(p_179_out__99_carry__1_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 p_179_out__99_carry__2
       (.CI(p_179_out__99_carry__1_n_0),
        .CO({p_179_out__99_carry__2_n_0,p_179_out__99_carry__2_n_1,p_179_out__99_carry__2_n_2,p_179_out__99_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({p_179_out__99_carry__2_i_1_n_0,p_179_out__99_carry__2_i_2_n_0,p_179_out__99_carry__2_i_3_n_0,p_179_out__99_carry__2_i_4_n_0}),
        .O(p_179_out[20:17]),
        .S({p_179_out__99_carry__2_i_5_n_0,p_179_out__99_carry__2_i_6_n_0,p_179_out__99_carry__2_i_7_n_0,p_179_out__99_carry__2_i_8_n_0}));
  LUT5 #(
    .INIT(32'hEEE8E888)) 
    p_179_out__99_carry__2_i_1
       (.I0(p_179_out__6_carry_n_5),
        .I1(p_179_out__99_carry__2_i_9_n_0),
        .I2(p_179_out__60_carry__0_n_5),
        .I3(data_in[8]),
        .I4(p_179_out__12_carry__1_n_4),
        .O(p_179_out__99_carry__2_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'h96)) 
    p_179_out__99_carry__2_i_10
       (.I0(p_179_out__12_carry__1_n_4),
        .I1(p_179_out__60_carry__0_n_5),
        .I2(data_in[8]),
        .O(p_179_out__99_carry__2_i_10_n_0));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'h96)) 
    p_179_out__99_carry__2_i_11
       (.I0(p_179_out__12_carry__1_n_5),
        .I1(p_179_out__60_carry__0_n_6),
        .I2(data_in[7]),
        .O(p_179_out__99_carry__2_i_11_n_0));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'h96)) 
    p_179_out__99_carry__2_i_12
       (.I0(p_179_out__12_carry__2_n_6),
        .I1(p_179_out__60_carry__1_n_7),
        .I2(data_in[10]),
        .O(p_179_out__99_carry__2_i_12_n_0));
  LUT5 #(
    .INIT(32'hEEE8E888)) 
    p_179_out__99_carry__2_i_2
       (.I0(p_179_out__6_carry_n_6),
        .I1(p_179_out__99_carry__2_i_10_n_0),
        .I2(p_179_out__60_carry__0_n_6),
        .I3(data_in[7]),
        .I4(p_179_out__12_carry__1_n_5),
        .O(p_179_out__99_carry__2_i_2_n_0));
  LUT5 #(
    .INIT(32'hEEE8E888)) 
    p_179_out__99_carry__2_i_3
       (.I0(data_in[13]),
        .I1(p_179_out__99_carry__2_i_11_n_0),
        .I2(p_179_out__60_carry__0_n_7),
        .I3(data_in[6]),
        .I4(p_179_out__12_carry__1_n_6),
        .O(p_179_out__99_carry__2_i_3_n_0));
  LUT5 #(
    .INIT(32'hEEE8E888)) 
    p_179_out__99_carry__2_i_4
       (.I0(p_179_out__99_carry__1_i_12_n_0),
        .I1(data_in[12]),
        .I2(p_179_out__60_carry_n_4),
        .I3(p_179_out__12_carry__1_n_7),
        .I4(data_in[5]),
        .O(p_179_out__99_carry__2_i_4_n_0));
  LUT6 #(
    .INIT(64'h9696966996696969)) 
    p_179_out__99_carry__2_i_5
       (.I0(p_179_out__99_carry__2_i_1_n_0),
        .I1(p_179_out__6_carry_n_0),
        .I2(p_179_out__99_carry__2_i_12_n_0),
        .I3(p_179_out__60_carry__0_n_4),
        .I4(p_179_out__12_carry__2_n_7),
        .I5(data_in[9]),
        .O(p_179_out__99_carry__2_i_5_n_0));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    p_179_out__99_carry__2_i_6
       (.I0(p_179_out__99_carry__2_i_2_n_0),
        .I1(p_179_out__6_carry_n_5),
        .I2(p_179_out__99_carry__2_i_9_n_0),
        .I3(p_179_out__60_carry__0_n_5),
        .I4(data_in[8]),
        .I5(p_179_out__12_carry__1_n_4),
        .O(p_179_out__99_carry__2_i_6_n_0));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    p_179_out__99_carry__2_i_7
       (.I0(p_179_out__99_carry__2_i_3_n_0),
        .I1(p_179_out__6_carry_n_6),
        .I2(p_179_out__99_carry__2_i_10_n_0),
        .I3(p_179_out__60_carry__0_n_6),
        .I4(data_in[7]),
        .I5(p_179_out__12_carry__1_n_5),
        .O(p_179_out__99_carry__2_i_7_n_0));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    p_179_out__99_carry__2_i_8
       (.I0(p_179_out__99_carry__2_i_4_n_0),
        .I1(data_in[13]),
        .I2(p_179_out__99_carry__2_i_11_n_0),
        .I3(p_179_out__60_carry__0_n_7),
        .I4(data_in[6]),
        .I5(p_179_out__12_carry__1_n_6),
        .O(p_179_out__99_carry__2_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'h96)) 
    p_179_out__99_carry__2_i_9
       (.I0(p_179_out__12_carry__2_n_7),
        .I1(p_179_out__60_carry__0_n_4),
        .I2(data_in[9]),
        .O(p_179_out__99_carry__2_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 p_179_out__99_carry__3
       (.CI(p_179_out__99_carry__2_n_0),
        .CO({p_179_out__99_carry__3_n_0,p_179_out__99_carry__3_n_1,p_179_out__99_carry__3_n_2,p_179_out__99_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({p_179_out__99_carry__3_i_1_n_0,p_179_out__99_carry__3_i_2_n_0,p_179_out__99_carry__3_i_3_n_0,p_179_out__99_carry__3_i_4_n_0}),
        .O(p_179_out[24:21]),
        .S({p_179_out__99_carry__3_i_5_n_0,p_179_out__99_carry__3_i_6_n_0,p_179_out__99_carry__3_i_7_n_0,p_179_out__99_carry__3_i_8_n_0}));
  LUT6 #(
    .INIT(64'hE80000E800E8E800)) 
    p_179_out__99_carry__3_i_1
       (.I0(data_in[12]),
        .I1(p_179_out__12_carry__2_n_4),
        .I2(p_179_out__60_carry__1_n_5),
        .I3(p_179_out__12_carry__3_n_7),
        .I4(p_179_out__60_carry__1_n_4),
        .I5(data_in[13]),
        .O(p_179_out__99_carry__3_i_1_n_0));
  LUT3 #(
    .INIT(8'h69)) 
    p_179_out__99_carry__3_i_10
       (.I0(p_179_out__51_carry_n_6),
        .I1(p_179_out__60_carry__2_n_7),
        .I2(p_179_out__12_carry__3_n_6),
        .O(p_179_out__99_carry__3_i_10_n_0));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'h69)) 
    p_179_out__99_carry__3_i_11
       (.I0(data_in[13]),
        .I1(p_179_out__60_carry__1_n_4),
        .I2(p_179_out__12_carry__3_n_7),
        .O(p_179_out__99_carry__3_i_11_n_0));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'h69)) 
    p_179_out__99_carry__3_i_12
       (.I0(p_179_out__12_carry__2_n_4),
        .I1(p_179_out__60_carry__1_n_5),
        .I2(data_in[12]),
        .O(p_179_out__99_carry__3_i_12_n_0));
  LUT6 #(
    .INIT(64'hE80000E800E8E800)) 
    p_179_out__99_carry__3_i_2
       (.I0(data_in[11]),
        .I1(p_179_out__12_carry__2_n_5),
        .I2(p_179_out__60_carry__1_n_6),
        .I3(data_in[12]),
        .I4(p_179_out__60_carry__1_n_5),
        .I5(p_179_out__12_carry__2_n_4),
        .O(p_179_out__99_carry__3_i_2_n_0));
  LUT5 #(
    .INIT(32'hEEE8E888)) 
    p_179_out__99_carry__3_i_3
       (.I0(p_179_out__99_carry__3_i_9_n_0),
        .I1(p_179_out__6_carry_n_0),
        .I2(p_179_out__60_carry__1_n_7),
        .I3(p_179_out__12_carry__2_n_6),
        .I4(data_in[10]),
        .O(p_179_out__99_carry__3_i_3_n_0));
  LUT5 #(
    .INIT(32'hBBB2B222)) 
    p_179_out__99_carry__3_i_4
       (.I0(p_179_out__99_carry__2_i_12_n_0),
        .I1(p_179_out__6_carry_n_0),
        .I2(p_179_out__60_carry__0_n_4),
        .I3(p_179_out__12_carry__2_n_7),
        .I4(data_in[9]),
        .O(p_179_out__99_carry__3_i_4_n_0));
  LUT5 #(
    .INIT(32'h66696999)) 
    p_179_out__99_carry__3_i_5
       (.I0(p_179_out__99_carry__3_i_1_n_0),
        .I1(p_179_out__99_carry__3_i_10_n_0),
        .I2(p_179_out__60_carry__1_n_4),
        .I3(p_179_out__12_carry__3_n_7),
        .I4(data_in[13]),
        .O(p_179_out__99_carry__3_i_5_n_0));
  LUT5 #(
    .INIT(32'h66696999)) 
    p_179_out__99_carry__3_i_6
       (.I0(p_179_out__99_carry__3_i_2_n_0),
        .I1(p_179_out__99_carry__3_i_11_n_0),
        .I2(p_179_out__60_carry__1_n_5),
        .I3(p_179_out__12_carry__2_n_4),
        .I4(data_in[12]),
        .O(p_179_out__99_carry__3_i_6_n_0));
  LUT5 #(
    .INIT(32'h66696999)) 
    p_179_out__99_carry__3_i_7
       (.I0(p_179_out__99_carry__3_i_3_n_0),
        .I1(p_179_out__99_carry__3_i_12_n_0),
        .I2(p_179_out__60_carry__1_n_6),
        .I3(p_179_out__12_carry__2_n_5),
        .I4(data_in[11]),
        .O(p_179_out__99_carry__3_i_7_n_0));
  LUT6 #(
    .INIT(64'h6969699669969696)) 
    p_179_out__99_carry__3_i_8
       (.I0(p_179_out__99_carry__3_i_4_n_0),
        .I1(p_179_out__6_carry_n_0),
        .I2(p_179_out__99_carry__3_i_9_n_0),
        .I3(p_179_out__60_carry__1_n_7),
        .I4(p_179_out__12_carry__2_n_6),
        .I5(data_in[10]),
        .O(p_179_out__99_carry__3_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'h96)) 
    p_179_out__99_carry__3_i_9
       (.I0(p_179_out__12_carry__2_n_5),
        .I1(p_179_out__60_carry__1_n_6),
        .I2(data_in[11]),
        .O(p_179_out__99_carry__3_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 p_179_out__99_carry__4
       (.CI(p_179_out__99_carry__3_n_0),
        .CO({NLW_p_179_out__99_carry__4_CO_UNCONNECTED[3],p_179_out__99_carry__4_n_1,p_179_out__99_carry__4_n_2,p_179_out__99_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,p_179_out__99_carry__4_i_1_n_0,p_179_out__99_carry__4_i_2_n_0,p_179_out__99_carry__4_i_3_n_0}),
        .O(p_179_out[28:25]),
        .S({p_179_out__99_carry__4_i_4_n_0,p_179_out__99_carry__4_i_5_n_0,p_179_out__99_carry__4_i_6_n_0,p_179_out__99_carry__4_i_7_n_0}));
  LUT6 #(
    .INIT(64'h9696960096000000)) 
    p_179_out__99_carry__4_i_1
       (.I0(p_179_out__60_carry__2_n_5),
        .I1(p_179_out__12_carry__3_n_0),
        .I2(p_179_out__51_carry_n_0),
        .I3(p_179_out__51_carry_n_5),
        .I4(p_179_out__12_carry__3_n_5),
        .I5(p_179_out__60_carry__2_n_6),
        .O(p_179_out__99_carry__4_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'h69)) 
    p_179_out__99_carry__4_i_10
       (.I0(p_179_out__51_carry_n_5),
        .I1(p_179_out__60_carry__2_n_6),
        .I2(p_179_out__12_carry__3_n_5),
        .O(p_179_out__99_carry__4_i_10_n_0));
  LUT6 #(
    .INIT(64'hE80000E800E8E800)) 
    p_179_out__99_carry__4_i_2
       (.I0(p_179_out__51_carry_n_6),
        .I1(p_179_out__12_carry__3_n_6),
        .I2(p_179_out__60_carry__2_n_7),
        .I3(p_179_out__12_carry__3_n_5),
        .I4(p_179_out__60_carry__2_n_6),
        .I5(p_179_out__51_carry_n_5),
        .O(p_179_out__99_carry__4_i_2_n_0));
  LUT6 #(
    .INIT(64'hE80000E800E8E800)) 
    p_179_out__99_carry__4_i_3
       (.I0(data_in[13]),
        .I1(p_179_out__12_carry__3_n_7),
        .I2(p_179_out__60_carry__1_n_4),
        .I3(p_179_out__12_carry__3_n_6),
        .I4(p_179_out__60_carry__2_n_7),
        .I5(p_179_out__51_carry_n_6),
        .O(p_179_out__99_carry__4_i_3_n_0));
  LUT5 #(
    .INIT(32'hC880377F)) 
    p_179_out__99_carry__4_i_4
       (.I0(p_179_out__60_carry__2_n_5),
        .I1(p_179_out__60_carry__2_n_4),
        .I2(p_179_out__51_carry_n_0),
        .I3(p_179_out__12_carry__3_n_0),
        .I4(p_179_out__99_carry__4_i_8_n_3),
        .O(p_179_out__99_carry__4_i_4_n_0));
  LUT5 #(
    .INIT(32'hA995566A)) 
    p_179_out__99_carry__4_i_5
       (.I0(p_179_out__99_carry__4_i_1_n_0),
        .I1(p_179_out__51_carry_n_0),
        .I2(p_179_out__12_carry__3_n_0),
        .I3(p_179_out__60_carry__2_n_5),
        .I4(p_179_out__60_carry__2_n_4),
        .O(p_179_out__99_carry__4_i_5_n_0));
  LUT5 #(
    .INIT(32'h69969669)) 
    p_179_out__99_carry__4_i_6
       (.I0(p_179_out__99_carry__4_i_2_n_0),
        .I1(p_179_out__99_carry__4_i_9_n_0),
        .I2(p_179_out__51_carry_n_0),
        .I3(p_179_out__12_carry__3_n_0),
        .I4(p_179_out__60_carry__2_n_5),
        .O(p_179_out__99_carry__4_i_6_n_0));
  LUT5 #(
    .INIT(32'h66696999)) 
    p_179_out__99_carry__4_i_7
       (.I0(p_179_out__99_carry__4_i_3_n_0),
        .I1(p_179_out__99_carry__4_i_10_n_0),
        .I2(p_179_out__60_carry__2_n_7),
        .I3(p_179_out__12_carry__3_n_6),
        .I4(p_179_out__51_carry_n_6),
        .O(p_179_out__99_carry__4_i_7_n_0));
  CARRY4 p_179_out__99_carry__4_i_8
       (.CI(p_179_out__60_carry__2_n_0),
        .CO({NLW_p_179_out__99_carry__4_i_8_CO_UNCONNECTED[3:1],p_179_out__99_carry__4_i_8_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_p_179_out__99_carry__4_i_8_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,1'b0,1'b1}));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'h17)) 
    p_179_out__99_carry__4_i_9
       (.I0(p_179_out__60_carry__2_n_6),
        .I1(p_179_out__12_carry__3_n_5),
        .I2(p_179_out__51_carry_n_5),
        .O(p_179_out__99_carry__4_i_9_n_0));
  (* HLUTNM = "lutpair3" *) 
  LUT3 #(
    .INIT(8'h60)) 
    p_179_out__99_carry_i_1
       (.I0(data_in[0]),
        .I1(data_in[6]),
        .I2(data_in[3]),
        .O(p_179_out__99_carry_i_1_n_0));
  (* HLUTNM = "lutpair2" *) 
  LUT2 #(
    .INIT(4'h8)) 
    p_179_out__99_carry_i_2
       (.I0(data_in[2]),
        .I1(data_in[5]),
        .O(p_179_out__99_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p_179_out__99_carry_i_3
       (.I0(data_in[4]),
        .I1(data_in[1]),
        .O(p_179_out__99_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p_179_out__99_carry_i_4
       (.I0(data_in[3]),
        .I1(data_in[0]),
        .O(p_179_out__99_carry_i_4_n_0));
  LUT6 #(
    .INIT(64'h9669699669966996)) 
    p_179_out__99_carry_i_5
       (.I0(p_179_out__99_carry_i_1_n_0),
        .I1(data_in[4]),
        .I2(p_179_out__12_carry_n_6),
        .I3(data_in[7]),
        .I4(data_in[6]),
        .I5(data_in[0]),
        .O(p_179_out__99_carry_i_5_n_0));
  (* HLUTNM = "lutpair3" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p_179_out__99_carry_i_6
       (.I0(data_in[0]),
        .I1(data_in[6]),
        .I2(data_in[3]),
        .I3(p_179_out__99_carry_i_2_n_0),
        .O(p_179_out__99_carry_i_6_n_0));
  (* HLUTNM = "lutpair2" *) 
  LUT4 #(
    .INIT(16'h9666)) 
    p_179_out__99_carry_i_7
       (.I0(data_in[2]),
        .I1(data_in[5]),
        .I2(data_in[1]),
        .I3(data_in[4]),
        .O(p_179_out__99_carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    p_179_out__99_carry_i_8
       (.I0(data_in[0]),
        .I1(data_in[3]),
        .I2(data_in[1]),
        .I3(data_in[4]),
        .O(p_179_out__99_carry_i_8_n_0));
  CARRY4 p_179_out_carry
       (.CI(1'b0),
        .CO({p_179_out_carry_n_0,NLW_p_179_out_carry_CO_UNCONNECTED[2],p_179_out_carry_n_2,p_179_out_carry_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,data_in[14],1'b0}),
        .O({NLW_p_179_out_carry_O_UNCONNECTED[3],p_179_out_carry_n_5,p_179_out_carry_n_6,p_179_out_carry_n_7}),
        .S({1'b1,p_179_out_carry_i_1_n_0,p_179_out_carry_i_2_n_0,data_in[13]}));
  LUT1 #(
    .INIT(2'h1)) 
    p_179_out_carry_i_1
       (.I0(data_in[15]),
        .O(p_179_out_carry_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_179_out_carry_i_2
       (.I0(data_in[14]),
        .O(p_179_out_carry_i_2_n_0));
  CARRY4 p_180_out__0_carry
       (.CI(1'b0),
        .CO({p_180_out__0_carry_n_0,p_180_out__0_carry_n_1,p_180_out__0_carry_n_2,p_180_out__0_carry_n_3}),
        .CYINIT(1'b0),
        .DI({data_in[4:2],1'b0}),
        .O({p_180_out__0_carry_n_4,p_180_out__0_carry_n_5,p_180_out[2],p_181_out[1]}),
        .S({p_180_out__0_carry_i_1_n_0,p_180_out__0_carry_i_2_n_0,p_180_out__0_carry_i_3_n_0,data_in[1]}));
  CARRY4 p_180_out__0_carry__0
       (.CI(p_180_out__0_carry_n_0),
        .CO({p_180_out__0_carry__0_n_0,p_180_out__0_carry__0_n_1,p_180_out__0_carry__0_n_2,p_180_out__0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(data_in[8:5]),
        .O({p_180_out__0_carry__0_n_4,p_180_out__0_carry__0_n_5,p_180_out__0_carry__0_n_6,p_180_out__0_carry__0_n_7}),
        .S({p_180_out__0_carry__0_i_1_n_0,p_180_out__0_carry__0_i_2_n_0,p_180_out__0_carry__0_i_3_n_0,p_180_out__0_carry__0_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    p_180_out__0_carry__0_i_1
       (.I0(data_in[8]),
        .I1(data_in[6]),
        .O(p_180_out__0_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_180_out__0_carry__0_i_2
       (.I0(data_in[7]),
        .I1(data_in[5]),
        .O(p_180_out__0_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_180_out__0_carry__0_i_3
       (.I0(data_in[6]),
        .I1(data_in[4]),
        .O(p_180_out__0_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_180_out__0_carry__0_i_4
       (.I0(data_in[5]),
        .I1(data_in[3]),
        .O(p_180_out__0_carry__0_i_4_n_0));
  CARRY4 p_180_out__0_carry__1
       (.CI(p_180_out__0_carry__0_n_0),
        .CO({p_180_out__0_carry__1_n_0,p_180_out__0_carry__1_n_1,p_180_out__0_carry__1_n_2,p_180_out__0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(data_in[12:9]),
        .O({p_180_out__0_carry__1_n_4,p_180_out__0_carry__1_n_5,p_180_out__0_carry__1_n_6,p_180_out__0_carry__1_n_7}),
        .S({p_180_out__0_carry__1_i_1_n_0,p_180_out__0_carry__1_i_2_n_0,p_180_out__0_carry__1_i_3_n_0,p_180_out__0_carry__1_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    p_180_out__0_carry__1_i_1
       (.I0(data_in[12]),
        .I1(data_in[10]),
        .O(p_180_out__0_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_180_out__0_carry__1_i_2
       (.I0(data_in[11]),
        .I1(data_in[9]),
        .O(p_180_out__0_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_180_out__0_carry__1_i_3
       (.I0(data_in[10]),
        .I1(data_in[8]),
        .O(p_180_out__0_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_180_out__0_carry__1_i_4
       (.I0(data_in[9]),
        .I1(data_in[7]),
        .O(p_180_out__0_carry__1_i_4_n_0));
  CARRY4 p_180_out__0_carry__2
       (.CI(p_180_out__0_carry__1_n_0),
        .CO({p_180_out__0_carry__2_n_0,p_180_out__0_carry__2_n_1,p_180_out__0_carry__2_n_2,p_180_out__0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({data_in[14:13],data_in[14:13]}),
        .O({p_180_out__0_carry__2_n_4,p_180_out__0_carry__2_n_5,p_180_out__0_carry__2_n_6,p_180_out__0_carry__2_n_7}),
        .S({p_180_out__0_carry__2_i_1_n_0,p_180_out__0_carry__2_i_2_n_0,p_180_out__0_carry__2_i_3_n_0,p_180_out__0_carry__2_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    p_180_out__0_carry__2_i_1
       (.I0(data_in[14]),
        .O(p_180_out__0_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_180_out__0_carry__2_i_2
       (.I0(data_in[15]),
        .I1(data_in[13]),
        .O(p_180_out__0_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_180_out__0_carry__2_i_3
       (.I0(data_in[14]),
        .I1(data_in[12]),
        .O(p_180_out__0_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_180_out__0_carry__2_i_4
       (.I0(data_in[13]),
        .I1(data_in[11]),
        .O(p_180_out__0_carry__2_i_4_n_0));
  CARRY4 p_180_out__0_carry__3
       (.CI(p_180_out__0_carry__2_n_0),
        .CO({NLW_p_180_out__0_carry__3_CO_UNCONNECTED[3:2],p_180_out__0_carry__3_n_2,NLW_p_180_out__0_carry__3_CO_UNCONNECTED[0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_p_180_out__0_carry__3_O_UNCONNECTED[3:1],p_180_out__0_carry__3_n_7}),
        .S({1'b0,1'b0,1'b1,p_180_out__0_carry__3_i_1_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    p_180_out__0_carry__3_i_1
       (.I0(data_in[15]),
        .O(p_180_out__0_carry__3_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_180_out__0_carry_i_1
       (.I0(data_in[4]),
        .I1(data_in[2]),
        .O(p_180_out__0_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_180_out__0_carry_i_2
       (.I0(data_in[3]),
        .I1(data_in[1]),
        .O(p_180_out__0_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_180_out__0_carry_i_3
       (.I0(data_in[2]),
        .I1(data_in[0]),
        .O(p_180_out__0_carry_i_3_n_0));
  CARRY4 p_180_out__112_carry
       (.CI(1'b0),
        .CO({p_180_out__112_carry_n_0,p_180_out__112_carry_n_1,p_180_out__112_carry_n_2,p_180_out__112_carry_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,data_in[6],1'b0}),
        .O({p_180_out__112_carry_n_4,p_180_out__112_carry_n_5,p_180_out__112_carry_n_6,p_180_out__112_carry_n_7}),
        .S({data_in[8:7],p_180_out__112_carry_i_1_n_0,data_in[5]}));
  CARRY4 p_180_out__112_carry__0
       (.CI(p_180_out__112_carry_n_0),
        .CO({p_180_out__112_carry__0_n_0,p_180_out__112_carry__0_n_1,p_180_out__112_carry__0_n_2,p_180_out__112_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({p_180_out__112_carry__0_n_4,p_180_out__112_carry__0_n_5,p_180_out__112_carry__0_n_6,p_180_out__112_carry__0_n_7}),
        .S(data_in[12:9]));
  CARRY4 p_180_out__112_carry__1
       (.CI(p_180_out__112_carry__0_n_0),
        .CO({p_180_out__112_carry__1_n_0,NLW_p_180_out__112_carry__1_CO_UNCONNECTED[2],p_180_out__112_carry__1_n_2,p_180_out__112_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_p_180_out__112_carry__1_O_UNCONNECTED[3],p_180_out__112_carry__1_n_5,p_180_out__112_carry__1_n_6,p_180_out__112_carry__1_n_7}),
        .S({1'b1,p_180_out__112_carry__1_i_1_n_0,data_in[14:13]}));
  LUT1 #(
    .INIT(2'h1)) 
    p_180_out__112_carry__1_i_1
       (.I0(data_in[15]),
        .O(p_180_out__112_carry__1_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_180_out__112_carry_i_1
       (.I0(data_in[6]),
        .O(p_180_out__112_carry_i_1_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 p_180_out__134_carry
       (.CI(1'b0),
        .CO({p_180_out__134_carry_n_0,p_180_out__134_carry_n_1,p_180_out__134_carry_n_2,p_180_out__134_carry_n_3}),
        .CYINIT(1'b0),
        .DI({p_180_out__134_carry_i_1_n_0,p_180_out__134_carry_i_2_n_0,p_180_out__134_carry_i_3_n_0,p_180_out__134_carry_i_4_n_0}),
        .O(p_180_out[7:4]),
        .S({p_180_out__134_carry_i_5_n_0,p_180_out__134_carry_i_6_n_0,p_180_out__134_carry_i_7_n_0,p_180_out__134_carry_i_8_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 p_180_out__134_carry__0
       (.CI(p_180_out__134_carry_n_0),
        .CO({p_180_out__134_carry__0_n_0,p_180_out__134_carry__0_n_1,p_180_out__134_carry__0_n_2,p_180_out__134_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({p_180_out__134_carry__0_i_1_n_0,p_180_out__134_carry__0_i_2_n_0,p_180_out__134_carry__0_i_3_n_0,p_180_out__134_carry__0_i_4_n_0}),
        .O(p_180_out[11:8]),
        .S({p_180_out__134_carry__0_i_5_n_0,p_180_out__134_carry__0_i_6_n_0,p_180_out__134_carry__0_i_7_n_0,p_180_out__134_carry__0_i_8_n_0}));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    p_180_out__134_carry__0_i_1
       (.I0(p_180_out__72_carry_n_5),
        .I1(p_180_out__34_carry__0_n_5),
        .I2(data_in[0]),
        .I3(p_180_out__0_carry__1_n_6),
        .I4(p_180_out__134_carry__0_i_9_n_0),
        .O(p_180_out__134_carry__0_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'h96)) 
    p_180_out__134_carry__0_i_10
       (.I0(p_180_out__72_carry__0_n_7),
        .I1(p_180_out__34_carry__1_n_7),
        .I2(data_in[2]),
        .O(p_180_out__134_carry__0_i_10_n_0));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h96)) 
    p_180_out__134_carry__0_i_11
       (.I0(p_180_out__72_carry_n_5),
        .I1(p_180_out__34_carry__0_n_5),
        .I2(data_in[0]),
        .O(p_180_out__134_carry__0_i_11_n_0));
  LUT6 #(
    .INIT(64'hEBBE822882288228)) 
    p_180_out__134_carry__0_i_2
       (.I0(p_180_out__0_carry__1_n_7),
        .I1(data_in[0]),
        .I2(p_180_out__34_carry__0_n_5),
        .I3(p_180_out__72_carry_n_5),
        .I4(p_180_out__72_carry_n_6),
        .I5(p_180_out__34_carry__0_n_6),
        .O(p_180_out__134_carry__0_i_2_n_0));
  LUT5 #(
    .INIT(32'hBE282828)) 
    p_180_out__134_carry__0_i_3
       (.I0(p_180_out__0_carry__0_n_4),
        .I1(p_180_out__34_carry__0_n_6),
        .I2(p_180_out__72_carry_n_6),
        .I3(data_in[0]),
        .I4(p_180_out__34_carry__0_n_7),
        .O(p_180_out__134_carry__0_i_3_n_0));
  (* HLUTNM = "lutpair1" *) 
  LUT3 #(
    .INIT(8'h28)) 
    p_180_out__134_carry__0_i_4
       (.I0(p_180_out__0_carry__0_n_5),
        .I1(p_180_out__34_carry__0_n_7),
        .I2(data_in[0]),
        .O(p_180_out__134_carry__0_i_4_n_0));
  LUT6 #(
    .INIT(64'h566AA995A995566A)) 
    p_180_out__134_carry__0_i_5
       (.I0(p_180_out__134_carry__0_i_1_n_0),
        .I1(p_180_out__72_carry_n_4),
        .I2(p_180_out__34_carry__0_n_4),
        .I3(data_in[1]),
        .I4(p_180_out__0_carry__1_n_5),
        .I5(p_180_out__134_carry__0_i_10_n_0),
        .O(p_180_out__134_carry__0_i_5_n_0));
  LUT6 #(
    .INIT(64'h566AA995A995566A)) 
    p_180_out__134_carry__0_i_6
       (.I0(p_180_out__134_carry__0_i_2_n_0),
        .I1(p_180_out__72_carry_n_5),
        .I2(p_180_out__34_carry__0_n_5),
        .I3(data_in[0]),
        .I4(p_180_out__0_carry__1_n_6),
        .I5(p_180_out__134_carry__0_i_9_n_0),
        .O(p_180_out__134_carry__0_i_6_n_0));
  LUT5 #(
    .INIT(32'h69969696)) 
    p_180_out__134_carry__0_i_7
       (.I0(p_180_out__134_carry__0_i_3_n_0),
        .I1(p_180_out__0_carry__1_n_7),
        .I2(p_180_out__134_carry__0_i_11_n_0),
        .I3(p_180_out__72_carry_n_6),
        .I4(p_180_out__34_carry__0_n_6),
        .O(p_180_out__134_carry__0_i_7_n_0));
  LUT6 #(
    .INIT(64'h9669699669966996)) 
    p_180_out__134_carry__0_i_8
       (.I0(p_180_out__134_carry__0_i_4_n_0),
        .I1(p_180_out__0_carry__0_n_4),
        .I2(p_180_out__34_carry__0_n_6),
        .I3(p_180_out__72_carry_n_6),
        .I4(data_in[0]),
        .I5(p_180_out__34_carry__0_n_7),
        .O(p_180_out__134_carry__0_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h96)) 
    p_180_out__134_carry__0_i_9
       (.I0(p_180_out__72_carry_n_4),
        .I1(p_180_out__34_carry__0_n_4),
        .I2(data_in[1]),
        .O(p_180_out__134_carry__0_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 p_180_out__134_carry__1
       (.CI(p_180_out__134_carry__0_n_0),
        .CO({p_180_out__134_carry__1_n_0,p_180_out__134_carry__1_n_1,p_180_out__134_carry__1_n_2,p_180_out__134_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({p_180_out__134_carry__1_i_1_n_0,p_180_out__134_carry__1_i_2_n_0,p_180_out__134_carry__1_i_3_n_0,p_180_out__134_carry__1_i_4_n_0}),
        .O(p_180_out[15:12]),
        .S({p_180_out__134_carry__1_i_5_n_0,p_180_out__134_carry__1_i_6_n_0,p_180_out__134_carry__1_i_7_n_0,p_180_out__134_carry__1_i_8_n_0}));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    p_180_out__134_carry__1_i_1
       (.I0(data_in[4]),
        .I1(p_180_out__34_carry__1_n_5),
        .I2(p_180_out__72_carry__0_n_5),
        .I3(p_180_out__0_carry__2_n_6),
        .I4(p_180_out__134_carry__1_i_9_n_0),
        .O(p_180_out__134_carry__1_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h96)) 
    p_180_out__134_carry__1_i_10
       (.I0(p_180_out__72_carry__0_n_5),
        .I1(p_180_out__34_carry__1_n_5),
        .I2(data_in[4]),
        .O(p_180_out__134_carry__1_i_10_n_0));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'h96)) 
    p_180_out__134_carry__1_i_11
       (.I0(p_180_out__72_carry__0_n_6),
        .I1(p_180_out__34_carry__1_n_6),
        .I2(data_in[3]),
        .O(p_180_out__134_carry__1_i_11_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    p_180_out__134_carry__1_i_12
       (.I0(p_180_out__72_carry__1_n_7),
        .I1(p_180_out__34_carry__2_n_7),
        .I2(p_180_out__112_carry_n_6),
        .O(p_180_out__134_carry__1_i_12_n_0));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p_180_out__134_carry__1_i_13
       (.I0(p_180_out__72_carry__0_n_6),
        .I1(p_180_out__34_carry__1_n_6),
        .I2(data_in[3]),
        .O(p_180_out__134_carry__1_i_13_n_0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h9669)) 
    p_180_out__134_carry__1_i_14
       (.I0(p_180_out__72_carry__0_n_4),
        .I1(p_180_out__34_carry__1_n_4),
        .I2(p_180_out__112_carry_n_7),
        .I3(p_180_out__0_carry__2_n_6),
        .O(p_180_out__134_carry__1_i_14_n_0));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    p_180_out__134_carry__1_i_2
       (.I0(p_180_out__72_carry__0_n_6),
        .I1(p_180_out__34_carry__1_n_6),
        .I2(data_in[3]),
        .I3(p_180_out__0_carry__2_n_7),
        .I4(p_180_out__134_carry__1_i_10_n_0),
        .O(p_180_out__134_carry__1_i_2_n_0));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    p_180_out__134_carry__1_i_3
       (.I0(p_180_out__72_carry__0_n_7),
        .I1(p_180_out__34_carry__1_n_7),
        .I2(data_in[2]),
        .I3(p_180_out__0_carry__1_n_4),
        .I4(p_180_out__134_carry__1_i_11_n_0),
        .O(p_180_out__134_carry__1_i_3_n_0));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    p_180_out__134_carry__1_i_4
       (.I0(p_180_out__72_carry_n_4),
        .I1(p_180_out__34_carry__0_n_4),
        .I2(data_in[1]),
        .I3(p_180_out__0_carry__1_n_5),
        .I4(p_180_out__134_carry__0_i_10_n_0),
        .O(p_180_out__134_carry__1_i_4_n_0));
  LUT6 #(
    .INIT(64'h566AA995A995566A)) 
    p_180_out__134_carry__1_i_5
       (.I0(p_180_out__134_carry__1_i_1_n_0),
        .I1(p_180_out__72_carry__0_n_4),
        .I2(p_180_out__34_carry__1_n_4),
        .I3(p_180_out__112_carry_n_7),
        .I4(p_180_out__0_carry__2_n_5),
        .I5(p_180_out__134_carry__1_i_12_n_0),
        .O(p_180_out__134_carry__1_i_5_n_0));
  LUT6 #(
    .INIT(64'h177E7EE8E8818117)) 
    p_180_out__134_carry__1_i_6
       (.I0(p_180_out__0_carry__2_n_7),
        .I1(p_180_out__134_carry__1_i_13_n_0),
        .I2(data_in[4]),
        .I3(p_180_out__34_carry__1_n_5),
        .I4(p_180_out__72_carry__0_n_5),
        .I5(p_180_out__134_carry__1_i_14_n_0),
        .O(p_180_out__134_carry__1_i_6_n_0));
  LUT6 #(
    .INIT(64'h566AA995A995566A)) 
    p_180_out__134_carry__1_i_7
       (.I0(p_180_out__134_carry__1_i_3_n_0),
        .I1(p_180_out__72_carry__0_n_6),
        .I2(p_180_out__34_carry__1_n_6),
        .I3(data_in[3]),
        .I4(p_180_out__0_carry__2_n_7),
        .I5(p_180_out__134_carry__1_i_10_n_0),
        .O(p_180_out__134_carry__1_i_7_n_0));
  LUT6 #(
    .INIT(64'h566AA995A995566A)) 
    p_180_out__134_carry__1_i_8
       (.I0(p_180_out__134_carry__1_i_4_n_0),
        .I1(p_180_out__72_carry__0_n_7),
        .I2(p_180_out__34_carry__1_n_7),
        .I3(data_in[2]),
        .I4(p_180_out__0_carry__1_n_4),
        .I5(p_180_out__134_carry__1_i_11_n_0),
        .O(p_180_out__134_carry__1_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h96)) 
    p_180_out__134_carry__1_i_9
       (.I0(p_180_out__72_carry__0_n_4),
        .I1(p_180_out__34_carry__1_n_4),
        .I2(p_180_out__112_carry_n_7),
        .O(p_180_out__134_carry__1_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 p_180_out__134_carry__2
       (.CI(p_180_out__134_carry__1_n_0),
        .CO({p_180_out__134_carry__2_n_0,p_180_out__134_carry__2_n_1,p_180_out__134_carry__2_n_2,p_180_out__134_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({p_180_out__134_carry__2_i_1_n_0,p_180_out__134_carry__2_i_2_n_0,p_180_out__134_carry__2_i_3_n_0,p_180_out__134_carry__2_i_4_n_0}),
        .O(p_180_out[19:16]),
        .S({p_180_out__134_carry__2_i_5_n_0,p_180_out__134_carry__2_i_6_n_0,p_180_out__134_carry__2_i_7_n_0,p_180_out__134_carry__2_i_8_n_0}));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    p_180_out__134_carry__2_i_1
       (.I0(p_180_out__72_carry__1_n_5),
        .I1(p_180_out__34_carry__2_n_5),
        .I2(p_180_out__112_carry_n_4),
        .I3(p_180_out__0_carry__3_n_2),
        .I4(p_180_out__134_carry__2_i_9_n_0),
        .O(p_180_out__134_carry__2_i_1_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    p_180_out__134_carry__2_i_10
       (.I0(p_180_out__72_carry__1_n_5),
        .I1(p_180_out__34_carry__2_n_5),
        .I2(p_180_out__112_carry_n_4),
        .O(p_180_out__134_carry__2_i_10_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    p_180_out__134_carry__2_i_11
       (.I0(p_180_out__72_carry__1_n_6),
        .I1(p_180_out__34_carry__2_n_6),
        .I2(p_180_out__112_carry_n_5),
        .O(p_180_out__134_carry__2_i_11_n_0));
  LUT3 #(
    .INIT(8'h69)) 
    p_180_out__134_carry__2_i_12
       (.I0(p_180_out__72_carry__2_n_7),
        .I1(p_180_out__112_carry__0_n_6),
        .I2(p_180_out__34_carry__3_n_7),
        .O(p_180_out__134_carry__2_i_12_n_0));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    p_180_out__134_carry__2_i_2
       (.I0(p_180_out__72_carry__1_n_6),
        .I1(p_180_out__34_carry__2_n_6),
        .I2(p_180_out__112_carry_n_5),
        .I3(p_180_out__0_carry__3_n_7),
        .I4(p_180_out__134_carry__2_i_10_n_0),
        .O(p_180_out__134_carry__2_i_2_n_0));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    p_180_out__134_carry__2_i_3
       (.I0(p_180_out__72_carry__1_n_7),
        .I1(p_180_out__34_carry__2_n_7),
        .I2(p_180_out__112_carry_n_6),
        .I3(p_180_out__0_carry__2_n_4),
        .I4(p_180_out__134_carry__2_i_11_n_0),
        .O(p_180_out__134_carry__2_i_3_n_0));
  LUT5 #(
    .INIT(32'hFFE8E800)) 
    p_180_out__134_carry__2_i_4
       (.I0(p_180_out__72_carry__0_n_4),
        .I1(p_180_out__34_carry__1_n_4),
        .I2(p_180_out__112_carry_n_7),
        .I3(p_180_out__0_carry__2_n_5),
        .I4(p_180_out__134_carry__1_i_12_n_0),
        .O(p_180_out__134_carry__2_i_4_n_0));
  LUT5 #(
    .INIT(32'h66696999)) 
    p_180_out__134_carry__2_i_5
       (.I0(p_180_out__134_carry__2_i_1_n_0),
        .I1(p_180_out__134_carry__2_i_12_n_0),
        .I2(p_180_out__112_carry__0_n_7),
        .I3(p_180_out__34_carry__2_n_4),
        .I4(p_180_out__72_carry__1_n_4),
        .O(p_180_out__134_carry__2_i_5_n_0));
  LUT6 #(
    .INIT(64'h566AA995A995566A)) 
    p_180_out__134_carry__2_i_6
       (.I0(p_180_out__134_carry__2_i_2_n_0),
        .I1(p_180_out__72_carry__1_n_5),
        .I2(p_180_out__34_carry__2_n_5),
        .I3(p_180_out__112_carry_n_4),
        .I4(p_180_out__0_carry__3_n_2),
        .I5(p_180_out__134_carry__2_i_9_n_0),
        .O(p_180_out__134_carry__2_i_6_n_0));
  LUT6 #(
    .INIT(64'h566AA995A995566A)) 
    p_180_out__134_carry__2_i_7
       (.I0(p_180_out__134_carry__2_i_3_n_0),
        .I1(p_180_out__72_carry__1_n_6),
        .I2(p_180_out__34_carry__2_n_6),
        .I3(p_180_out__112_carry_n_5),
        .I4(p_180_out__0_carry__3_n_7),
        .I5(p_180_out__134_carry__2_i_10_n_0),
        .O(p_180_out__134_carry__2_i_7_n_0));
  LUT6 #(
    .INIT(64'h566AA995A995566A)) 
    p_180_out__134_carry__2_i_8
       (.I0(p_180_out__134_carry__2_i_4_n_0),
        .I1(p_180_out__72_carry__1_n_7),
        .I2(p_180_out__34_carry__2_n_7),
        .I3(p_180_out__112_carry_n_6),
        .I4(p_180_out__0_carry__2_n_4),
        .I5(p_180_out__134_carry__2_i_11_n_0),
        .O(p_180_out__134_carry__2_i_8_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    p_180_out__134_carry__2_i_9
       (.I0(p_180_out__72_carry__1_n_4),
        .I1(p_180_out__34_carry__2_n_4),
        .I2(p_180_out__112_carry__0_n_7),
        .O(p_180_out__134_carry__2_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 p_180_out__134_carry__3
       (.CI(p_180_out__134_carry__2_n_0),
        .CO({p_180_out__134_carry__3_n_0,p_180_out__134_carry__3_n_1,p_180_out__134_carry__3_n_2,p_180_out__134_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({p_180_out__134_carry__3_i_1_n_0,p_180_out__134_carry__3_i_2_n_0,p_180_out__134_carry__3_i_3_n_0,p_180_out__134_carry__3_i_4_n_0}),
        .O(p_180_out[23:20]),
        .S({p_180_out__134_carry__3_i_5_n_0,p_180_out__134_carry__3_i_6_n_0,p_180_out__134_carry__3_i_7_n_0,p_180_out__134_carry__3_i_8_n_0}));
  LUT6 #(
    .INIT(64'h00E8E800E80000E8)) 
    p_180_out__134_carry__3_i_1
       (.I0(p_180_out__72_carry__2_n_5),
        .I1(p_180_out__34_carry__3_n_5),
        .I2(p_180_out__112_carry__0_n_4),
        .I3(p_180_out__72_carry__2_n_4),
        .I4(p_180_out__34_carry__3_n_0),
        .I5(p_180_out__112_carry__1_n_7),
        .O(p_180_out__134_carry__3_i_1_n_0));
  LUT3 #(
    .INIT(8'h69)) 
    p_180_out__134_carry__3_i_10
       (.I0(p_180_out__72_carry__2_n_5),
        .I1(p_180_out__112_carry__0_n_4),
        .I2(p_180_out__34_carry__3_n_5),
        .O(p_180_out__134_carry__3_i_10_n_0));
  LUT3 #(
    .INIT(8'h69)) 
    p_180_out__134_carry__3_i_11
       (.I0(p_180_out__72_carry__2_n_6),
        .I1(p_180_out__112_carry__0_n_5),
        .I2(p_180_out__34_carry__3_n_6),
        .O(p_180_out__134_carry__3_i_11_n_0));
  LUT6 #(
    .INIT(64'hE80000E800E8E800)) 
    p_180_out__134_carry__3_i_2
       (.I0(p_180_out__72_carry__2_n_6),
        .I1(p_180_out__34_carry__3_n_6),
        .I2(p_180_out__112_carry__0_n_5),
        .I3(p_180_out__34_carry__3_n_5),
        .I4(p_180_out__112_carry__0_n_4),
        .I5(p_180_out__72_carry__2_n_5),
        .O(p_180_out__134_carry__3_i_2_n_0));
  LUT6 #(
    .INIT(64'hE80000E800E8E800)) 
    p_180_out__134_carry__3_i_3
       (.I0(p_180_out__72_carry__2_n_7),
        .I1(p_180_out__34_carry__3_n_7),
        .I2(p_180_out__112_carry__0_n_6),
        .I3(p_180_out__34_carry__3_n_6),
        .I4(p_180_out__112_carry__0_n_5),
        .I5(p_180_out__72_carry__2_n_6),
        .O(p_180_out__134_carry__3_i_3_n_0));
  LUT6 #(
    .INIT(64'hE80000E800E8E800)) 
    p_180_out__134_carry__3_i_4
       (.I0(p_180_out__72_carry__1_n_4),
        .I1(p_180_out__34_carry__2_n_4),
        .I2(p_180_out__112_carry__0_n_7),
        .I3(p_180_out__34_carry__3_n_7),
        .I4(p_180_out__112_carry__0_n_6),
        .I5(p_180_out__72_carry__2_n_7),
        .O(p_180_out__134_carry__3_i_4_n_0));
  LUT6 #(
    .INIT(64'h6AA9955695566AA9)) 
    p_180_out__134_carry__3_i_5
       (.I0(p_180_out__134_carry__3_i_1_n_0),
        .I1(p_180_out__72_carry__2_n_4),
        .I2(p_180_out__34_carry__3_n_0),
        .I3(p_180_out__112_carry__1_n_7),
        .I4(p_180_out__112_carry__1_n_6),
        .I5(p_180_out__72_carry__3_n_7),
        .O(p_180_out__134_carry__3_i_5_n_0));
  LUT5 #(
    .INIT(32'h99969666)) 
    p_180_out__134_carry__3_i_6
       (.I0(p_180_out__134_carry__3_i_2_n_0),
        .I1(p_180_out__134_carry__3_i_9_n_0),
        .I2(p_180_out__112_carry__0_n_4),
        .I3(p_180_out__34_carry__3_n_5),
        .I4(p_180_out__72_carry__2_n_5),
        .O(p_180_out__134_carry__3_i_6_n_0));
  LUT5 #(
    .INIT(32'h66696999)) 
    p_180_out__134_carry__3_i_7
       (.I0(p_180_out__134_carry__3_i_3_n_0),
        .I1(p_180_out__134_carry__3_i_10_n_0),
        .I2(p_180_out__112_carry__0_n_5),
        .I3(p_180_out__34_carry__3_n_6),
        .I4(p_180_out__72_carry__2_n_6),
        .O(p_180_out__134_carry__3_i_7_n_0));
  LUT5 #(
    .INIT(32'h66696999)) 
    p_180_out__134_carry__3_i_8
       (.I0(p_180_out__134_carry__3_i_4_n_0),
        .I1(p_180_out__134_carry__3_i_11_n_0),
        .I2(p_180_out__112_carry__0_n_6),
        .I3(p_180_out__34_carry__3_n_7),
        .I4(p_180_out__72_carry__2_n_7),
        .O(p_180_out__134_carry__3_i_8_n_0));
  LUT3 #(
    .INIT(8'h69)) 
    p_180_out__134_carry__3_i_9
       (.I0(p_180_out__112_carry__1_n_7),
        .I1(p_180_out__34_carry__3_n_0),
        .I2(p_180_out__72_carry__2_n_4),
        .O(p_180_out__134_carry__3_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 p_180_out__134_carry__4
       (.CI(p_180_out__134_carry__3_n_0),
        .CO({NLW_p_180_out__134_carry__4_CO_UNCONNECTED[3:2],p_180_out__134_carry__4_n_2,p_180_out__134_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,p_180_out__134_carry__4_i_1_n_0,p_180_out__134_carry__4_i_2_n_0}),
        .O({NLW_p_180_out__134_carry__4_O_UNCONNECTED[3],p_180_out[26:24]}),
        .S({1'b0,p_180_out__134_carry__4_i_3_n_0,p_180_out__134_carry__4_i_4_n_0,p_180_out__134_carry__4_i_5_n_0}));
  LUT5 #(
    .INIT(32'h60990090)) 
    p_180_out__134_carry__4_i_1
       (.I0(p_180_out__72_carry__3_n_6),
        .I1(p_180_out__112_carry__1_n_5),
        .I2(p_180_out__112_carry__1_n_6),
        .I3(p_180_out__34_carry__3_n_0),
        .I4(p_180_out__72_carry__3_n_7),
        .O(p_180_out__134_carry__4_i_1_n_0));
  LUT5 #(
    .INIT(32'h60990090)) 
    p_180_out__134_carry__4_i_2
       (.I0(p_180_out__72_carry__3_n_7),
        .I1(p_180_out__112_carry__1_n_6),
        .I2(p_180_out__112_carry__1_n_7),
        .I3(p_180_out__34_carry__3_n_0),
        .I4(p_180_out__72_carry__2_n_4),
        .O(p_180_out__134_carry__4_i_2_n_0));
  LUT6 #(
    .INIT(64'h8007011F7FF8FEE0)) 
    p_180_out__134_carry__4_i_3
       (.I0(p_180_out__72_carry__3_n_6),
        .I1(p_180_out__112_carry__1_n_5),
        .I2(p_180_out__72_carry__3_n_5),
        .I3(p_180_out__112_carry__1_n_0),
        .I4(p_180_out__34_carry__3_n_0),
        .I5(p_180_out__72_carry__3_n_0),
        .O(p_180_out__134_carry__4_i_3_n_0));
  LUT6 #(
    .INIT(64'h95566AA96AA99556)) 
    p_180_out__134_carry__4_i_4
       (.I0(p_180_out__134_carry__4_i_1_n_0),
        .I1(p_180_out__72_carry__3_n_6),
        .I2(p_180_out__34_carry__3_n_0),
        .I3(p_180_out__112_carry__1_n_5),
        .I4(p_180_out__112_carry__1_n_0),
        .I5(p_180_out__72_carry__3_n_5),
        .O(p_180_out__134_carry__4_i_4_n_0));
  LUT6 #(
    .INIT(64'h6AA9955695566AA9)) 
    p_180_out__134_carry__4_i_5
       (.I0(p_180_out__134_carry__4_i_2_n_0),
        .I1(p_180_out__72_carry__3_n_7),
        .I2(p_180_out__34_carry__3_n_0),
        .I3(p_180_out__112_carry__1_n_6),
        .I4(p_180_out__112_carry__1_n_5),
        .I5(p_180_out__72_carry__3_n_6),
        .O(p_180_out__134_carry__4_i_5_n_0));
  (* HLUTNM = "lutpair0" *) 
  LUT2 #(
    .INIT(4'h8)) 
    p_180_out__134_carry_i_1
       (.I0(p_180_out__0_carry__0_n_6),
        .I1(p_180_out__34_carry_n_4),
        .O(p_180_out__134_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p_180_out__134_carry_i_2
       (.I0(p_180_out__0_carry__0_n_7),
        .I1(p_180_out__34_carry_n_5),
        .O(p_180_out__134_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p_180_out__134_carry_i_3
       (.I0(p_180_out__0_carry_n_4),
        .I1(p_180_out__34_carry_n_6),
        .O(p_180_out__134_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p_180_out__134_carry_i_4
       (.I0(p_180_out__0_carry_n_5),
        .I1(data_in[0]),
        .O(p_180_out__134_carry_i_4_n_0));
  (* HLUTNM = "lutpair1" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p_180_out__134_carry_i_5
       (.I0(p_180_out__0_carry__0_n_5),
        .I1(p_180_out__34_carry__0_n_7),
        .I2(data_in[0]),
        .I3(p_180_out__134_carry_i_1_n_0),
        .O(p_180_out__134_carry_i_5_n_0));
  (* HLUTNM = "lutpair0" *) 
  LUT4 #(
    .INIT(16'h9666)) 
    p_180_out__134_carry_i_6
       (.I0(p_180_out__0_carry__0_n_6),
        .I1(p_180_out__34_carry_n_4),
        .I2(p_180_out__34_carry_n_5),
        .I3(p_180_out__0_carry__0_n_7),
        .O(p_180_out__134_carry_i_6_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    p_180_out__134_carry_i_7
       (.I0(p_180_out__34_carry_n_6),
        .I1(p_180_out__0_carry_n_4),
        .I2(p_180_out__34_carry_n_5),
        .I3(p_180_out__0_carry__0_n_7),
        .O(p_180_out__134_carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    p_180_out__134_carry_i_8
       (.I0(data_in[0]),
        .I1(p_180_out__0_carry_n_5),
        .I2(p_180_out__34_carry_n_6),
        .I3(p_180_out__0_carry_n_4),
        .O(p_180_out__134_carry_i_8_n_0));
  CARRY4 p_180_out__34_carry
       (.CI(1'b0),
        .CO({p_180_out__34_carry_n_0,p_180_out__34_carry_n_1,p_180_out__34_carry_n_2,p_180_out__34_carry_n_3}),
        .CYINIT(1'b0),
        .DI({data_in[0],1'b0,1'b0,1'b1}),
        .O({p_180_out__34_carry_n_4,p_180_out__34_carry_n_5,p_180_out__34_carry_n_6,p_181_out[0]}),
        .S({p_180_out__34_carry_i_1_n_0,p_180_out__34_carry_i_2_n_0,p_180_out__34_carry_i_3_n_0,data_in[0]}));
  CARRY4 p_180_out__34_carry__0
       (.CI(p_180_out__34_carry_n_0),
        .CO({p_180_out__34_carry__0_n_0,p_180_out__34_carry__0_n_1,p_180_out__34_carry__0_n_2,p_180_out__34_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(data_in[4:1]),
        .O({p_180_out__34_carry__0_n_4,p_180_out__34_carry__0_n_5,p_180_out__34_carry__0_n_6,p_180_out__34_carry__0_n_7}),
        .S({p_180_out__34_carry__0_i_1_n_0,p_180_out__34_carry__0_i_2_n_0,p_180_out__34_carry__0_i_3_n_0,p_180_out__34_carry__0_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    p_180_out__34_carry__0_i_1
       (.I0(data_in[4]),
        .I1(data_in[7]),
        .O(p_180_out__34_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_180_out__34_carry__0_i_2
       (.I0(data_in[3]),
        .I1(data_in[6]),
        .O(p_180_out__34_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_180_out__34_carry__0_i_3
       (.I0(data_in[2]),
        .I1(data_in[5]),
        .O(p_180_out__34_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_180_out__34_carry__0_i_4
       (.I0(data_in[1]),
        .I1(data_in[4]),
        .O(p_180_out__34_carry__0_i_4_n_0));
  CARRY4 p_180_out__34_carry__1
       (.CI(p_180_out__34_carry__0_n_0),
        .CO({p_180_out__34_carry__1_n_0,p_180_out__34_carry__1_n_1,p_180_out__34_carry__1_n_2,p_180_out__34_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(data_in[8:5]),
        .O({p_180_out__34_carry__1_n_4,p_180_out__34_carry__1_n_5,p_180_out__34_carry__1_n_6,p_180_out__34_carry__1_n_7}),
        .S({p_180_out__34_carry__1_i_1_n_0,p_180_out__34_carry__1_i_2_n_0,p_180_out__34_carry__1_i_3_n_0,p_180_out__34_carry__1_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    p_180_out__34_carry__1_i_1
       (.I0(data_in[8]),
        .I1(data_in[11]),
        .O(p_180_out__34_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_180_out__34_carry__1_i_2
       (.I0(data_in[7]),
        .I1(data_in[10]),
        .O(p_180_out__34_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_180_out__34_carry__1_i_3
       (.I0(data_in[6]),
        .I1(data_in[9]),
        .O(p_180_out__34_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_180_out__34_carry__1_i_4
       (.I0(data_in[5]),
        .I1(data_in[8]),
        .O(p_180_out__34_carry__1_i_4_n_0));
  CARRY4 p_180_out__34_carry__2
       (.CI(p_180_out__34_carry__1_n_0),
        .CO({p_180_out__34_carry__2_n_0,p_180_out__34_carry__2_n_1,p_180_out__34_carry__2_n_2,p_180_out__34_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({data_in[15],data_in[11:9]}),
        .O({p_180_out__34_carry__2_n_4,p_180_out__34_carry__2_n_5,p_180_out__34_carry__2_n_6,p_180_out__34_carry__2_n_7}),
        .S({p_180_out__34_carry__2_i_1_n_0,p_180_out__34_carry__2_i_2_n_0,p_180_out__34_carry__2_i_3_n_0,p_180_out__34_carry__2_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    p_180_out__34_carry__2_i_1
       (.I0(data_in[15]),
        .I1(data_in[12]),
        .O(p_180_out__34_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_180_out__34_carry__2_i_2
       (.I0(data_in[11]),
        .I1(data_in[14]),
        .O(p_180_out__34_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_180_out__34_carry__2_i_3
       (.I0(data_in[10]),
        .I1(data_in[13]),
        .O(p_180_out__34_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_180_out__34_carry__2_i_4
       (.I0(data_in[9]),
        .I1(data_in[12]),
        .O(p_180_out__34_carry__2_i_4_n_0));
  CARRY4 p_180_out__34_carry__3
       (.CI(p_180_out__34_carry__2_n_0),
        .CO({p_180_out__34_carry__3_n_0,NLW_p_180_out__34_carry__3_CO_UNCONNECTED[2],p_180_out__34_carry__3_n_2,p_180_out__34_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b1,data_in[14:13]}),
        .O({NLW_p_180_out__34_carry__3_O_UNCONNECTED[3],p_180_out__34_carry__3_n_5,p_180_out__34_carry__3_n_6,p_180_out__34_carry__3_n_7}),
        .S({1'b1,data_in[15],p_180_out__34_carry__3_i_1_n_0,p_180_out__34_carry__3_i_2_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    p_180_out__34_carry__3_i_1
       (.I0(data_in[14]),
        .O(p_180_out__34_carry__3_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_180_out__34_carry__3_i_2
       (.I0(data_in[13]),
        .O(p_180_out__34_carry__3_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_180_out__34_carry_i_1
       (.I0(data_in[0]),
        .I1(data_in[3]),
        .O(p_180_out__34_carry_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_180_out__34_carry_i_2
       (.I0(data_in[2]),
        .O(p_180_out__34_carry_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_180_out__34_carry_i_3
       (.I0(data_in[1]),
        .O(p_180_out__34_carry_i_3_n_0));
  CARRY4 p_180_out__72_carry
       (.CI(1'b0),
        .CO({p_180_out__72_carry_n_0,p_180_out__72_carry_n_1,p_180_out__72_carry_n_2,p_180_out__72_carry_n_3}),
        .CYINIT(1'b0),
        .DI({data_in[1:0],1'b0,1'b1}),
        .O({p_180_out__72_carry_n_4,p_180_out__72_carry_n_5,p_180_out__72_carry_n_6,NLW_p_180_out__72_carry_O_UNCONNECTED[0]}),
        .S({p_180_out__72_carry_i_1_n_0,p_180_out__72_carry_i_2_n_0,p_180_out__72_carry_i_3_n_0,data_in[0]}));
  CARRY4 p_180_out__72_carry__0
       (.CI(p_180_out__72_carry_n_0),
        .CO({p_180_out__72_carry__0_n_0,p_180_out__72_carry__0_n_1,p_180_out__72_carry__0_n_2,p_180_out__72_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(data_in[5:2]),
        .O({p_180_out__72_carry__0_n_4,p_180_out__72_carry__0_n_5,p_180_out__72_carry__0_n_6,p_180_out__72_carry__0_n_7}),
        .S({p_180_out__72_carry__0_i_1_n_0,p_180_out__72_carry__0_i_2_n_0,p_180_out__72_carry__0_i_3_n_0,p_180_out__72_carry__0_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    p_180_out__72_carry__0_i_1
       (.I0(data_in[5]),
        .I1(data_in[7]),
        .O(p_180_out__72_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_180_out__72_carry__0_i_2
       (.I0(data_in[4]),
        .I1(data_in[6]),
        .O(p_180_out__72_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_180_out__72_carry__0_i_3
       (.I0(data_in[3]),
        .I1(data_in[5]),
        .O(p_180_out__72_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_180_out__72_carry__0_i_4
       (.I0(data_in[2]),
        .I1(data_in[4]),
        .O(p_180_out__72_carry__0_i_4_n_0));
  CARRY4 p_180_out__72_carry__1
       (.CI(p_180_out__72_carry__0_n_0),
        .CO({p_180_out__72_carry__1_n_0,p_180_out__72_carry__1_n_1,p_180_out__72_carry__1_n_2,p_180_out__72_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(data_in[9:6]),
        .O({p_180_out__72_carry__1_n_4,p_180_out__72_carry__1_n_5,p_180_out__72_carry__1_n_6,p_180_out__72_carry__1_n_7}),
        .S({p_180_out__72_carry__1_i_1_n_0,p_180_out__72_carry__1_i_2_n_0,p_180_out__72_carry__1_i_3_n_0,p_180_out__72_carry__1_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    p_180_out__72_carry__1_i_1
       (.I0(data_in[9]),
        .I1(data_in[11]),
        .O(p_180_out__72_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_180_out__72_carry__1_i_2
       (.I0(data_in[8]),
        .I1(data_in[10]),
        .O(p_180_out__72_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_180_out__72_carry__1_i_3
       (.I0(data_in[7]),
        .I1(data_in[9]),
        .O(p_180_out__72_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_180_out__72_carry__1_i_4
       (.I0(data_in[6]),
        .I1(data_in[8]),
        .O(p_180_out__72_carry__1_i_4_n_0));
  CARRY4 p_180_out__72_carry__2
       (.CI(p_180_out__72_carry__1_n_0),
        .CO({p_180_out__72_carry__2_n_0,p_180_out__72_carry__2_n_1,p_180_out__72_carry__2_n_2,p_180_out__72_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({p_180_out__72_carry__2_i_1_n_0,data_in[14],data_in[11:10]}),
        .O({p_180_out__72_carry__2_n_4,p_180_out__72_carry__2_n_5,p_180_out__72_carry__2_n_6,p_180_out__72_carry__2_n_7}),
        .S({p_180_out__72_carry__2_i_2_n_0,p_180_out__72_carry__2_i_3_n_0,p_180_out__72_carry__2_i_4_n_0,p_180_out__72_carry__2_i_5_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    p_180_out__72_carry__2_i_1
       (.I0(data_in[14]),
        .O(p_180_out__72_carry__2_i_1_n_0));
  LUT3 #(
    .INIT(8'h69)) 
    p_180_out__72_carry__2_i_2
       (.I0(data_in[14]),
        .I1(data_in[15]),
        .I2(data_in[13]),
        .O(p_180_out__72_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_180_out__72_carry__2_i_3
       (.I0(data_in[14]),
        .I1(data_in[12]),
        .O(p_180_out__72_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_180_out__72_carry__2_i_4
       (.I0(data_in[11]),
        .I1(data_in[13]),
        .O(p_180_out__72_carry__2_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_180_out__72_carry__2_i_5
       (.I0(data_in[10]),
        .I1(data_in[12]),
        .O(p_180_out__72_carry__2_i_5_n_0));
  CARRY4 p_180_out__72_carry__3
       (.CI(p_180_out__72_carry__2_n_0),
        .CO({p_180_out__72_carry__3_n_0,NLW_p_180_out__72_carry__3_CO_UNCONNECTED[2],p_180_out__72_carry__3_n_2,p_180_out__72_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,p_180_out__72_carry__3_i_1_n_0,data_in[14],p_180_out__72_carry__3_i_2_n_0}),
        .O({NLW_p_180_out__72_carry__3_O_UNCONNECTED[3],p_180_out__72_carry__3_n_5,p_180_out__72_carry__3_n_6,p_180_out__72_carry__3_n_7}),
        .S({1'b1,data_in[15],p_180_out__72_carry__3_i_3_n_0,p_180_out__72_carry__3_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    p_180_out__72_carry__3_i_1
       (.I0(data_in[15]),
        .O(p_180_out__72_carry__3_i_1_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p_180_out__72_carry__3_i_2
       (.I0(data_in[13]),
        .I1(data_in[15]),
        .O(p_180_out__72_carry__3_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_180_out__72_carry__3_i_3
       (.I0(data_in[14]),
        .I1(data_in[15]),
        .O(p_180_out__72_carry__3_i_3_n_0));
  LUT3 #(
    .INIT(8'h87)) 
    p_180_out__72_carry__3_i_4
       (.I0(data_in[15]),
        .I1(data_in[13]),
        .I2(data_in[14]),
        .O(p_180_out__72_carry__3_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_180_out__72_carry_i_1
       (.I0(data_in[1]),
        .I1(data_in[3]),
        .O(p_180_out__72_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_180_out__72_carry_i_2
       (.I0(data_in[0]),
        .I1(data_in[2]),
        .O(p_180_out__72_carry_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_180_out__72_carry_i_3
       (.I0(data_in[1]),
        .O(p_180_out__72_carry_i_3_n_0));
  CARRY4 p_181_out__0_carry
       (.CI(1'b0),
        .CO({p_181_out__0_carry_n_0,p_181_out__0_carry_n_1,p_181_out__0_carry_n_2,p_181_out__0_carry_n_3}),
        .CYINIT(1'b0),
        .DI({data_in[4:2],1'b0}),
        .O({p_181_out__0_carry_n_4,p_181_out__0_carry_n_5,p_181_out__0_carry_n_6,NLW_p_181_out__0_carry_O_UNCONNECTED[0]}),
        .S({p_181_out__0_carry_i_1_n_0,p_181_out__0_carry_i_2_n_0,p_181_out__0_carry_i_3_n_0,data_in[1]}));
  CARRY4 p_181_out__0_carry__0
       (.CI(p_181_out__0_carry_n_0),
        .CO({p_181_out__0_carry__0_n_0,p_181_out__0_carry__0_n_1,p_181_out__0_carry__0_n_2,p_181_out__0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(data_in[8:5]),
        .O({p_181_out__0_carry__0_n_4,p_181_out__0_carry__0_n_5,p_181_out__0_carry__0_n_6,p_181_out__0_carry__0_n_7}),
        .S({p_181_out__0_carry__0_i_1_n_0,p_181_out__0_carry__0_i_2_n_0,p_181_out__0_carry__0_i_3_n_0,p_181_out__0_carry__0_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    p_181_out__0_carry__0_i_1
       (.I0(data_in[8]),
        .I1(data_in[6]),
        .O(p_181_out__0_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_181_out__0_carry__0_i_2
       (.I0(data_in[7]),
        .I1(data_in[5]),
        .O(p_181_out__0_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_181_out__0_carry__0_i_3
       (.I0(data_in[6]),
        .I1(data_in[4]),
        .O(p_181_out__0_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_181_out__0_carry__0_i_4
       (.I0(data_in[5]),
        .I1(data_in[3]),
        .O(p_181_out__0_carry__0_i_4_n_0));
  CARRY4 p_181_out__0_carry__1
       (.CI(p_181_out__0_carry__0_n_0),
        .CO({p_181_out__0_carry__1_n_0,p_181_out__0_carry__1_n_1,p_181_out__0_carry__1_n_2,p_181_out__0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(data_in[12:9]),
        .O({p_181_out__0_carry__1_n_4,p_181_out__0_carry__1_n_5,p_181_out__0_carry__1_n_6,p_181_out__0_carry__1_n_7}),
        .S({p_181_out__0_carry__1_i_1_n_0,p_181_out__0_carry__1_i_2_n_0,p_181_out__0_carry__1_i_3_n_0,p_181_out__0_carry__1_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    p_181_out__0_carry__1_i_1
       (.I0(data_in[12]),
        .I1(data_in[10]),
        .O(p_181_out__0_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_181_out__0_carry__1_i_2
       (.I0(data_in[11]),
        .I1(data_in[9]),
        .O(p_181_out__0_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_181_out__0_carry__1_i_3
       (.I0(data_in[10]),
        .I1(data_in[8]),
        .O(p_181_out__0_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_181_out__0_carry__1_i_4
       (.I0(data_in[9]),
        .I1(data_in[7]),
        .O(p_181_out__0_carry__1_i_4_n_0));
  CARRY4 p_181_out__0_carry__2
       (.CI(p_181_out__0_carry__1_n_0),
        .CO({p_181_out__0_carry__2_n_0,p_181_out__0_carry__2_n_1,p_181_out__0_carry__2_n_2,p_181_out__0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({data_in[14:13],data_in[14:13]}),
        .O({p_181_out__0_carry__2_n_4,p_181_out__0_carry__2_n_5,p_181_out__0_carry__2_n_6,p_181_out__0_carry__2_n_7}),
        .S({p_181_out__0_carry__2_i_1_n_0,p_181_out__0_carry__2_i_2_n_0,p_181_out__0_carry__2_i_3_n_0,p_181_out__0_carry__2_i_4_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    p_181_out__0_carry__2_i_1
       (.I0(data_in[14]),
        .O(p_181_out__0_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_181_out__0_carry__2_i_2
       (.I0(data_in[15]),
        .I1(data_in[13]),
        .O(p_181_out__0_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_181_out__0_carry__2_i_3
       (.I0(data_in[14]),
        .I1(data_in[12]),
        .O(p_181_out__0_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_181_out__0_carry__2_i_4
       (.I0(data_in[13]),
        .I1(data_in[11]),
        .O(p_181_out__0_carry__2_i_4_n_0));
  CARRY4 p_181_out__0_carry__3
       (.CI(p_181_out__0_carry__2_n_0),
        .CO({NLW_p_181_out__0_carry__3_CO_UNCONNECTED[3:2],p_181_out__0_carry__3_n_2,NLW_p_181_out__0_carry__3_CO_UNCONNECTED[0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_p_181_out__0_carry__3_O_UNCONNECTED[3:1],p_181_out__0_carry__3_n_7}),
        .S({1'b0,1'b0,1'b1,p_181_out__0_carry__3_i_1_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    p_181_out__0_carry__3_i_1
       (.I0(data_in[15]),
        .O(p_181_out__0_carry__3_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_181_out__0_carry_i_1
       (.I0(data_in[4]),
        .I1(data_in[2]),
        .O(p_181_out__0_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_181_out__0_carry_i_2
       (.I0(data_in[3]),
        .I1(data_in[1]),
        .O(p_181_out__0_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_181_out__0_carry_i_3
       (.I0(data_in[2]),
        .I1(data_in[0]),
        .O(p_181_out__0_carry_i_3_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 p_181_out__115_carry
       (.CI(1'b0),
        .CO({p_181_out__115_carry_n_0,p_181_out__115_carry_n_1,p_181_out__115_carry_n_2,p_181_out__115_carry_n_3}),
        .CYINIT(1'b0),
        .DI({p_181_out__115_carry_i_1_n_0,p_181_out__115_carry_i_2_n_0,p_181_out__115_carry_i_3_n_0,p_181_out__115_carry_i_4_n_0}),
        .O(p_181_out[7:4]),
        .S({p_181_out__115_carry_i_5_n_0,p_181_out__115_carry_i_6_n_0,p_181_out__115_carry_i_7_n_0,p_181_out__115_carry_i_8_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 p_181_out__115_carry__0
       (.CI(p_181_out__115_carry_n_0),
        .CO({p_181_out__115_carry__0_n_0,p_181_out__115_carry__0_n_1,p_181_out__115_carry__0_n_2,p_181_out__115_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({p_181_out__115_carry__0_i_1_n_0,p_181_out__115_carry__0_i_2_n_0,p_181_out__115_carry__0_i_3_n_0,p_181_out__115_carry__0_i_4_n_0}),
        .O(p_181_out[11:8]),
        .S({p_181_out__115_carry__0_i_5_n_0,p_181_out__115_carry__0_i_6_n_0,p_181_out__115_carry__0_i_7_n_0,p_181_out__115_carry__0_i_8_n_0}));
  (* HLUTNM = "lutpair24" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p_181_out__115_carry__0_i_1
       (.I0(p_181_out__74_carry_n_6),
        .I1(p_181_out__0_carry__0_n_5),
        .I2(p_181_out__34_carry__0_n_7),
        .O(p_181_out__115_carry__0_i_1_n_0));
  (* HLUTNM = "lutpair23" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p_181_out__115_carry__0_i_2
       (.I0(p_181_out__74_carry_n_7),
        .I1(p_181_out__0_carry__0_n_6),
        .I2(p_181_out__34_carry_n_4),
        .O(p_181_out__115_carry__0_i_2_n_0));
  (* HLUTNM = "lutpair22" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p_181_out__115_carry__0_i_3
       (.I0(data_in[8]),
        .I1(p_181_out__0_carry__0_n_7),
        .I2(p_181_out__34_carry_n_5),
        .O(p_181_out__115_carry__0_i_3_n_0));
  (* HLUTNM = "lutpair21" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p_181_out__115_carry__0_i_4
       (.I0(data_in[7]),
        .I1(p_181_out__0_carry_n_4),
        .I2(p_181_out__34_carry_n_6),
        .O(p_181_out__115_carry__0_i_4_n_0));
  (* HLUTNM = "lutpair25" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p_181_out__115_carry__0_i_5
       (.I0(p_181_out__74_carry_n_5),
        .I1(p_181_out__0_carry__0_n_4),
        .I2(p_181_out__34_carry__0_n_6),
        .I3(p_181_out__115_carry__0_i_1_n_0),
        .O(p_181_out__115_carry__0_i_5_n_0));
  (* HLUTNM = "lutpair24" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p_181_out__115_carry__0_i_6
       (.I0(p_181_out__74_carry_n_6),
        .I1(p_181_out__0_carry__0_n_5),
        .I2(p_181_out__34_carry__0_n_7),
        .I3(p_181_out__115_carry__0_i_2_n_0),
        .O(p_181_out__115_carry__0_i_6_n_0));
  (* HLUTNM = "lutpair23" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p_181_out__115_carry__0_i_7
       (.I0(p_181_out__74_carry_n_7),
        .I1(p_181_out__0_carry__0_n_6),
        .I2(p_181_out__34_carry_n_4),
        .I3(p_181_out__115_carry__0_i_3_n_0),
        .O(p_181_out__115_carry__0_i_7_n_0));
  (* HLUTNM = "lutpair22" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p_181_out__115_carry__0_i_8
       (.I0(data_in[8]),
        .I1(p_181_out__0_carry__0_n_7),
        .I2(p_181_out__34_carry_n_5),
        .I3(p_181_out__115_carry__0_i_4_n_0),
        .O(p_181_out__115_carry__0_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 p_181_out__115_carry__1
       (.CI(p_181_out__115_carry__0_n_0),
        .CO({p_181_out__115_carry__1_n_0,p_181_out__115_carry__1_n_1,p_181_out__115_carry__1_n_2,p_181_out__115_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({p_181_out__115_carry__1_i_1_n_0,p_181_out__115_carry__1_i_2_n_0,p_181_out__115_carry__1_i_3_n_0,p_181_out__115_carry__1_i_4_n_0}),
        .O(p_181_out[15:12]),
        .S({p_181_out__115_carry__1_i_5_n_0,p_181_out__115_carry__1_i_6_n_0,p_181_out__115_carry__1_i_7_n_0,p_181_out__115_carry__1_i_8_n_0}));
  (* HLUTNM = "lutpair28" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p_181_out__115_carry__1_i_1
       (.I0(p_181_out__74_carry__0_n_6),
        .I1(p_181_out__0_carry__1_n_5),
        .I2(p_181_out__34_carry__1_n_7),
        .O(p_181_out__115_carry__1_i_1_n_0));
  (* HLUTNM = "lutpair27" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p_181_out__115_carry__1_i_2
       (.I0(p_181_out__74_carry__0_n_7),
        .I1(p_181_out__0_carry__1_n_6),
        .I2(p_181_out__34_carry__0_n_4),
        .O(p_181_out__115_carry__1_i_2_n_0));
  (* HLUTNM = "lutpair26" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p_181_out__115_carry__1_i_3
       (.I0(p_181_out__74_carry_n_4),
        .I1(p_181_out__0_carry__1_n_7),
        .I2(p_181_out__34_carry__0_n_5),
        .O(p_181_out__115_carry__1_i_3_n_0));
  (* HLUTNM = "lutpair25" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p_181_out__115_carry__1_i_4
       (.I0(p_181_out__74_carry_n_5),
        .I1(p_181_out__0_carry__0_n_4),
        .I2(p_181_out__34_carry__0_n_6),
        .O(p_181_out__115_carry__1_i_4_n_0));
  (* HLUTNM = "lutpair29" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p_181_out__115_carry__1_i_5
       (.I0(p_181_out__74_carry__0_n_5),
        .I1(p_181_out__0_carry__1_n_4),
        .I2(p_181_out__34_carry__1_n_6),
        .I3(p_181_out__115_carry__1_i_1_n_0),
        .O(p_181_out__115_carry__1_i_5_n_0));
  (* HLUTNM = "lutpair28" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p_181_out__115_carry__1_i_6
       (.I0(p_181_out__74_carry__0_n_6),
        .I1(p_181_out__0_carry__1_n_5),
        .I2(p_181_out__34_carry__1_n_7),
        .I3(p_181_out__115_carry__1_i_2_n_0),
        .O(p_181_out__115_carry__1_i_6_n_0));
  (* HLUTNM = "lutpair27" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p_181_out__115_carry__1_i_7
       (.I0(p_181_out__74_carry__0_n_7),
        .I1(p_181_out__0_carry__1_n_6),
        .I2(p_181_out__34_carry__0_n_4),
        .I3(p_181_out__115_carry__1_i_3_n_0),
        .O(p_181_out__115_carry__1_i_7_n_0));
  (* HLUTNM = "lutpair26" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p_181_out__115_carry__1_i_8
       (.I0(p_181_out__74_carry_n_4),
        .I1(p_181_out__0_carry__1_n_7),
        .I2(p_181_out__34_carry__0_n_5),
        .I3(p_181_out__115_carry__1_i_4_n_0),
        .O(p_181_out__115_carry__1_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 p_181_out__115_carry__2
       (.CI(p_181_out__115_carry__1_n_0),
        .CO({p_181_out__115_carry__2_n_0,p_181_out__115_carry__2_n_1,p_181_out__115_carry__2_n_2,p_181_out__115_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({p_181_out__115_carry__2_i_1_n_0,p_181_out__115_carry__2_i_2_n_0,p_181_out__115_carry__2_i_3_n_0,p_181_out__115_carry__2_i_4_n_0}),
        .O(p_181_out[19:16]),
        .S({p_181_out__115_carry__2_i_5_n_0,p_181_out__115_carry__2_i_6_n_0,p_181_out__115_carry__2_i_7_n_0,p_181_out__115_carry__2_i_8_n_0}));
  (* HLUTNM = "lutpair32" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p_181_out__115_carry__2_i_1
       (.I0(p_181_out__74_carry__1_n_6),
        .I1(p_181_out__0_carry__2_n_5),
        .I2(p_181_out__34_carry__2_n_7),
        .O(p_181_out__115_carry__2_i_1_n_0));
  (* HLUTNM = "lutpair31" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p_181_out__115_carry__2_i_2
       (.I0(p_181_out__74_carry__1_n_7),
        .I1(p_181_out__0_carry__2_n_6),
        .I2(p_181_out__34_carry__1_n_4),
        .O(p_181_out__115_carry__2_i_2_n_0));
  (* HLUTNM = "lutpair30" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p_181_out__115_carry__2_i_3
       (.I0(p_181_out__74_carry__0_n_4),
        .I1(p_181_out__0_carry__2_n_7),
        .I2(p_181_out__34_carry__1_n_5),
        .O(p_181_out__115_carry__2_i_3_n_0));
  (* HLUTNM = "lutpair29" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p_181_out__115_carry__2_i_4
       (.I0(p_181_out__74_carry__0_n_5),
        .I1(p_181_out__0_carry__1_n_4),
        .I2(p_181_out__34_carry__1_n_6),
        .O(p_181_out__115_carry__2_i_4_n_0));
  (* HLUTNM = "lutpair33" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p_181_out__115_carry__2_i_5
       (.I0(p_181_out__74_carry__1_n_5),
        .I1(p_181_out__0_carry__2_n_4),
        .I2(p_181_out__34_carry__2_n_6),
        .I3(p_181_out__115_carry__2_i_1_n_0),
        .O(p_181_out__115_carry__2_i_5_n_0));
  (* HLUTNM = "lutpair32" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p_181_out__115_carry__2_i_6
       (.I0(p_181_out__74_carry__1_n_6),
        .I1(p_181_out__0_carry__2_n_5),
        .I2(p_181_out__34_carry__2_n_7),
        .I3(p_181_out__115_carry__2_i_2_n_0),
        .O(p_181_out__115_carry__2_i_6_n_0));
  (* HLUTNM = "lutpair31" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p_181_out__115_carry__2_i_7
       (.I0(p_181_out__74_carry__1_n_7),
        .I1(p_181_out__0_carry__2_n_6),
        .I2(p_181_out__34_carry__1_n_4),
        .I3(p_181_out__115_carry__2_i_3_n_0),
        .O(p_181_out__115_carry__2_i_7_n_0));
  (* HLUTNM = "lutpair30" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p_181_out__115_carry__2_i_8
       (.I0(p_181_out__74_carry__0_n_4),
        .I1(p_181_out__0_carry__2_n_7),
        .I2(p_181_out__34_carry__1_n_5),
        .I3(p_181_out__115_carry__2_i_4_n_0),
        .O(p_181_out__115_carry__2_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 p_181_out__115_carry__3
       (.CI(p_181_out__115_carry__2_n_0),
        .CO({p_181_out__115_carry__3_n_0,p_181_out__115_carry__3_n_1,p_181_out__115_carry__3_n_2,p_181_out__115_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({p_181_out__115_carry__3_i_1_n_0,p_181_out__115_carry__3_i_2_n_0,p_181_out__115_carry__3_i_3_n_0,p_181_out__115_carry__3_i_4_n_0}),
        .O(p_181_out[23:20]),
        .S({p_181_out__115_carry__3_i_5_n_0,p_181_out__115_carry__3_i_6_n_0,p_181_out__115_carry__3_i_7_n_0,p_181_out__115_carry__3_i_8_n_0}));
  LUT2 #(
    .INIT(4'h8)) 
    p_181_out__115_carry__3_i_1
       (.I0(p_181_out__74_carry__2_n_6),
        .I1(p_181_out__34_carry__3_n_7),
        .O(p_181_out__115_carry__3_i_1_n_0));
  LUT3 #(
    .INIT(8'hE8)) 
    p_181_out__115_carry__3_i_2
       (.I0(p_181_out__74_carry__2_n_7),
        .I1(p_181_out__0_carry__3_n_2),
        .I2(p_181_out__34_carry__2_n_4),
        .O(p_181_out__115_carry__3_i_2_n_0));
  (* HLUTNM = "lutpair34" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p_181_out__115_carry__3_i_3
       (.I0(p_181_out__74_carry__1_n_4),
        .I1(p_181_out__0_carry__3_n_7),
        .I2(p_181_out__34_carry__2_n_5),
        .O(p_181_out__115_carry__3_i_3_n_0));
  (* HLUTNM = "lutpair33" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p_181_out__115_carry__3_i_4
       (.I0(p_181_out__74_carry__1_n_5),
        .I1(p_181_out__0_carry__2_n_4),
        .I2(p_181_out__34_carry__2_n_6),
        .O(p_181_out__115_carry__3_i_4_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    p_181_out__115_carry__3_i_5
       (.I0(p_181_out__34_carry__3_n_7),
        .I1(p_181_out__74_carry__2_n_6),
        .I2(p_181_out__34_carry__3_n_6),
        .I3(p_181_out__74_carry__2_n_5),
        .O(p_181_out__115_carry__3_i_5_n_0));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    p_181_out__115_carry__3_i_6
       (.I0(p_181_out__34_carry__2_n_4),
        .I1(p_181_out__0_carry__3_n_2),
        .I2(p_181_out__74_carry__2_n_7),
        .I3(p_181_out__34_carry__3_n_7),
        .I4(p_181_out__74_carry__2_n_6),
        .O(p_181_out__115_carry__3_i_6_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    p_181_out__115_carry__3_i_7
       (.I0(p_181_out__115_carry__3_i_3_n_0),
        .I1(p_181_out__74_carry__2_n_7),
        .I2(p_181_out__0_carry__3_n_2),
        .I3(p_181_out__34_carry__2_n_4),
        .O(p_181_out__115_carry__3_i_7_n_0));
  (* HLUTNM = "lutpair34" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p_181_out__115_carry__3_i_8
       (.I0(p_181_out__74_carry__1_n_4),
        .I1(p_181_out__0_carry__3_n_7),
        .I2(p_181_out__34_carry__2_n_5),
        .I3(p_181_out__115_carry__3_i_4_n_0),
        .O(p_181_out__115_carry__3_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 p_181_out__115_carry__4
       (.CI(p_181_out__115_carry__3_n_0),
        .CO({NLW_p_181_out__115_carry__4_CO_UNCONNECTED[3:1],p_181_out__115_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,p_181_out__115_carry__4_i_1_n_0}),
        .O({NLW_p_181_out__115_carry__4_O_UNCONNECTED[3:2],p_181_out[25:24]}),
        .S({1'b0,1'b0,p_181_out__115_carry__4_i_2_n_0,p_181_out__115_carry__4_i_3_n_0}));
  LUT2 #(
    .INIT(4'h8)) 
    p_181_out__115_carry__4_i_1
       (.I0(p_181_out__74_carry__2_n_5),
        .I1(p_181_out__34_carry__3_n_6),
        .O(p_181_out__115_carry__4_i_1_n_0));
  LUT3 #(
    .INIT(8'h95)) 
    p_181_out__115_carry__4_i_2
       (.I0(p_181_out__115_carry__4_i_4_n_3),
        .I1(p_181_out__34_carry__3_n_1),
        .I2(p_181_out__74_carry__2_n_4),
        .O(p_181_out__115_carry__4_i_2_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    p_181_out__115_carry__4_i_3
       (.I0(p_181_out__34_carry__3_n_6),
        .I1(p_181_out__74_carry__2_n_5),
        .I2(p_181_out__34_carry__3_n_1),
        .I3(p_181_out__74_carry__2_n_4),
        .O(p_181_out__115_carry__4_i_3_n_0));
  CARRY4 p_181_out__115_carry__4_i_4
       (.CI(p_181_out__74_carry__2_n_0),
        .CO({NLW_p_181_out__115_carry__4_i_4_CO_UNCONNECTED[3:1],p_181_out__115_carry__4_i_4_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_p_181_out__115_carry__4_i_4_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,1'b0,1'b1}));
  (* HLUTNM = "lutpair20" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p_181_out__115_carry_i_1
       (.I0(data_in[6]),
        .I1(p_181_out__0_carry_n_5),
        .I2(data_in[0]),
        .O(p_181_out__115_carry_i_1_n_0));
  (* HLUTNM = "lutpair19" *) 
  LUT2 #(
    .INIT(4'h8)) 
    p_181_out__115_carry_i_2
       (.I0(data_in[5]),
        .I1(p_181_out__0_carry_n_6),
        .O(p_181_out__115_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p_181_out__115_carry_i_3
       (.I0(data_in[4]),
        .I1(data_in[1]),
        .O(p_181_out__115_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p_181_out__115_carry_i_4
       (.I0(data_in[3]),
        .I1(data_in[0]),
        .O(p_181_out__115_carry_i_4_n_0));
  (* HLUTNM = "lutpair21" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p_181_out__115_carry_i_5
       (.I0(data_in[7]),
        .I1(p_181_out__0_carry_n_4),
        .I2(p_181_out__34_carry_n_6),
        .I3(p_181_out__115_carry_i_1_n_0),
        .O(p_181_out__115_carry_i_5_n_0));
  (* HLUTNM = "lutpair20" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p_181_out__115_carry_i_6
       (.I0(data_in[6]),
        .I1(p_181_out__0_carry_n_5),
        .I2(data_in[0]),
        .I3(p_181_out__115_carry_i_2_n_0),
        .O(p_181_out__115_carry_i_6_n_0));
  (* HLUTNM = "lutpair19" *) 
  LUT4 #(
    .INIT(16'h9666)) 
    p_181_out__115_carry_i_7
       (.I0(data_in[5]),
        .I1(p_181_out__0_carry_n_6),
        .I2(data_in[1]),
        .I3(data_in[4]),
        .O(p_181_out__115_carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    p_181_out__115_carry_i_8
       (.I0(data_in[0]),
        .I1(data_in[3]),
        .I2(data_in[1]),
        .I3(data_in[4]),
        .O(p_181_out__115_carry_i_8_n_0));
  CARRY4 p_181_out__34_carry
       (.CI(1'b0),
        .CO({p_181_out__34_carry_n_0,p_181_out__34_carry_n_1,p_181_out__34_carry_n_2,p_181_out__34_carry_n_3}),
        .CYINIT(1'b0),
        .DI({data_in[1:0],1'b0,1'b1}),
        .O({p_181_out__34_carry_n_4,p_181_out__34_carry_n_5,p_181_out__34_carry_n_6,NLW_p_181_out__34_carry_O_UNCONNECTED[0]}),
        .S({p_181_out__34_carry_i_1_n_0,p_181_out__34_carry_i_2_n_0,p_181_out__34_carry_i_3_n_0,data_in[0]}));
  CARRY4 p_181_out__34_carry__0
       (.CI(p_181_out__34_carry_n_0),
        .CO({p_181_out__34_carry__0_n_0,p_181_out__34_carry__0_n_1,p_181_out__34_carry__0_n_2,p_181_out__34_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(data_in[5:2]),
        .O({p_181_out__34_carry__0_n_4,p_181_out__34_carry__0_n_5,p_181_out__34_carry__0_n_6,p_181_out__34_carry__0_n_7}),
        .S({p_181_out__34_carry__0_i_1_n_0,p_181_out__34_carry__0_i_2_n_0,p_181_out__34_carry__0_i_3_n_0,p_181_out__34_carry__0_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    p_181_out__34_carry__0_i_1
       (.I0(data_in[5]),
        .I1(data_in[7]),
        .O(p_181_out__34_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_181_out__34_carry__0_i_2
       (.I0(data_in[4]),
        .I1(data_in[6]),
        .O(p_181_out__34_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_181_out__34_carry__0_i_3
       (.I0(data_in[3]),
        .I1(data_in[5]),
        .O(p_181_out__34_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_181_out__34_carry__0_i_4
       (.I0(data_in[2]),
        .I1(data_in[4]),
        .O(p_181_out__34_carry__0_i_4_n_0));
  CARRY4 p_181_out__34_carry__1
       (.CI(p_181_out__34_carry__0_n_0),
        .CO({p_181_out__34_carry__1_n_0,p_181_out__34_carry__1_n_1,p_181_out__34_carry__1_n_2,p_181_out__34_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(data_in[9:6]),
        .O({p_181_out__34_carry__1_n_4,p_181_out__34_carry__1_n_5,p_181_out__34_carry__1_n_6,p_181_out__34_carry__1_n_7}),
        .S({p_181_out__34_carry__1_i_1_n_0,p_181_out__34_carry__1_i_2_n_0,p_181_out__34_carry__1_i_3_n_0,p_181_out__34_carry__1_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    p_181_out__34_carry__1_i_1
       (.I0(data_in[9]),
        .I1(data_in[11]),
        .O(p_181_out__34_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_181_out__34_carry__1_i_2
       (.I0(data_in[8]),
        .I1(data_in[10]),
        .O(p_181_out__34_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_181_out__34_carry__1_i_3
       (.I0(data_in[7]),
        .I1(data_in[9]),
        .O(p_181_out__34_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_181_out__34_carry__1_i_4
       (.I0(data_in[6]),
        .I1(data_in[8]),
        .O(p_181_out__34_carry__1_i_4_n_0));
  CARRY4 p_181_out__34_carry__2
       (.CI(p_181_out__34_carry__1_n_0),
        .CO({p_181_out__34_carry__2_n_0,p_181_out__34_carry__2_n_1,p_181_out__34_carry__2_n_2,p_181_out__34_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI(data_in[13:10]),
        .O({p_181_out__34_carry__2_n_4,p_181_out__34_carry__2_n_5,p_181_out__34_carry__2_n_6,p_181_out__34_carry__2_n_7}),
        .S({p_181_out__34_carry__2_i_1_n_0,p_181_out__34_carry__2_i_2_n_0,p_181_out__34_carry__2_i_3_n_0,p_181_out__34_carry__2_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    p_181_out__34_carry__2_i_1
       (.I0(data_in[13]),
        .I1(data_in[15]),
        .O(p_181_out__34_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_181_out__34_carry__2_i_2
       (.I0(data_in[12]),
        .I1(data_in[14]),
        .O(p_181_out__34_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_181_out__34_carry__2_i_3
       (.I0(data_in[11]),
        .I1(data_in[13]),
        .O(p_181_out__34_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_181_out__34_carry__2_i_4
       (.I0(data_in[10]),
        .I1(data_in[12]),
        .O(p_181_out__34_carry__2_i_4_n_0));
  CARRY4 p_181_out__34_carry__3
       (.CI(p_181_out__34_carry__2_n_0),
        .CO({NLW_p_181_out__34_carry__3_CO_UNCONNECTED[3],p_181_out__34_carry__3_n_1,NLW_p_181_out__34_carry__3_CO_UNCONNECTED[1],p_181_out__34_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,data_in[14]}),
        .O({NLW_p_181_out__34_carry__3_O_UNCONNECTED[3:2],p_181_out__34_carry__3_n_6,p_181_out__34_carry__3_n_7}),
        .S({1'b0,1'b1,p_181_out__34_carry__3_i_1_n_0,p_181_out__34_carry__3_i_2_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    p_181_out__34_carry__3_i_1
       (.I0(data_in[15]),
        .O(p_181_out__34_carry__3_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_181_out__34_carry__3_i_2
       (.I0(data_in[14]),
        .O(p_181_out__34_carry__3_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_181_out__34_carry_i_1
       (.I0(data_in[1]),
        .I1(data_in[3]),
        .O(p_181_out__34_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_181_out__34_carry_i_2
       (.I0(data_in[0]),
        .I1(data_in[2]),
        .O(p_181_out__34_carry_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_181_out__34_carry_i_3
       (.I0(data_in[1]),
        .O(p_181_out__34_carry_i_3_n_0));
  CARRY4 p_181_out__74_carry
       (.CI(1'b0),
        .CO({p_181_out__74_carry_n_0,p_181_out__74_carry_n_1,p_181_out__74_carry_n_2,p_181_out__74_carry_n_3}),
        .CYINIT(1'b0),
        .DI({p_181_out__74_carry_i_1_n_0,p_181_out__74_carry_i_2_n_0,p_181_out__74_carry_i_3_n_0,1'b0}),
        .O({p_181_out__74_carry_n_4,p_181_out__74_carry_n_5,p_181_out__74_carry_n_6,p_181_out__74_carry_n_7}),
        .S({p_181_out__74_carry_i_4_n_0,p_181_out__74_carry_i_5_n_0,p_181_out__74_carry_i_6_n_0,p_181_out__74_carry_i_7_n_0}));
  CARRY4 p_181_out__74_carry__0
       (.CI(p_181_out__74_carry_n_0),
        .CO({p_181_out__74_carry__0_n_0,p_181_out__74_carry__0_n_1,p_181_out__74_carry__0_n_2,p_181_out__74_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({data_in[7],p_181_out__74_carry__0_i_1_n_0,p_181_out__74_carry__0_i_2_n_0,p_181_out__74_carry__0_i_3_n_0}),
        .O({p_181_out__74_carry__0_n_4,p_181_out__74_carry__0_n_5,p_181_out__74_carry__0_n_6,p_181_out__74_carry__0_n_7}),
        .S({p_181_out__74_carry__0_i_4_n_0,p_181_out__74_carry__0_i_5_n_0,p_181_out__74_carry__0_i_6_n_0,p_181_out__74_carry__0_i_7_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    p_181_out__74_carry__0_i_1
       (.I0(data_in[6]),
        .I1(data_in[15]),
        .O(p_181_out__74_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    p_181_out__74_carry__0_i_2
       (.I0(data_in[13]),
        .I1(data_in[4]),
        .O(p_181_out__74_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    p_181_out__74_carry__0_i_3
       (.I0(data_in[12]),
        .I1(data_in[3]),
        .O(p_181_out__74_carry__0_i_3_n_0));
  LUT3 #(
    .INIT(8'h87)) 
    p_181_out__74_carry__0_i_4
       (.I0(data_in[15]),
        .I1(data_in[6]),
        .I2(data_in[7]),
        .O(p_181_out__74_carry__0_i_4_n_0));
  LUT4 #(
    .INIT(16'h9699)) 
    p_181_out__74_carry__0_i_5
       (.I0(data_in[15]),
        .I1(data_in[6]),
        .I2(data_in[5]),
        .I3(data_in[14]),
        .O(p_181_out__74_carry__0_i_5_n_0));
  LUT4 #(
    .INIT(16'hB44B)) 
    p_181_out__74_carry__0_i_6
       (.I0(data_in[4]),
        .I1(data_in[13]),
        .I2(data_in[14]),
        .I3(data_in[5]),
        .O(p_181_out__74_carry__0_i_6_n_0));
  LUT4 #(
    .INIT(16'hB44B)) 
    p_181_out__74_carry__0_i_7
       (.I0(data_in[3]),
        .I1(data_in[12]),
        .I2(data_in[13]),
        .I3(data_in[4]),
        .O(p_181_out__74_carry__0_i_7_n_0));
  CARRY4 p_181_out__74_carry__1
       (.CI(p_181_out__74_carry__0_n_0),
        .CO({p_181_out__74_carry__1_n_0,p_181_out__74_carry__1_n_1,p_181_out__74_carry__1_n_2,p_181_out__74_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,p_181_out__74_carry__1_i_1_n_0,p_181_out__74_carry__1_i_2_n_0}),
        .O({p_181_out__74_carry__1_n_4,p_181_out__74_carry__1_n_5,p_181_out__74_carry__1_n_6,p_181_out__74_carry__1_n_7}),
        .S({p_181_out__74_carry__1_i_3_n_0,p_181_out__74_carry__1_i_4_n_0,p_181_out__74_carry__1_i_5_n_0,p_181_out__74_carry__1_i_6_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    p_181_out__74_carry__1_i_1
       (.I0(data_in[9]),
        .O(p_181_out__74_carry__1_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_181_out__74_carry__1_i_2
       (.I0(data_in[7]),
        .O(p_181_out__74_carry__1_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_181_out__74_carry__1_i_3
       (.I0(data_in[11]),
        .O(p_181_out__74_carry__1_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_181_out__74_carry__1_i_4
       (.I0(data_in[10]),
        .O(p_181_out__74_carry__1_i_4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_181_out__74_carry__1_i_5
       (.I0(data_in[8]),
        .I1(data_in[9]),
        .O(p_181_out__74_carry__1_i_5_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_181_out__74_carry__1_i_6
       (.I0(data_in[7]),
        .I1(data_in[8]),
        .O(p_181_out__74_carry__1_i_6_n_0));
  CARRY4 p_181_out__74_carry__2
       (.CI(p_181_out__74_carry__1_n_0),
        .CO({p_181_out__74_carry__2_n_0,p_181_out__74_carry__2_n_1,p_181_out__74_carry__2_n_2,p_181_out__74_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({p_181_out__74_carry__2_n_4,p_181_out__74_carry__2_n_5,p_181_out__74_carry__2_n_6,p_181_out__74_carry__2_n_7}),
        .S({data_in[15],p_181_out__74_carry__2_i_1_n_0,p_181_out__74_carry__2_i_2_n_0,p_181_out__74_carry__2_i_3_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    p_181_out__74_carry__2_i_1
       (.I0(data_in[14]),
        .O(p_181_out__74_carry__2_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_181_out__74_carry__2_i_2
       (.I0(data_in[13]),
        .O(p_181_out__74_carry__2_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_181_out__74_carry__2_i_3
       (.I0(data_in[12]),
        .O(p_181_out__74_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    p_181_out__74_carry_i_1
       (.I0(data_in[11]),
        .I1(data_in[2]),
        .O(p_181_out__74_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    p_181_out__74_carry_i_2
       (.I0(data_in[10]),
        .I1(data_in[1]),
        .O(p_181_out__74_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'hB)) 
    p_181_out__74_carry_i_3
       (.I0(data_in[9]),
        .I1(data_in[0]),
        .O(p_181_out__74_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'hB44B)) 
    p_181_out__74_carry_i_4
       (.I0(data_in[2]),
        .I1(data_in[11]),
        .I2(data_in[12]),
        .I3(data_in[3]),
        .O(p_181_out__74_carry_i_4_n_0));
  LUT4 #(
    .INIT(16'hB44B)) 
    p_181_out__74_carry_i_5
       (.I0(data_in[1]),
        .I1(data_in[10]),
        .I2(data_in[11]),
        .I3(data_in[2]),
        .O(p_181_out__74_carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h2DD2)) 
    p_181_out__74_carry_i_6
       (.I0(data_in[0]),
        .I1(data_in[9]),
        .I2(data_in[10]),
        .I3(data_in[1]),
        .O(p_181_out__74_carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    p_181_out__74_carry_i_7
       (.I0(data_in[0]),
        .I1(data_in[9]),
        .O(p_181_out__74_carry_i_7_n_0));
  CARRY4 p_182_out__11_carry
       (.CI(1'b0),
        .CO({p_182_out__11_carry_n_0,p_182_out__11_carry_n_1,p_182_out__11_carry_n_2,p_182_out__11_carry_n_3}),
        .CYINIT(1'b0),
        .DI({data_in[1:0],1'b0,1'b1}),
        .O({p_182_out__11_carry_n_4,p_182_out__11_carry_n_5,p_182_out__11_carry_n_6,NLW_p_182_out__11_carry_O_UNCONNECTED[0]}),
        .S({p_182_out__11_carry_i_1_n_0,p_182_out__11_carry_i_2_n_0,p_182_out__11_carry_i_3_n_0,data_in[0]}));
  CARRY4 p_182_out__11_carry__0
       (.CI(p_182_out__11_carry_n_0),
        .CO({p_182_out__11_carry__0_n_0,p_182_out__11_carry__0_n_1,p_182_out__11_carry__0_n_2,p_182_out__11_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(data_in[5:2]),
        .O({p_182_out__11_carry__0_n_4,p_182_out__11_carry__0_n_5,p_182_out__11_carry__0_n_6,p_182_out__11_carry__0_n_7}),
        .S({p_182_out__11_carry__0_i_1_n_0,p_182_out__11_carry__0_i_2_n_0,p_182_out__11_carry__0_i_3_n_0,p_182_out__11_carry__0_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    p_182_out__11_carry__0_i_1
       (.I0(data_in[5]),
        .I1(data_in[7]),
        .O(p_182_out__11_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_182_out__11_carry__0_i_2
       (.I0(data_in[4]),
        .I1(data_in[6]),
        .O(p_182_out__11_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_182_out__11_carry__0_i_3
       (.I0(data_in[3]),
        .I1(data_in[5]),
        .O(p_182_out__11_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_182_out__11_carry__0_i_4
       (.I0(data_in[2]),
        .I1(data_in[4]),
        .O(p_182_out__11_carry__0_i_4_n_0));
  CARRY4 p_182_out__11_carry__1
       (.CI(p_182_out__11_carry__0_n_0),
        .CO({p_182_out__11_carry__1_n_0,p_182_out__11_carry__1_n_1,p_182_out__11_carry__1_n_2,p_182_out__11_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(data_in[9:6]),
        .O({p_182_out__11_carry__1_n_4,p_182_out__11_carry__1_n_5,p_182_out__11_carry__1_n_6,p_182_out__11_carry__1_n_7}),
        .S({p_182_out__11_carry__1_i_1_n_0,p_182_out__11_carry__1_i_2_n_0,p_182_out__11_carry__1_i_3_n_0,p_182_out__11_carry__1_i_4_n_0}));
  LUT2 #(
    .INIT(4'h9)) 
    p_182_out__11_carry__1_i_1
       (.I0(data_in[9]),
        .I1(data_in[11]),
        .O(p_182_out__11_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_182_out__11_carry__1_i_2
       (.I0(data_in[8]),
        .I1(data_in[10]),
        .O(p_182_out__11_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_182_out__11_carry__1_i_3
       (.I0(data_in[7]),
        .I1(data_in[9]),
        .O(p_182_out__11_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_182_out__11_carry__1_i_4
       (.I0(data_in[6]),
        .I1(data_in[8]),
        .O(p_182_out__11_carry__1_i_4_n_0));
  CARRY4 p_182_out__11_carry__2
       (.CI(p_182_out__11_carry__1_n_0),
        .CO({p_182_out__11_carry__2_n_0,p_182_out__11_carry__2_n_1,p_182_out__11_carry__2_n_2,p_182_out__11_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI(data_in[13:10]),
        .O({p_182_out__11_carry__2_n_4,p_182_out__11_carry__2_n_5,p_182_out__11_carry__2_n_6,p_182_out__11_carry__2_n_7}),
        .S({p_182_out__11_carry__2_i_1_n_0,p_182_out__11_carry__2_i_2_n_0,p_182_out__11_carry__2_i_3_n_0,p_182_out__11_carry__2_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    p_182_out__11_carry__2_i_1
       (.I0(data_in[13]),
        .I1(data_in[15]),
        .O(p_182_out__11_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_182_out__11_carry__2_i_2
       (.I0(data_in[12]),
        .I1(data_in[14]),
        .O(p_182_out__11_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_182_out__11_carry__2_i_3
       (.I0(data_in[11]),
        .I1(data_in[13]),
        .O(p_182_out__11_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_182_out__11_carry__2_i_4
       (.I0(data_in[10]),
        .I1(data_in[12]),
        .O(p_182_out__11_carry__2_i_4_n_0));
  CARRY4 p_182_out__11_carry__3
       (.CI(p_182_out__11_carry__2_n_0),
        .CO({NLW_p_182_out__11_carry__3_CO_UNCONNECTED[3],p_182_out__11_carry__3_n_1,NLW_p_182_out__11_carry__3_CO_UNCONNECTED[1],p_182_out__11_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,data_in[14]}),
        .O({NLW_p_182_out__11_carry__3_O_UNCONNECTED[3:2],p_182_out__11_carry__3_n_6,p_182_out__11_carry__3_n_7}),
        .S({1'b0,1'b1,p_182_out__11_carry__3_i_1_n_0,p_182_out__11_carry__3_i_2_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    p_182_out__11_carry__3_i_1
       (.I0(data_in[15]),
        .O(p_182_out__11_carry__3_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_182_out__11_carry__3_i_2
       (.I0(data_in[14]),
        .O(p_182_out__11_carry__3_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_182_out__11_carry_i_1
       (.I0(data_in[1]),
        .I1(data_in[3]),
        .O(p_182_out__11_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    p_182_out__11_carry_i_2
       (.I0(data_in[0]),
        .I1(data_in[2]),
        .O(p_182_out__11_carry_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_182_out__11_carry_i_3
       (.I0(data_in[1]),
        .O(p_182_out__11_carry_i_3_n_0));
  CARRY4 p_182_out__3_carry
       (.CI(1'b0),
        .CO({p_182_out__3_carry_n_0,p_182_out__3_carry_n_1,p_182_out__3_carry_n_2,p_182_out__3_carry_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,data_in[14:13],1'b0}),
        .O({p_182_out__3_carry_n_4,p_182_out__3_carry_n_5,p_182_out__3_carry_n_6,p_182_out__3_carry_n_7}),
        .S({p_182_out__3_carry_i_1_n_0,p_182_out__3_carry_i_2_n_0,p_182_out__3_carry_i_3_n_0,data_in[12]}));
  LUT1 #(
    .INIT(2'h1)) 
    p_182_out__3_carry_i_1
       (.I0(data_in[15]),
        .O(p_182_out__3_carry_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_182_out__3_carry_i_2
       (.I0(data_in[14]),
        .O(p_182_out__3_carry_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    p_182_out__3_carry_i_3
       (.I0(data_in[13]),
        .O(p_182_out__3_carry_i_3_n_0));
  CARRY4 p_182_out__48_carry
       (.CI(1'b0),
        .CO({p_182_out__48_carry_n_0,p_182_out__48_carry_n_1,p_182_out__48_carry_n_2,p_182_out__48_carry_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,data_in[9],1'b0}),
        .O({p_182_out__48_carry_n_4,p_182_out__48_carry_n_5,p_182_out__48_carry_n_6,p_182_out__48_carry_n_7}),
        .S({data_in[11:10],p_182_out__48_carry_i_1_n_0,data_in[8]}));
  CARRY4 p_182_out__48_carry__0
       (.CI(p_182_out__48_carry_n_0),
        .CO({p_182_out__48_carry__0_n_0,p_182_out__48_carry__0_n_1,p_182_out__48_carry__0_n_2,p_182_out__48_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({p_182_out__48_carry__0_n_4,p_182_out__48_carry__0_n_5,p_182_out__48_carry__0_n_6,p_182_out__48_carry__0_n_7}),
        .S({p_182_out__48_carry__0_i_1_n_0,data_in[14:12]}));
  LUT1 #(
    .INIT(2'h1)) 
    p_182_out__48_carry__0_i_1
       (.I0(data_in[15]),
        .O(p_182_out__48_carry__0_i_1_n_0));
  CARRY4 p_182_out__48_carry__1
       (.CI(p_182_out__48_carry__0_n_0),
        .CO(NLW_p_182_out__48_carry__1_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_p_182_out__48_carry__1_O_UNCONNECTED[3:1],p_182_out__48_carry__1_n_7}),
        .S({1'b0,1'b0,1'b0,1'b1}));
  LUT1 #(
    .INIT(2'h1)) 
    p_182_out__48_carry_i_1
       (.I0(data_in[9]),
        .O(p_182_out__48_carry_i_1_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 p_182_out__64_carry
       (.CI(1'b0),
        .CO({p_182_out__64_carry_n_0,p_182_out__64_carry_n_1,p_182_out__64_carry_n_2,p_182_out__64_carry_n_3}),
        .CYINIT(1'b0),
        .DI({p_182_out__64_carry_i_1_n_0,p_182_out__64_carry_i_2_n_0,p_182_out__64_carry_i_3_n_0,p_182_out__64_carry_i_4_n_0}),
        .O(p_182_out[7:4]),
        .S({p_182_out__64_carry_i_5_n_0,p_182_out__64_carry_i_6_n_0,p_182_out__64_carry_i_7_n_0,p_182_out__64_carry_i_8_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 p_182_out__64_carry__0
       (.CI(p_182_out__64_carry_n_0),
        .CO({p_182_out__64_carry__0_n_0,p_182_out__64_carry__0_n_1,p_182_out__64_carry__0_n_2,p_182_out__64_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({p_182_out__64_carry__0_i_1_n_0,p_182_out__64_carry__0_i_2_n_0,p_182_out__64_carry__0_i_3_n_0,p_182_out__64_carry__0_i_4_n_0}),
        .O(p_182_out[11:8]),
        .S({p_182_out__64_carry__0_i_5_n_0,p_182_out__64_carry__0_i_6_n_0,p_182_out__64_carry__0_i_7_n_0,p_182_out__64_carry__0_i_8_n_0}));
  (* HLUTNM = "lutpair11" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p_182_out__64_carry__0_i_1
       (.I0(data_in[4]),
        .I1(p_182_out__48_carry_n_7),
        .I2(p_182_out__11_carry__0_n_4),
        .O(p_182_out__64_carry__0_i_1_n_0));
  (* HLUTNM = "lutpair10" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p_182_out__64_carry__0_i_2
       (.I0(data_in[3]),
        .I1(p_182_out__11_carry__0_n_5),
        .I2(data_in[7]),
        .O(p_182_out__64_carry__0_i_2_n_0));
  (* HLUTNM = "lutpair9" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p_182_out__64_carry__0_i_3
       (.I0(data_in[2]),
        .I1(p_182_out__11_carry__0_n_6),
        .I2(data_in[6]),
        .O(p_182_out__64_carry__0_i_3_n_0));
  (* HLUTNM = "lutpair8" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p_182_out__64_carry__0_i_4
       (.I0(data_in[1]),
        .I1(p_182_out__11_carry__0_n_7),
        .I2(data_in[5]),
        .O(p_182_out__64_carry__0_i_4_n_0));
  (* HLUTNM = "lutpair12" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p_182_out__64_carry__0_i_5
       (.I0(data_in[5]),
        .I1(p_182_out__11_carry__1_n_7),
        .I2(data_in[9]),
        .I3(p_182_out__64_carry__0_i_1_n_0),
        .O(p_182_out__64_carry__0_i_5_n_0));
  (* HLUTNM = "lutpair11" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p_182_out__64_carry__0_i_6
       (.I0(data_in[4]),
        .I1(p_182_out__48_carry_n_7),
        .I2(p_182_out__11_carry__0_n_4),
        .I3(p_182_out__64_carry__0_i_2_n_0),
        .O(p_182_out__64_carry__0_i_6_n_0));
  (* HLUTNM = "lutpair10" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p_182_out__64_carry__0_i_7
       (.I0(data_in[3]),
        .I1(p_182_out__11_carry__0_n_5),
        .I2(data_in[7]),
        .I3(p_182_out__64_carry__0_i_3_n_0),
        .O(p_182_out__64_carry__0_i_7_n_0));
  (* HLUTNM = "lutpair9" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p_182_out__64_carry__0_i_8
       (.I0(data_in[2]),
        .I1(p_182_out__11_carry__0_n_6),
        .I2(data_in[6]),
        .I3(p_182_out__64_carry__0_i_4_n_0),
        .O(p_182_out__64_carry__0_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 p_182_out__64_carry__1
       (.CI(p_182_out__64_carry__0_n_0),
        .CO({p_182_out__64_carry__1_n_0,p_182_out__64_carry__1_n_1,p_182_out__64_carry__1_n_2,p_182_out__64_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({p_182_out__64_carry__1_i_1_n_0,p_182_out__64_carry__1_i_2_n_0,p_182_out__64_carry__1_i_3_n_0,p_182_out__64_carry__1_i_4_n_0}),
        .O(p_182_out[15:12]),
        .S({p_182_out__64_carry__1_i_5_n_0,p_182_out__64_carry__1_i_6_n_0,p_182_out__64_carry__1_i_7_n_0,p_182_out__64_carry__1_i_8_n_0}));
  (* HLUTNM = "lutpair15" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p_182_out__64_carry__1_i_1
       (.I0(data_in[8]),
        .I1(p_182_out__3_carry_n_7),
        .I2(p_182_out__11_carry__1_n_4),
        .O(p_182_out__64_carry__1_i_1_n_0));
  (* HLUTNM = "lutpair14" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p_182_out__64_carry__1_i_2
       (.I0(data_in[7]),
        .I1(data_in[11]),
        .I2(p_182_out__11_carry__1_n_5),
        .O(p_182_out__64_carry__1_i_2_n_0));
  (* HLUTNM = "lutpair13" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p_182_out__64_carry__1_i_3
       (.I0(data_in[6]),
        .I1(data_in[10]),
        .I2(p_182_out__11_carry__1_n_6),
        .O(p_182_out__64_carry__1_i_3_n_0));
  (* HLUTNM = "lutpair12" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p_182_out__64_carry__1_i_4
       (.I0(data_in[5]),
        .I1(p_182_out__11_carry__1_n_7),
        .I2(data_in[9]),
        .O(p_182_out__64_carry__1_i_4_n_0));
  (* HLUTNM = "lutpair16" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p_182_out__64_carry__1_i_5
       (.I0(p_182_out__48_carry_n_6),
        .I1(p_182_out__3_carry_n_6),
        .I2(p_182_out__11_carry__2_n_7),
        .I3(p_182_out__64_carry__1_i_1_n_0),
        .O(p_182_out__64_carry__1_i_5_n_0));
  (* HLUTNM = "lutpair15" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p_182_out__64_carry__1_i_6
       (.I0(data_in[8]),
        .I1(p_182_out__3_carry_n_7),
        .I2(p_182_out__11_carry__1_n_4),
        .I3(p_182_out__64_carry__1_i_2_n_0),
        .O(p_182_out__64_carry__1_i_6_n_0));
  (* HLUTNM = "lutpair14" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p_182_out__64_carry__1_i_7
       (.I0(data_in[7]),
        .I1(data_in[11]),
        .I2(p_182_out__11_carry__1_n_5),
        .I3(p_182_out__64_carry__1_i_3_n_0),
        .O(p_182_out__64_carry__1_i_7_n_0));
  (* HLUTNM = "lutpair13" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p_182_out__64_carry__1_i_8
       (.I0(data_in[6]),
        .I1(data_in[10]),
        .I2(p_182_out__11_carry__1_n_6),
        .I3(p_182_out__64_carry__1_i_4_n_0),
        .O(p_182_out__64_carry__1_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 p_182_out__64_carry__2
       (.CI(p_182_out__64_carry__1_n_0),
        .CO({p_182_out__64_carry__2_n_0,p_182_out__64_carry__2_n_1,p_182_out__64_carry__2_n_2,p_182_out__64_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({p_182_out__64_carry__2_i_1_n_0,p_182_out__64_carry__2_i_2_n_0,p_182_out__64_carry__2_i_3_n_0,p_182_out__64_carry__2_i_4_n_0}),
        .O(p_182_out[19:16]),
        .S({p_182_out__64_carry__2_i_5_n_0,p_182_out__64_carry__2_i_6_n_0,p_182_out__64_carry__2_i_7_n_0,p_182_out__64_carry__2_i_8_n_0}));
  LUT3 #(
    .INIT(8'hE8)) 
    p_182_out__64_carry__2_i_1
       (.I0(p_182_out__48_carry__0_n_7),
        .I1(p_182_out__64_carry__2_i_9_n_3),
        .I2(p_182_out__11_carry__2_n_4),
        .O(p_182_out__64_carry__2_i_1_n_0));
  (* HLUTNM = "lutpair18" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p_182_out__64_carry__2_i_2
       (.I0(p_182_out__48_carry_n_4),
        .I1(p_182_out__3_carry_n_4),
        .I2(p_182_out__11_carry__2_n_5),
        .O(p_182_out__64_carry__2_i_2_n_0));
  (* HLUTNM = "lutpair17" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p_182_out__64_carry__2_i_3
       (.I0(p_182_out__48_carry_n_5),
        .I1(p_182_out__3_carry_n_5),
        .I2(p_182_out__11_carry__2_n_6),
        .O(p_182_out__64_carry__2_i_3_n_0));
  (* HLUTNM = "lutpair16" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p_182_out__64_carry__2_i_4
       (.I0(p_182_out__48_carry_n_6),
        .I1(p_182_out__3_carry_n_6),
        .I2(p_182_out__11_carry__2_n_7),
        .O(p_182_out__64_carry__2_i_4_n_0));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    p_182_out__64_carry__2_i_5
       (.I0(p_182_out__11_carry__2_n_4),
        .I1(p_182_out__64_carry__2_i_9_n_3),
        .I2(p_182_out__48_carry__0_n_7),
        .I3(p_182_out__11_carry__3_n_7),
        .I4(p_182_out__48_carry__0_n_6),
        .O(p_182_out__64_carry__2_i_5_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    p_182_out__64_carry__2_i_6
       (.I0(p_182_out__64_carry__2_i_2_n_0),
        .I1(p_182_out__48_carry__0_n_7),
        .I2(p_182_out__64_carry__2_i_9_n_3),
        .I3(p_182_out__11_carry__2_n_4),
        .O(p_182_out__64_carry__2_i_6_n_0));
  (* HLUTNM = "lutpair18" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p_182_out__64_carry__2_i_7
       (.I0(p_182_out__48_carry_n_4),
        .I1(p_182_out__3_carry_n_4),
        .I2(p_182_out__11_carry__2_n_5),
        .I3(p_182_out__64_carry__2_i_3_n_0),
        .O(p_182_out__64_carry__2_i_7_n_0));
  (* HLUTNM = "lutpair17" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p_182_out__64_carry__2_i_8
       (.I0(p_182_out__48_carry_n_5),
        .I1(p_182_out__3_carry_n_5),
        .I2(p_182_out__11_carry__2_n_6),
        .I3(p_182_out__64_carry__2_i_4_n_0),
        .O(p_182_out__64_carry__2_i_8_n_0));
  CARRY4 p_182_out__64_carry__2_i_9
       (.CI(p_182_out__3_carry_n_0),
        .CO({NLW_p_182_out__64_carry__2_i_9_CO_UNCONNECTED[3:1],p_182_out__64_carry__2_i_9_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_p_182_out__64_carry__2_i_9_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,1'b0,1'b1}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 p_182_out__64_carry__3
       (.CI(p_182_out__64_carry__2_n_0),
        .CO({NLW_p_182_out__64_carry__3_CO_UNCONNECTED[3],p_182_out__64_carry__3_n_1,p_182_out__64_carry__3_n_2,p_182_out__64_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,p_182_out__64_carry__3_i_1_n_0,p_182_out__64_carry__3_i_2_n_0,p_182_out__64_carry__3_i_3_n_0}),
        .O(p_182_out[23:20]),
        .S({p_182_out__48_carry__1_n_7,p_182_out__64_carry__3_i_4_n_0,p_182_out__64_carry__3_i_5_n_0,p_182_out__64_carry__3_i_6_n_0}));
  LUT2 #(
    .INIT(4'h8)) 
    p_182_out__64_carry__3_i_1
       (.I0(p_182_out__48_carry__0_n_4),
        .I1(p_182_out__11_carry__3_n_1),
        .O(p_182_out__64_carry__3_i_1_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p_182_out__64_carry__3_i_2
       (.I0(p_182_out__48_carry__0_n_5),
        .I1(p_182_out__11_carry__3_n_6),
        .O(p_182_out__64_carry__3_i_2_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p_182_out__64_carry__3_i_3
       (.I0(p_182_out__48_carry__0_n_6),
        .I1(p_182_out__11_carry__3_n_7),
        .O(p_182_out__64_carry__3_i_3_n_0));
  LUT3 #(
    .INIT(8'h78)) 
    p_182_out__64_carry__3_i_4
       (.I0(p_182_out__11_carry__3_n_1),
        .I1(p_182_out__48_carry__0_n_4),
        .I2(p_182_out__48_carry__1_n_7),
        .O(p_182_out__64_carry__3_i_4_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    p_182_out__64_carry__3_i_5
       (.I0(p_182_out__11_carry__3_n_6),
        .I1(p_182_out__48_carry__0_n_5),
        .I2(p_182_out__11_carry__3_n_1),
        .I3(p_182_out__48_carry__0_n_4),
        .O(p_182_out__64_carry__3_i_5_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    p_182_out__64_carry__3_i_6
       (.I0(p_182_out__11_carry__3_n_7),
        .I1(p_182_out__48_carry__0_n_6),
        .I2(p_182_out__11_carry__3_n_6),
        .I3(p_182_out__48_carry__0_n_5),
        .O(p_182_out__64_carry__3_i_6_n_0));
  (* HLUTNM = "lutpair7" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p_182_out__64_carry_i_1
       (.I0(data_in[0]),
        .I1(data_in[4]),
        .I2(p_182_out__11_carry_n_4),
        .O(p_182_out__64_carry_i_1_n_0));
  (* HLUTNM = "lutpair6" *) 
  LUT2 #(
    .INIT(4'h8)) 
    p_182_out__64_carry_i_2
       (.I0(data_in[3]),
        .I1(p_182_out__11_carry_n_5),
        .O(p_182_out__64_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p_182_out__64_carry_i_3
       (.I0(data_in[2]),
        .I1(p_182_out__11_carry_n_6),
        .O(p_182_out__64_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p_182_out__64_carry_i_4
       (.I0(data_in[1]),
        .I1(data_in[0]),
        .O(p_182_out__64_carry_i_4_n_0));
  (* HLUTNM = "lutpair8" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p_182_out__64_carry_i_5
       (.I0(data_in[1]),
        .I1(p_182_out__11_carry__0_n_7),
        .I2(data_in[5]),
        .I3(p_182_out__64_carry_i_1_n_0),
        .O(p_182_out__64_carry_i_5_n_0));
  (* HLUTNM = "lutpair7" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p_182_out__64_carry_i_6
       (.I0(data_in[0]),
        .I1(data_in[4]),
        .I2(p_182_out__11_carry_n_4),
        .I3(p_182_out__64_carry_i_2_n_0),
        .O(p_182_out__64_carry_i_6_n_0));
  (* HLUTNM = "lutpair6" *) 
  LUT4 #(
    .INIT(16'h9666)) 
    p_182_out__64_carry_i_7
       (.I0(data_in[3]),
        .I1(p_182_out__11_carry_n_5),
        .I2(p_182_out__11_carry_n_6),
        .I3(data_in[2]),
        .O(p_182_out__64_carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    p_182_out__64_carry_i_8
       (.I0(data_in[0]),
        .I1(data_in[1]),
        .I2(p_182_out__11_carry_n_6),
        .I3(data_in[2]),
        .O(p_182_out__64_carry_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \samples[0][3]_i_1 
       (.I0(data_in[1]),
        .I1(data_in[0]),
        .O(p_182_out[3]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \samples[2][3]_i_1 
       (.I0(data_in[3]),
        .I1(data_in[0]),
        .O(p_181_out[3]));
  LUT1 #(
    .INIT(2'h1)) 
    \samples[4][26]_i_1 
       (.I0(reset_n),
        .O(p_0_in));
  LUT2 #(
    .INIT(4'h2)) 
    \samples[4][26]_i_2 
       (.I0(din_rdy),
        .I1(din_rdy_d),
        .O(din_rdy_posedge));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \samples[4][3]_i_1 
       (.I0(p_180_out__0_carry_n_5),
        .I1(data_in[0]),
        .O(p_180_out[3]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \samples[8][7]_i_1 
       (.I0(data_in[7]),
        .I1(data_in[0]),
        .O(p_1_in[7]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \samples[9][6]_i_1 
       (.I0(data_in[0]),
        .I1(\p_0_out_inferred__1/i___169_carry_n_5 ),
        .O(\samples[9][6]_i_1_n_0 ));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[0][10] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_182_out[10]),
        .Q(\samples_reg[0]_6 [10]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[0][11] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_182_out[11]),
        .Q(\samples_reg[0]_6 [11]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[0][12] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_182_out[12]),
        .Q(\samples_reg[0]_6 [12]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[0][13] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_182_out[13]),
        .Q(\samples_reg[0]_6 [13]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[0][14] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_182_out[14]),
        .Q(\samples_reg[0]_6 [14]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[0][15] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_182_out[15]),
        .Q(\samples_reg[0]_6 [15]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[0][16] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_182_out[16]),
        .Q(\samples_reg[0]_6 [16]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[0][17] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_182_out[17]),
        .Q(\samples_reg[0]_6 [17]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[0][18] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_182_out[18]),
        .Q(\samples_reg[0]_6 [18]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[0][19] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_182_out[19]),
        .Q(\samples_reg[0]_6 [19]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[0][20] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_182_out[20]),
        .Q(\samples_reg[0]_6 [20]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[0][21] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_182_out[21]),
        .Q(\samples_reg[0]_6 [21]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[0][22] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_182_out[22]),
        .Q(\samples_reg[0]_6 [22]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[0][23] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_182_out[23]),
        .Q(\samples_reg[0]_6 [23]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[0][2] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(data_in[0]),
        .Q(\samples_reg[0]_6 [2]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[0][3] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_182_out[3]),
        .Q(\samples_reg[0]_6 [3]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[0][4] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_182_out[4]),
        .Q(\samples_reg[0]_6 [4]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[0][5] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_182_out[5]),
        .Q(\samples_reg[0]_6 [5]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[0][6] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_182_out[6]),
        .Q(\samples_reg[0]_6 [6]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[0][7] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_182_out[7]),
        .Q(\samples_reg[0]_6 [7]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[0][8] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_182_out[8]),
        .Q(\samples_reg[0]_6 [8]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[0][9] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_182_out[9]),
        .Q(\samples_reg[0]_6 [9]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[2][0] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_181_out[0]),
        .Q(\samples_reg[2]_9 [0]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[2][10] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_181_out[10]),
        .Q(\samples_reg[2]_9 [10]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[2][11] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_181_out[11]),
        .Q(\samples_reg[2]_9 [11]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[2][12] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_181_out[12]),
        .Q(\samples_reg[2]_9 [12]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[2][13] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_181_out[13]),
        .Q(\samples_reg[2]_9 [13]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[2][14] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_181_out[14]),
        .Q(\samples_reg[2]_9 [14]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[2][15] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_181_out[15]),
        .Q(\samples_reg[2]_9 [15]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[2][16] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_181_out[16]),
        .Q(\samples_reg[2]_9 [16]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[2][17] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_181_out[17]),
        .Q(\samples_reg[2]_9 [17]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[2][18] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_181_out[18]),
        .Q(\samples_reg[2]_9 [18]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[2][19] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_181_out[19]),
        .Q(\samples_reg[2]_9 [19]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[2][1] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_181_out[1]),
        .Q(\samples_reg[2]_9 [1]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[2][20] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_181_out[20]),
        .Q(\samples_reg[2]_9 [20]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[2][21] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_181_out[21]),
        .Q(\samples_reg[2]_9 [21]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[2][22] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_181_out[22]),
        .Q(\samples_reg[2]_9 [22]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[2][23] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_181_out[23]),
        .Q(\samples_reg[2]_9 [23]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[2][24] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_181_out[24]),
        .Q(\samples_reg[2]_9 [24]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[2][25] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_181_out[25]),
        .Q(\samples_reg[2]_9 [25]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[2][2] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(data_in[2]),
        .Q(\samples_reg[2]_9 [2]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[2][3] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_181_out[3]),
        .Q(\samples_reg[2]_9 [3]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[2][4] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_181_out[4]),
        .Q(\samples_reg[2]_9 [4]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[2][5] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_181_out[5]),
        .Q(\samples_reg[2]_9 [5]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[2][6] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_181_out[6]),
        .Q(\samples_reg[2]_9 [6]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[2][7] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_181_out[7]),
        .Q(\samples_reg[2]_9 [7]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[2][8] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_181_out[8]),
        .Q(\samples_reg[2]_9 [8]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[2][9] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_181_out[9]),
        .Q(\samples_reg[2]_9 [9]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[4][10] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_180_out[10]),
        .Q(\samples_reg[4]_2 [10]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[4][11] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_180_out[11]),
        .Q(\samples_reg[4]_2 [11]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[4][12] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_180_out[12]),
        .Q(\samples_reg[4]_2 [12]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[4][13] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_180_out[13]),
        .Q(\samples_reg[4]_2 [13]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[4][14] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_180_out[14]),
        .Q(\samples_reg[4]_2 [14]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[4][15] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_180_out[15]),
        .Q(\samples_reg[4]_2 [15]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[4][16] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_180_out[16]),
        .Q(\samples_reg[4]_2 [16]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[4][17] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_180_out[17]),
        .Q(\samples_reg[4]_2 [17]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[4][18] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_180_out[18]),
        .Q(\samples_reg[4]_2 [18]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[4][19] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_180_out[19]),
        .Q(\samples_reg[4]_2 [19]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[4][1] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(data_in[1]),
        .Q(\samples_reg[4]_2 [1]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[4][20] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_180_out[20]),
        .Q(\samples_reg[4]_2 [20]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[4][21] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_180_out[21]),
        .Q(\samples_reg[4]_2 [21]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[4][22] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_180_out[22]),
        .Q(\samples_reg[4]_2 [22]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[4][23] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_180_out[23]),
        .Q(\samples_reg[4]_2 [23]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[4][24] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_180_out[24]),
        .Q(\samples_reg[4]_2 [24]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[4][25] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_180_out[25]),
        .Q(\samples_reg[4]_2 [25]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[4][26] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_180_out[26]),
        .Q(\samples_reg[4]_2 [26]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[4][2] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_180_out[2]),
        .Q(\samples_reg[4]_2 [2]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[4][3] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_180_out[3]),
        .Q(\samples_reg[4]_2 [3]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[4][4] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_180_out[4]),
        .Q(\samples_reg[4]_2 [4]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[4][5] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_180_out[5]),
        .Q(\samples_reg[4]_2 [5]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[4][6] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_180_out[6]),
        .Q(\samples_reg[4]_2 [6]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[4][7] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_180_out[7]),
        .Q(\samples_reg[4]_2 [7]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[4][8] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_180_out[8]),
        .Q(\samples_reg[4]_2 [8]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[4][9] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_180_out[9]),
        .Q(\samples_reg[4]_2 [9]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[6][10] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_179_out[10]),
        .Q(\samples_reg[6]_3 [10]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[6][11] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_179_out[11]),
        .Q(\samples_reg[6]_3 [11]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[6][12] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_179_out[12]),
        .Q(\samples_reg[6]_3 [12]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[6][13] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_179_out[13]),
        .Q(\samples_reg[6]_3 [13]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[6][14] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_179_out[14]),
        .Q(\samples_reg[6]_3 [14]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[6][15] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_179_out[15]),
        .Q(\samples_reg[6]_3 [15]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[6][16] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_179_out[16]),
        .Q(\samples_reg[6]_3 [16]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[6][17] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_179_out[17]),
        .Q(\samples_reg[6]_3 [17]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[6][18] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_179_out[18]),
        .Q(\samples_reg[6]_3 [18]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[6][19] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_179_out[19]),
        .Q(\samples_reg[6]_3 [19]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[6][20] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_179_out[20]),
        .Q(\samples_reg[6]_3 [20]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[6][21] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_179_out[21]),
        .Q(\samples_reg[6]_3 [21]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[6][22] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_179_out[22]),
        .Q(\samples_reg[6]_3 [22]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[6][23] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_179_out[23]),
        .Q(\samples_reg[6]_3 [23]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[6][24] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_179_out[24]),
        .Q(\samples_reg[6]_3 [24]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[6][25] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_179_out[25]),
        .Q(\samples_reg[6]_3 [25]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[6][26] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_179_out[26]),
        .Q(\samples_reg[6]_3 [26]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[6][27] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_179_out[27]),
        .Q(\samples_reg[6]_3 [27]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[6][28] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_179_out[28]),
        .Q(\samples_reg[6]_3 [28]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[6][5] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_179_out[5]),
        .Q(\samples_reg[6]_3 [5]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[6][6] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_179_out[6]),
        .Q(\samples_reg[6]_3 [6]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[6][7] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_179_out[7]),
        .Q(\samples_reg[6]_3 [7]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[6][8] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_179_out[8]),
        .Q(\samples_reg[6]_3 [8]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[6][9] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_179_out[9]),
        .Q(\samples_reg[6]_3 [9]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[8][10] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_1_in[10]),
        .Q(\samples_reg[8]_4 [10]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[8][11] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_1_in[11]),
        .Q(\samples_reg[8]_4 [11]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[8][12] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_1_in[12]),
        .Q(\samples_reg[8]_4 [12]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[8][13] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_1_in[13]),
        .Q(\samples_reg[8]_4 [13]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[8][14] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_1_in[14]),
        .Q(\samples_reg[8]_4 [14]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[8][15] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_1_in[15]),
        .Q(\samples_reg[8]_4 [15]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[8][16] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_1_in[16]),
        .Q(\samples_reg[8]_4 [16]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[8][17] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_1_in[17]),
        .Q(\samples_reg[8]_4 [17]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[8][18] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_1_in[18]),
        .Q(\samples_reg[8]_4 [18]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[8][19] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_1_in[19]),
        .Q(\samples_reg[8]_4 [19]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[8][20] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_1_in[20]),
        .Q(\samples_reg[8]_4 [20]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[8][21] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_1_in[21]),
        .Q(\samples_reg[8]_4 [21]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[8][22] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_1_in[22]),
        .Q(\samples_reg[8]_4 [22]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[8][23] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_1_in[23]),
        .Q(\samples_reg[8]_4 [23]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[8][24] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_1_in[24]),
        .Q(\samples_reg[8]_4 [24]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[8][25] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_1_in[25]),
        .Q(\samples_reg[8]_4 [25]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[8][26] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_1_in[26]),
        .Q(\samples_reg[8]_4 [26]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[8][27] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_1_in[27]),
        .Q(\samples_reg[8]_4 [27]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[8][28] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_1_in[28]),
        .Q(\samples_reg[8]_4 [28]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[8][29] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_1_in[29]),
        .Q(\samples_reg[8]_4 [29]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[8][30] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_1_in[30]),
        .Q(\samples_reg[8]_4 [30]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[8][3] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(data_in[3]),
        .Q(\samples_reg[8]_4 [3]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[8][4] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(data_in[4]),
        .Q(\samples_reg[8]_4 [4]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[8][5] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(data_in[5]),
        .Q(\samples_reg[8]_4 [5]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[8][6] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(data_in[6]),
        .Q(\samples_reg[8]_4 [6]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[8][7] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_1_in[7]),
        .Q(\samples_reg[8]_4 [7]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[8][8] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_1_in[8]),
        .Q(\samples_reg[8]_4 [8]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[8][9] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(p_1_in[9]),
        .Q(\samples_reg[8]_4 [9]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[9][10] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__1/i___221_carry_n_4 ),
        .Q(\samples_reg[9]_5 [10]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[9][11] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__1/i___221_carry__0_n_7 ),
        .Q(\samples_reg[9]_5 [11]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[9][12] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__1/i___221_carry__0_n_6 ),
        .Q(\samples_reg[9]_5 [12]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[9][13] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__1/i___221_carry__0_n_5 ),
        .Q(\samples_reg[9]_5 [13]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[9][14] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__1/i___221_carry__0_n_4 ),
        .Q(\samples_reg[9]_5 [14]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[9][15] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__1/i___221_carry__1_n_7 ),
        .Q(\samples_reg[9]_5 [15]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[9][16] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__1/i___221_carry__1_n_6 ),
        .Q(\samples_reg[9]_5 [16]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[9][17] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__1/i___221_carry__1_n_5 ),
        .Q(\samples_reg[9]_5 [17]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[9][18] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__1/i___221_carry__1_n_4 ),
        .Q(\samples_reg[9]_5 [18]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[9][19] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__1/i___221_carry__2_n_7 ),
        .Q(\samples_reg[9]_5 [19]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[9][1] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__1/i__carry_n_6 ),
        .Q(\samples_reg[9]_5 [1]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[9][20] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__1/i___221_carry__2_n_6 ),
        .Q(\samples_reg[9]_5 [20]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[9][21] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__1/i___221_carry__2_n_5 ),
        .Q(\samples_reg[9]_5 [21]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[9][22] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__1/i___221_carry__2_n_4 ),
        .Q(\samples_reg[9]_5 [22]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[9][23] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__1/i___221_carry__3_n_7 ),
        .Q(\samples_reg[9]_5 [23]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[9][24] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__1/i___221_carry__3_n_6 ),
        .Q(\samples_reg[9]_5 [24]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[9][25] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__1/i___221_carry__3_n_5 ),
        .Q(\samples_reg[9]_5 [25]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[9][26] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__1/i___221_carry__3_n_4 ),
        .Q(\samples_reg[9]_5 [26]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[9][27] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__1/i___221_carry__4_n_7 ),
        .Q(\samples_reg[9]_5 [27]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[9][28] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__1/i___221_carry__4_n_6 ),
        .Q(\samples_reg[9]_5 [28]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[9][29] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__1/i___221_carry__4_n_5 ),
        .Q(\samples_reg[9]_5 [29]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[9][2] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__1/i__carry_n_5 ),
        .Q(\samples_reg[9]_5 [2]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[9][30] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__1/i___221_carry__4_n_4 ),
        .Q(\samples_reg[9]_5 [30]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[9][3] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__1/i__carry_n_4 ),
        .Q(\samples_reg[9]_5 [3]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[9][4] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__1/i___169_carry_n_7 ),
        .Q(\samples_reg[9]_5 [4]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[9][5] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__1/i___169_carry_n_6 ),
        .Q(\samples_reg[9]_5 [5]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[9][6] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\samples[9][6]_i_1_n_0 ),
        .Q(\samples_reg[9]_5 [6]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[9][7] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__1/i___221_carry_n_7 ),
        .Q(\samples_reg[9]_5 [7]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[9][8] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__1/i___221_carry_n_6 ),
        .Q(\samples_reg[9]_5 [8]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \samples_reg[9][9] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__1/i___221_carry_n_5 ),
        .Q(\samples_reg[9]_5 [9]),
        .R(p_0_in));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[0][17]_i_10 
       (.I0(\samples_reg[0]_6 [11]),
        .I1(\sum_reg[1]_23 [11]),
        .O(\sum[0][17]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[0][17]_i_11 
       (.I0(\samples_reg[0]_6 [10]),
        .I1(\sum_reg[1]_23 [10]),
        .O(\sum[0][17]_i_11_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[0][17]_i_13 
       (.I0(\samples_reg[0]_6 [9]),
        .I1(\sum_reg[1]_23 [9]),
        .O(\sum[0][17]_i_13_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[0][17]_i_14 
       (.I0(\samples_reg[0]_6 [8]),
        .I1(\sum_reg[1]_23 [8]),
        .O(\sum[0][17]_i_14_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[0][17]_i_15 
       (.I0(\samples_reg[0]_6 [7]),
        .I1(\sum_reg[1]_23 [7]),
        .O(\sum[0][17]_i_15_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[0][17]_i_16 
       (.I0(\samples_reg[0]_6 [6]),
        .I1(\sum_reg[1]_23 [6]),
        .O(\sum[0][17]_i_16_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[0][17]_i_17 
       (.I0(\samples_reg[0]_6 [5]),
        .I1(\sum_reg[1]_23 [5]),
        .O(\sum[0][17]_i_17_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[0][17]_i_18 
       (.I0(\samples_reg[0]_6 [4]),
        .I1(\sum_reg[1]_23 [4]),
        .O(\sum[0][17]_i_18_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[0][17]_i_19 
       (.I0(\samples_reg[0]_6 [3]),
        .I1(\sum_reg[1]_23 [3]),
        .O(\sum[0][17]_i_19_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[0][17]_i_20 
       (.I0(\samples_reg[0]_6 [2]),
        .I1(\sum_reg[1]_23 [2]),
        .O(\sum[0][17]_i_20_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[0][17]_i_3 
       (.I0(\samples_reg[0]_6 [17]),
        .I1(\sum_reg[1]_23 [17]),
        .O(\sum[0][17]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[0][17]_i_4 
       (.I0(\samples_reg[0]_6 [16]),
        .I1(\sum_reg[1]_23 [16]),
        .O(\sum[0][17]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[0][17]_i_5 
       (.I0(\samples_reg[0]_6 [15]),
        .I1(\sum_reg[1]_23 [15]),
        .O(\sum[0][17]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[0][17]_i_6 
       (.I0(\samples_reg[0]_6 [14]),
        .I1(\sum_reg[1]_23 [14]),
        .O(\sum[0][17]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[0][17]_i_8 
       (.I0(\samples_reg[0]_6 [13]),
        .I1(\sum_reg[1]_23 [13]),
        .O(\sum[0][17]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[0][17]_i_9 
       (.I0(\samples_reg[0]_6 [12]),
        .I1(\sum_reg[1]_23 [12]),
        .O(\sum[0][17]_i_9_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[0][21]_i_2 
       (.I0(\samples_reg[0]_6 [21]),
        .I1(\sum_reg[1]_23 [21]),
        .O(\sum[0][21]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[0][21]_i_3 
       (.I0(\samples_reg[0]_6 [20]),
        .I1(\sum_reg[1]_23 [20]),
        .O(\sum[0][21]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[0][21]_i_4 
       (.I0(\samples_reg[0]_6 [19]),
        .I1(\sum_reg[1]_23 [19]),
        .O(\sum[0][21]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[0][21]_i_5 
       (.I0(\samples_reg[0]_6 [18]),
        .I1(\sum_reg[1]_23 [18]),
        .O(\sum[0][21]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \sum[0][25]_i_2 
       (.I0(\sum_reg[1]_23 [23]),
        .O(\sum[0][25]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum[0][25]_i_3 
       (.I0(\sum_reg[1]_23 [24]),
        .I1(\sum_reg[1]_23 [25]),
        .O(\sum[0][25]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum[0][25]_i_4 
       (.I0(\sum_reg[1]_23 [23]),
        .I1(\sum_reg[1]_23 [24]),
        .O(\sum[0][25]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[0][25]_i_5 
       (.I0(\sum_reg[1]_23 [23]),
        .I1(\samples_reg[0]_6 [23]),
        .O(\sum[0][25]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[0][25]_i_6 
       (.I0(\samples_reg[0]_6 [22]),
        .I1(\sum_reg[1]_23 [22]),
        .O(\sum[0][25]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum[0][29]_i_2 
       (.I0(\sum_reg[1]_23 [28]),
        .I1(\sum_reg[1]_23 [29]),
        .O(\sum[0][29]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum[0][29]_i_3 
       (.I0(\sum_reg[1]_23 [27]),
        .I1(\sum_reg[1]_23 [28]),
        .O(\sum[0][29]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum[0][29]_i_4 
       (.I0(\sum_reg[1]_23 [26]),
        .I1(\sum_reg[1]_23 [27]),
        .O(\sum[0][29]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum[0][29]_i_5 
       (.I0(\sum_reg[1]_23 [25]),
        .I1(\sum_reg[1]_23 [26]),
        .O(\sum[0][29]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum[0][31]_i_2 
       (.I0(\sum_reg[1]_23 [30]),
        .I1(\sum_reg[1]_23 [31]),
        .O(\sum[0][31]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum[0][31]_i_3 
       (.I0(\sum_reg[1]_23 [29]),
        .I1(\sum_reg[1]_23 [30]),
        .O(\sum[0][31]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[9][11]_i_2 
       (.I0(\sum_reg[10]_15 [11]),
        .I1(\samples_reg[9]_5 [11]),
        .O(\sum[9][11]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[9][11]_i_3 
       (.I0(\sum_reg[10]_15 [10]),
        .I1(\samples_reg[9]_5 [10]),
        .O(\sum[9][11]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[9][11]_i_4 
       (.I0(\sum_reg[10]_15 [9]),
        .I1(\samples_reg[9]_5 [9]),
        .O(\sum[9][11]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[9][11]_i_5 
       (.I0(\sum_reg[10]_15 [8]),
        .I1(\samples_reg[9]_5 [8]),
        .O(\sum[9][11]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[9][15]_i_2 
       (.I0(\sum_reg[10]_15 [15]),
        .I1(\samples_reg[9]_5 [15]),
        .O(\sum[9][15]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[9][15]_i_3 
       (.I0(\sum_reg[10]_15 [14]),
        .I1(\samples_reg[9]_5 [14]),
        .O(\sum[9][15]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[9][15]_i_4 
       (.I0(\sum_reg[10]_15 [13]),
        .I1(\samples_reg[9]_5 [13]),
        .O(\sum[9][15]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[9][15]_i_5 
       (.I0(\sum_reg[10]_15 [12]),
        .I1(\samples_reg[9]_5 [12]),
        .O(\sum[9][15]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[9][19]_i_2 
       (.I0(\sum_reg[10]_15 [19]),
        .I1(\samples_reg[9]_5 [19]),
        .O(\sum[9][19]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[9][19]_i_3 
       (.I0(\sum_reg[10]_15 [18]),
        .I1(\samples_reg[9]_5 [18]),
        .O(\sum[9][19]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[9][19]_i_4 
       (.I0(\sum_reg[10]_15 [17]),
        .I1(\samples_reg[9]_5 [17]),
        .O(\sum[9][19]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[9][19]_i_5 
       (.I0(\sum_reg[10]_15 [16]),
        .I1(\samples_reg[9]_5 [16]),
        .O(\sum[9][19]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[9][23]_i_2 
       (.I0(\sum_reg[10]_15 [23]),
        .I1(\samples_reg[9]_5 [23]),
        .O(\sum[9][23]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[9][23]_i_3 
       (.I0(\sum_reg[10]_15 [22]),
        .I1(\samples_reg[9]_5 [22]),
        .O(\sum[9][23]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[9][23]_i_4 
       (.I0(\sum_reg[10]_15 [21]),
        .I1(\samples_reg[9]_5 [21]),
        .O(\sum[9][23]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[9][23]_i_5 
       (.I0(\sum_reg[10]_15 [20]),
        .I1(\samples_reg[9]_5 [20]),
        .O(\sum[9][23]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[9][27]_i_2 
       (.I0(\sum_reg[10]_15 [27]),
        .I1(\samples_reg[9]_5 [27]),
        .O(\sum[9][27]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[9][27]_i_3 
       (.I0(\sum_reg[10]_15 [26]),
        .I1(\samples_reg[9]_5 [26]),
        .O(\sum[9][27]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[9][27]_i_4 
       (.I0(\sum_reg[10]_15 [25]),
        .I1(\samples_reg[9]_5 [25]),
        .O(\sum[9][27]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[9][27]_i_5 
       (.I0(\sum_reg[10]_15 [24]),
        .I1(\samples_reg[9]_5 [24]),
        .O(\sum[9][27]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[9][31]_i_2 
       (.I0(\samples_reg[9]_5 [30]),
        .I1(\sum_reg[10]_15 [31]),
        .O(\sum[9][31]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[9][31]_i_3 
       (.I0(\samples_reg[9]_5 [30]),
        .I1(\sum_reg[10]_15 [30]),
        .O(\sum[9][31]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[9][31]_i_4 
       (.I0(\sum_reg[10]_15 [29]),
        .I1(\samples_reg[9]_5 [29]),
        .O(\sum[9][31]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[9][31]_i_5 
       (.I0(\sum_reg[10]_15 [28]),
        .I1(\samples_reg[9]_5 [28]),
        .O(\sum[9][31]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[9][3]_i_2 
       (.I0(\sum_reg[10]_15 [3]),
        .I1(\samples_reg[9]_5 [3]),
        .O(\sum[9][3]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[9][3]_i_3 
       (.I0(\sum_reg[10]_15 [2]),
        .I1(\samples_reg[9]_5 [2]),
        .O(\sum[9][3]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[9][3]_i_4 
       (.I0(\sum_reg[10]_15 [1]),
        .I1(\samples_reg[9]_5 [1]),
        .O(\sum[9][3]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[9][3]_i_5 
       (.I0(\sum_reg[10]_15 [0]),
        .I1(\samples_reg[0]_6 [2]),
        .O(\sum[9][3]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[9][7]_i_2 
       (.I0(\sum_reg[10]_15 [7]),
        .I1(\samples_reg[9]_5 [7]),
        .O(\sum[9][7]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[9][7]_i_3 
       (.I0(\sum_reg[10]_15 [6]),
        .I1(\samples_reg[9]_5 [6]),
        .O(\sum[9][7]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[9][7]_i_4 
       (.I0(\sum_reg[10]_15 [5]),
        .I1(\samples_reg[9]_5 [5]),
        .O(\sum[9][7]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum[9][7]_i_5 
       (.I0(\sum_reg[10]_15 [4]),
        .I1(\samples_reg[9]_5 [4]),
        .O(\sum[9][7]_i_5_n_0 ));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[0][16] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[0][17]_i_1_n_5 ),
        .Q(filtered_data[0]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[0][17] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[0][17]_i_1_n_4 ),
        .Q(filtered_data[1]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[0][17]_i_1 
       (.CI(\sum_reg[0][17]_i_2_n_0 ),
        .CO({\sum_reg[0][17]_i_1_n_0 ,\sum_reg[0][17]_i_1_n_1 ,\sum_reg[0][17]_i_1_n_2 ,\sum_reg[0][17]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\samples_reg[0]_6 [17:14]),
        .O({\sum_reg[0][17]_i_1_n_4 ,\sum_reg[0][17]_i_1_n_5 ,\NLW_sum_reg[0][17]_i_1_O_UNCONNECTED [1:0]}),
        .S({\sum[0][17]_i_3_n_0 ,\sum[0][17]_i_4_n_0 ,\sum[0][17]_i_5_n_0 ,\sum[0][17]_i_6_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[0][17]_i_12 
       (.CI(1'b0),
        .CO({\sum_reg[0][17]_i_12_n_0 ,\sum_reg[0][17]_i_12_n_1 ,\sum_reg[0][17]_i_12_n_2 ,\sum_reg[0][17]_i_12_n_3 }),
        .CYINIT(1'b0),
        .DI(\samples_reg[0]_6 [5:2]),
        .O(\NLW_sum_reg[0][17]_i_12_O_UNCONNECTED [3:0]),
        .S({\sum[0][17]_i_17_n_0 ,\sum[0][17]_i_18_n_0 ,\sum[0][17]_i_19_n_0 ,\sum[0][17]_i_20_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[0][17]_i_2 
       (.CI(\sum_reg[0][17]_i_7_n_0 ),
        .CO({\sum_reg[0][17]_i_2_n_0 ,\sum_reg[0][17]_i_2_n_1 ,\sum_reg[0][17]_i_2_n_2 ,\sum_reg[0][17]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI(\samples_reg[0]_6 [13:10]),
        .O(\NLW_sum_reg[0][17]_i_2_O_UNCONNECTED [3:0]),
        .S({\sum[0][17]_i_8_n_0 ,\sum[0][17]_i_9_n_0 ,\sum[0][17]_i_10_n_0 ,\sum[0][17]_i_11_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[0][17]_i_7 
       (.CI(\sum_reg[0][17]_i_12_n_0 ),
        .CO({\sum_reg[0][17]_i_7_n_0 ,\sum_reg[0][17]_i_7_n_1 ,\sum_reg[0][17]_i_7_n_2 ,\sum_reg[0][17]_i_7_n_3 }),
        .CYINIT(1'b0),
        .DI(\samples_reg[0]_6 [9:6]),
        .O(\NLW_sum_reg[0][17]_i_7_O_UNCONNECTED [3:0]),
        .S({\sum[0][17]_i_13_n_0 ,\sum[0][17]_i_14_n_0 ,\sum[0][17]_i_15_n_0 ,\sum[0][17]_i_16_n_0 }));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[0][18] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[0][21]_i_1_n_7 ),
        .Q(filtered_data[2]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[0][19] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[0][21]_i_1_n_6 ),
        .Q(filtered_data[3]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[0][20] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[0][21]_i_1_n_5 ),
        .Q(filtered_data[4]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[0][21] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[0][21]_i_1_n_4 ),
        .Q(filtered_data[5]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[0][21]_i_1 
       (.CI(\sum_reg[0][17]_i_1_n_0 ),
        .CO({\sum_reg[0][21]_i_1_n_0 ,\sum_reg[0][21]_i_1_n_1 ,\sum_reg[0][21]_i_1_n_2 ,\sum_reg[0][21]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\samples_reg[0]_6 [21:18]),
        .O({\sum_reg[0][21]_i_1_n_4 ,\sum_reg[0][21]_i_1_n_5 ,\sum_reg[0][21]_i_1_n_6 ,\sum_reg[0][21]_i_1_n_7 }),
        .S({\sum[0][21]_i_2_n_0 ,\sum[0][21]_i_3_n_0 ,\sum[0][21]_i_4_n_0 ,\sum[0][21]_i_5_n_0 }));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[0][22] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[0][25]_i_1_n_7 ),
        .Q(filtered_data[6]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[0][23] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[0][25]_i_1_n_6 ),
        .Q(filtered_data[7]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[0][24] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[0][25]_i_1_n_5 ),
        .Q(filtered_data[8]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[0][25] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[0][25]_i_1_n_4 ),
        .Q(filtered_data[9]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[0][25]_i_1 
       (.CI(\sum_reg[0][21]_i_1_n_0 ),
        .CO({\sum_reg[0][25]_i_1_n_0 ,\sum_reg[0][25]_i_1_n_1 ,\sum_reg[0][25]_i_1_n_2 ,\sum_reg[0][25]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\sum_reg[1]_23 [24:23],\sum[0][25]_i_2_n_0 ,\samples_reg[0]_6 [22]}),
        .O({\sum_reg[0][25]_i_1_n_4 ,\sum_reg[0][25]_i_1_n_5 ,\sum_reg[0][25]_i_1_n_6 ,\sum_reg[0][25]_i_1_n_7 }),
        .S({\sum[0][25]_i_3_n_0 ,\sum[0][25]_i_4_n_0 ,\sum[0][25]_i_5_n_0 ,\sum[0][25]_i_6_n_0 }));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[0][26] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[0][29]_i_1_n_7 ),
        .Q(filtered_data[10]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[0][27] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[0][29]_i_1_n_6 ),
        .Q(filtered_data[11]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[0][28] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[0][29]_i_1_n_5 ),
        .Q(filtered_data[12]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[0][29] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[0][29]_i_1_n_4 ),
        .Q(filtered_data[13]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[0][29]_i_1 
       (.CI(\sum_reg[0][25]_i_1_n_0 ),
        .CO({\sum_reg[0][29]_i_1_n_0 ,\sum_reg[0][29]_i_1_n_1 ,\sum_reg[0][29]_i_1_n_2 ,\sum_reg[0][29]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[1]_23 [28:25]),
        .O({\sum_reg[0][29]_i_1_n_4 ,\sum_reg[0][29]_i_1_n_5 ,\sum_reg[0][29]_i_1_n_6 ,\sum_reg[0][29]_i_1_n_7 }),
        .S({\sum[0][29]_i_2_n_0 ,\sum[0][29]_i_3_n_0 ,\sum[0][29]_i_4_n_0 ,\sum[0][29]_i_5_n_0 }));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[0][30] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[0][31]_i_1_n_7 ),
        .Q(filtered_data[14]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[0][31] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[0][31]_i_1_n_6 ),
        .Q(filtered_data[15]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[0][31]_i_1 
       (.CI(\sum_reg[0][29]_i_1_n_0 ),
        .CO({\NLW_sum_reg[0][31]_i_1_CO_UNCONNECTED [3:1],\sum_reg[0][31]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,\sum_reg[1]_23 [29]}),
        .O({\NLW_sum_reg[0][31]_i_1_O_UNCONNECTED [3:2],\sum_reg[0][31]_i_1_n_6 ,\sum_reg[0][31]_i_1_n_7 }),
        .S({1'b0,1'b0,\sum[0][31]_i_2_n_0 ,\sum[0][31]_i_3_n_0 }));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[10][0] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__40/i__carry_n_7 ),
        .Q(\sum_reg[10]_15 [0]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[10][10] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__40/i__carry__1_n_5 ),
        .Q(\sum_reg[10]_15 [10]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[10][11] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__40/i__carry__1_n_4 ),
        .Q(\sum_reg[10]_15 [11]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[10][12] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__40/i__carry__2_n_7 ),
        .Q(\sum_reg[10]_15 [12]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[10][13] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__40/i__carry__2_n_6 ),
        .Q(\sum_reg[10]_15 [13]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[10][14] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__40/i__carry__2_n_5 ),
        .Q(\sum_reg[10]_15 [14]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[10][15] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__40/i__carry__2_n_4 ),
        .Q(\sum_reg[10]_15 [15]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[10][16] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__40/i__carry__3_n_7 ),
        .Q(\sum_reg[10]_15 [16]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[10][17] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__40/i__carry__3_n_6 ),
        .Q(\sum_reg[10]_15 [17]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[10][18] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__40/i__carry__3_n_5 ),
        .Q(\sum_reg[10]_15 [18]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[10][19] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__40/i__carry__3_n_4 ),
        .Q(\sum_reg[10]_15 [19]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[10][1] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__40/i__carry_n_6 ),
        .Q(\sum_reg[10]_15 [1]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[10][20] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__40/i__carry__4_n_7 ),
        .Q(\sum_reg[10]_15 [20]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[10][21] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__40/i__carry__4_n_6 ),
        .Q(\sum_reg[10]_15 [21]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[10][22] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__40/i__carry__4_n_5 ),
        .Q(\sum_reg[10]_15 [22]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[10][23] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__40/i__carry__4_n_4 ),
        .Q(\sum_reg[10]_15 [23]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[10][24] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__40/i__carry__5_n_7 ),
        .Q(\sum_reg[10]_15 [24]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[10][25] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__40/i__carry__5_n_6 ),
        .Q(\sum_reg[10]_15 [25]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[10][26] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__40/i__carry__5_n_5 ),
        .Q(\sum_reg[10]_15 [26]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[10][27] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__40/i__carry__5_n_4 ),
        .Q(\sum_reg[10]_15 [27]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[10][28] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__40/i__carry__6_n_7 ),
        .Q(\sum_reg[10]_15 [28]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[10][29] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__40/i__carry__6_n_6 ),
        .Q(\sum_reg[10]_15 [29]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[10][2] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__40/i__carry_n_5 ),
        .Q(\sum_reg[10]_15 [2]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[10][30] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__40/i__carry__6_n_5 ),
        .Q(\sum_reg[10]_15 [30]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[10][31] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__40/i__carry__6_n_4 ),
        .Q(\sum_reg[10]_15 [31]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[10][3] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__40/i__carry_n_4 ),
        .Q(\sum_reg[10]_15 [3]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[10][4] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__40/i__carry__0_n_7 ),
        .Q(\sum_reg[10]_15 [4]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[10][5] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__40/i__carry__0_n_6 ),
        .Q(\sum_reg[10]_15 [5]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[10][6] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__40/i__carry__0_n_5 ),
        .Q(\sum_reg[10]_15 [6]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[10][7] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__40/i__carry__0_n_4 ),
        .Q(\sum_reg[10]_15 [7]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[10][8] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__40/i__carry__1_n_7 ),
        .Q(\sum_reg[10]_15 [8]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[10][9] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__40/i__carry__1_n_6 ),
        .Q(\sum_reg[10]_15 [9]),
        .R(p_0_in));
  FDRE \sum_reg[11][0] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(sum_reg_gate_n_0),
        .Q(\sum_reg[11]_0 [0]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[11][10] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[12]_14 [10]),
        .Q(\sum_reg[11]_0 [10]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[11][11] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[12]_14 [11]),
        .Q(\sum_reg[11]_0 [11]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[11][12] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[12]_14 [12]),
        .Q(\sum_reg[11]_0 [12]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[11][13] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[12]_14 [13]),
        .Q(\sum_reg[11]_0 [13]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[11][14] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[12]_14 [14]),
        .Q(\sum_reg[11]_0 [14]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[11][15] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[12]_14 [15]),
        .Q(\sum_reg[11]_0 [15]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[11][16] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[12]_14 [16]),
        .Q(\sum_reg[11]_0 [16]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[11][17] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[12]_14 [17]),
        .Q(\sum_reg[11]_0 [17]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[11][18] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[12]_14 [18]),
        .Q(\sum_reg[11]_0 [18]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[11][19] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[12]_14 [19]),
        .Q(\sum_reg[11]_0 [19]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[11][1] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[12]_14 [1]),
        .Q(\sum_reg[11]_0 [1]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[11][20] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[12]_14 [20]),
        .Q(\sum_reg[11]_0 [20]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[11][21] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[12]_14 [21]),
        .Q(\sum_reg[11]_0 [21]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[11][22] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[12]_14 [22]),
        .Q(\sum_reg[11]_0 [22]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[11][23] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[12]_14 [23]),
        .Q(\sum_reg[11]_0 [23]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[11][24] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[12]_14 [24]),
        .Q(\sum_reg[11]_0 [24]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[11][25] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[12]_14 [25]),
        .Q(\sum_reg[11]_0 [25]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[11][26] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[12]_14 [26]),
        .Q(\sum_reg[11]_0 [26]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[11][27] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[12]_14 [27]),
        .Q(\sum_reg[11]_0 [27]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[11][28] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[12]_14 [28]),
        .Q(\sum_reg[11]_0 [28]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[11][29] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[12]_14 [29]),
        .Q(\sum_reg[11]_0 [29]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[11][2] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[12]_14 [2]),
        .Q(\sum_reg[11]_0 [2]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[11][30] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[12]_14 [30]),
        .Q(\sum_reg[11]_0 [30]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[11][3] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[12]_14 [3]),
        .Q(\sum_reg[11]_0 [3]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[11][4] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[12]_14 [4]),
        .Q(\sum_reg[11]_0 [4]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[11][5] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[12]_14 [5]),
        .Q(\sum_reg[11]_0 [5]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[11][6] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[12]_14 [6]),
        .Q(\sum_reg[11]_0 [6]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[11][7] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[12]_14 [7]),
        .Q(\sum_reg[11]_0 [7]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[11][8] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[12]_14 [8]),
        .Q(\sum_reg[11]_0 [8]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[11][9] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[12]_14 [9]),
        .Q(\sum_reg[11]_0 [9]),
        .R(p_0_in));
  FDRE \sum_reg[12][0]_inst_fir_filter_inst_sum_reg_r_1 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[13][0]_srl2___inst_fir_filter_inst_sum_reg_r_0_n_0 ),
        .Q(\sum_reg[12][0]_inst_fir_filter_inst_sum_reg_r_1_n_0 ),
        .R(1'b0));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[12][10] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__38/i__carry__1_n_6 ),
        .Q(\sum_reg[12]_14 [10]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[12][11] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__38/i__carry__1_n_5 ),
        .Q(\sum_reg[12]_14 [11]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[12][12] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__38/i__carry__1_n_4 ),
        .Q(\sum_reg[12]_14 [12]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[12][13] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__38/i__carry__2_n_7 ),
        .Q(\sum_reg[12]_14 [13]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[12][14] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__38/i__carry__2_n_6 ),
        .Q(\sum_reg[12]_14 [14]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[12][15] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__38/i__carry__2_n_5 ),
        .Q(\sum_reg[12]_14 [15]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[12][16] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__38/i__carry__2_n_4 ),
        .Q(\sum_reg[12]_14 [16]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[12][17] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__38/i__carry__3_n_7 ),
        .Q(\sum_reg[12]_14 [17]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[12][18] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__38/i__carry__3_n_6 ),
        .Q(\sum_reg[12]_14 [18]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[12][19] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__38/i__carry__3_n_5 ),
        .Q(\sum_reg[12]_14 [19]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[12][1] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__38/i__carry_n_7 ),
        .Q(\sum_reg[12]_14 [1]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[12][20] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__38/i__carry__3_n_4 ),
        .Q(\sum_reg[12]_14 [20]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[12][21] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__38/i__carry__4_n_7 ),
        .Q(\sum_reg[12]_14 [21]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[12][22] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__38/i__carry__4_n_6 ),
        .Q(\sum_reg[12]_14 [22]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[12][23] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__38/i__carry__4_n_5 ),
        .Q(\sum_reg[12]_14 [23]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[12][24] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__38/i__carry__4_n_4 ),
        .Q(\sum_reg[12]_14 [24]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[12][25] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__38/i__carry__5_n_7 ),
        .Q(\sum_reg[12]_14 [25]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[12][26] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__38/i__carry__5_n_6 ),
        .Q(\sum_reg[12]_14 [26]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[12][27] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__38/i__carry__5_n_5 ),
        .Q(\sum_reg[12]_14 [27]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[12][28] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__38/i__carry__5_n_4 ),
        .Q(\sum_reg[12]_14 [28]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[12][29] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__38/i__carry__6_n_7 ),
        .Q(\sum_reg[12]_14 [29]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[12][2] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__38/i__carry_n_6 ),
        .Q(\sum_reg[12]_14 [2]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[12][30] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__38/i__carry__6_n_6 ),
        .Q(\sum_reg[12]_14 [30]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[12][3] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__38/i__carry_n_5 ),
        .Q(\sum_reg[12]_14 [3]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[12][4] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__38/i__carry_n_4 ),
        .Q(\sum_reg[12]_14 [4]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[12][5] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__38/i__carry__0_n_7 ),
        .Q(\sum_reg[12]_14 [5]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[12][6] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__38/i__carry__0_n_6 ),
        .Q(\sum_reg[12]_14 [6]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[12][7] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__38/i__carry__0_n_5 ),
        .Q(\sum_reg[12]_14 [7]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[12][8] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__38/i__carry__0_n_4 ),
        .Q(\sum_reg[12]_14 [8]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[12][9] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__38/i__carry__1_n_7 ),
        .Q(\sum_reg[12]_14 [9]),
        .R(p_0_in));
  (* srl_bus_name = "\\inst/fir_filter_inst/sum_reg[13] " *) 
  (* srl_name = "\\inst/fir_filter_inst/sum_reg[13][0]_srl2___inst_fir_filter_inst_sum_reg_r_0 " *) 
  SRL16E \sum_reg[13][0]_srl2___inst_fir_filter_inst_sum_reg_r_0 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(din_rdy_posedge),
        .CLK(clk),
        .D(\p_0_out_inferred__36/i__carry_n_7 ),
        .Q(\sum_reg[13][0]_srl2___inst_fir_filter_inst_sum_reg_r_0_n_0 ));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[13][10] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[14]_12 [10]),
        .Q(\sum_reg[13]_13 [10]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[13][11] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[14]_12 [11]),
        .Q(\sum_reg[13]_13 [11]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[13][12] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[14]_12 [12]),
        .Q(\sum_reg[13]_13 [12]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[13][13] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[14]_12 [13]),
        .Q(\sum_reg[13]_13 [13]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[13][14] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[14]_12 [14]),
        .Q(\sum_reg[13]_13 [14]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[13][15] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[14]_12 [15]),
        .Q(\sum_reg[13]_13 [15]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[13][16] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[14]_12 [16]),
        .Q(\sum_reg[13]_13 [16]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[13][17] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[14]_12 [17]),
        .Q(\sum_reg[13]_13 [17]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[13][18] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[14]_12 [18]),
        .Q(\sum_reg[13]_13 [18]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[13][19] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[14]_12 [19]),
        .Q(\sum_reg[13]_13 [19]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[13][1] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[14]_12 [1]),
        .Q(\sum_reg[13]_13 [1]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[13][20] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[14]_12 [20]),
        .Q(\sum_reg[13]_13 [20]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[13][21] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[14]_12 [21]),
        .Q(\sum_reg[13]_13 [21]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[13][22] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[14]_12 [22]),
        .Q(\sum_reg[13]_13 [22]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[13][23] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[14]_12 [23]),
        .Q(\sum_reg[13]_13 [23]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[13][24] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[14]_12 [24]),
        .Q(\sum_reg[13]_13 [24]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[13][25] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[14]_12 [25]),
        .Q(\sum_reg[13]_13 [25]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[13][26] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[14]_12 [26]),
        .Q(\sum_reg[13]_13 [26]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[13][27] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[14]_12 [27]),
        .Q(\sum_reg[13]_13 [27]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[13][28] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[14]_12 [28]),
        .Q(\sum_reg[13]_13 [28]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[13][2] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[14]_12 [2]),
        .Q(\sum_reg[13]_13 [2]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[13][3] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[14]_12 [3]),
        .Q(\sum_reg[13]_13 [3]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[13][4] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[14]_12 [4]),
        .Q(\sum_reg[13]_13 [4]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[13][5] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[14]_12 [5]),
        .Q(\sum_reg[13]_13 [5]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[13][6] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[14]_12 [6]),
        .Q(\sum_reg[13]_13 [6]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[13][7] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[14]_12 [7]),
        .Q(\sum_reg[13]_13 [7]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[13][8] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[14]_12 [8]),
        .Q(\sum_reg[13]_13 [8]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[13][9] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[14]_12 [9]),
        .Q(\sum_reg[13]_13 [9]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[14][10] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__36/i__carry__1_n_5 ),
        .Q(\sum_reg[14]_12 [10]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[14][11] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__36/i__carry__1_n_4 ),
        .Q(\sum_reg[14]_12 [11]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[14][12] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__36/i__carry__2_n_7 ),
        .Q(\sum_reg[14]_12 [12]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[14][13] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__36/i__carry__2_n_6 ),
        .Q(\sum_reg[14]_12 [13]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[14][14] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__36/i__carry__2_n_5 ),
        .Q(\sum_reg[14]_12 [14]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[14][15] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__36/i__carry__2_n_4 ),
        .Q(\sum_reg[14]_12 [15]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[14][16] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__36/i__carry__3_n_7 ),
        .Q(\sum_reg[14]_12 [16]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[14][17] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__36/i__carry__3_n_6 ),
        .Q(\sum_reg[14]_12 [17]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[14][18] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__36/i__carry__3_n_5 ),
        .Q(\sum_reg[14]_12 [18]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[14][19] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__36/i__carry__3_n_4 ),
        .Q(\sum_reg[14]_12 [19]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[14][1] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__36/i__carry_n_6 ),
        .Q(\sum_reg[14]_12 [1]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[14][20] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__36/i__carry__4_n_7 ),
        .Q(\sum_reg[14]_12 [20]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[14][21] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__36/i__carry__4_n_6 ),
        .Q(\sum_reg[14]_12 [21]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[14][22] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__36/i__carry__4_n_5 ),
        .Q(\sum_reg[14]_12 [22]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[14][23] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__36/i__carry__4_n_4 ),
        .Q(\sum_reg[14]_12 [23]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[14][24] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__36/i__carry__5_n_7 ),
        .Q(\sum_reg[14]_12 [24]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[14][25] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__36/i__carry__5_n_6 ),
        .Q(\sum_reg[14]_12 [25]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[14][26] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__36/i__carry__5_n_5 ),
        .Q(\sum_reg[14]_12 [26]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[14][27] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__36/i__carry__5_n_4 ),
        .Q(\sum_reg[14]_12 [27]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[14][28] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__36/i__carry__6_n_7 ),
        .Q(\sum_reg[14]_12 [28]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[14][2] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__36/i__carry_n_5 ),
        .Q(\sum_reg[14]_12 [2]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[14][3] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__36/i__carry_n_4 ),
        .Q(\sum_reg[14]_12 [3]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[14][4] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__36/i__carry__0_n_7 ),
        .Q(\sum_reg[14]_12 [4]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[14][5] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__36/i__carry__0_n_6 ),
        .Q(\sum_reg[14]_12 [5]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[14][6] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__36/i__carry__0_n_5 ),
        .Q(\sum_reg[14]_12 [6]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[14][7] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__36/i__carry__0_n_4 ),
        .Q(\sum_reg[14]_12 [7]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[14][8] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__36/i__carry__1_n_7 ),
        .Q(\sum_reg[14]_12 [8]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[14][9] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__36/i__carry__1_n_6 ),
        .Q(\sum_reg[14]_12 [9]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[15][0] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[16]_10 [0]),
        .Q(\sum_reg[15]_11 [0]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[15][10] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[16]_10 [10]),
        .Q(\sum_reg[15]_11 [10]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[15][11] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[16]_10 [11]),
        .Q(\sum_reg[15]_11 [11]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[15][12] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[16]_10 [12]),
        .Q(\sum_reg[15]_11 [12]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[15][13] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[16]_10 [13]),
        .Q(\sum_reg[15]_11 [13]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[15][14] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[16]_10 [14]),
        .Q(\sum_reg[15]_11 [14]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[15][15] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[16]_10 [15]),
        .Q(\sum_reg[15]_11 [15]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[15][16] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[16]_10 [16]),
        .Q(\sum_reg[15]_11 [16]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[15][17] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[16]_10 [17]),
        .Q(\sum_reg[15]_11 [17]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[15][18] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[16]_10 [18]),
        .Q(\sum_reg[15]_11 [18]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[15][19] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[16]_10 [19]),
        .Q(\sum_reg[15]_11 [19]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[15][1] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[16]_10 [1]),
        .Q(\sum_reg[15]_11 [1]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[15][20] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[16]_10 [20]),
        .Q(\sum_reg[15]_11 [20]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[15][21] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[16]_10 [21]),
        .Q(\sum_reg[15]_11 [21]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[15][22] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[16]_10 [22]),
        .Q(\sum_reg[15]_11 [22]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[15][23] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[16]_10 [23]),
        .Q(\sum_reg[15]_11 [23]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[15][24] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[16]_10 [24]),
        .Q(\sum_reg[15]_11 [24]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[15][25] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[16]_10 [25]),
        .Q(\sum_reg[15]_11 [25]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[15][26] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[16]_10 [26]),
        .Q(\sum_reg[15]_11 [26]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[15][2] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[16]_10 [2]),
        .Q(\sum_reg[15]_11 [2]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[15][3] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[16]_10 [3]),
        .Q(\sum_reg[15]_11 [3]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[15][4] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[16]_10 [4]),
        .Q(\sum_reg[15]_11 [4]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[15][5] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[16]_10 [5]),
        .Q(\sum_reg[15]_11 [5]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[15][6] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[16]_10 [6]),
        .Q(\sum_reg[15]_11 [6]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[15][7] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[16]_10 [7]),
        .Q(\sum_reg[15]_11 [7]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[15][8] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[16]_10 [8]),
        .Q(\sum_reg[15]_11 [8]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[15][9] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[16]_10 [9]),
        .Q(\sum_reg[15]_11 [9]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[16][0] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\samples_reg[2]_9 [0]),
        .Q(\sum_reg[16]_10 [0]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[16][10] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__34/i__carry__1_n_7 ),
        .Q(\sum_reg[16]_10 [10]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[16][11] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__34/i__carry__1_n_6 ),
        .Q(\sum_reg[16]_10 [11]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[16][12] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__34/i__carry__1_n_5 ),
        .Q(\sum_reg[16]_10 [12]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[16][13] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__34/i__carry__1_n_4 ),
        .Q(\sum_reg[16]_10 [13]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[16][14] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__34/i__carry__2_n_7 ),
        .Q(\sum_reg[16]_10 [14]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[16][15] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__34/i__carry__2_n_6 ),
        .Q(\sum_reg[16]_10 [15]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[16][16] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__34/i__carry__2_n_5 ),
        .Q(\sum_reg[16]_10 [16]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[16][17] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__34/i__carry__2_n_4 ),
        .Q(\sum_reg[16]_10 [17]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[16][18] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__34/i__carry__3_n_7 ),
        .Q(\sum_reg[16]_10 [18]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[16][19] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__34/i__carry__3_n_6 ),
        .Q(\sum_reg[16]_10 [19]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[16][1] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\samples_reg[2]_9 [1]),
        .Q(\sum_reg[16]_10 [1]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[16][20] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__34/i__carry__3_n_5 ),
        .Q(\sum_reg[16]_10 [20]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[16][21] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__34/i__carry__3_n_4 ),
        .Q(\sum_reg[16]_10 [21]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[16][22] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__34/i__carry__4_n_7 ),
        .Q(\sum_reg[16]_10 [22]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[16][23] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__34/i__carry__4_n_6 ),
        .Q(\sum_reg[16]_10 [23]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[16][24] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__34/i__carry__4_n_5 ),
        .Q(\sum_reg[16]_10 [24]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[16][25] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__34/i__carry__4_n_4 ),
        .Q(\sum_reg[16]_10 [25]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[16][26] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__34/i__carry__5_n_7 ),
        .Q(\sum_reg[16]_10 [26]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[16][2] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__34/i__carry_n_7 ),
        .Q(\sum_reg[16]_10 [2]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[16][3] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__34/i__carry_n_6 ),
        .Q(\sum_reg[16]_10 [3]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[16][4] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__34/i__carry_n_5 ),
        .Q(\sum_reg[16]_10 [4]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[16][5] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__34/i__carry_n_4 ),
        .Q(\sum_reg[16]_10 [5]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[16][6] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__34/i__carry__0_n_7 ),
        .Q(\sum_reg[16]_10 [6]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[16][7] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__34/i__carry__0_n_6 ),
        .Q(\sum_reg[16]_10 [7]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[16][8] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__34/i__carry__0_n_5 ),
        .Q(\sum_reg[16]_10 [8]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[16][9] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__34/i__carry__0_n_4 ),
        .Q(\sum_reg[16]_10 [9]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[17][10] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[18]_7 [10]),
        .Q(\sum_reg[17]_8 [10]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[17][11] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[18]_7 [11]),
        .Q(\sum_reg[17]_8 [11]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[17][12] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[18]_7 [12]),
        .Q(\sum_reg[17]_8 [12]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[17][13] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[18]_7 [13]),
        .Q(\sum_reg[17]_8 [13]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[17][14] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[18]_7 [14]),
        .Q(\sum_reg[17]_8 [14]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[17][15] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[18]_7 [15]),
        .Q(\sum_reg[17]_8 [15]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[17][16] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[18]_7 [16]),
        .Q(\sum_reg[17]_8 [16]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[17][17] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[18]_7 [17]),
        .Q(\sum_reg[17]_8 [17]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[17][18] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[18]_7 [18]),
        .Q(\sum_reg[17]_8 [18]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[17][19] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[18]_7 [19]),
        .Q(\sum_reg[17]_8 [19]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[17][20] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[18]_7 [20]),
        .Q(\sum_reg[17]_8 [20]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[17][21] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[18]_7 [21]),
        .Q(\sum_reg[17]_8 [21]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[17][22] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[18]_7 [22]),
        .Q(\sum_reg[17]_8 [22]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[17][23] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[18]_7 [23]),
        .Q(\sum_reg[17]_8 [23]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[17][2] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[18]_7 [2]),
        .Q(\sum_reg[17]_8 [2]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[17][3] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[18]_7 [3]),
        .Q(\sum_reg[17]_8 [3]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[17][4] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[18]_7 [4]),
        .Q(\sum_reg[17]_8 [4]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[17][5] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[18]_7 [5]),
        .Q(\sum_reg[17]_8 [5]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[17][6] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[18]_7 [6]),
        .Q(\sum_reg[17]_8 [6]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[17][7] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[18]_7 [7]),
        .Q(\sum_reg[17]_8 [7]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[17][8] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[18]_7 [8]),
        .Q(\sum_reg[17]_8 [8]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[17][9] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[18]_7 [9]),
        .Q(\sum_reg[17]_8 [9]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[18][10] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\samples_reg[0]_6 [10]),
        .Q(\sum_reg[18]_7 [10]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[18][11] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\samples_reg[0]_6 [11]),
        .Q(\sum_reg[18]_7 [11]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[18][12] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\samples_reg[0]_6 [12]),
        .Q(\sum_reg[18]_7 [12]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[18][13] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\samples_reg[0]_6 [13]),
        .Q(\sum_reg[18]_7 [13]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[18][14] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\samples_reg[0]_6 [14]),
        .Q(\sum_reg[18]_7 [14]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[18][15] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\samples_reg[0]_6 [15]),
        .Q(\sum_reg[18]_7 [15]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[18][16] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\samples_reg[0]_6 [16]),
        .Q(\sum_reg[18]_7 [16]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[18][17] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\samples_reg[0]_6 [17]),
        .Q(\sum_reg[18]_7 [17]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[18][18] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\samples_reg[0]_6 [18]),
        .Q(\sum_reg[18]_7 [18]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[18][19] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\samples_reg[0]_6 [19]),
        .Q(\sum_reg[18]_7 [19]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[18][20] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\samples_reg[0]_6 [20]),
        .Q(\sum_reg[18]_7 [20]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[18][21] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\samples_reg[0]_6 [21]),
        .Q(\sum_reg[18]_7 [21]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[18][22] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\samples_reg[0]_6 [22]),
        .Q(\sum_reg[18]_7 [22]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[18][23] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\samples_reg[0]_6 [23]),
        .Q(\sum_reg[18]_7 [23]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[18][2] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\samples_reg[0]_6 [2]),
        .Q(\sum_reg[18]_7 [2]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[18][3] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\samples_reg[0]_6 [3]),
        .Q(\sum_reg[18]_7 [3]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[18][4] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\samples_reg[0]_6 [4]),
        .Q(\sum_reg[18]_7 [4]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[18][5] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\samples_reg[0]_6 [5]),
        .Q(\sum_reg[18]_7 [5]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[18][6] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\samples_reg[0]_6 [6]),
        .Q(\sum_reg[18]_7 [6]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[18][7] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\samples_reg[0]_6 [7]),
        .Q(\sum_reg[18]_7 [7]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[18][8] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\samples_reg[0]_6 [8]),
        .Q(\sum_reg[18]_7 [8]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[18][9] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\samples_reg[0]_6 [9]),
        .Q(\sum_reg[18]_7 [9]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[1][10] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[2]_22 [10]),
        .Q(\sum_reg[1]_23 [10]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[1][11] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[2]_22 [11]),
        .Q(\sum_reg[1]_23 [11]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[1][12] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[2]_22 [12]),
        .Q(\sum_reg[1]_23 [12]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[1][13] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[2]_22 [13]),
        .Q(\sum_reg[1]_23 [13]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[1][14] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[2]_22 [14]),
        .Q(\sum_reg[1]_23 [14]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[1][15] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[2]_22 [15]),
        .Q(\sum_reg[1]_23 [15]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[1][16] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[2]_22 [16]),
        .Q(\sum_reg[1]_23 [16]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[1][17] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[2]_22 [17]),
        .Q(\sum_reg[1]_23 [17]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[1][18] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[2]_22 [18]),
        .Q(\sum_reg[1]_23 [18]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[1][19] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[2]_22 [19]),
        .Q(\sum_reg[1]_23 [19]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[1][20] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[2]_22 [20]),
        .Q(\sum_reg[1]_23 [20]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[1][21] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[2]_22 [21]),
        .Q(\sum_reg[1]_23 [21]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[1][22] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[2]_22 [22]),
        .Q(\sum_reg[1]_23 [22]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[1][23] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[2]_22 [23]),
        .Q(\sum_reg[1]_23 [23]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[1][24] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[2]_22 [24]),
        .Q(\sum_reg[1]_23 [24]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[1][25] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[2]_22 [25]),
        .Q(\sum_reg[1]_23 [25]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[1][26] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[2]_22 [26]),
        .Q(\sum_reg[1]_23 [26]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[1][27] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[2]_22 [27]),
        .Q(\sum_reg[1]_23 [27]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[1][28] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[2]_22 [28]),
        .Q(\sum_reg[1]_23 [28]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[1][29] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[2]_22 [29]),
        .Q(\sum_reg[1]_23 [29]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[1][2] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[2]_22 [2]),
        .Q(\sum_reg[1]_23 [2]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[1][30] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[2]_22 [30]),
        .Q(\sum_reg[1]_23 [30]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[1][31] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[2]_22 [31]),
        .Q(\sum_reg[1]_23 [31]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[1][3] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[2]_22 [3]),
        .Q(\sum_reg[1]_23 [3]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[1][4] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[2]_22 [4]),
        .Q(\sum_reg[1]_23 [4]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[1][5] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[2]_22 [5]),
        .Q(\sum_reg[1]_23 [5]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[1][6] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[2]_22 [6]),
        .Q(\sum_reg[1]_23 [6]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[1][7] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[2]_22 [7]),
        .Q(\sum_reg[1]_23 [7]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[1][8] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[2]_22 [8]),
        .Q(\sum_reg[1]_23 [8]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[1][9] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[2]_22 [9]),
        .Q(\sum_reg[1]_23 [9]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[2][10] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__48/i__carry__1_n_5 ),
        .Q(\sum_reg[2]_22 [10]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[2][11] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__48/i__carry__1_n_4 ),
        .Q(\sum_reg[2]_22 [11]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[2][12] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__48/i__carry__2_n_7 ),
        .Q(\sum_reg[2]_22 [12]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[2][13] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__48/i__carry__2_n_6 ),
        .Q(\sum_reg[2]_22 [13]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[2][14] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__48/i__carry__2_n_5 ),
        .Q(\sum_reg[2]_22 [14]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[2][15] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__48/i__carry__2_n_4 ),
        .Q(\sum_reg[2]_22 [15]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[2][16] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__48/i__carry__3_n_7 ),
        .Q(\sum_reg[2]_22 [16]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[2][17] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__48/i__carry__3_n_6 ),
        .Q(\sum_reg[2]_22 [17]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[2][18] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__48/i__carry__3_n_5 ),
        .Q(\sum_reg[2]_22 [18]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[2][19] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__48/i__carry__3_n_4 ),
        .Q(\sum_reg[2]_22 [19]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[2][20] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__48/i__carry__4_n_7 ),
        .Q(\sum_reg[2]_22 [20]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[2][21] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__48/i__carry__4_n_6 ),
        .Q(\sum_reg[2]_22 [21]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[2][22] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__48/i__carry__4_n_5 ),
        .Q(\sum_reg[2]_22 [22]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[2][23] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__48/i__carry__4_n_4 ),
        .Q(\sum_reg[2]_22 [23]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[2][24] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__48/i__carry__5_n_7 ),
        .Q(\sum_reg[2]_22 [24]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[2][25] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__48/i__carry__5_n_6 ),
        .Q(\sum_reg[2]_22 [25]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[2][26] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__48/i__carry__5_n_5 ),
        .Q(\sum_reg[2]_22 [26]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[2][27] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__48/i__carry__5_n_4 ),
        .Q(\sum_reg[2]_22 [27]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[2][28] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__48/i__carry__6_n_7 ),
        .Q(\sum_reg[2]_22 [28]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[2][29] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__48/i__carry__6_n_6 ),
        .Q(\sum_reg[2]_22 [29]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[2][2] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__48/i__carry_n_5 ),
        .Q(\sum_reg[2]_22 [2]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[2][30] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__48/i__carry__6_n_5 ),
        .Q(\sum_reg[2]_22 [30]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[2][31] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__48/i__carry__6_n_4 ),
        .Q(\sum_reg[2]_22 [31]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[2][3] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__48/i__carry_n_4 ),
        .Q(\sum_reg[2]_22 [3]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[2][4] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__48/i__carry__0_n_7 ),
        .Q(\sum_reg[2]_22 [4]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[2][5] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__48/i__carry__0_n_6 ),
        .Q(\sum_reg[2]_22 [5]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[2][6] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__48/i__carry__0_n_5 ),
        .Q(\sum_reg[2]_22 [6]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[2][7] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__48/i__carry__0_n_4 ),
        .Q(\sum_reg[2]_22 [7]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[2][8] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__48/i__carry__1_n_7 ),
        .Q(\sum_reg[2]_22 [8]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[2][9] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__48/i__carry__1_n_6 ),
        .Q(\sum_reg[2]_22 [9]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[3][0] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[4]_20 [0]),
        .Q(\sum_reg[3]_21 [0]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[3][10] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[4]_20 [10]),
        .Q(\sum_reg[3]_21 [10]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[3][11] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[4]_20 [11]),
        .Q(\sum_reg[3]_21 [11]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[3][12] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[4]_20 [12]),
        .Q(\sum_reg[3]_21 [12]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[3][13] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[4]_20 [13]),
        .Q(\sum_reg[3]_21 [13]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[3][14] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[4]_20 [14]),
        .Q(\sum_reg[3]_21 [14]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[3][15] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[4]_20 [15]),
        .Q(\sum_reg[3]_21 [15]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[3][16] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[4]_20 [16]),
        .Q(\sum_reg[3]_21 [16]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[3][17] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[4]_20 [17]),
        .Q(\sum_reg[3]_21 [17]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[3][18] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[4]_20 [18]),
        .Q(\sum_reg[3]_21 [18]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[3][19] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[4]_20 [19]),
        .Q(\sum_reg[3]_21 [19]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[3][1] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[4]_20 [1]),
        .Q(\sum_reg[3]_21 [1]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[3][20] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[4]_20 [20]),
        .Q(\sum_reg[3]_21 [20]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[3][21] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[4]_20 [21]),
        .Q(\sum_reg[3]_21 [21]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[3][22] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[4]_20 [22]),
        .Q(\sum_reg[3]_21 [22]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[3][23] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[4]_20 [23]),
        .Q(\sum_reg[3]_21 [23]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[3][24] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[4]_20 [24]),
        .Q(\sum_reg[3]_21 [24]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[3][25] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[4]_20 [25]),
        .Q(\sum_reg[3]_21 [25]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[3][26] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[4]_20 [26]),
        .Q(\sum_reg[3]_21 [26]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[3][27] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[4]_20 [27]),
        .Q(\sum_reg[3]_21 [27]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[3][28] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[4]_20 [28]),
        .Q(\sum_reg[3]_21 [28]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[3][29] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[4]_20 [29]),
        .Q(\sum_reg[3]_21 [29]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[3][2] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[4]_20 [2]),
        .Q(\sum_reg[3]_21 [2]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[3][30] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[4]_20 [30]),
        .Q(\sum_reg[3]_21 [30]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[3][31] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[4]_20 [31]),
        .Q(\sum_reg[3]_21 [31]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[3][3] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[4]_20 [3]),
        .Q(\sum_reg[3]_21 [3]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[3][4] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[4]_20 [4]),
        .Q(\sum_reg[3]_21 [4]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[3][5] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[4]_20 [5]),
        .Q(\sum_reg[3]_21 [5]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[3][6] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[4]_20 [6]),
        .Q(\sum_reg[3]_21 [6]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[3][7] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[4]_20 [7]),
        .Q(\sum_reg[3]_21 [7]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[3][8] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[4]_20 [8]),
        .Q(\sum_reg[3]_21 [8]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[3][9] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[4]_20 [9]),
        .Q(\sum_reg[3]_21 [9]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[4][0] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__46/i__carry_n_7 ),
        .Q(\sum_reg[4]_20 [0]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[4][10] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__46/i__carry__1_n_5 ),
        .Q(\sum_reg[4]_20 [10]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[4][11] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__46/i__carry__1_n_4 ),
        .Q(\sum_reg[4]_20 [11]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[4][12] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__46/i__carry__2_n_7 ),
        .Q(\sum_reg[4]_20 [12]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[4][13] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__46/i__carry__2_n_6 ),
        .Q(\sum_reg[4]_20 [13]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[4][14] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__46/i__carry__2_n_5 ),
        .Q(\sum_reg[4]_20 [14]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[4][15] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__46/i__carry__2_n_4 ),
        .Q(\sum_reg[4]_20 [15]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[4][16] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__46/i__carry__3_n_7 ),
        .Q(\sum_reg[4]_20 [16]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[4][17] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__46/i__carry__3_n_6 ),
        .Q(\sum_reg[4]_20 [17]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[4][18] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__46/i__carry__3_n_5 ),
        .Q(\sum_reg[4]_20 [18]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[4][19] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__46/i__carry__3_n_4 ),
        .Q(\sum_reg[4]_20 [19]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[4][1] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__46/i__carry_n_6 ),
        .Q(\sum_reg[4]_20 [1]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[4][20] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__46/i__carry__4_n_7 ),
        .Q(\sum_reg[4]_20 [20]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[4][21] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__46/i__carry__4_n_6 ),
        .Q(\sum_reg[4]_20 [21]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[4][22] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__46/i__carry__4_n_5 ),
        .Q(\sum_reg[4]_20 [22]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[4][23] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__46/i__carry__4_n_4 ),
        .Q(\sum_reg[4]_20 [23]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[4][24] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__46/i__carry__5_n_7 ),
        .Q(\sum_reg[4]_20 [24]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[4][25] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__46/i__carry__5_n_6 ),
        .Q(\sum_reg[4]_20 [25]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[4][26] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__46/i__carry__5_n_5 ),
        .Q(\sum_reg[4]_20 [26]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[4][27] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__46/i__carry__5_n_4 ),
        .Q(\sum_reg[4]_20 [27]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[4][28] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__46/i__carry__6_n_7 ),
        .Q(\sum_reg[4]_20 [28]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[4][29] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__46/i__carry__6_n_6 ),
        .Q(\sum_reg[4]_20 [29]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[4][2] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__46/i__carry_n_5 ),
        .Q(\sum_reg[4]_20 [2]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[4][30] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__46/i__carry__6_n_5 ),
        .Q(\sum_reg[4]_20 [30]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[4][31] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__46/i__carry__6_n_4 ),
        .Q(\sum_reg[4]_20 [31]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[4][3] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__46/i__carry_n_4 ),
        .Q(\sum_reg[4]_20 [3]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[4][4] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__46/i__carry__0_n_7 ),
        .Q(\sum_reg[4]_20 [4]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[4][5] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__46/i__carry__0_n_6 ),
        .Q(\sum_reg[4]_20 [5]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[4][6] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__46/i__carry__0_n_5 ),
        .Q(\sum_reg[4]_20 [6]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[4][7] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__46/i__carry__0_n_4 ),
        .Q(\sum_reg[4]_20 [7]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[4][8] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__46/i__carry__1_n_7 ),
        .Q(\sum_reg[4]_20 [8]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[4][9] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__46/i__carry__1_n_6 ),
        .Q(\sum_reg[4]_20 [9]),
        .R(p_0_in));
  FDRE \sum_reg[5][0] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(sum_reg_gate__0_n_0),
        .Q(\sum_reg[5]_1 [0]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[5][10] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[6]_19 [10]),
        .Q(\sum_reg[5]_1 [10]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[5][11] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[6]_19 [11]),
        .Q(\sum_reg[5]_1 [11]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[5][12] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[6]_19 [12]),
        .Q(\sum_reg[5]_1 [12]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[5][13] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[6]_19 [13]),
        .Q(\sum_reg[5]_1 [13]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[5][14] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[6]_19 [14]),
        .Q(\sum_reg[5]_1 [14]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[5][15] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[6]_19 [15]),
        .Q(\sum_reg[5]_1 [15]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[5][16] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[6]_19 [16]),
        .Q(\sum_reg[5]_1 [16]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[5][17] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[6]_19 [17]),
        .Q(\sum_reg[5]_1 [17]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[5][18] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[6]_19 [18]),
        .Q(\sum_reg[5]_1 [18]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[5][19] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[6]_19 [19]),
        .Q(\sum_reg[5]_1 [19]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[5][1] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[6]_19 [1]),
        .Q(\sum_reg[5]_1 [1]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[5][20] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[6]_19 [20]),
        .Q(\sum_reg[5]_1 [20]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[5][21] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[6]_19 [21]),
        .Q(\sum_reg[5]_1 [21]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[5][22] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[6]_19 [22]),
        .Q(\sum_reg[5]_1 [22]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[5][23] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[6]_19 [23]),
        .Q(\sum_reg[5]_1 [23]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[5][24] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[6]_19 [24]),
        .Q(\sum_reg[5]_1 [24]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[5][25] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[6]_19 [25]),
        .Q(\sum_reg[5]_1 [25]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[5][26] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[6]_19 [26]),
        .Q(\sum_reg[5]_1 [26]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[5][27] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[6]_19 [27]),
        .Q(\sum_reg[5]_1 [27]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[5][28] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[6]_19 [28]),
        .Q(\sum_reg[5]_1 [28]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[5][29] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[6]_19 [29]),
        .Q(\sum_reg[5]_1 [29]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[5][2] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[6]_19 [2]),
        .Q(\sum_reg[5]_1 [2]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[5][30] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[6]_19 [30]),
        .Q(\sum_reg[5]_1 [30]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[5][31] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[6]_19 [31]),
        .Q(\sum_reg[5]_1 [31]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[5][3] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[6]_19 [3]),
        .Q(\sum_reg[5]_1 [3]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[5][4] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[6]_19 [4]),
        .Q(\sum_reg[5]_1 [4]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[5][5] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[6]_19 [5]),
        .Q(\sum_reg[5]_1 [5]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[5][6] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[6]_19 [6]),
        .Q(\sum_reg[5]_1 [6]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[5][7] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[6]_19 [7]),
        .Q(\sum_reg[5]_1 [7]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[5][8] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[6]_19 [8]),
        .Q(\sum_reg[5]_1 [8]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[5][9] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[6]_19 [9]),
        .Q(\sum_reg[5]_1 [9]),
        .R(p_0_in));
  FDRE \sum_reg[6][0]_inst_fir_filter_inst_sum_reg_r_1 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[7][0]_srl2___inst_fir_filter_inst_sum_reg_r_0_n_0 ),
        .Q(\sum_reg[6][0]_inst_fir_filter_inst_sum_reg_r_1_n_0 ),
        .R(1'b0));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[6][10] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__44/i__carry__1_n_6 ),
        .Q(\sum_reg[6]_19 [10]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[6][11] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__44/i__carry__1_n_5 ),
        .Q(\sum_reg[6]_19 [11]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[6][12] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__44/i__carry__1_n_4 ),
        .Q(\sum_reg[6]_19 [12]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[6][13] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__44/i__carry__2_n_7 ),
        .Q(\sum_reg[6]_19 [13]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[6][14] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__44/i__carry__2_n_6 ),
        .Q(\sum_reg[6]_19 [14]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[6][15] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__44/i__carry__2_n_5 ),
        .Q(\sum_reg[6]_19 [15]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[6][16] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__44/i__carry__2_n_4 ),
        .Q(\sum_reg[6]_19 [16]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[6][17] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__44/i__carry__3_n_7 ),
        .Q(\sum_reg[6]_19 [17]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[6][18] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__44/i__carry__3_n_6 ),
        .Q(\sum_reg[6]_19 [18]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[6][19] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__44/i__carry__3_n_5 ),
        .Q(\sum_reg[6]_19 [19]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[6][1] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__44/i__carry_n_7 ),
        .Q(\sum_reg[6]_19 [1]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[6][20] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__44/i__carry__3_n_4 ),
        .Q(\sum_reg[6]_19 [20]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[6][21] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__44/i__carry__4_n_7 ),
        .Q(\sum_reg[6]_19 [21]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[6][22] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__44/i__carry__4_n_6 ),
        .Q(\sum_reg[6]_19 [22]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[6][23] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__44/i__carry__4_n_5 ),
        .Q(\sum_reg[6]_19 [23]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[6][24] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__44/i__carry__4_n_4 ),
        .Q(\sum_reg[6]_19 [24]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[6][25] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__44/i__carry__5_n_7 ),
        .Q(\sum_reg[6]_19 [25]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[6][26] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__44/i__carry__5_n_6 ),
        .Q(\sum_reg[6]_19 [26]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[6][27] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__44/i__carry__5_n_5 ),
        .Q(\sum_reg[6]_19 [27]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[6][28] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__44/i__carry__5_n_4 ),
        .Q(\sum_reg[6]_19 [28]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[6][29] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__44/i__carry__6_n_7 ),
        .Q(\sum_reg[6]_19 [29]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[6][2] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__44/i__carry_n_6 ),
        .Q(\sum_reg[6]_19 [2]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[6][30] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__44/i__carry__6_n_6 ),
        .Q(\sum_reg[6]_19 [30]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[6][31] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__44/i__carry__6_n_5 ),
        .Q(\sum_reg[6]_19 [31]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[6][3] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__44/i__carry_n_5 ),
        .Q(\sum_reg[6]_19 [3]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[6][4] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__44/i__carry_n_4 ),
        .Q(\sum_reg[6]_19 [4]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[6][5] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__44/i__carry__0_n_7 ),
        .Q(\sum_reg[6]_19 [5]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[6][6] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__44/i__carry__0_n_6 ),
        .Q(\sum_reg[6]_19 [6]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[6][7] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__44/i__carry__0_n_5 ),
        .Q(\sum_reg[6]_19 [7]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[6][8] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__44/i__carry__0_n_4 ),
        .Q(\sum_reg[6]_19 [8]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[6][9] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__44/i__carry__1_n_7 ),
        .Q(\sum_reg[6]_19 [9]),
        .R(p_0_in));
  (* srl_bus_name = "\\inst/fir_filter_inst/sum_reg[7] " *) 
  (* srl_name = "\\inst/fir_filter_inst/sum_reg[7][0]_srl2___inst_fir_filter_inst_sum_reg_r_0 " *) 
  SRL16E \sum_reg[7][0]_srl2___inst_fir_filter_inst_sum_reg_r_0 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(din_rdy_posedge),
        .CLK(clk),
        .D(\p_0_out_inferred__42/i__carry_n_7 ),
        .Q(\sum_reg[7][0]_srl2___inst_fir_filter_inst_sum_reg_r_0_n_0 ));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[7][10] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[8]_17 [10]),
        .Q(\sum_reg[7]_18 [10]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[7][11] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[8]_17 [11]),
        .Q(\sum_reg[7]_18 [11]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[7][12] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[8]_17 [12]),
        .Q(\sum_reg[7]_18 [12]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[7][13] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[8]_17 [13]),
        .Q(\sum_reg[7]_18 [13]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[7][14] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[8]_17 [14]),
        .Q(\sum_reg[7]_18 [14]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[7][15] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[8]_17 [15]),
        .Q(\sum_reg[7]_18 [15]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[7][16] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[8]_17 [16]),
        .Q(\sum_reg[7]_18 [16]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[7][17] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[8]_17 [17]),
        .Q(\sum_reg[7]_18 [17]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[7][18] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[8]_17 [18]),
        .Q(\sum_reg[7]_18 [18]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[7][19] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[8]_17 [19]),
        .Q(\sum_reg[7]_18 [19]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[7][1] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[8]_17 [1]),
        .Q(\sum_reg[7]_18 [1]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[7][20] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[8]_17 [20]),
        .Q(\sum_reg[7]_18 [20]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[7][21] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[8]_17 [21]),
        .Q(\sum_reg[7]_18 [21]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[7][22] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[8]_17 [22]),
        .Q(\sum_reg[7]_18 [22]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[7][23] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[8]_17 [23]),
        .Q(\sum_reg[7]_18 [23]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[7][24] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[8]_17 [24]),
        .Q(\sum_reg[7]_18 [24]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[7][25] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[8]_17 [25]),
        .Q(\sum_reg[7]_18 [25]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[7][26] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[8]_17 [26]),
        .Q(\sum_reg[7]_18 [26]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[7][27] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[8]_17 [27]),
        .Q(\sum_reg[7]_18 [27]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[7][28] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[8]_17 [28]),
        .Q(\sum_reg[7]_18 [28]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[7][29] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[8]_17 [29]),
        .Q(\sum_reg[7]_18 [29]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[7][2] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[8]_17 [2]),
        .Q(\sum_reg[7]_18 [2]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[7][30] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[8]_17 [30]),
        .Q(\sum_reg[7]_18 [30]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[7][31] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[8]_17 [31]),
        .Q(\sum_reg[7]_18 [31]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[7][3] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[8]_17 [3]),
        .Q(\sum_reg[7]_18 [3]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[7][4] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[8]_17 [4]),
        .Q(\sum_reg[7]_18 [4]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[7][5] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[8]_17 [5]),
        .Q(\sum_reg[7]_18 [5]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[7][6] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[8]_17 [6]),
        .Q(\sum_reg[7]_18 [6]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[7][7] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[8]_17 [7]),
        .Q(\sum_reg[7]_18 [7]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[7][8] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[8]_17 [8]),
        .Q(\sum_reg[7]_18 [8]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[7][9] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[8]_17 [9]),
        .Q(\sum_reg[7]_18 [9]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[8][10] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__42/i__carry__1_n_5 ),
        .Q(\sum_reg[8]_17 [10]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[8][11] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__42/i__carry__1_n_4 ),
        .Q(\sum_reg[8]_17 [11]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[8][12] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__42/i__carry__2_n_7 ),
        .Q(\sum_reg[8]_17 [12]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[8][13] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__42/i__carry__2_n_6 ),
        .Q(\sum_reg[8]_17 [13]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[8][14] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__42/i__carry__2_n_5 ),
        .Q(\sum_reg[8]_17 [14]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[8][15] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__42/i__carry__2_n_4 ),
        .Q(\sum_reg[8]_17 [15]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[8][16] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__42/i__carry__3_n_7 ),
        .Q(\sum_reg[8]_17 [16]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[8][17] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__42/i__carry__3_n_6 ),
        .Q(\sum_reg[8]_17 [17]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[8][18] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__42/i__carry__3_n_5 ),
        .Q(\sum_reg[8]_17 [18]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[8][19] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__42/i__carry__3_n_4 ),
        .Q(\sum_reg[8]_17 [19]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[8][1] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__42/i__carry_n_6 ),
        .Q(\sum_reg[8]_17 [1]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[8][20] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__42/i__carry__4_n_7 ),
        .Q(\sum_reg[8]_17 [20]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[8][21] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__42/i__carry__4_n_6 ),
        .Q(\sum_reg[8]_17 [21]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[8][22] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__42/i__carry__4_n_5 ),
        .Q(\sum_reg[8]_17 [22]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[8][23] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__42/i__carry__4_n_4 ),
        .Q(\sum_reg[8]_17 [23]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[8][24] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__42/i__carry__5_n_7 ),
        .Q(\sum_reg[8]_17 [24]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[8][25] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__42/i__carry__5_n_6 ),
        .Q(\sum_reg[8]_17 [25]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[8][26] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__42/i__carry__5_n_5 ),
        .Q(\sum_reg[8]_17 [26]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[8][27] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__42/i__carry__5_n_4 ),
        .Q(\sum_reg[8]_17 [27]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[8][28] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__42/i__carry__6_n_7 ),
        .Q(\sum_reg[8]_17 [28]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[8][29] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__42/i__carry__6_n_6 ),
        .Q(\sum_reg[8]_17 [29]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[8][2] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__42/i__carry_n_5 ),
        .Q(\sum_reg[8]_17 [2]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[8][30] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__42/i__carry__6_n_5 ),
        .Q(\sum_reg[8]_17 [30]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[8][31] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__42/i__carry__6_n_4 ),
        .Q(\sum_reg[8]_17 [31]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[8][3] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__42/i__carry_n_4 ),
        .Q(\sum_reg[8]_17 [3]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[8][4] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__42/i__carry__0_n_7 ),
        .Q(\sum_reg[8]_17 [4]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[8][5] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__42/i__carry__0_n_6 ),
        .Q(\sum_reg[8]_17 [5]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[8][6] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__42/i__carry__0_n_5 ),
        .Q(\sum_reg[8]_17 [6]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[8][7] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__42/i__carry__0_n_4 ),
        .Q(\sum_reg[8]_17 [7]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[8][8] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__42/i__carry__1_n_7 ),
        .Q(\sum_reg[8]_17 [8]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[8][9] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\p_0_out_inferred__42/i__carry__1_n_6 ),
        .Q(\sum_reg[8]_17 [9]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[9][0] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[9][3]_i_1_n_7 ),
        .Q(\sum_reg[9]_16 [0]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[9][10] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[9][11]_i_1_n_5 ),
        .Q(\sum_reg[9]_16 [10]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[9][11] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[9][11]_i_1_n_4 ),
        .Q(\sum_reg[9]_16 [11]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[9][11]_i_1 
       (.CI(\sum_reg[9][7]_i_1_n_0 ),
        .CO({\sum_reg[9][11]_i_1_n_0 ,\sum_reg[9][11]_i_1_n_1 ,\sum_reg[9][11]_i_1_n_2 ,\sum_reg[9][11]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[10]_15 [11:8]),
        .O({\sum_reg[9][11]_i_1_n_4 ,\sum_reg[9][11]_i_1_n_5 ,\sum_reg[9][11]_i_1_n_6 ,\sum_reg[9][11]_i_1_n_7 }),
        .S({\sum[9][11]_i_2_n_0 ,\sum[9][11]_i_3_n_0 ,\sum[9][11]_i_4_n_0 ,\sum[9][11]_i_5_n_0 }));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[9][12] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[9][15]_i_1_n_7 ),
        .Q(\sum_reg[9]_16 [12]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[9][13] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[9][15]_i_1_n_6 ),
        .Q(\sum_reg[9]_16 [13]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[9][14] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[9][15]_i_1_n_5 ),
        .Q(\sum_reg[9]_16 [14]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[9][15] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[9][15]_i_1_n_4 ),
        .Q(\sum_reg[9]_16 [15]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[9][15]_i_1 
       (.CI(\sum_reg[9][11]_i_1_n_0 ),
        .CO({\sum_reg[9][15]_i_1_n_0 ,\sum_reg[9][15]_i_1_n_1 ,\sum_reg[9][15]_i_1_n_2 ,\sum_reg[9][15]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[10]_15 [15:12]),
        .O({\sum_reg[9][15]_i_1_n_4 ,\sum_reg[9][15]_i_1_n_5 ,\sum_reg[9][15]_i_1_n_6 ,\sum_reg[9][15]_i_1_n_7 }),
        .S({\sum[9][15]_i_2_n_0 ,\sum[9][15]_i_3_n_0 ,\sum[9][15]_i_4_n_0 ,\sum[9][15]_i_5_n_0 }));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[9][16] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[9][19]_i_1_n_7 ),
        .Q(\sum_reg[9]_16 [16]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[9][17] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[9][19]_i_1_n_6 ),
        .Q(\sum_reg[9]_16 [17]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[9][18] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[9][19]_i_1_n_5 ),
        .Q(\sum_reg[9]_16 [18]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[9][19] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[9][19]_i_1_n_4 ),
        .Q(\sum_reg[9]_16 [19]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[9][19]_i_1 
       (.CI(\sum_reg[9][15]_i_1_n_0 ),
        .CO({\sum_reg[9][19]_i_1_n_0 ,\sum_reg[9][19]_i_1_n_1 ,\sum_reg[9][19]_i_1_n_2 ,\sum_reg[9][19]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[10]_15 [19:16]),
        .O({\sum_reg[9][19]_i_1_n_4 ,\sum_reg[9][19]_i_1_n_5 ,\sum_reg[9][19]_i_1_n_6 ,\sum_reg[9][19]_i_1_n_7 }),
        .S({\sum[9][19]_i_2_n_0 ,\sum[9][19]_i_3_n_0 ,\sum[9][19]_i_4_n_0 ,\sum[9][19]_i_5_n_0 }));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[9][1] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[9][3]_i_1_n_6 ),
        .Q(\sum_reg[9]_16 [1]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[9][20] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[9][23]_i_1_n_7 ),
        .Q(\sum_reg[9]_16 [20]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[9][21] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[9][23]_i_1_n_6 ),
        .Q(\sum_reg[9]_16 [21]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[9][22] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[9][23]_i_1_n_5 ),
        .Q(\sum_reg[9]_16 [22]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[9][23] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[9][23]_i_1_n_4 ),
        .Q(\sum_reg[9]_16 [23]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[9][23]_i_1 
       (.CI(\sum_reg[9][19]_i_1_n_0 ),
        .CO({\sum_reg[9][23]_i_1_n_0 ,\sum_reg[9][23]_i_1_n_1 ,\sum_reg[9][23]_i_1_n_2 ,\sum_reg[9][23]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[10]_15 [23:20]),
        .O({\sum_reg[9][23]_i_1_n_4 ,\sum_reg[9][23]_i_1_n_5 ,\sum_reg[9][23]_i_1_n_6 ,\sum_reg[9][23]_i_1_n_7 }),
        .S({\sum[9][23]_i_2_n_0 ,\sum[9][23]_i_3_n_0 ,\sum[9][23]_i_4_n_0 ,\sum[9][23]_i_5_n_0 }));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[9][24] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[9][27]_i_1_n_7 ),
        .Q(\sum_reg[9]_16 [24]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[9][25] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[9][27]_i_1_n_6 ),
        .Q(\sum_reg[9]_16 [25]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[9][26] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[9][27]_i_1_n_5 ),
        .Q(\sum_reg[9]_16 [26]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[9][27] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[9][27]_i_1_n_4 ),
        .Q(\sum_reg[9]_16 [27]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[9][27]_i_1 
       (.CI(\sum_reg[9][23]_i_1_n_0 ),
        .CO({\sum_reg[9][27]_i_1_n_0 ,\sum_reg[9][27]_i_1_n_1 ,\sum_reg[9][27]_i_1_n_2 ,\sum_reg[9][27]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[10]_15 [27:24]),
        .O({\sum_reg[9][27]_i_1_n_4 ,\sum_reg[9][27]_i_1_n_5 ,\sum_reg[9][27]_i_1_n_6 ,\sum_reg[9][27]_i_1_n_7 }),
        .S({\sum[9][27]_i_2_n_0 ,\sum[9][27]_i_3_n_0 ,\sum[9][27]_i_4_n_0 ,\sum[9][27]_i_5_n_0 }));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[9][28] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[9][31]_i_1_n_7 ),
        .Q(\sum_reg[9]_16 [28]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[9][29] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[9][31]_i_1_n_6 ),
        .Q(\sum_reg[9]_16 [29]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[9][2] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[9][3]_i_1_n_5 ),
        .Q(\sum_reg[9]_16 [2]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[9][30] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[9][31]_i_1_n_5 ),
        .Q(\sum_reg[9]_16 [30]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[9][31] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[9][31]_i_1_n_4 ),
        .Q(\sum_reg[9]_16 [31]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[9][31]_i_1 
       (.CI(\sum_reg[9][27]_i_1_n_0 ),
        .CO({\NLW_sum_reg[9][31]_i_1_CO_UNCONNECTED [3],\sum_reg[9][31]_i_1_n_1 ,\sum_reg[9][31]_i_1_n_2 ,\sum_reg[9][31]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,\samples_reg[9]_5 [30],\sum_reg[10]_15 [29:28]}),
        .O({\sum_reg[9][31]_i_1_n_4 ,\sum_reg[9][31]_i_1_n_5 ,\sum_reg[9][31]_i_1_n_6 ,\sum_reg[9][31]_i_1_n_7 }),
        .S({\sum[9][31]_i_2_n_0 ,\sum[9][31]_i_3_n_0 ,\sum[9][31]_i_4_n_0 ,\sum[9][31]_i_5_n_0 }));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[9][3] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[9][3]_i_1_n_4 ),
        .Q(\sum_reg[9]_16 [3]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[9][3]_i_1 
       (.CI(1'b0),
        .CO({\sum_reg[9][3]_i_1_n_0 ,\sum_reg[9][3]_i_1_n_1 ,\sum_reg[9][3]_i_1_n_2 ,\sum_reg[9][3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[10]_15 [3:0]),
        .O({\sum_reg[9][3]_i_1_n_4 ,\sum_reg[9][3]_i_1_n_5 ,\sum_reg[9][3]_i_1_n_6 ,\sum_reg[9][3]_i_1_n_7 }),
        .S({\sum[9][3]_i_2_n_0 ,\sum[9][3]_i_3_n_0 ,\sum[9][3]_i_4_n_0 ,\sum[9][3]_i_5_n_0 }));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[9][4] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[9][7]_i_1_n_7 ),
        .Q(\sum_reg[9]_16 [4]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[9][5] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[9][7]_i_1_n_6 ),
        .Q(\sum_reg[9]_16 [5]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[9][6] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[9][7]_i_1_n_5 ),
        .Q(\sum_reg[9]_16 [6]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[9][7] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[9][7]_i_1_n_4 ),
        .Q(\sum_reg[9]_16 [7]),
        .R(p_0_in));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \sum_reg[9][7]_i_1 
       (.CI(\sum_reg[9][3]_i_1_n_0 ),
        .CO({\sum_reg[9][7]_i_1_n_0 ,\sum_reg[9][7]_i_1_n_1 ,\sum_reg[9][7]_i_1_n_2 ,\sum_reg[9][7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\sum_reg[10]_15 [7:4]),
        .O({\sum_reg[9][7]_i_1_n_4 ,\sum_reg[9][7]_i_1_n_5 ,\sum_reg[9][7]_i_1_n_6 ,\sum_reg[9][7]_i_1_n_7 }),
        .S({\sum[9][7]_i_2_n_0 ,\sum[9][7]_i_3_n_0 ,\sum[9][7]_i_4_n_0 ,\sum[9][7]_i_5_n_0 }));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[9][8] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[9][11]_i_1_n_7 ),
        .Q(\sum_reg[9]_16 [8]),
        .R(p_0_in));
  (* USE_DSP = "no" *) 
  FDRE \sum_reg[9][9] 
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(\sum_reg[9][11]_i_1_n_6 ),
        .Q(\sum_reg[9]_16 [9]),
        .R(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sum_reg_gate
       (.I0(\sum_reg[12][0]_inst_fir_filter_inst_sum_reg_r_1_n_0 ),
        .I1(sum_reg_r_1_n_0),
        .O(sum_reg_gate_n_0));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT2 #(
    .INIT(4'h8)) 
    sum_reg_gate__0
       (.I0(\sum_reg[6][0]_inst_fir_filter_inst_sum_reg_r_1_n_0 ),
        .I1(sum_reg_r_1_n_0),
        .O(sum_reg_gate__0_n_0));
  FDRE sum_reg_r
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(1'b1),
        .Q(sum_reg_r_n_0),
        .R(p_0_in));
  FDRE sum_reg_r_0
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(sum_reg_r_n_0),
        .Q(sum_reg_r_0_n_0),
        .R(p_0_in));
  FDRE sum_reg_r_1
       (.C(clk),
        .CE(din_rdy_posedge),
        .D(sum_reg_r_0_n_0),
        .Q(sum_reg_r_1_n_0),
        .R(p_0_in));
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
