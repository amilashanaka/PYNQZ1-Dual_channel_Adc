// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.1.2 (win64) Build 5164865 Thu Sep  5 14:37:11 MDT 2024
// Date        : Mon Jan 13 14:04:32 2025
// Host        : DonGun running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ adcv3_Decim2_0_0_sim_netlist.v
// Design      : adcv3_Decim2_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z007sclg400-1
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
  wire [0:0]sample_count;
  wire \sample_count[0]_i_1_n_0 ;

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
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'hEF002000)) 
    dout_rdy_flg_i_1
       (.I0(sample_count),
        .I1(din_rdy_d),
        .I2(din_rdy),
        .I3(en),
        .I4(dout_rdy_flg_reg_n_0),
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
    .INIT(16'hF708)) 
    \sample_count[0]_i_1 
       (.I0(en),
        .I1(din_rdy),
        .I2(din_rdy_d),
        .I3(sample_count),
        .O(\sample_count[0]_i_1_n_0 ));
  FDCE \sample_count_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(RSTM),
        .D(\sample_count[0]_i_1_n_0 ),
        .Q(sample_count));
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
  wire reset_n;
  wire \sum_reg_n_100_[0] ;
  wire \sum_reg_n_100_[12] ;
  wire \sum_reg_n_100_[14] ;
  wire \sum_reg_n_100_[16] ;
  wire \sum_reg_n_100_[18] ;
  wire \sum_reg_n_100_[2] ;
  wire \sum_reg_n_100_[4] ;
  wire \sum_reg_n_100_[6] ;
  wire \sum_reg_n_100_[8] ;
  wire \sum_reg_n_100_[9] ;
  wire \sum_reg_n_101_[0] ;
  wire \sum_reg_n_101_[12] ;
  wire \sum_reg_n_101_[14] ;
  wire \sum_reg_n_101_[16] ;
  wire \sum_reg_n_101_[18] ;
  wire \sum_reg_n_101_[2] ;
  wire \sum_reg_n_101_[4] ;
  wire \sum_reg_n_101_[6] ;
  wire \sum_reg_n_101_[8] ;
  wire \sum_reg_n_101_[9] ;
  wire \sum_reg_n_102_[0] ;
  wire \sum_reg_n_102_[12] ;
  wire \sum_reg_n_102_[14] ;
  wire \sum_reg_n_102_[16] ;
  wire \sum_reg_n_102_[18] ;
  wire \sum_reg_n_102_[2] ;
  wire \sum_reg_n_102_[4] ;
  wire \sum_reg_n_102_[6] ;
  wire \sum_reg_n_102_[8] ;
  wire \sum_reg_n_102_[9] ;
  wire \sum_reg_n_103_[0] ;
  wire \sum_reg_n_103_[12] ;
  wire \sum_reg_n_103_[14] ;
  wire \sum_reg_n_103_[16] ;
  wire \sum_reg_n_103_[18] ;
  wire \sum_reg_n_103_[2] ;
  wire \sum_reg_n_103_[4] ;
  wire \sum_reg_n_103_[6] ;
  wire \sum_reg_n_103_[8] ;
  wire \sum_reg_n_103_[9] ;
  wire \sum_reg_n_104_[0] ;
  wire \sum_reg_n_104_[12] ;
  wire \sum_reg_n_104_[14] ;
  wire \sum_reg_n_104_[16] ;
  wire \sum_reg_n_104_[18] ;
  wire \sum_reg_n_104_[2] ;
  wire \sum_reg_n_104_[4] ;
  wire \sum_reg_n_104_[6] ;
  wire \sum_reg_n_104_[8] ;
  wire \sum_reg_n_104_[9] ;
  wire \sum_reg_n_105_[0] ;
  wire \sum_reg_n_105_[12] ;
  wire \sum_reg_n_105_[14] ;
  wire \sum_reg_n_105_[16] ;
  wire \sum_reg_n_105_[18] ;
  wire \sum_reg_n_105_[2] ;
  wire \sum_reg_n_105_[4] ;
  wire \sum_reg_n_105_[6] ;
  wire \sum_reg_n_105_[8] ;
  wire \sum_reg_n_105_[9] ;
  wire \sum_reg_n_106_[10] ;
  wire \sum_reg_n_106_[9] ;
  wire \sum_reg_n_107_[10] ;
  wire \sum_reg_n_107_[9] ;
  wire \sum_reg_n_108_[10] ;
  wire \sum_reg_n_108_[9] ;
  wire \sum_reg_n_109_[10] ;
  wire \sum_reg_n_109_[9] ;
  wire \sum_reg_n_110_[10] ;
  wire \sum_reg_n_110_[9] ;
  wire \sum_reg_n_111_[10] ;
  wire \sum_reg_n_111_[9] ;
  wire \sum_reg_n_112_[10] ;
  wire \sum_reg_n_112_[9] ;
  wire \sum_reg_n_113_[10] ;
  wire \sum_reg_n_113_[9] ;
  wire \sum_reg_n_114_[10] ;
  wire \sum_reg_n_114_[9] ;
  wire \sum_reg_n_115_[10] ;
  wire \sum_reg_n_115_[9] ;
  wire \sum_reg_n_116_[10] ;
  wire \sum_reg_n_116_[9] ;
  wire \sum_reg_n_117_[10] ;
  wire \sum_reg_n_117_[9] ;
  wire \sum_reg_n_118_[10] ;
  wire \sum_reg_n_118_[9] ;
  wire \sum_reg_n_119_[10] ;
  wire \sum_reg_n_119_[9] ;
  wire \sum_reg_n_120_[10] ;
  wire \sum_reg_n_120_[9] ;
  wire \sum_reg_n_121_[10] ;
  wire \sum_reg_n_121_[9] ;
  wire \sum_reg_n_122_[10] ;
  wire \sum_reg_n_122_[9] ;
  wire \sum_reg_n_123_[10] ;
  wire \sum_reg_n_123_[9] ;
  wire \sum_reg_n_124_[10] ;
  wire \sum_reg_n_124_[9] ;
  wire \sum_reg_n_125_[10] ;
  wire \sum_reg_n_125_[9] ;
  wire \sum_reg_n_126_[10] ;
  wire \sum_reg_n_126_[9] ;
  wire \sum_reg_n_127_[10] ;
  wire \sum_reg_n_127_[9] ;
  wire \sum_reg_n_128_[10] ;
  wire \sum_reg_n_128_[9] ;
  wire \sum_reg_n_129_[10] ;
  wire \sum_reg_n_129_[9] ;
  wire \sum_reg_n_130_[10] ;
  wire \sum_reg_n_130_[9] ;
  wire \sum_reg_n_131_[10] ;
  wire \sum_reg_n_131_[9] ;
  wire \sum_reg_n_132_[10] ;
  wire \sum_reg_n_132_[9] ;
  wire \sum_reg_n_133_[10] ;
  wire \sum_reg_n_133_[9] ;
  wire \sum_reg_n_134_[10] ;
  wire \sum_reg_n_134_[9] ;
  wire \sum_reg_n_135_[10] ;
  wire \sum_reg_n_135_[9] ;
  wire \sum_reg_n_136_[10] ;
  wire \sum_reg_n_136_[9] ;
  wire \sum_reg_n_137_[10] ;
  wire \sum_reg_n_137_[9] ;
  wire \sum_reg_n_138_[10] ;
  wire \sum_reg_n_138_[9] ;
  wire \sum_reg_n_139_[10] ;
  wire \sum_reg_n_139_[9] ;
  wire \sum_reg_n_140_[10] ;
  wire \sum_reg_n_140_[9] ;
  wire \sum_reg_n_141_[10] ;
  wire \sum_reg_n_141_[9] ;
  wire \sum_reg_n_142_[10] ;
  wire \sum_reg_n_142_[9] ;
  wire \sum_reg_n_143_[10] ;
  wire \sum_reg_n_143_[9] ;
  wire \sum_reg_n_144_[10] ;
  wire \sum_reg_n_144_[9] ;
  wire \sum_reg_n_145_[10] ;
  wire \sum_reg_n_145_[9] ;
  wire \sum_reg_n_146_[10] ;
  wire \sum_reg_n_146_[9] ;
  wire \sum_reg_n_147_[10] ;
  wire \sum_reg_n_147_[9] ;
  wire \sum_reg_n_148_[10] ;
  wire \sum_reg_n_148_[9] ;
  wire \sum_reg_n_149_[10] ;
  wire \sum_reg_n_149_[9] ;
  wire \sum_reg_n_150_[10] ;
  wire \sum_reg_n_150_[9] ;
  wire \sum_reg_n_151_[10] ;
  wire \sum_reg_n_151_[9] ;
  wire \sum_reg_n_152_[10] ;
  wire \sum_reg_n_152_[9] ;
  wire \sum_reg_n_153_[10] ;
  wire \sum_reg_n_153_[9] ;
  wire \sum_reg_n_74_[0] ;
  wire \sum_reg_n_74_[12] ;
  wire \sum_reg_n_74_[14] ;
  wire \sum_reg_n_74_[16] ;
  wire \sum_reg_n_74_[18] ;
  wire \sum_reg_n_74_[2] ;
  wire \sum_reg_n_74_[4] ;
  wire \sum_reg_n_74_[6] ;
  wire \sum_reg_n_74_[8] ;
  wire \sum_reg_n_74_[9] ;
  wire \sum_reg_n_75_[0] ;
  wire \sum_reg_n_75_[12] ;
  wire \sum_reg_n_75_[14] ;
  wire \sum_reg_n_75_[16] ;
  wire \sum_reg_n_75_[18] ;
  wire \sum_reg_n_75_[2] ;
  wire \sum_reg_n_75_[4] ;
  wire \sum_reg_n_75_[6] ;
  wire \sum_reg_n_75_[8] ;
  wire \sum_reg_n_75_[9] ;
  wire \sum_reg_n_76_[0] ;
  wire \sum_reg_n_76_[12] ;
  wire \sum_reg_n_76_[14] ;
  wire \sum_reg_n_76_[16] ;
  wire \sum_reg_n_76_[18] ;
  wire \sum_reg_n_76_[2] ;
  wire \sum_reg_n_76_[4] ;
  wire \sum_reg_n_76_[6] ;
  wire \sum_reg_n_76_[8] ;
  wire \sum_reg_n_76_[9] ;
  wire \sum_reg_n_77_[0] ;
  wire \sum_reg_n_77_[12] ;
  wire \sum_reg_n_77_[14] ;
  wire \sum_reg_n_77_[16] ;
  wire \sum_reg_n_77_[18] ;
  wire \sum_reg_n_77_[2] ;
  wire \sum_reg_n_77_[4] ;
  wire \sum_reg_n_77_[6] ;
  wire \sum_reg_n_77_[8] ;
  wire \sum_reg_n_77_[9] ;
  wire \sum_reg_n_78_[0] ;
  wire \sum_reg_n_78_[12] ;
  wire \sum_reg_n_78_[14] ;
  wire \sum_reg_n_78_[16] ;
  wire \sum_reg_n_78_[18] ;
  wire \sum_reg_n_78_[2] ;
  wire \sum_reg_n_78_[4] ;
  wire \sum_reg_n_78_[6] ;
  wire \sum_reg_n_78_[8] ;
  wire \sum_reg_n_78_[9] ;
  wire \sum_reg_n_79_[0] ;
  wire \sum_reg_n_79_[12] ;
  wire \sum_reg_n_79_[14] ;
  wire \sum_reg_n_79_[16] ;
  wire \sum_reg_n_79_[18] ;
  wire \sum_reg_n_79_[2] ;
  wire \sum_reg_n_79_[4] ;
  wire \sum_reg_n_79_[6] ;
  wire \sum_reg_n_79_[8] ;
  wire \sum_reg_n_79_[9] ;
  wire \sum_reg_n_80_[0] ;
  wire \sum_reg_n_80_[12] ;
  wire \sum_reg_n_80_[14] ;
  wire \sum_reg_n_80_[16] ;
  wire \sum_reg_n_80_[18] ;
  wire \sum_reg_n_80_[2] ;
  wire \sum_reg_n_80_[4] ;
  wire \sum_reg_n_80_[6] ;
  wire \sum_reg_n_80_[8] ;
  wire \sum_reg_n_80_[9] ;
  wire \sum_reg_n_81_[0] ;
  wire \sum_reg_n_81_[12] ;
  wire \sum_reg_n_81_[14] ;
  wire \sum_reg_n_81_[16] ;
  wire \sum_reg_n_81_[18] ;
  wire \sum_reg_n_81_[2] ;
  wire \sum_reg_n_81_[4] ;
  wire \sum_reg_n_81_[6] ;
  wire \sum_reg_n_81_[8] ;
  wire \sum_reg_n_81_[9] ;
  wire \sum_reg_n_82_[0] ;
  wire \sum_reg_n_82_[12] ;
  wire \sum_reg_n_82_[14] ;
  wire \sum_reg_n_82_[16] ;
  wire \sum_reg_n_82_[18] ;
  wire \sum_reg_n_82_[2] ;
  wire \sum_reg_n_82_[4] ;
  wire \sum_reg_n_82_[6] ;
  wire \sum_reg_n_82_[8] ;
  wire \sum_reg_n_82_[9] ;
  wire \sum_reg_n_83_[0] ;
  wire \sum_reg_n_83_[12] ;
  wire \sum_reg_n_83_[14] ;
  wire \sum_reg_n_83_[16] ;
  wire \sum_reg_n_83_[18] ;
  wire \sum_reg_n_83_[2] ;
  wire \sum_reg_n_83_[4] ;
  wire \sum_reg_n_83_[6] ;
  wire \sum_reg_n_83_[8] ;
  wire \sum_reg_n_83_[9] ;
  wire \sum_reg_n_84_[0] ;
  wire \sum_reg_n_84_[12] ;
  wire \sum_reg_n_84_[14] ;
  wire \sum_reg_n_84_[16] ;
  wire \sum_reg_n_84_[18] ;
  wire \sum_reg_n_84_[2] ;
  wire \sum_reg_n_84_[4] ;
  wire \sum_reg_n_84_[6] ;
  wire \sum_reg_n_84_[8] ;
  wire \sum_reg_n_84_[9] ;
  wire \sum_reg_n_85_[0] ;
  wire \sum_reg_n_85_[12] ;
  wire \sum_reg_n_85_[14] ;
  wire \sum_reg_n_85_[16] ;
  wire \sum_reg_n_85_[18] ;
  wire \sum_reg_n_85_[2] ;
  wire \sum_reg_n_85_[4] ;
  wire \sum_reg_n_85_[6] ;
  wire \sum_reg_n_85_[8] ;
  wire \sum_reg_n_85_[9] ;
  wire \sum_reg_n_86_[0] ;
  wire \sum_reg_n_86_[12] ;
  wire \sum_reg_n_86_[14] ;
  wire \sum_reg_n_86_[16] ;
  wire \sum_reg_n_86_[18] ;
  wire \sum_reg_n_86_[2] ;
  wire \sum_reg_n_86_[4] ;
  wire \sum_reg_n_86_[6] ;
  wire \sum_reg_n_86_[8] ;
  wire \sum_reg_n_86_[9] ;
  wire \sum_reg_n_87_[0] ;
  wire \sum_reg_n_87_[12] ;
  wire \sum_reg_n_87_[14] ;
  wire \sum_reg_n_87_[16] ;
  wire \sum_reg_n_87_[18] ;
  wire \sum_reg_n_87_[2] ;
  wire \sum_reg_n_87_[4] ;
  wire \sum_reg_n_87_[6] ;
  wire \sum_reg_n_87_[8] ;
  wire \sum_reg_n_87_[9] ;
  wire \sum_reg_n_88_[0] ;
  wire \sum_reg_n_88_[12] ;
  wire \sum_reg_n_88_[14] ;
  wire \sum_reg_n_88_[16] ;
  wire \sum_reg_n_88_[18] ;
  wire \sum_reg_n_88_[2] ;
  wire \sum_reg_n_88_[4] ;
  wire \sum_reg_n_88_[6] ;
  wire \sum_reg_n_88_[8] ;
  wire \sum_reg_n_88_[9] ;
  wire \sum_reg_n_89_[0] ;
  wire \sum_reg_n_89_[12] ;
  wire \sum_reg_n_89_[14] ;
  wire \sum_reg_n_89_[16] ;
  wire \sum_reg_n_89_[18] ;
  wire \sum_reg_n_89_[2] ;
  wire \sum_reg_n_89_[4] ;
  wire \sum_reg_n_89_[6] ;
  wire \sum_reg_n_89_[8] ;
  wire \sum_reg_n_89_[9] ;
  wire \sum_reg_n_90_[0] ;
  wire \sum_reg_n_90_[12] ;
  wire \sum_reg_n_90_[14] ;
  wire \sum_reg_n_90_[16] ;
  wire \sum_reg_n_90_[18] ;
  wire \sum_reg_n_90_[2] ;
  wire \sum_reg_n_90_[4] ;
  wire \sum_reg_n_90_[6] ;
  wire \sum_reg_n_90_[8] ;
  wire \sum_reg_n_90_[9] ;
  wire \sum_reg_n_91_[0] ;
  wire \sum_reg_n_91_[12] ;
  wire \sum_reg_n_91_[14] ;
  wire \sum_reg_n_91_[16] ;
  wire \sum_reg_n_91_[18] ;
  wire \sum_reg_n_91_[2] ;
  wire \sum_reg_n_91_[4] ;
  wire \sum_reg_n_91_[6] ;
  wire \sum_reg_n_91_[8] ;
  wire \sum_reg_n_91_[9] ;
  wire \sum_reg_n_92_[0] ;
  wire \sum_reg_n_92_[12] ;
  wire \sum_reg_n_92_[14] ;
  wire \sum_reg_n_92_[16] ;
  wire \sum_reg_n_92_[18] ;
  wire \sum_reg_n_92_[2] ;
  wire \sum_reg_n_92_[4] ;
  wire \sum_reg_n_92_[6] ;
  wire \sum_reg_n_92_[8] ;
  wire \sum_reg_n_92_[9] ;
  wire \sum_reg_n_93_[0] ;
  wire \sum_reg_n_93_[12] ;
  wire \sum_reg_n_93_[14] ;
  wire \sum_reg_n_93_[16] ;
  wire \sum_reg_n_93_[18] ;
  wire \sum_reg_n_93_[2] ;
  wire \sum_reg_n_93_[4] ;
  wire \sum_reg_n_93_[6] ;
  wire \sum_reg_n_93_[8] ;
  wire \sum_reg_n_93_[9] ;
  wire \sum_reg_n_94_[0] ;
  wire \sum_reg_n_94_[12] ;
  wire \sum_reg_n_94_[14] ;
  wire \sum_reg_n_94_[16] ;
  wire \sum_reg_n_94_[18] ;
  wire \sum_reg_n_94_[2] ;
  wire \sum_reg_n_94_[4] ;
  wire \sum_reg_n_94_[6] ;
  wire \sum_reg_n_94_[8] ;
  wire \sum_reg_n_94_[9] ;
  wire \sum_reg_n_95_[0] ;
  wire \sum_reg_n_95_[12] ;
  wire \sum_reg_n_95_[14] ;
  wire \sum_reg_n_95_[16] ;
  wire \sum_reg_n_95_[18] ;
  wire \sum_reg_n_95_[2] ;
  wire \sum_reg_n_95_[4] ;
  wire \sum_reg_n_95_[6] ;
  wire \sum_reg_n_95_[8] ;
  wire \sum_reg_n_95_[9] ;
  wire \sum_reg_n_96_[0] ;
  wire \sum_reg_n_96_[12] ;
  wire \sum_reg_n_96_[14] ;
  wire \sum_reg_n_96_[16] ;
  wire \sum_reg_n_96_[18] ;
  wire \sum_reg_n_96_[2] ;
  wire \sum_reg_n_96_[4] ;
  wire \sum_reg_n_96_[6] ;
  wire \sum_reg_n_96_[8] ;
  wire \sum_reg_n_96_[9] ;
  wire \sum_reg_n_97_[0] ;
  wire \sum_reg_n_97_[12] ;
  wire \sum_reg_n_97_[14] ;
  wire \sum_reg_n_97_[16] ;
  wire \sum_reg_n_97_[18] ;
  wire \sum_reg_n_97_[2] ;
  wire \sum_reg_n_97_[4] ;
  wire \sum_reg_n_97_[6] ;
  wire \sum_reg_n_97_[8] ;
  wire \sum_reg_n_97_[9] ;
  wire \sum_reg_n_98_[0] ;
  wire \sum_reg_n_98_[12] ;
  wire \sum_reg_n_98_[14] ;
  wire \sum_reg_n_98_[16] ;
  wire \sum_reg_n_98_[18] ;
  wire \sum_reg_n_98_[2] ;
  wire \sum_reg_n_98_[4] ;
  wire \sum_reg_n_98_[6] ;
  wire \sum_reg_n_98_[8] ;
  wire \sum_reg_n_98_[9] ;
  wire \sum_reg_n_99_[0] ;
  wire \sum_reg_n_99_[12] ;
  wire \sum_reg_n_99_[14] ;
  wire \sum_reg_n_99_[16] ;
  wire \sum_reg_n_99_[18] ;
  wire \sum_reg_n_99_[2] ;
  wire \sum_reg_n_99_[4] ;
  wire \sum_reg_n_99_[6] ;
  wire \sum_reg_n_99_[8] ;
  wire \sum_reg_n_99_[9] ;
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
  wire [47:0]\NLW_sum_reg[14]_PCOUT_UNCONNECTED ;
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
  wire [47:0]\NLW_sum_reg[16]_PCOUT_UNCONNECTED ;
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
  wire [47:0]\NLW_sum_reg[18]_PCOUT_UNCONNECTED ;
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
  wire [47:0]\NLW_sum_reg[2]_PCOUT_UNCONNECTED ;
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
  wire [47:0]\NLW_sum_reg[4]_PCOUT_UNCONNECTED ;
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
  wire [47:0]\NLW_sum_reg[6]_PCOUT_UNCONNECTED ;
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
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b1,1'b1,1'b0,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[0]_BCOUT_UNCONNECTED [17:0]),
        .C({\sum_reg_n_74_[2] ,\sum_reg_n_74_[2] ,\sum_reg_n_74_[2] ,\sum_reg_n_74_[2] ,\sum_reg_n_74_[2] ,\sum_reg_n_74_[2] ,\sum_reg_n_74_[2] ,\sum_reg_n_74_[2] ,\sum_reg_n_74_[2] ,\sum_reg_n_74_[2] ,\sum_reg_n_74_[2] ,\sum_reg_n_74_[2] ,\sum_reg_n_74_[2] ,\sum_reg_n_74_[2] ,\sum_reg_n_74_[2] ,\sum_reg_n_74_[2] ,\sum_reg_n_74_[2] ,\sum_reg_n_75_[2] ,\sum_reg_n_76_[2] ,\sum_reg_n_77_[2] ,\sum_reg_n_78_[2] ,\sum_reg_n_79_[2] ,\sum_reg_n_80_[2] ,\sum_reg_n_81_[2] ,\sum_reg_n_82_[2] ,\sum_reg_n_83_[2] ,\sum_reg_n_84_[2] ,\sum_reg_n_85_[2] ,\sum_reg_n_86_[2] ,\sum_reg_n_87_[2] ,\sum_reg_n_88_[2] ,\sum_reg_n_89_[2] ,\sum_reg_n_90_[2] ,\sum_reg_n_91_[2] ,\sum_reg_n_92_[2] ,\sum_reg_n_93_[2] ,\sum_reg_n_94_[2] ,\sum_reg_n_95_[2] ,\sum_reg_n_96_[2] ,\sum_reg_n_97_[2] ,\sum_reg_n_98_[2] ,\sum_reg_n_99_[2] ,\sum_reg_n_100_[2] ,\sum_reg_n_101_[2] ,\sum_reg_n_102_[2] ,\sum_reg_n_103_[2] ,\sum_reg_n_104_[2] ,\sum_reg_n_105_[2] }),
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
        .CEC(din_rdy_posedge),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(din_rdy_posedge),
        .CEP(din_rdy_posedge),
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
        .B({1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b1,1'b1,1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1}),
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
        .CEC(din_rdy_posedge),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(din_rdy_posedge),
        .CEP(din_rdy_posedge),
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
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1,1'b1,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[12]_BCOUT_UNCONNECTED [17:0]),
        .C({\sum_reg_n_74_[14] ,\sum_reg_n_74_[14] ,\sum_reg_n_74_[14] ,\sum_reg_n_74_[14] ,\sum_reg_n_74_[14] ,\sum_reg_n_74_[14] ,\sum_reg_n_74_[14] ,\sum_reg_n_74_[14] ,\sum_reg_n_74_[14] ,\sum_reg_n_74_[14] ,\sum_reg_n_74_[14] ,\sum_reg_n_74_[14] ,\sum_reg_n_74_[14] ,\sum_reg_n_74_[14] ,\sum_reg_n_74_[14] ,\sum_reg_n_74_[14] ,\sum_reg_n_74_[14] ,\sum_reg_n_75_[14] ,\sum_reg_n_76_[14] ,\sum_reg_n_77_[14] ,\sum_reg_n_78_[14] ,\sum_reg_n_79_[14] ,\sum_reg_n_80_[14] ,\sum_reg_n_81_[14] ,\sum_reg_n_82_[14] ,\sum_reg_n_83_[14] ,\sum_reg_n_84_[14] ,\sum_reg_n_85_[14] ,\sum_reg_n_86_[14] ,\sum_reg_n_87_[14] ,\sum_reg_n_88_[14] ,\sum_reg_n_89_[14] ,\sum_reg_n_90_[14] ,\sum_reg_n_91_[14] ,\sum_reg_n_92_[14] ,\sum_reg_n_93_[14] ,\sum_reg_n_94_[14] ,\sum_reg_n_95_[14] ,\sum_reg_n_96_[14] ,\sum_reg_n_97_[14] ,\sum_reg_n_98_[14] ,\sum_reg_n_99_[14] ,\sum_reg_n_100_[14] ,\sum_reg_n_101_[14] ,\sum_reg_n_102_[14] ,\sum_reg_n_103_[14] ,\sum_reg_n_104_[14] ,\sum_reg_n_105_[14] }),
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
        .CEC(din_rdy_posedge),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(din_rdy_posedge),
        .CEP(din_rdy_posedge),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[12]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[12]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[12]_P_UNCONNECTED [47:32],\sum_reg_n_74_[12] ,\sum_reg_n_75_[12] ,\sum_reg_n_76_[12] ,\sum_reg_n_77_[12] ,\sum_reg_n_78_[12] ,\sum_reg_n_79_[12] ,\sum_reg_n_80_[12] ,\sum_reg_n_81_[12] ,\sum_reg_n_82_[12] ,\sum_reg_n_83_[12] ,\sum_reg_n_84_[12] ,\sum_reg_n_85_[12] ,\sum_reg_n_86_[12] ,\sum_reg_n_87_[12] ,\sum_reg_n_88_[12] ,\sum_reg_n_89_[12] ,\sum_reg_n_90_[12] ,\sum_reg_n_91_[12] ,\sum_reg_n_92_[12] ,\sum_reg_n_93_[12] ,\sum_reg_n_94_[12] ,\sum_reg_n_95_[12] ,\sum_reg_n_96_[12] ,\sum_reg_n_97_[12] ,\sum_reg_n_98_[12] ,\sum_reg_n_99_[12] ,\sum_reg_n_100_[12] ,\sum_reg_n_101_[12] ,\sum_reg_n_102_[12] ,\sum_reg_n_103_[12] ,\sum_reg_n_104_[12] ,\sum_reg_n_105_[12] }),
        .PATTERNBDETECT(\NLW_sum_reg[12]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[12]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(\NLW_sum_reg[12]_PCOUT_UNCONNECTED [47:0]),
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
    \sum_reg[14] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[14]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[14]_BCOUT_UNCONNECTED [17:0]),
        .C({\sum_reg_n_74_[16] ,\sum_reg_n_74_[16] ,\sum_reg_n_74_[16] ,\sum_reg_n_74_[16] ,\sum_reg_n_74_[16] ,\sum_reg_n_74_[16] ,\sum_reg_n_74_[16] ,\sum_reg_n_74_[16] ,\sum_reg_n_74_[16] ,\sum_reg_n_74_[16] ,\sum_reg_n_74_[16] ,\sum_reg_n_74_[16] ,\sum_reg_n_74_[16] ,\sum_reg_n_74_[16] ,\sum_reg_n_74_[16] ,\sum_reg_n_74_[16] ,\sum_reg_n_74_[16] ,\sum_reg_n_75_[16] ,\sum_reg_n_76_[16] ,\sum_reg_n_77_[16] ,\sum_reg_n_78_[16] ,\sum_reg_n_79_[16] ,\sum_reg_n_80_[16] ,\sum_reg_n_81_[16] ,\sum_reg_n_82_[16] ,\sum_reg_n_83_[16] ,\sum_reg_n_84_[16] ,\sum_reg_n_85_[16] ,\sum_reg_n_86_[16] ,\sum_reg_n_87_[16] ,\sum_reg_n_88_[16] ,\sum_reg_n_89_[16] ,\sum_reg_n_90_[16] ,\sum_reg_n_91_[16] ,\sum_reg_n_92_[16] ,\sum_reg_n_93_[16] ,\sum_reg_n_94_[16] ,\sum_reg_n_95_[16] ,\sum_reg_n_96_[16] ,\sum_reg_n_97_[16] ,\sum_reg_n_98_[16] ,\sum_reg_n_99_[16] ,\sum_reg_n_100_[16] ,\sum_reg_n_101_[16] ,\sum_reg_n_102_[16] ,\sum_reg_n_103_[16] ,\sum_reg_n_104_[16] ,\sum_reg_n_105_[16] }),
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
        .CEC(din_rdy_posedge),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(din_rdy_posedge),
        .CEP(din_rdy_posedge),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[14]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[14]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[14]_P_UNCONNECTED [47:32],\sum_reg_n_74_[14] ,\sum_reg_n_75_[14] ,\sum_reg_n_76_[14] ,\sum_reg_n_77_[14] ,\sum_reg_n_78_[14] ,\sum_reg_n_79_[14] ,\sum_reg_n_80_[14] ,\sum_reg_n_81_[14] ,\sum_reg_n_82_[14] ,\sum_reg_n_83_[14] ,\sum_reg_n_84_[14] ,\sum_reg_n_85_[14] ,\sum_reg_n_86_[14] ,\sum_reg_n_87_[14] ,\sum_reg_n_88_[14] ,\sum_reg_n_89_[14] ,\sum_reg_n_90_[14] ,\sum_reg_n_91_[14] ,\sum_reg_n_92_[14] ,\sum_reg_n_93_[14] ,\sum_reg_n_94_[14] ,\sum_reg_n_95_[14] ,\sum_reg_n_96_[14] ,\sum_reg_n_97_[14] ,\sum_reg_n_98_[14] ,\sum_reg_n_99_[14] ,\sum_reg_n_100_[14] ,\sum_reg_n_101_[14] ,\sum_reg_n_102_[14] ,\sum_reg_n_103_[14] ,\sum_reg_n_104_[14] ,\sum_reg_n_105_[14] }),
        .PATTERNBDETECT(\NLW_sum_reg[14]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[14]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(\NLW_sum_reg[14]_PCOUT_UNCONNECTED [47:0]),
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
    \sum_reg[16] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[16]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1,1'b1,1'b0,1'b1,1'b0,1'b0,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[16]_BCOUT_UNCONNECTED [17:0]),
        .C({\sum_reg_n_74_[18] ,\sum_reg_n_74_[18] ,\sum_reg_n_74_[18] ,\sum_reg_n_74_[18] ,\sum_reg_n_74_[18] ,\sum_reg_n_74_[18] ,\sum_reg_n_74_[18] ,\sum_reg_n_74_[18] ,\sum_reg_n_74_[18] ,\sum_reg_n_74_[18] ,\sum_reg_n_74_[18] ,\sum_reg_n_74_[18] ,\sum_reg_n_74_[18] ,\sum_reg_n_74_[18] ,\sum_reg_n_74_[18] ,\sum_reg_n_74_[18] ,\sum_reg_n_74_[18] ,\sum_reg_n_75_[18] ,\sum_reg_n_76_[18] ,\sum_reg_n_77_[18] ,\sum_reg_n_78_[18] ,\sum_reg_n_79_[18] ,\sum_reg_n_80_[18] ,\sum_reg_n_81_[18] ,\sum_reg_n_82_[18] ,\sum_reg_n_83_[18] ,\sum_reg_n_84_[18] ,\sum_reg_n_85_[18] ,\sum_reg_n_86_[18] ,\sum_reg_n_87_[18] ,\sum_reg_n_88_[18] ,\sum_reg_n_89_[18] ,\sum_reg_n_90_[18] ,\sum_reg_n_91_[18] ,\sum_reg_n_92_[18] ,\sum_reg_n_93_[18] ,\sum_reg_n_94_[18] ,\sum_reg_n_95_[18] ,\sum_reg_n_96_[18] ,\sum_reg_n_97_[18] ,\sum_reg_n_98_[18] ,\sum_reg_n_99_[18] ,\sum_reg_n_100_[18] ,\sum_reg_n_101_[18] ,\sum_reg_n_102_[18] ,\sum_reg_n_103_[18] ,\sum_reg_n_104_[18] ,\sum_reg_n_105_[18] }),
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
        .CEC(din_rdy_posedge),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(din_rdy_posedge),
        .CEP(din_rdy_posedge),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[16]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[16]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[16]_P_UNCONNECTED [47:32],\sum_reg_n_74_[16] ,\sum_reg_n_75_[16] ,\sum_reg_n_76_[16] ,\sum_reg_n_77_[16] ,\sum_reg_n_78_[16] ,\sum_reg_n_79_[16] ,\sum_reg_n_80_[16] ,\sum_reg_n_81_[16] ,\sum_reg_n_82_[16] ,\sum_reg_n_83_[16] ,\sum_reg_n_84_[16] ,\sum_reg_n_85_[16] ,\sum_reg_n_86_[16] ,\sum_reg_n_87_[16] ,\sum_reg_n_88_[16] ,\sum_reg_n_89_[16] ,\sum_reg_n_90_[16] ,\sum_reg_n_91_[16] ,\sum_reg_n_92_[16] ,\sum_reg_n_93_[16] ,\sum_reg_n_94_[16] ,\sum_reg_n_95_[16] ,\sum_reg_n_96_[16] ,\sum_reg_n_97_[16] ,\sum_reg_n_98_[16] ,\sum_reg_n_99_[16] ,\sum_reg_n_100_[16] ,\sum_reg_n_101_[16] ,\sum_reg_n_102_[16] ,\sum_reg_n_103_[16] ,\sum_reg_n_104_[16] ,\sum_reg_n_105_[16] }),
        .PATTERNBDETECT(\NLW_sum_reg[16]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[16]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(\NLW_sum_reg[16]_PCOUT_UNCONNECTED [47:0]),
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
        .UNDERFLOW(\NLW_sum_reg[16]_UNDERFLOW_UNCONNECTED ));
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
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b1,1'b1,1'b0,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[18]_BCOUT_UNCONNECTED [17:0]),
        .C({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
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
        .CEC(din_rdy_posedge),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(din_rdy_posedge),
        .CEP(din_rdy_posedge),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[18]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[18]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[18]_P_UNCONNECTED [47:32],\sum_reg_n_74_[18] ,\sum_reg_n_75_[18] ,\sum_reg_n_76_[18] ,\sum_reg_n_77_[18] ,\sum_reg_n_78_[18] ,\sum_reg_n_79_[18] ,\sum_reg_n_80_[18] ,\sum_reg_n_81_[18] ,\sum_reg_n_82_[18] ,\sum_reg_n_83_[18] ,\sum_reg_n_84_[18] ,\sum_reg_n_85_[18] ,\sum_reg_n_86_[18] ,\sum_reg_n_87_[18] ,\sum_reg_n_88_[18] ,\sum_reg_n_89_[18] ,\sum_reg_n_90_[18] ,\sum_reg_n_91_[18] ,\sum_reg_n_92_[18] ,\sum_reg_n_93_[18] ,\sum_reg_n_94_[18] ,\sum_reg_n_95_[18] ,\sum_reg_n_96_[18] ,\sum_reg_n_97_[18] ,\sum_reg_n_98_[18] ,\sum_reg_n_99_[18] ,\sum_reg_n_100_[18] ,\sum_reg_n_101_[18] ,\sum_reg_n_102_[18] ,\sum_reg_n_103_[18] ,\sum_reg_n_104_[18] ,\sum_reg_n_105_[18] }),
        .PATTERNBDETECT(\NLW_sum_reg[18]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[18]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(\NLW_sum_reg[18]_PCOUT_UNCONNECTED [47:0]),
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
  LUT2 #(
    .INIT(4'h2)) 
    \sum_reg[18]_i_1 
       (.I0(din_rdy),
        .I1(din_rdy_d),
        .O(din_rdy_posedge));
  LUT1 #(
    .INIT(2'h1)) 
    \sum_reg[18]_i_2 
       (.I0(reset_n),
        .O(RSTM));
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
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1,1'b1,1'b0,1'b1,1'b0,1'b0,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[2]_BCOUT_UNCONNECTED [17:0]),
        .C({\sum_reg_n_74_[4] ,\sum_reg_n_74_[4] ,\sum_reg_n_74_[4] ,\sum_reg_n_74_[4] ,\sum_reg_n_74_[4] ,\sum_reg_n_74_[4] ,\sum_reg_n_74_[4] ,\sum_reg_n_74_[4] ,\sum_reg_n_74_[4] ,\sum_reg_n_74_[4] ,\sum_reg_n_74_[4] ,\sum_reg_n_74_[4] ,\sum_reg_n_74_[4] ,\sum_reg_n_74_[4] ,\sum_reg_n_74_[4] ,\sum_reg_n_74_[4] ,\sum_reg_n_74_[4] ,\sum_reg_n_75_[4] ,\sum_reg_n_76_[4] ,\sum_reg_n_77_[4] ,\sum_reg_n_78_[4] ,\sum_reg_n_79_[4] ,\sum_reg_n_80_[4] ,\sum_reg_n_81_[4] ,\sum_reg_n_82_[4] ,\sum_reg_n_83_[4] ,\sum_reg_n_84_[4] ,\sum_reg_n_85_[4] ,\sum_reg_n_86_[4] ,\sum_reg_n_87_[4] ,\sum_reg_n_88_[4] ,\sum_reg_n_89_[4] ,\sum_reg_n_90_[4] ,\sum_reg_n_91_[4] ,\sum_reg_n_92_[4] ,\sum_reg_n_93_[4] ,\sum_reg_n_94_[4] ,\sum_reg_n_95_[4] ,\sum_reg_n_96_[4] ,\sum_reg_n_97_[4] ,\sum_reg_n_98_[4] ,\sum_reg_n_99_[4] ,\sum_reg_n_100_[4] ,\sum_reg_n_101_[4] ,\sum_reg_n_102_[4] ,\sum_reg_n_103_[4] ,\sum_reg_n_104_[4] ,\sum_reg_n_105_[4] }),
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
        .CEC(din_rdy_posedge),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(din_rdy_posedge),
        .CEP(din_rdy_posedge),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[2]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[2]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[2]_P_UNCONNECTED [47:32],\sum_reg_n_74_[2] ,\sum_reg_n_75_[2] ,\sum_reg_n_76_[2] ,\sum_reg_n_77_[2] ,\sum_reg_n_78_[2] ,\sum_reg_n_79_[2] ,\sum_reg_n_80_[2] ,\sum_reg_n_81_[2] ,\sum_reg_n_82_[2] ,\sum_reg_n_83_[2] ,\sum_reg_n_84_[2] ,\sum_reg_n_85_[2] ,\sum_reg_n_86_[2] ,\sum_reg_n_87_[2] ,\sum_reg_n_88_[2] ,\sum_reg_n_89_[2] ,\sum_reg_n_90_[2] ,\sum_reg_n_91_[2] ,\sum_reg_n_92_[2] ,\sum_reg_n_93_[2] ,\sum_reg_n_94_[2] ,\sum_reg_n_95_[2] ,\sum_reg_n_96_[2] ,\sum_reg_n_97_[2] ,\sum_reg_n_98_[2] ,\sum_reg_n_99_[2] ,\sum_reg_n_100_[2] ,\sum_reg_n_101_[2] ,\sum_reg_n_102_[2] ,\sum_reg_n_103_[2] ,\sum_reg_n_104_[2] ,\sum_reg_n_105_[2] }),
        .PATTERNBDETECT(\NLW_sum_reg[2]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[2]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(\NLW_sum_reg[2]_PCOUT_UNCONNECTED [47:0]),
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
        .UNDERFLOW(\NLW_sum_reg[2]_UNDERFLOW_UNCONNECTED ));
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
        .B({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[4]_BCOUT_UNCONNECTED [17:0]),
        .C({\sum_reg_n_74_[6] ,\sum_reg_n_74_[6] ,\sum_reg_n_74_[6] ,\sum_reg_n_74_[6] ,\sum_reg_n_74_[6] ,\sum_reg_n_74_[6] ,\sum_reg_n_74_[6] ,\sum_reg_n_74_[6] ,\sum_reg_n_74_[6] ,\sum_reg_n_74_[6] ,\sum_reg_n_74_[6] ,\sum_reg_n_74_[6] ,\sum_reg_n_74_[6] ,\sum_reg_n_74_[6] ,\sum_reg_n_74_[6] ,\sum_reg_n_74_[6] ,\sum_reg_n_74_[6] ,\sum_reg_n_75_[6] ,\sum_reg_n_76_[6] ,\sum_reg_n_77_[6] ,\sum_reg_n_78_[6] ,\sum_reg_n_79_[6] ,\sum_reg_n_80_[6] ,\sum_reg_n_81_[6] ,\sum_reg_n_82_[6] ,\sum_reg_n_83_[6] ,\sum_reg_n_84_[6] ,\sum_reg_n_85_[6] ,\sum_reg_n_86_[6] ,\sum_reg_n_87_[6] ,\sum_reg_n_88_[6] ,\sum_reg_n_89_[6] ,\sum_reg_n_90_[6] ,\sum_reg_n_91_[6] ,\sum_reg_n_92_[6] ,\sum_reg_n_93_[6] ,\sum_reg_n_94_[6] ,\sum_reg_n_95_[6] ,\sum_reg_n_96_[6] ,\sum_reg_n_97_[6] ,\sum_reg_n_98_[6] ,\sum_reg_n_99_[6] ,\sum_reg_n_100_[6] ,\sum_reg_n_101_[6] ,\sum_reg_n_102_[6] ,\sum_reg_n_103_[6] ,\sum_reg_n_104_[6] ,\sum_reg_n_105_[6] }),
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
        .CEC(din_rdy_posedge),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(din_rdy_posedge),
        .CEP(din_rdy_posedge),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[4]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[4]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[4]_P_UNCONNECTED [47:32],\sum_reg_n_74_[4] ,\sum_reg_n_75_[4] ,\sum_reg_n_76_[4] ,\sum_reg_n_77_[4] ,\sum_reg_n_78_[4] ,\sum_reg_n_79_[4] ,\sum_reg_n_80_[4] ,\sum_reg_n_81_[4] ,\sum_reg_n_82_[4] ,\sum_reg_n_83_[4] ,\sum_reg_n_84_[4] ,\sum_reg_n_85_[4] ,\sum_reg_n_86_[4] ,\sum_reg_n_87_[4] ,\sum_reg_n_88_[4] ,\sum_reg_n_89_[4] ,\sum_reg_n_90_[4] ,\sum_reg_n_91_[4] ,\sum_reg_n_92_[4] ,\sum_reg_n_93_[4] ,\sum_reg_n_94_[4] ,\sum_reg_n_95_[4] ,\sum_reg_n_96_[4] ,\sum_reg_n_97_[4] ,\sum_reg_n_98_[4] ,\sum_reg_n_99_[4] ,\sum_reg_n_100_[4] ,\sum_reg_n_101_[4] ,\sum_reg_n_102_[4] ,\sum_reg_n_103_[4] ,\sum_reg_n_104_[4] ,\sum_reg_n_105_[4] }),
        .PATTERNBDETECT(\NLW_sum_reg[4]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[4]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(\NLW_sum_reg[4]_PCOUT_UNCONNECTED [47:0]),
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
    \sum_reg[6] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[6]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1,1'b1,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b0}),
        .BCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .BCOUT(\NLW_sum_reg[6]_BCOUT_UNCONNECTED [17:0]),
        .C({\sum_reg_n_74_[8] ,\sum_reg_n_74_[8] ,\sum_reg_n_74_[8] ,\sum_reg_n_74_[8] ,\sum_reg_n_74_[8] ,\sum_reg_n_74_[8] ,\sum_reg_n_74_[8] ,\sum_reg_n_74_[8] ,\sum_reg_n_74_[8] ,\sum_reg_n_74_[8] ,\sum_reg_n_74_[8] ,\sum_reg_n_74_[8] ,\sum_reg_n_74_[8] ,\sum_reg_n_74_[8] ,\sum_reg_n_74_[8] ,\sum_reg_n_74_[8] ,\sum_reg_n_74_[8] ,\sum_reg_n_75_[8] ,\sum_reg_n_76_[8] ,\sum_reg_n_77_[8] ,\sum_reg_n_78_[8] ,\sum_reg_n_79_[8] ,\sum_reg_n_80_[8] ,\sum_reg_n_81_[8] ,\sum_reg_n_82_[8] ,\sum_reg_n_83_[8] ,\sum_reg_n_84_[8] ,\sum_reg_n_85_[8] ,\sum_reg_n_86_[8] ,\sum_reg_n_87_[8] ,\sum_reg_n_88_[8] ,\sum_reg_n_89_[8] ,\sum_reg_n_90_[8] ,\sum_reg_n_91_[8] ,\sum_reg_n_92_[8] ,\sum_reg_n_93_[8] ,\sum_reg_n_94_[8] ,\sum_reg_n_95_[8] ,\sum_reg_n_96_[8] ,\sum_reg_n_97_[8] ,\sum_reg_n_98_[8] ,\sum_reg_n_99_[8] ,\sum_reg_n_100_[8] ,\sum_reg_n_101_[8] ,\sum_reg_n_102_[8] ,\sum_reg_n_103_[8] ,\sum_reg_n_104_[8] ,\sum_reg_n_105_[8] }),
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
        .CEC(din_rdy_posedge),
        .CECARRYIN(1'b0),
        .CECTRL(1'b0),
        .CED(1'b0),
        .CEINMODE(1'b0),
        .CEM(din_rdy_posedge),
        .CEP(din_rdy_posedge),
        .CLK(clk),
        .D({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INMODE({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .MULTSIGNIN(1'b0),
        .MULTSIGNOUT(\NLW_sum_reg[6]_MULTSIGNOUT_UNCONNECTED ),
        .OPMODE({1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b1}),
        .OVERFLOW(\NLW_sum_reg[6]_OVERFLOW_UNCONNECTED ),
        .P({\NLW_sum_reg[6]_P_UNCONNECTED [47:32],\sum_reg_n_74_[6] ,\sum_reg_n_75_[6] ,\sum_reg_n_76_[6] ,\sum_reg_n_77_[6] ,\sum_reg_n_78_[6] ,\sum_reg_n_79_[6] ,\sum_reg_n_80_[6] ,\sum_reg_n_81_[6] ,\sum_reg_n_82_[6] ,\sum_reg_n_83_[6] ,\sum_reg_n_84_[6] ,\sum_reg_n_85_[6] ,\sum_reg_n_86_[6] ,\sum_reg_n_87_[6] ,\sum_reg_n_88_[6] ,\sum_reg_n_89_[6] ,\sum_reg_n_90_[6] ,\sum_reg_n_91_[6] ,\sum_reg_n_92_[6] ,\sum_reg_n_93_[6] ,\sum_reg_n_94_[6] ,\sum_reg_n_95_[6] ,\sum_reg_n_96_[6] ,\sum_reg_n_97_[6] ,\sum_reg_n_98_[6] ,\sum_reg_n_99_[6] ,\sum_reg_n_100_[6] ,\sum_reg_n_101_[6] ,\sum_reg_n_102_[6] ,\sum_reg_n_103_[6] ,\sum_reg_n_104_[6] ,\sum_reg_n_105_[6] }),
        .PATTERNBDETECT(\NLW_sum_reg[6]_PATTERNBDETECT_UNCONNECTED ),
        .PATTERNDETECT(\NLW_sum_reg[6]_PATTERNDETECT_UNCONNECTED ),
        .PCIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .PCOUT(\NLW_sum_reg[6]_PCOUT_UNCONNECTED [47:0]),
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
    \sum_reg[8] 
       (.A({data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in[15],data_in}),
        .ACIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ACOUT(\NLW_sum_reg[8]_ACOUT_UNCONNECTED [29:0]),
        .ALUMODE({1'b0,1'b0,1'b0,1'b0}),
        .B({1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b1,1'b1,1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1}),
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
        .CEM(din_rdy_posedge),
        .CEP(din_rdy_posedge),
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
        .B({1'b0,1'b0,1'b0,1'b0,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b0,1'b1,1'b0,1'b0,1'b1,1'b1}),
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
        .CEM(din_rdy_posedge),
        .CEP(din_rdy_posedge),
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
