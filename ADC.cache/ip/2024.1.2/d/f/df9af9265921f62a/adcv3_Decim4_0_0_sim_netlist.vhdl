-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2024.1.2 (win64) Build 5164865 Thu Sep  5 14:37:11 MDT 2024
-- Date        : Mon Jan 13 14:04:32 2025
-- Host        : DonGun running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ adcv3_Decim4_0_0_sim_netlist.vhdl
-- Design      : adcv3_Decim4_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z007sclg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fir_filter is
  port (
    RSTM : out STD_LOGIC;
    data_out : out STD_LOGIC_VECTOR ( 15 downto 0 );
    clk : in STD_LOGIC;
    data_in : in STD_LOGIC_VECTOR ( 15 downto 0 );
    din_rdy : in STD_LOGIC;
    din_rdy_d : in STD_LOGIC;
    en : in STD_LOGIC;
    reset_n : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fir_filter;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fir_filter is
  signal \^rstm\ : STD_LOGIC;
  signal din_rdy_posedge : STD_LOGIC;
  signal p_0_out : STD_LOGIC_VECTOR ( 31 downto 8 );
  signal \samples_reg[7]\ : STD_LOGIC_VECTOR ( 25 downto 8 );
  signal \sum[7][11]_i_2_n_0\ : STD_LOGIC;
  signal \sum[7][11]_i_3_n_0\ : STD_LOGIC;
  signal \sum[7][11]_i_4_n_0\ : STD_LOGIC;
  signal \sum[7][11]_i_5_n_0\ : STD_LOGIC;
  signal \sum[7][15]_i_2_n_0\ : STD_LOGIC;
  signal \sum[7][15]_i_3_n_0\ : STD_LOGIC;
  signal \sum[7][15]_i_4_n_0\ : STD_LOGIC;
  signal \sum[7][15]_i_5_n_0\ : STD_LOGIC;
  signal \sum[7][19]_i_2_n_0\ : STD_LOGIC;
  signal \sum[7][19]_i_3_n_0\ : STD_LOGIC;
  signal \sum[7][19]_i_4_n_0\ : STD_LOGIC;
  signal \sum[7][19]_i_5_n_0\ : STD_LOGIC;
  signal \sum[7][23]_i_2_n_0\ : STD_LOGIC;
  signal \sum[7][23]_i_3_n_0\ : STD_LOGIC;
  signal \sum[7][23]_i_4_n_0\ : STD_LOGIC;
  signal \sum[7][23]_i_5_n_0\ : STD_LOGIC;
  signal \sum[7][27]_i_2_n_0\ : STD_LOGIC;
  signal \sum[7][27]_i_3_n_0\ : STD_LOGIC;
  signal \sum[7][27]_i_4_n_0\ : STD_LOGIC;
  signal \sum[7][27]_i_5_n_0\ : STD_LOGIC;
  signal \sum[7][27]_i_6_n_0\ : STD_LOGIC;
  signal \sum[7][31]_i_2_n_0\ : STD_LOGIC;
  signal \sum[7][31]_i_3_n_0\ : STD_LOGIC;
  signal \sum[7][31]_i_4_n_0\ : STD_LOGIC;
  signal \sum[7][31]_i_5_n_0\ : STD_LOGIC;
  signal \sum_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \sum_reg[17]_i_1_n_0\ : STD_LOGIC;
  signal \sum_reg[23]_i_1_n_0\ : STD_LOGIC;
  signal \sum_reg[28]_i_10_n_0\ : STD_LOGIC;
  signal \sum_reg[28]_i_11_n_0\ : STD_LOGIC;
  signal \sum_reg[28]_i_12_n_0\ : STD_LOGIC;
  signal \sum_reg[28]_i_13_n_0\ : STD_LOGIC;
  signal \sum_reg[28]_i_14_n_0\ : STD_LOGIC;
  signal \sum_reg[28]_i_15_n_0\ : STD_LOGIC;
  signal \sum_reg[28]_i_16_n_0\ : STD_LOGIC;
  signal \sum_reg[28]_i_17_n_0\ : STD_LOGIC;
  signal \sum_reg[28]_i_18_n_0\ : STD_LOGIC;
  signal \sum_reg[28]_i_19_n_0\ : STD_LOGIC;
  signal \sum_reg[28]_i_1_n_0\ : STD_LOGIC;
  signal \sum_reg[28]_i_20_n_0\ : STD_LOGIC;
  signal \sum_reg[28]_i_21_n_0\ : STD_LOGIC;
  signal \sum_reg[28]_i_22_n_0\ : STD_LOGIC;
  signal \sum_reg[28]_i_23_n_0\ : STD_LOGIC;
  signal \sum_reg[28]_i_24_n_0\ : STD_LOGIC;
  signal \sum_reg[28]_i_25_n_0\ : STD_LOGIC;
  signal \sum_reg[28]_i_26_n_0\ : STD_LOGIC;
  signal \sum_reg[28]_i_27_n_0\ : STD_LOGIC;
  signal \sum_reg[28]_i_28_n_0\ : STD_LOGIC;
  signal \sum_reg[28]_i_29_n_0\ : STD_LOGIC;
  signal \sum_reg[28]_i_2_n_1\ : STD_LOGIC;
  signal \sum_reg[28]_i_2_n_2\ : STD_LOGIC;
  signal \sum_reg[28]_i_2_n_3\ : STD_LOGIC;
  signal \sum_reg[28]_i_2_n_4\ : STD_LOGIC;
  signal \sum_reg[28]_i_2_n_5\ : STD_LOGIC;
  signal \sum_reg[28]_i_2_n_6\ : STD_LOGIC;
  signal \sum_reg[28]_i_2_n_7\ : STD_LOGIC;
  signal \sum_reg[28]_i_30_n_0\ : STD_LOGIC;
  signal \sum_reg[28]_i_31_n_0\ : STD_LOGIC;
  signal \sum_reg[28]_i_32_n_0\ : STD_LOGIC;
  signal \sum_reg[28]_i_3_n_0\ : STD_LOGIC;
  signal \sum_reg[28]_i_3_n_1\ : STD_LOGIC;
  signal \sum_reg[28]_i_3_n_2\ : STD_LOGIC;
  signal \sum_reg[28]_i_3_n_3\ : STD_LOGIC;
  signal \sum_reg[28]_i_3_n_4\ : STD_LOGIC;
  signal \sum_reg[28]_i_3_n_5\ : STD_LOGIC;
  signal \sum_reg[28]_i_3_n_6\ : STD_LOGIC;
  signal \sum_reg[28]_i_3_n_7\ : STD_LOGIC;
  signal \sum_reg[28]_i_4_n_0\ : STD_LOGIC;
  signal \sum_reg[28]_i_4_n_1\ : STD_LOGIC;
  signal \sum_reg[28]_i_4_n_2\ : STD_LOGIC;
  signal \sum_reg[28]_i_4_n_3\ : STD_LOGIC;
  signal \sum_reg[28]_i_4_n_4\ : STD_LOGIC;
  signal \sum_reg[28]_i_4_n_5\ : STD_LOGIC;
  signal \sum_reg[28]_i_4_n_6\ : STD_LOGIC;
  signal \sum_reg[28]_i_4_n_7\ : STD_LOGIC;
  signal \sum_reg[28]_i_5_n_0\ : STD_LOGIC;
  signal \sum_reg[28]_i_5_n_1\ : STD_LOGIC;
  signal \sum_reg[28]_i_5_n_2\ : STD_LOGIC;
  signal \sum_reg[28]_i_5_n_3\ : STD_LOGIC;
  signal \sum_reg[28]_i_5_n_4\ : STD_LOGIC;
  signal \sum_reg[28]_i_5_n_5\ : STD_LOGIC;
  signal \sum_reg[28]_i_5_n_6\ : STD_LOGIC;
  signal \sum_reg[28]_i_5_n_7\ : STD_LOGIC;
  signal \sum_reg[28]_i_6_n_0\ : STD_LOGIC;
  signal \sum_reg[28]_i_6_n_1\ : STD_LOGIC;
  signal \sum_reg[28]_i_6_n_2\ : STD_LOGIC;
  signal \sum_reg[28]_i_6_n_3\ : STD_LOGIC;
  signal \sum_reg[28]_i_6_n_4\ : STD_LOGIC;
  signal \sum_reg[28]_i_6_n_5\ : STD_LOGIC;
  signal \sum_reg[28]_i_6_n_6\ : STD_LOGIC;
  signal \sum_reg[28]_i_6_n_7\ : STD_LOGIC;
  signal \sum_reg[28]_i_7_n_0\ : STD_LOGIC;
  signal \sum_reg[28]_i_7_n_1\ : STD_LOGIC;
  signal \sum_reg[28]_i_7_n_2\ : STD_LOGIC;
  signal \sum_reg[28]_i_7_n_3\ : STD_LOGIC;
  signal \sum_reg[28]_i_7_n_4\ : STD_LOGIC;
  signal \sum_reg[28]_i_7_n_5\ : STD_LOGIC;
  signal \sum_reg[28]_i_7_n_6\ : STD_LOGIC;
  signal \sum_reg[28]_i_7_n_7\ : STD_LOGIC;
  signal \sum_reg[28]_i_8_n_0\ : STD_LOGIC;
  signal \sum_reg[28]_i_9_n_0\ : STD_LOGIC;
  signal \sum_reg[35]_i_1_n_0\ : STD_LOGIC;
  signal \sum_reg[36]_i_1_n_0\ : STD_LOGIC;
  signal \sum_reg[5]_i_1_n_0\ : STD_LOGIC;
  signal \sum_reg[7]\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \sum_reg[7][11]_i_1_n_0\ : STD_LOGIC;
  signal \sum_reg[7][11]_i_1_n_1\ : STD_LOGIC;
  signal \sum_reg[7][11]_i_1_n_2\ : STD_LOGIC;
  signal \sum_reg[7][11]_i_1_n_3\ : STD_LOGIC;
  signal \sum_reg[7][15]_i_1_n_0\ : STD_LOGIC;
  signal \sum_reg[7][15]_i_1_n_1\ : STD_LOGIC;
  signal \sum_reg[7][15]_i_1_n_2\ : STD_LOGIC;
  signal \sum_reg[7][15]_i_1_n_3\ : STD_LOGIC;
  signal \sum_reg[7][19]_i_1_n_0\ : STD_LOGIC;
  signal \sum_reg[7][19]_i_1_n_1\ : STD_LOGIC;
  signal \sum_reg[7][19]_i_1_n_2\ : STD_LOGIC;
  signal \sum_reg[7][19]_i_1_n_3\ : STD_LOGIC;
  signal \sum_reg[7][23]_i_1_n_0\ : STD_LOGIC;
  signal \sum_reg[7][23]_i_1_n_1\ : STD_LOGIC;
  signal \sum_reg[7][23]_i_1_n_2\ : STD_LOGIC;
  signal \sum_reg[7][23]_i_1_n_3\ : STD_LOGIC;
  signal \sum_reg[7][27]_i_1_n_0\ : STD_LOGIC;
  signal \sum_reg[7][27]_i_1_n_1\ : STD_LOGIC;
  signal \sum_reg[7][27]_i_1_n_2\ : STD_LOGIC;
  signal \sum_reg[7][27]_i_1_n_3\ : STD_LOGIC;
  signal \sum_reg[7][31]_i_1_n_1\ : STD_LOGIC;
  signal \sum_reg[7][31]_i_1_n_2\ : STD_LOGIC;
  signal \sum_reg[7][31]_i_1_n_3\ : STD_LOGIC;
  signal \sum_reg_n_0_[30][0]\ : STD_LOGIC;
  signal \sum_reg_n_0_[30][10]\ : STD_LOGIC;
  signal \sum_reg_n_0_[30][11]\ : STD_LOGIC;
  signal \sum_reg_n_0_[30][12]\ : STD_LOGIC;
  signal \sum_reg_n_0_[30][13]\ : STD_LOGIC;
  signal \sum_reg_n_0_[30][14]\ : STD_LOGIC;
  signal \sum_reg_n_0_[30][15]\ : STD_LOGIC;
  signal \sum_reg_n_0_[30][16]\ : STD_LOGIC;
  signal \sum_reg_n_0_[30][17]\ : STD_LOGIC;
  signal \sum_reg_n_0_[30][18]\ : STD_LOGIC;
  signal \sum_reg_n_0_[30][19]\ : STD_LOGIC;
  signal \sum_reg_n_0_[30][1]\ : STD_LOGIC;
  signal \sum_reg_n_0_[30][20]\ : STD_LOGIC;
  signal \sum_reg_n_0_[30][21]\ : STD_LOGIC;
  signal \sum_reg_n_0_[30][22]\ : STD_LOGIC;
  signal \sum_reg_n_0_[30][23]\ : STD_LOGIC;
  signal \sum_reg_n_0_[30][24]\ : STD_LOGIC;
  signal \sum_reg_n_0_[30][25]\ : STD_LOGIC;
  signal \sum_reg_n_0_[30][26]\ : STD_LOGIC;
  signal \sum_reg_n_0_[30][27]\ : STD_LOGIC;
  signal \sum_reg_n_0_[30][28]\ : STD_LOGIC;
  signal \sum_reg_n_0_[30][29]\ : STD_LOGIC;
  signal \sum_reg_n_0_[30][2]\ : STD_LOGIC;
  signal \sum_reg_n_0_[30][30]\ : STD_LOGIC;
  signal \sum_reg_n_0_[30][31]\ : STD_LOGIC;
  signal \sum_reg_n_0_[30][3]\ : STD_LOGIC;
  signal \sum_reg_n_0_[30][4]\ : STD_LOGIC;
  signal \sum_reg_n_0_[30][5]\ : STD_LOGIC;
  signal \sum_reg_n_0_[30][6]\ : STD_LOGIC;
  signal \sum_reg_n_0_[30][7]\ : STD_LOGIC;
  signal \sum_reg_n_0_[30][8]\ : STD_LOGIC;
  signal \sum_reg_n_0_[30][9]\ : STD_LOGIC;
  signal \sum_reg_n_100_[0]\ : STD_LOGIC;
  signal \sum_reg_n_100_[11]\ : STD_LOGIC;
  signal \sum_reg_n_100_[12]\ : STD_LOGIC;
  signal \sum_reg_n_100_[15]\ : STD_LOGIC;
  signal \sum_reg_n_100_[16]\ : STD_LOGIC;
  signal \sum_reg_n_100_[17]\ : STD_LOGIC;
  signal \sum_reg_n_100_[18]\ : STD_LOGIC;
  signal \sum_reg_n_100_[19]\ : STD_LOGIC;
  signal \sum_reg_n_100_[20]\ : STD_LOGIC;
  signal \sum_reg_n_100_[23]\ : STD_LOGIC;
  signal \sum_reg_n_100_[24]\ : STD_LOGIC;
  signal \sum_reg_n_100_[27]\ : STD_LOGIC;
  signal \sum_reg_n_100_[31]\ : STD_LOGIC;
  signal \sum_reg_n_100_[32]\ : STD_LOGIC;
  signal \sum_reg_n_100_[35]\ : STD_LOGIC;
  signal \sum_reg_n_100_[3]\ : STD_LOGIC;
  signal \sum_reg_n_100_[4]\ : STD_LOGIC;
  signal \sum_reg_n_100_[8]\ : STD_LOGIC;
  signal \sum_reg_n_101_[0]\ : STD_LOGIC;
  signal \sum_reg_n_101_[11]\ : STD_LOGIC;
  signal \sum_reg_n_101_[12]\ : STD_LOGIC;
  signal \sum_reg_n_101_[15]\ : STD_LOGIC;
  signal \sum_reg_n_101_[16]\ : STD_LOGIC;
  signal \sum_reg_n_101_[17]\ : STD_LOGIC;
  signal \sum_reg_n_101_[18]\ : STD_LOGIC;
  signal \sum_reg_n_101_[19]\ : STD_LOGIC;
  signal \sum_reg_n_101_[20]\ : STD_LOGIC;
  signal \sum_reg_n_101_[23]\ : STD_LOGIC;
  signal \sum_reg_n_101_[24]\ : STD_LOGIC;
  signal \sum_reg_n_101_[27]\ : STD_LOGIC;
  signal \sum_reg_n_101_[31]\ : STD_LOGIC;
  signal \sum_reg_n_101_[32]\ : STD_LOGIC;
  signal \sum_reg_n_101_[35]\ : STD_LOGIC;
  signal \sum_reg_n_101_[3]\ : STD_LOGIC;
  signal \sum_reg_n_101_[4]\ : STD_LOGIC;
  signal \sum_reg_n_101_[8]\ : STD_LOGIC;
  signal \sum_reg_n_102_[0]\ : STD_LOGIC;
  signal \sum_reg_n_102_[11]\ : STD_LOGIC;
  signal \sum_reg_n_102_[12]\ : STD_LOGIC;
  signal \sum_reg_n_102_[15]\ : STD_LOGIC;
  signal \sum_reg_n_102_[16]\ : STD_LOGIC;
  signal \sum_reg_n_102_[17]\ : STD_LOGIC;
  signal \sum_reg_n_102_[18]\ : STD_LOGIC;
  signal \sum_reg_n_102_[19]\ : STD_LOGIC;
  signal \sum_reg_n_102_[20]\ : STD_LOGIC;
  signal \sum_reg_n_102_[23]\ : STD_LOGIC;
  signal \sum_reg_n_102_[24]\ : STD_LOGIC;
  signal \sum_reg_n_102_[27]\ : STD_LOGIC;
  signal \sum_reg_n_102_[31]\ : STD_LOGIC;
  signal \sum_reg_n_102_[32]\ : STD_LOGIC;
  signal \sum_reg_n_102_[35]\ : STD_LOGIC;
  signal \sum_reg_n_102_[3]\ : STD_LOGIC;
  signal \sum_reg_n_102_[4]\ : STD_LOGIC;
  signal \sum_reg_n_102_[8]\ : STD_LOGIC;
  signal \sum_reg_n_103_[0]\ : STD_LOGIC;
  signal \sum_reg_n_103_[11]\ : STD_LOGIC;
  signal \sum_reg_n_103_[12]\ : STD_LOGIC;
  signal \sum_reg_n_103_[15]\ : STD_LOGIC;
  signal \sum_reg_n_103_[16]\ : STD_LOGIC;
  signal \sum_reg_n_103_[17]\ : STD_LOGIC;
  signal \sum_reg_n_103_[18]\ : STD_LOGIC;
  signal \sum_reg_n_103_[19]\ : STD_LOGIC;
  signal \sum_reg_n_103_[20]\ : STD_LOGIC;
  signal \sum_reg_n_103_[23]\ : STD_LOGIC;
  signal \sum_reg_n_103_[24]\ : STD_LOGIC;
  signal \sum_reg_n_103_[27]\ : STD_LOGIC;
  signal \sum_reg_n_103_[31]\ : STD_LOGIC;
  signal \sum_reg_n_103_[32]\ : STD_LOGIC;
  signal \sum_reg_n_103_[35]\ : STD_LOGIC;
  signal \sum_reg_n_103_[3]\ : STD_LOGIC;
  signal \sum_reg_n_103_[4]\ : STD_LOGIC;
  signal \sum_reg_n_103_[8]\ : STD_LOGIC;
  signal \sum_reg_n_104_[0]\ : STD_LOGIC;
  signal \sum_reg_n_104_[11]\ : STD_LOGIC;
  signal \sum_reg_n_104_[12]\ : STD_LOGIC;
  signal \sum_reg_n_104_[15]\ : STD_LOGIC;
  signal \sum_reg_n_104_[16]\ : STD_LOGIC;
  signal \sum_reg_n_104_[17]\ : STD_LOGIC;
  signal \sum_reg_n_104_[18]\ : STD_LOGIC;
  signal \sum_reg_n_104_[19]\ : STD_LOGIC;
  signal \sum_reg_n_104_[20]\ : STD_LOGIC;
  signal \sum_reg_n_104_[23]\ : STD_LOGIC;
  signal \sum_reg_n_104_[24]\ : STD_LOGIC;
  signal \sum_reg_n_104_[27]\ : STD_LOGIC;
  signal \sum_reg_n_104_[31]\ : STD_LOGIC;
  signal \sum_reg_n_104_[32]\ : STD_LOGIC;
  signal \sum_reg_n_104_[35]\ : STD_LOGIC;
  signal \sum_reg_n_104_[3]\ : STD_LOGIC;
  signal \sum_reg_n_104_[4]\ : STD_LOGIC;
  signal \sum_reg_n_104_[8]\ : STD_LOGIC;
  signal \sum_reg_n_105_[0]\ : STD_LOGIC;
  signal \sum_reg_n_105_[11]\ : STD_LOGIC;
  signal \sum_reg_n_105_[12]\ : STD_LOGIC;
  signal \sum_reg_n_105_[15]\ : STD_LOGIC;
  signal \sum_reg_n_105_[16]\ : STD_LOGIC;
  signal \sum_reg_n_105_[17]\ : STD_LOGIC;
  signal \sum_reg_n_105_[18]\ : STD_LOGIC;
  signal \sum_reg_n_105_[19]\ : STD_LOGIC;
  signal \sum_reg_n_105_[20]\ : STD_LOGIC;
  signal \sum_reg_n_105_[23]\ : STD_LOGIC;
  signal \sum_reg_n_105_[24]\ : STD_LOGIC;
  signal \sum_reg_n_105_[27]\ : STD_LOGIC;
  signal \sum_reg_n_105_[31]\ : STD_LOGIC;
  signal \sum_reg_n_105_[32]\ : STD_LOGIC;
  signal \sum_reg_n_105_[35]\ : STD_LOGIC;
  signal \sum_reg_n_105_[3]\ : STD_LOGIC;
  signal \sum_reg_n_105_[4]\ : STD_LOGIC;
  signal \sum_reg_n_105_[8]\ : STD_LOGIC;
  signal \sum_reg_n_106_[12]\ : STD_LOGIC;
  signal \sum_reg_n_106_[13]\ : STD_LOGIC;
  signal \sum_reg_n_106_[16]\ : STD_LOGIC;
  signal \sum_reg_n_106_[17]\ : STD_LOGIC;
  signal \sum_reg_n_106_[18]\ : STD_LOGIC;
  signal \sum_reg_n_106_[19]\ : STD_LOGIC;
  signal \sum_reg_n_106_[1]\ : STD_LOGIC;
  signal \sum_reg_n_106_[20]\ : STD_LOGIC;
  signal \sum_reg_n_106_[21]\ : STD_LOGIC;
  signal \sum_reg_n_106_[24]\ : STD_LOGIC;
  signal \sum_reg_n_106_[25]\ : STD_LOGIC;
  signal \sum_reg_n_106_[28]\ : STD_LOGIC;
  signal \sum_reg_n_106_[32]\ : STD_LOGIC;
  signal \sum_reg_n_106_[33]\ : STD_LOGIC;
  signal \sum_reg_n_106_[36]\ : STD_LOGIC;
  signal \sum_reg_n_106_[4]\ : STD_LOGIC;
  signal \sum_reg_n_106_[5]\ : STD_LOGIC;
  signal \sum_reg_n_106_[9]\ : STD_LOGIC;
  signal \sum_reg_n_107_[12]\ : STD_LOGIC;
  signal \sum_reg_n_107_[13]\ : STD_LOGIC;
  signal \sum_reg_n_107_[16]\ : STD_LOGIC;
  signal \sum_reg_n_107_[17]\ : STD_LOGIC;
  signal \sum_reg_n_107_[18]\ : STD_LOGIC;
  signal \sum_reg_n_107_[19]\ : STD_LOGIC;
  signal \sum_reg_n_107_[1]\ : STD_LOGIC;
  signal \sum_reg_n_107_[20]\ : STD_LOGIC;
  signal \sum_reg_n_107_[21]\ : STD_LOGIC;
  signal \sum_reg_n_107_[24]\ : STD_LOGIC;
  signal \sum_reg_n_107_[25]\ : STD_LOGIC;
  signal \sum_reg_n_107_[28]\ : STD_LOGIC;
  signal \sum_reg_n_107_[32]\ : STD_LOGIC;
  signal \sum_reg_n_107_[33]\ : STD_LOGIC;
  signal \sum_reg_n_107_[36]\ : STD_LOGIC;
  signal \sum_reg_n_107_[4]\ : STD_LOGIC;
  signal \sum_reg_n_107_[5]\ : STD_LOGIC;
  signal \sum_reg_n_107_[9]\ : STD_LOGIC;
  signal \sum_reg_n_108_[12]\ : STD_LOGIC;
  signal \sum_reg_n_108_[13]\ : STD_LOGIC;
  signal \sum_reg_n_108_[16]\ : STD_LOGIC;
  signal \sum_reg_n_108_[17]\ : STD_LOGIC;
  signal \sum_reg_n_108_[18]\ : STD_LOGIC;
  signal \sum_reg_n_108_[19]\ : STD_LOGIC;
  signal \sum_reg_n_108_[1]\ : STD_LOGIC;
  signal \sum_reg_n_108_[20]\ : STD_LOGIC;
  signal \sum_reg_n_108_[21]\ : STD_LOGIC;
  signal \sum_reg_n_108_[24]\ : STD_LOGIC;
  signal \sum_reg_n_108_[25]\ : STD_LOGIC;
  signal \sum_reg_n_108_[28]\ : STD_LOGIC;
  signal \sum_reg_n_108_[32]\ : STD_LOGIC;
  signal \sum_reg_n_108_[33]\ : STD_LOGIC;
  signal \sum_reg_n_108_[36]\ : STD_LOGIC;
  signal \sum_reg_n_108_[4]\ : STD_LOGIC;
  signal \sum_reg_n_108_[5]\ : STD_LOGIC;
  signal \sum_reg_n_108_[9]\ : STD_LOGIC;
  signal \sum_reg_n_109_[12]\ : STD_LOGIC;
  signal \sum_reg_n_109_[13]\ : STD_LOGIC;
  signal \sum_reg_n_109_[16]\ : STD_LOGIC;
  signal \sum_reg_n_109_[17]\ : STD_LOGIC;
  signal \sum_reg_n_109_[18]\ : STD_LOGIC;
  signal \sum_reg_n_109_[19]\ : STD_LOGIC;
  signal \sum_reg_n_109_[1]\ : STD_LOGIC;
  signal \sum_reg_n_109_[20]\ : STD_LOGIC;
  signal \sum_reg_n_109_[21]\ : STD_LOGIC;
  signal \sum_reg_n_109_[24]\ : STD_LOGIC;
  signal \sum_reg_n_109_[25]\ : STD_LOGIC;
  signal \sum_reg_n_109_[28]\ : STD_LOGIC;
  signal \sum_reg_n_109_[32]\ : STD_LOGIC;
  signal \sum_reg_n_109_[33]\ : STD_LOGIC;
  signal \sum_reg_n_109_[36]\ : STD_LOGIC;
  signal \sum_reg_n_109_[4]\ : STD_LOGIC;
  signal \sum_reg_n_109_[5]\ : STD_LOGIC;
  signal \sum_reg_n_109_[9]\ : STD_LOGIC;
  signal \sum_reg_n_110_[12]\ : STD_LOGIC;
  signal \sum_reg_n_110_[13]\ : STD_LOGIC;
  signal \sum_reg_n_110_[16]\ : STD_LOGIC;
  signal \sum_reg_n_110_[17]\ : STD_LOGIC;
  signal \sum_reg_n_110_[18]\ : STD_LOGIC;
  signal \sum_reg_n_110_[19]\ : STD_LOGIC;
  signal \sum_reg_n_110_[1]\ : STD_LOGIC;
  signal \sum_reg_n_110_[20]\ : STD_LOGIC;
  signal \sum_reg_n_110_[21]\ : STD_LOGIC;
  signal \sum_reg_n_110_[24]\ : STD_LOGIC;
  signal \sum_reg_n_110_[25]\ : STD_LOGIC;
  signal \sum_reg_n_110_[28]\ : STD_LOGIC;
  signal \sum_reg_n_110_[32]\ : STD_LOGIC;
  signal \sum_reg_n_110_[33]\ : STD_LOGIC;
  signal \sum_reg_n_110_[36]\ : STD_LOGIC;
  signal \sum_reg_n_110_[4]\ : STD_LOGIC;
  signal \sum_reg_n_110_[5]\ : STD_LOGIC;
  signal \sum_reg_n_110_[9]\ : STD_LOGIC;
  signal \sum_reg_n_111_[12]\ : STD_LOGIC;
  signal \sum_reg_n_111_[13]\ : STD_LOGIC;
  signal \sum_reg_n_111_[16]\ : STD_LOGIC;
  signal \sum_reg_n_111_[17]\ : STD_LOGIC;
  signal \sum_reg_n_111_[18]\ : STD_LOGIC;
  signal \sum_reg_n_111_[19]\ : STD_LOGIC;
  signal \sum_reg_n_111_[1]\ : STD_LOGIC;
  signal \sum_reg_n_111_[20]\ : STD_LOGIC;
  signal \sum_reg_n_111_[21]\ : STD_LOGIC;
  signal \sum_reg_n_111_[24]\ : STD_LOGIC;
  signal \sum_reg_n_111_[25]\ : STD_LOGIC;
  signal \sum_reg_n_111_[28]\ : STD_LOGIC;
  signal \sum_reg_n_111_[32]\ : STD_LOGIC;
  signal \sum_reg_n_111_[33]\ : STD_LOGIC;
  signal \sum_reg_n_111_[36]\ : STD_LOGIC;
  signal \sum_reg_n_111_[4]\ : STD_LOGIC;
  signal \sum_reg_n_111_[5]\ : STD_LOGIC;
  signal \sum_reg_n_111_[9]\ : STD_LOGIC;
  signal \sum_reg_n_112_[12]\ : STD_LOGIC;
  signal \sum_reg_n_112_[13]\ : STD_LOGIC;
  signal \sum_reg_n_112_[16]\ : STD_LOGIC;
  signal \sum_reg_n_112_[17]\ : STD_LOGIC;
  signal \sum_reg_n_112_[18]\ : STD_LOGIC;
  signal \sum_reg_n_112_[19]\ : STD_LOGIC;
  signal \sum_reg_n_112_[1]\ : STD_LOGIC;
  signal \sum_reg_n_112_[20]\ : STD_LOGIC;
  signal \sum_reg_n_112_[21]\ : STD_LOGIC;
  signal \sum_reg_n_112_[24]\ : STD_LOGIC;
  signal \sum_reg_n_112_[25]\ : STD_LOGIC;
  signal \sum_reg_n_112_[28]\ : STD_LOGIC;
  signal \sum_reg_n_112_[32]\ : STD_LOGIC;
  signal \sum_reg_n_112_[33]\ : STD_LOGIC;
  signal \sum_reg_n_112_[36]\ : STD_LOGIC;
  signal \sum_reg_n_112_[4]\ : STD_LOGIC;
  signal \sum_reg_n_112_[5]\ : STD_LOGIC;
  signal \sum_reg_n_112_[9]\ : STD_LOGIC;
  signal \sum_reg_n_113_[12]\ : STD_LOGIC;
  signal \sum_reg_n_113_[13]\ : STD_LOGIC;
  signal \sum_reg_n_113_[16]\ : STD_LOGIC;
  signal \sum_reg_n_113_[17]\ : STD_LOGIC;
  signal \sum_reg_n_113_[18]\ : STD_LOGIC;
  signal \sum_reg_n_113_[19]\ : STD_LOGIC;
  signal \sum_reg_n_113_[1]\ : STD_LOGIC;
  signal \sum_reg_n_113_[20]\ : STD_LOGIC;
  signal \sum_reg_n_113_[21]\ : STD_LOGIC;
  signal \sum_reg_n_113_[24]\ : STD_LOGIC;
  signal \sum_reg_n_113_[25]\ : STD_LOGIC;
  signal \sum_reg_n_113_[28]\ : STD_LOGIC;
  signal \sum_reg_n_113_[32]\ : STD_LOGIC;
  signal \sum_reg_n_113_[33]\ : STD_LOGIC;
  signal \sum_reg_n_113_[36]\ : STD_LOGIC;
  signal \sum_reg_n_113_[4]\ : STD_LOGIC;
  signal \sum_reg_n_113_[5]\ : STD_LOGIC;
  signal \sum_reg_n_113_[9]\ : STD_LOGIC;
  signal \sum_reg_n_114_[12]\ : STD_LOGIC;
  signal \sum_reg_n_114_[13]\ : STD_LOGIC;
  signal \sum_reg_n_114_[16]\ : STD_LOGIC;
  signal \sum_reg_n_114_[17]\ : STD_LOGIC;
  signal \sum_reg_n_114_[18]\ : STD_LOGIC;
  signal \sum_reg_n_114_[19]\ : STD_LOGIC;
  signal \sum_reg_n_114_[1]\ : STD_LOGIC;
  signal \sum_reg_n_114_[20]\ : STD_LOGIC;
  signal \sum_reg_n_114_[21]\ : STD_LOGIC;
  signal \sum_reg_n_114_[24]\ : STD_LOGIC;
  signal \sum_reg_n_114_[25]\ : STD_LOGIC;
  signal \sum_reg_n_114_[28]\ : STD_LOGIC;
  signal \sum_reg_n_114_[32]\ : STD_LOGIC;
  signal \sum_reg_n_114_[33]\ : STD_LOGIC;
  signal \sum_reg_n_114_[36]\ : STD_LOGIC;
  signal \sum_reg_n_114_[4]\ : STD_LOGIC;
  signal \sum_reg_n_114_[5]\ : STD_LOGIC;
  signal \sum_reg_n_114_[9]\ : STD_LOGIC;
  signal \sum_reg_n_115_[12]\ : STD_LOGIC;
  signal \sum_reg_n_115_[13]\ : STD_LOGIC;
  signal \sum_reg_n_115_[16]\ : STD_LOGIC;
  signal \sum_reg_n_115_[17]\ : STD_LOGIC;
  signal \sum_reg_n_115_[18]\ : STD_LOGIC;
  signal \sum_reg_n_115_[19]\ : STD_LOGIC;
  signal \sum_reg_n_115_[1]\ : STD_LOGIC;
  signal \sum_reg_n_115_[20]\ : STD_LOGIC;
  signal \sum_reg_n_115_[21]\ : STD_LOGIC;
  signal \sum_reg_n_115_[24]\ : STD_LOGIC;
  signal \sum_reg_n_115_[25]\ : STD_LOGIC;
  signal \sum_reg_n_115_[28]\ : STD_LOGIC;
  signal \sum_reg_n_115_[32]\ : STD_LOGIC;
  signal \sum_reg_n_115_[33]\ : STD_LOGIC;
  signal \sum_reg_n_115_[36]\ : STD_LOGIC;
  signal \sum_reg_n_115_[4]\ : STD_LOGIC;
  signal \sum_reg_n_115_[5]\ : STD_LOGIC;
  signal \sum_reg_n_115_[9]\ : STD_LOGIC;
  signal \sum_reg_n_116_[12]\ : STD_LOGIC;
  signal \sum_reg_n_116_[13]\ : STD_LOGIC;
  signal \sum_reg_n_116_[16]\ : STD_LOGIC;
  signal \sum_reg_n_116_[17]\ : STD_LOGIC;
  signal \sum_reg_n_116_[18]\ : STD_LOGIC;
  signal \sum_reg_n_116_[19]\ : STD_LOGIC;
  signal \sum_reg_n_116_[1]\ : STD_LOGIC;
  signal \sum_reg_n_116_[20]\ : STD_LOGIC;
  signal \sum_reg_n_116_[21]\ : STD_LOGIC;
  signal \sum_reg_n_116_[24]\ : STD_LOGIC;
  signal \sum_reg_n_116_[25]\ : STD_LOGIC;
  signal \sum_reg_n_116_[28]\ : STD_LOGIC;
  signal \sum_reg_n_116_[32]\ : STD_LOGIC;
  signal \sum_reg_n_116_[33]\ : STD_LOGIC;
  signal \sum_reg_n_116_[36]\ : STD_LOGIC;
  signal \sum_reg_n_116_[4]\ : STD_LOGIC;
  signal \sum_reg_n_116_[5]\ : STD_LOGIC;
  signal \sum_reg_n_116_[9]\ : STD_LOGIC;
  signal \sum_reg_n_117_[12]\ : STD_LOGIC;
  signal \sum_reg_n_117_[13]\ : STD_LOGIC;
  signal \sum_reg_n_117_[16]\ : STD_LOGIC;
  signal \sum_reg_n_117_[17]\ : STD_LOGIC;
  signal \sum_reg_n_117_[18]\ : STD_LOGIC;
  signal \sum_reg_n_117_[19]\ : STD_LOGIC;
  signal \sum_reg_n_117_[1]\ : STD_LOGIC;
  signal \sum_reg_n_117_[20]\ : STD_LOGIC;
  signal \sum_reg_n_117_[21]\ : STD_LOGIC;
  signal \sum_reg_n_117_[24]\ : STD_LOGIC;
  signal \sum_reg_n_117_[25]\ : STD_LOGIC;
  signal \sum_reg_n_117_[28]\ : STD_LOGIC;
  signal \sum_reg_n_117_[32]\ : STD_LOGIC;
  signal \sum_reg_n_117_[33]\ : STD_LOGIC;
  signal \sum_reg_n_117_[36]\ : STD_LOGIC;
  signal \sum_reg_n_117_[4]\ : STD_LOGIC;
  signal \sum_reg_n_117_[5]\ : STD_LOGIC;
  signal \sum_reg_n_117_[9]\ : STD_LOGIC;
  signal \sum_reg_n_118_[12]\ : STD_LOGIC;
  signal \sum_reg_n_118_[13]\ : STD_LOGIC;
  signal \sum_reg_n_118_[16]\ : STD_LOGIC;
  signal \sum_reg_n_118_[17]\ : STD_LOGIC;
  signal \sum_reg_n_118_[18]\ : STD_LOGIC;
  signal \sum_reg_n_118_[19]\ : STD_LOGIC;
  signal \sum_reg_n_118_[1]\ : STD_LOGIC;
  signal \sum_reg_n_118_[20]\ : STD_LOGIC;
  signal \sum_reg_n_118_[21]\ : STD_LOGIC;
  signal \sum_reg_n_118_[24]\ : STD_LOGIC;
  signal \sum_reg_n_118_[25]\ : STD_LOGIC;
  signal \sum_reg_n_118_[28]\ : STD_LOGIC;
  signal \sum_reg_n_118_[32]\ : STD_LOGIC;
  signal \sum_reg_n_118_[33]\ : STD_LOGIC;
  signal \sum_reg_n_118_[36]\ : STD_LOGIC;
  signal \sum_reg_n_118_[4]\ : STD_LOGIC;
  signal \sum_reg_n_118_[5]\ : STD_LOGIC;
  signal \sum_reg_n_118_[9]\ : STD_LOGIC;
  signal \sum_reg_n_119_[12]\ : STD_LOGIC;
  signal \sum_reg_n_119_[13]\ : STD_LOGIC;
  signal \sum_reg_n_119_[16]\ : STD_LOGIC;
  signal \sum_reg_n_119_[17]\ : STD_LOGIC;
  signal \sum_reg_n_119_[18]\ : STD_LOGIC;
  signal \sum_reg_n_119_[19]\ : STD_LOGIC;
  signal \sum_reg_n_119_[1]\ : STD_LOGIC;
  signal \sum_reg_n_119_[20]\ : STD_LOGIC;
  signal \sum_reg_n_119_[21]\ : STD_LOGIC;
  signal \sum_reg_n_119_[24]\ : STD_LOGIC;
  signal \sum_reg_n_119_[25]\ : STD_LOGIC;
  signal \sum_reg_n_119_[28]\ : STD_LOGIC;
  signal \sum_reg_n_119_[32]\ : STD_LOGIC;
  signal \sum_reg_n_119_[33]\ : STD_LOGIC;
  signal \sum_reg_n_119_[36]\ : STD_LOGIC;
  signal \sum_reg_n_119_[4]\ : STD_LOGIC;
  signal \sum_reg_n_119_[5]\ : STD_LOGIC;
  signal \sum_reg_n_119_[9]\ : STD_LOGIC;
  signal \sum_reg_n_120_[12]\ : STD_LOGIC;
  signal \sum_reg_n_120_[13]\ : STD_LOGIC;
  signal \sum_reg_n_120_[16]\ : STD_LOGIC;
  signal \sum_reg_n_120_[17]\ : STD_LOGIC;
  signal \sum_reg_n_120_[18]\ : STD_LOGIC;
  signal \sum_reg_n_120_[19]\ : STD_LOGIC;
  signal \sum_reg_n_120_[1]\ : STD_LOGIC;
  signal \sum_reg_n_120_[20]\ : STD_LOGIC;
  signal \sum_reg_n_120_[21]\ : STD_LOGIC;
  signal \sum_reg_n_120_[24]\ : STD_LOGIC;
  signal \sum_reg_n_120_[25]\ : STD_LOGIC;
  signal \sum_reg_n_120_[28]\ : STD_LOGIC;
  signal \sum_reg_n_120_[32]\ : STD_LOGIC;
  signal \sum_reg_n_120_[33]\ : STD_LOGIC;
  signal \sum_reg_n_120_[36]\ : STD_LOGIC;
  signal \sum_reg_n_120_[4]\ : STD_LOGIC;
  signal \sum_reg_n_120_[5]\ : STD_LOGIC;
  signal \sum_reg_n_120_[9]\ : STD_LOGIC;
  signal \sum_reg_n_121_[12]\ : STD_LOGIC;
  signal \sum_reg_n_121_[13]\ : STD_LOGIC;
  signal \sum_reg_n_121_[16]\ : STD_LOGIC;
  signal \sum_reg_n_121_[17]\ : STD_LOGIC;
  signal \sum_reg_n_121_[18]\ : STD_LOGIC;
  signal \sum_reg_n_121_[19]\ : STD_LOGIC;
  signal \sum_reg_n_121_[1]\ : STD_LOGIC;
  signal \sum_reg_n_121_[20]\ : STD_LOGIC;
  signal \sum_reg_n_121_[21]\ : STD_LOGIC;
  signal \sum_reg_n_121_[24]\ : STD_LOGIC;
  signal \sum_reg_n_121_[25]\ : STD_LOGIC;
  signal \sum_reg_n_121_[28]\ : STD_LOGIC;
  signal \sum_reg_n_121_[32]\ : STD_LOGIC;
  signal \sum_reg_n_121_[33]\ : STD_LOGIC;
  signal \sum_reg_n_121_[36]\ : STD_LOGIC;
  signal \sum_reg_n_121_[4]\ : STD_LOGIC;
  signal \sum_reg_n_121_[5]\ : STD_LOGIC;
  signal \sum_reg_n_121_[9]\ : STD_LOGIC;
  signal \sum_reg_n_122_[12]\ : STD_LOGIC;
  signal \sum_reg_n_122_[13]\ : STD_LOGIC;
  signal \sum_reg_n_122_[16]\ : STD_LOGIC;
  signal \sum_reg_n_122_[17]\ : STD_LOGIC;
  signal \sum_reg_n_122_[18]\ : STD_LOGIC;
  signal \sum_reg_n_122_[19]\ : STD_LOGIC;
  signal \sum_reg_n_122_[1]\ : STD_LOGIC;
  signal \sum_reg_n_122_[20]\ : STD_LOGIC;
  signal \sum_reg_n_122_[21]\ : STD_LOGIC;
  signal \sum_reg_n_122_[24]\ : STD_LOGIC;
  signal \sum_reg_n_122_[25]\ : STD_LOGIC;
  signal \sum_reg_n_122_[28]\ : STD_LOGIC;
  signal \sum_reg_n_122_[32]\ : STD_LOGIC;
  signal \sum_reg_n_122_[33]\ : STD_LOGIC;
  signal \sum_reg_n_122_[36]\ : STD_LOGIC;
  signal \sum_reg_n_122_[4]\ : STD_LOGIC;
  signal \sum_reg_n_122_[5]\ : STD_LOGIC;
  signal \sum_reg_n_122_[9]\ : STD_LOGIC;
  signal \sum_reg_n_123_[12]\ : STD_LOGIC;
  signal \sum_reg_n_123_[13]\ : STD_LOGIC;
  signal \sum_reg_n_123_[16]\ : STD_LOGIC;
  signal \sum_reg_n_123_[17]\ : STD_LOGIC;
  signal \sum_reg_n_123_[18]\ : STD_LOGIC;
  signal \sum_reg_n_123_[19]\ : STD_LOGIC;
  signal \sum_reg_n_123_[1]\ : STD_LOGIC;
  signal \sum_reg_n_123_[20]\ : STD_LOGIC;
  signal \sum_reg_n_123_[21]\ : STD_LOGIC;
  signal \sum_reg_n_123_[24]\ : STD_LOGIC;
  signal \sum_reg_n_123_[25]\ : STD_LOGIC;
  signal \sum_reg_n_123_[28]\ : STD_LOGIC;
  signal \sum_reg_n_123_[32]\ : STD_LOGIC;
  signal \sum_reg_n_123_[33]\ : STD_LOGIC;
  signal \sum_reg_n_123_[36]\ : STD_LOGIC;
  signal \sum_reg_n_123_[4]\ : STD_LOGIC;
  signal \sum_reg_n_123_[5]\ : STD_LOGIC;
  signal \sum_reg_n_123_[9]\ : STD_LOGIC;
  signal \sum_reg_n_124_[12]\ : STD_LOGIC;
  signal \sum_reg_n_124_[13]\ : STD_LOGIC;
  signal \sum_reg_n_124_[16]\ : STD_LOGIC;
  signal \sum_reg_n_124_[17]\ : STD_LOGIC;
  signal \sum_reg_n_124_[18]\ : STD_LOGIC;
  signal \sum_reg_n_124_[19]\ : STD_LOGIC;
  signal \sum_reg_n_124_[1]\ : STD_LOGIC;
  signal \sum_reg_n_124_[20]\ : STD_LOGIC;
  signal \sum_reg_n_124_[21]\ : STD_LOGIC;
  signal \sum_reg_n_124_[24]\ : STD_LOGIC;
  signal \sum_reg_n_124_[25]\ : STD_LOGIC;
  signal \sum_reg_n_124_[28]\ : STD_LOGIC;
  signal \sum_reg_n_124_[32]\ : STD_LOGIC;
  signal \sum_reg_n_124_[33]\ : STD_LOGIC;
  signal \sum_reg_n_124_[36]\ : STD_LOGIC;
  signal \sum_reg_n_124_[4]\ : STD_LOGIC;
  signal \sum_reg_n_124_[5]\ : STD_LOGIC;
  signal \sum_reg_n_124_[9]\ : STD_LOGIC;
  signal \sum_reg_n_125_[12]\ : STD_LOGIC;
  signal \sum_reg_n_125_[13]\ : STD_LOGIC;
  signal \sum_reg_n_125_[16]\ : STD_LOGIC;
  signal \sum_reg_n_125_[17]\ : STD_LOGIC;
  signal \sum_reg_n_125_[18]\ : STD_LOGIC;
  signal \sum_reg_n_125_[19]\ : STD_LOGIC;
  signal \sum_reg_n_125_[1]\ : STD_LOGIC;
  signal \sum_reg_n_125_[20]\ : STD_LOGIC;
  signal \sum_reg_n_125_[21]\ : STD_LOGIC;
  signal \sum_reg_n_125_[24]\ : STD_LOGIC;
  signal \sum_reg_n_125_[25]\ : STD_LOGIC;
  signal \sum_reg_n_125_[28]\ : STD_LOGIC;
  signal \sum_reg_n_125_[32]\ : STD_LOGIC;
  signal \sum_reg_n_125_[33]\ : STD_LOGIC;
  signal \sum_reg_n_125_[36]\ : STD_LOGIC;
  signal \sum_reg_n_125_[4]\ : STD_LOGIC;
  signal \sum_reg_n_125_[5]\ : STD_LOGIC;
  signal \sum_reg_n_125_[9]\ : STD_LOGIC;
  signal \sum_reg_n_126_[12]\ : STD_LOGIC;
  signal \sum_reg_n_126_[13]\ : STD_LOGIC;
  signal \sum_reg_n_126_[16]\ : STD_LOGIC;
  signal \sum_reg_n_126_[17]\ : STD_LOGIC;
  signal \sum_reg_n_126_[18]\ : STD_LOGIC;
  signal \sum_reg_n_126_[19]\ : STD_LOGIC;
  signal \sum_reg_n_126_[1]\ : STD_LOGIC;
  signal \sum_reg_n_126_[20]\ : STD_LOGIC;
  signal \sum_reg_n_126_[21]\ : STD_LOGIC;
  signal \sum_reg_n_126_[24]\ : STD_LOGIC;
  signal \sum_reg_n_126_[25]\ : STD_LOGIC;
  signal \sum_reg_n_126_[28]\ : STD_LOGIC;
  signal \sum_reg_n_126_[32]\ : STD_LOGIC;
  signal \sum_reg_n_126_[33]\ : STD_LOGIC;
  signal \sum_reg_n_126_[36]\ : STD_LOGIC;
  signal \sum_reg_n_126_[4]\ : STD_LOGIC;
  signal \sum_reg_n_126_[5]\ : STD_LOGIC;
  signal \sum_reg_n_126_[9]\ : STD_LOGIC;
  signal \sum_reg_n_127_[12]\ : STD_LOGIC;
  signal \sum_reg_n_127_[13]\ : STD_LOGIC;
  signal \sum_reg_n_127_[16]\ : STD_LOGIC;
  signal \sum_reg_n_127_[17]\ : STD_LOGIC;
  signal \sum_reg_n_127_[18]\ : STD_LOGIC;
  signal \sum_reg_n_127_[19]\ : STD_LOGIC;
  signal \sum_reg_n_127_[1]\ : STD_LOGIC;
  signal \sum_reg_n_127_[20]\ : STD_LOGIC;
  signal \sum_reg_n_127_[21]\ : STD_LOGIC;
  signal \sum_reg_n_127_[24]\ : STD_LOGIC;
  signal \sum_reg_n_127_[25]\ : STD_LOGIC;
  signal \sum_reg_n_127_[28]\ : STD_LOGIC;
  signal \sum_reg_n_127_[32]\ : STD_LOGIC;
  signal \sum_reg_n_127_[33]\ : STD_LOGIC;
  signal \sum_reg_n_127_[36]\ : STD_LOGIC;
  signal \sum_reg_n_127_[4]\ : STD_LOGIC;
  signal \sum_reg_n_127_[5]\ : STD_LOGIC;
  signal \sum_reg_n_127_[9]\ : STD_LOGIC;
  signal \sum_reg_n_128_[12]\ : STD_LOGIC;
  signal \sum_reg_n_128_[13]\ : STD_LOGIC;
  signal \sum_reg_n_128_[16]\ : STD_LOGIC;
  signal \sum_reg_n_128_[17]\ : STD_LOGIC;
  signal \sum_reg_n_128_[18]\ : STD_LOGIC;
  signal \sum_reg_n_128_[19]\ : STD_LOGIC;
  signal \sum_reg_n_128_[1]\ : STD_LOGIC;
  signal \sum_reg_n_128_[20]\ : STD_LOGIC;
  signal \sum_reg_n_128_[21]\ : STD_LOGIC;
  signal \sum_reg_n_128_[24]\ : STD_LOGIC;
  signal \sum_reg_n_128_[25]\ : STD_LOGIC;
  signal \sum_reg_n_128_[28]\ : STD_LOGIC;
  signal \sum_reg_n_128_[32]\ : STD_LOGIC;
  signal \sum_reg_n_128_[33]\ : STD_LOGIC;
  signal \sum_reg_n_128_[36]\ : STD_LOGIC;
  signal \sum_reg_n_128_[4]\ : STD_LOGIC;
  signal \sum_reg_n_128_[5]\ : STD_LOGIC;
  signal \sum_reg_n_128_[9]\ : STD_LOGIC;
  signal \sum_reg_n_129_[12]\ : STD_LOGIC;
  signal \sum_reg_n_129_[13]\ : STD_LOGIC;
  signal \sum_reg_n_129_[16]\ : STD_LOGIC;
  signal \sum_reg_n_129_[17]\ : STD_LOGIC;
  signal \sum_reg_n_129_[18]\ : STD_LOGIC;
  signal \sum_reg_n_129_[19]\ : STD_LOGIC;
  signal \sum_reg_n_129_[1]\ : STD_LOGIC;
  signal \sum_reg_n_129_[20]\ : STD_LOGIC;
  signal \sum_reg_n_129_[21]\ : STD_LOGIC;
  signal \sum_reg_n_129_[24]\ : STD_LOGIC;
  signal \sum_reg_n_129_[25]\ : STD_LOGIC;
  signal \sum_reg_n_129_[28]\ : STD_LOGIC;
  signal \sum_reg_n_129_[32]\ : STD_LOGIC;
  signal \sum_reg_n_129_[33]\ : STD_LOGIC;
  signal \sum_reg_n_129_[36]\ : STD_LOGIC;
  signal \sum_reg_n_129_[4]\ : STD_LOGIC;
  signal \sum_reg_n_129_[5]\ : STD_LOGIC;
  signal \sum_reg_n_129_[9]\ : STD_LOGIC;
  signal \sum_reg_n_130_[12]\ : STD_LOGIC;
  signal \sum_reg_n_130_[13]\ : STD_LOGIC;
  signal \sum_reg_n_130_[16]\ : STD_LOGIC;
  signal \sum_reg_n_130_[17]\ : STD_LOGIC;
  signal \sum_reg_n_130_[18]\ : STD_LOGIC;
  signal \sum_reg_n_130_[19]\ : STD_LOGIC;
  signal \sum_reg_n_130_[1]\ : STD_LOGIC;
  signal \sum_reg_n_130_[20]\ : STD_LOGIC;
  signal \sum_reg_n_130_[21]\ : STD_LOGIC;
  signal \sum_reg_n_130_[24]\ : STD_LOGIC;
  signal \sum_reg_n_130_[25]\ : STD_LOGIC;
  signal \sum_reg_n_130_[28]\ : STD_LOGIC;
  signal \sum_reg_n_130_[32]\ : STD_LOGIC;
  signal \sum_reg_n_130_[33]\ : STD_LOGIC;
  signal \sum_reg_n_130_[36]\ : STD_LOGIC;
  signal \sum_reg_n_130_[4]\ : STD_LOGIC;
  signal \sum_reg_n_130_[5]\ : STD_LOGIC;
  signal \sum_reg_n_130_[9]\ : STD_LOGIC;
  signal \sum_reg_n_131_[12]\ : STD_LOGIC;
  signal \sum_reg_n_131_[13]\ : STD_LOGIC;
  signal \sum_reg_n_131_[16]\ : STD_LOGIC;
  signal \sum_reg_n_131_[17]\ : STD_LOGIC;
  signal \sum_reg_n_131_[18]\ : STD_LOGIC;
  signal \sum_reg_n_131_[19]\ : STD_LOGIC;
  signal \sum_reg_n_131_[1]\ : STD_LOGIC;
  signal \sum_reg_n_131_[20]\ : STD_LOGIC;
  signal \sum_reg_n_131_[21]\ : STD_LOGIC;
  signal \sum_reg_n_131_[24]\ : STD_LOGIC;
  signal \sum_reg_n_131_[25]\ : STD_LOGIC;
  signal \sum_reg_n_131_[28]\ : STD_LOGIC;
  signal \sum_reg_n_131_[32]\ : STD_LOGIC;
  signal \sum_reg_n_131_[33]\ : STD_LOGIC;
  signal \sum_reg_n_131_[36]\ : STD_LOGIC;
  signal \sum_reg_n_131_[4]\ : STD_LOGIC;
  signal \sum_reg_n_131_[5]\ : STD_LOGIC;
  signal \sum_reg_n_131_[9]\ : STD_LOGIC;
  signal \sum_reg_n_132_[12]\ : STD_LOGIC;
  signal \sum_reg_n_132_[13]\ : STD_LOGIC;
  signal \sum_reg_n_132_[16]\ : STD_LOGIC;
  signal \sum_reg_n_132_[17]\ : STD_LOGIC;
  signal \sum_reg_n_132_[18]\ : STD_LOGIC;
  signal \sum_reg_n_132_[19]\ : STD_LOGIC;
  signal \sum_reg_n_132_[1]\ : STD_LOGIC;
  signal \sum_reg_n_132_[20]\ : STD_LOGIC;
  signal \sum_reg_n_132_[21]\ : STD_LOGIC;
  signal \sum_reg_n_132_[24]\ : STD_LOGIC;
  signal \sum_reg_n_132_[25]\ : STD_LOGIC;
  signal \sum_reg_n_132_[28]\ : STD_LOGIC;
  signal \sum_reg_n_132_[32]\ : STD_LOGIC;
  signal \sum_reg_n_132_[33]\ : STD_LOGIC;
  signal \sum_reg_n_132_[36]\ : STD_LOGIC;
  signal \sum_reg_n_132_[4]\ : STD_LOGIC;
  signal \sum_reg_n_132_[5]\ : STD_LOGIC;
  signal \sum_reg_n_132_[9]\ : STD_LOGIC;
  signal \sum_reg_n_133_[12]\ : STD_LOGIC;
  signal \sum_reg_n_133_[13]\ : STD_LOGIC;
  signal \sum_reg_n_133_[16]\ : STD_LOGIC;
  signal \sum_reg_n_133_[17]\ : STD_LOGIC;
  signal \sum_reg_n_133_[18]\ : STD_LOGIC;
  signal \sum_reg_n_133_[19]\ : STD_LOGIC;
  signal \sum_reg_n_133_[1]\ : STD_LOGIC;
  signal \sum_reg_n_133_[20]\ : STD_LOGIC;
  signal \sum_reg_n_133_[21]\ : STD_LOGIC;
  signal \sum_reg_n_133_[24]\ : STD_LOGIC;
  signal \sum_reg_n_133_[25]\ : STD_LOGIC;
  signal \sum_reg_n_133_[28]\ : STD_LOGIC;
  signal \sum_reg_n_133_[32]\ : STD_LOGIC;
  signal \sum_reg_n_133_[33]\ : STD_LOGIC;
  signal \sum_reg_n_133_[36]\ : STD_LOGIC;
  signal \sum_reg_n_133_[4]\ : STD_LOGIC;
  signal \sum_reg_n_133_[5]\ : STD_LOGIC;
  signal \sum_reg_n_133_[9]\ : STD_LOGIC;
  signal \sum_reg_n_134_[12]\ : STD_LOGIC;
  signal \sum_reg_n_134_[13]\ : STD_LOGIC;
  signal \sum_reg_n_134_[16]\ : STD_LOGIC;
  signal \sum_reg_n_134_[17]\ : STD_LOGIC;
  signal \sum_reg_n_134_[18]\ : STD_LOGIC;
  signal \sum_reg_n_134_[19]\ : STD_LOGIC;
  signal \sum_reg_n_134_[1]\ : STD_LOGIC;
  signal \sum_reg_n_134_[20]\ : STD_LOGIC;
  signal \sum_reg_n_134_[21]\ : STD_LOGIC;
  signal \sum_reg_n_134_[24]\ : STD_LOGIC;
  signal \sum_reg_n_134_[25]\ : STD_LOGIC;
  signal \sum_reg_n_134_[28]\ : STD_LOGIC;
  signal \sum_reg_n_134_[32]\ : STD_LOGIC;
  signal \sum_reg_n_134_[33]\ : STD_LOGIC;
  signal \sum_reg_n_134_[36]\ : STD_LOGIC;
  signal \sum_reg_n_134_[4]\ : STD_LOGIC;
  signal \sum_reg_n_134_[5]\ : STD_LOGIC;
  signal \sum_reg_n_134_[9]\ : STD_LOGIC;
  signal \sum_reg_n_135_[12]\ : STD_LOGIC;
  signal \sum_reg_n_135_[13]\ : STD_LOGIC;
  signal \sum_reg_n_135_[16]\ : STD_LOGIC;
  signal \sum_reg_n_135_[17]\ : STD_LOGIC;
  signal \sum_reg_n_135_[18]\ : STD_LOGIC;
  signal \sum_reg_n_135_[19]\ : STD_LOGIC;
  signal \sum_reg_n_135_[1]\ : STD_LOGIC;
  signal \sum_reg_n_135_[20]\ : STD_LOGIC;
  signal \sum_reg_n_135_[21]\ : STD_LOGIC;
  signal \sum_reg_n_135_[24]\ : STD_LOGIC;
  signal \sum_reg_n_135_[25]\ : STD_LOGIC;
  signal \sum_reg_n_135_[28]\ : STD_LOGIC;
  signal \sum_reg_n_135_[32]\ : STD_LOGIC;
  signal \sum_reg_n_135_[33]\ : STD_LOGIC;
  signal \sum_reg_n_135_[36]\ : STD_LOGIC;
  signal \sum_reg_n_135_[4]\ : STD_LOGIC;
  signal \sum_reg_n_135_[5]\ : STD_LOGIC;
  signal \sum_reg_n_135_[9]\ : STD_LOGIC;
  signal \sum_reg_n_136_[12]\ : STD_LOGIC;
  signal \sum_reg_n_136_[13]\ : STD_LOGIC;
  signal \sum_reg_n_136_[16]\ : STD_LOGIC;
  signal \sum_reg_n_136_[17]\ : STD_LOGIC;
  signal \sum_reg_n_136_[18]\ : STD_LOGIC;
  signal \sum_reg_n_136_[19]\ : STD_LOGIC;
  signal \sum_reg_n_136_[1]\ : STD_LOGIC;
  signal \sum_reg_n_136_[20]\ : STD_LOGIC;
  signal \sum_reg_n_136_[21]\ : STD_LOGIC;
  signal \sum_reg_n_136_[24]\ : STD_LOGIC;
  signal \sum_reg_n_136_[25]\ : STD_LOGIC;
  signal \sum_reg_n_136_[28]\ : STD_LOGIC;
  signal \sum_reg_n_136_[32]\ : STD_LOGIC;
  signal \sum_reg_n_136_[33]\ : STD_LOGIC;
  signal \sum_reg_n_136_[36]\ : STD_LOGIC;
  signal \sum_reg_n_136_[4]\ : STD_LOGIC;
  signal \sum_reg_n_136_[5]\ : STD_LOGIC;
  signal \sum_reg_n_136_[9]\ : STD_LOGIC;
  signal \sum_reg_n_137_[12]\ : STD_LOGIC;
  signal \sum_reg_n_137_[13]\ : STD_LOGIC;
  signal \sum_reg_n_137_[16]\ : STD_LOGIC;
  signal \sum_reg_n_137_[17]\ : STD_LOGIC;
  signal \sum_reg_n_137_[18]\ : STD_LOGIC;
  signal \sum_reg_n_137_[19]\ : STD_LOGIC;
  signal \sum_reg_n_137_[1]\ : STD_LOGIC;
  signal \sum_reg_n_137_[20]\ : STD_LOGIC;
  signal \sum_reg_n_137_[21]\ : STD_LOGIC;
  signal \sum_reg_n_137_[24]\ : STD_LOGIC;
  signal \sum_reg_n_137_[25]\ : STD_LOGIC;
  signal \sum_reg_n_137_[28]\ : STD_LOGIC;
  signal \sum_reg_n_137_[32]\ : STD_LOGIC;
  signal \sum_reg_n_137_[33]\ : STD_LOGIC;
  signal \sum_reg_n_137_[36]\ : STD_LOGIC;
  signal \sum_reg_n_137_[4]\ : STD_LOGIC;
  signal \sum_reg_n_137_[5]\ : STD_LOGIC;
  signal \sum_reg_n_137_[9]\ : STD_LOGIC;
  signal \sum_reg_n_138_[12]\ : STD_LOGIC;
  signal \sum_reg_n_138_[13]\ : STD_LOGIC;
  signal \sum_reg_n_138_[16]\ : STD_LOGIC;
  signal \sum_reg_n_138_[17]\ : STD_LOGIC;
  signal \sum_reg_n_138_[18]\ : STD_LOGIC;
  signal \sum_reg_n_138_[19]\ : STD_LOGIC;
  signal \sum_reg_n_138_[1]\ : STD_LOGIC;
  signal \sum_reg_n_138_[20]\ : STD_LOGIC;
  signal \sum_reg_n_138_[21]\ : STD_LOGIC;
  signal \sum_reg_n_138_[24]\ : STD_LOGIC;
  signal \sum_reg_n_138_[25]\ : STD_LOGIC;
  signal \sum_reg_n_138_[28]\ : STD_LOGIC;
  signal \sum_reg_n_138_[32]\ : STD_LOGIC;
  signal \sum_reg_n_138_[33]\ : STD_LOGIC;
  signal \sum_reg_n_138_[36]\ : STD_LOGIC;
  signal \sum_reg_n_138_[4]\ : STD_LOGIC;
  signal \sum_reg_n_138_[5]\ : STD_LOGIC;
  signal \sum_reg_n_138_[9]\ : STD_LOGIC;
  signal \sum_reg_n_139_[12]\ : STD_LOGIC;
  signal \sum_reg_n_139_[13]\ : STD_LOGIC;
  signal \sum_reg_n_139_[16]\ : STD_LOGIC;
  signal \sum_reg_n_139_[17]\ : STD_LOGIC;
  signal \sum_reg_n_139_[18]\ : STD_LOGIC;
  signal \sum_reg_n_139_[19]\ : STD_LOGIC;
  signal \sum_reg_n_139_[1]\ : STD_LOGIC;
  signal \sum_reg_n_139_[20]\ : STD_LOGIC;
  signal \sum_reg_n_139_[21]\ : STD_LOGIC;
  signal \sum_reg_n_139_[24]\ : STD_LOGIC;
  signal \sum_reg_n_139_[25]\ : STD_LOGIC;
  signal \sum_reg_n_139_[28]\ : STD_LOGIC;
  signal \sum_reg_n_139_[32]\ : STD_LOGIC;
  signal \sum_reg_n_139_[33]\ : STD_LOGIC;
  signal \sum_reg_n_139_[36]\ : STD_LOGIC;
  signal \sum_reg_n_139_[4]\ : STD_LOGIC;
  signal \sum_reg_n_139_[5]\ : STD_LOGIC;
  signal \sum_reg_n_139_[9]\ : STD_LOGIC;
  signal \sum_reg_n_140_[12]\ : STD_LOGIC;
  signal \sum_reg_n_140_[13]\ : STD_LOGIC;
  signal \sum_reg_n_140_[16]\ : STD_LOGIC;
  signal \sum_reg_n_140_[17]\ : STD_LOGIC;
  signal \sum_reg_n_140_[18]\ : STD_LOGIC;
  signal \sum_reg_n_140_[19]\ : STD_LOGIC;
  signal \sum_reg_n_140_[1]\ : STD_LOGIC;
  signal \sum_reg_n_140_[20]\ : STD_LOGIC;
  signal \sum_reg_n_140_[21]\ : STD_LOGIC;
  signal \sum_reg_n_140_[24]\ : STD_LOGIC;
  signal \sum_reg_n_140_[25]\ : STD_LOGIC;
  signal \sum_reg_n_140_[28]\ : STD_LOGIC;
  signal \sum_reg_n_140_[32]\ : STD_LOGIC;
  signal \sum_reg_n_140_[33]\ : STD_LOGIC;
  signal \sum_reg_n_140_[36]\ : STD_LOGIC;
  signal \sum_reg_n_140_[4]\ : STD_LOGIC;
  signal \sum_reg_n_140_[5]\ : STD_LOGIC;
  signal \sum_reg_n_140_[9]\ : STD_LOGIC;
  signal \sum_reg_n_141_[12]\ : STD_LOGIC;
  signal \sum_reg_n_141_[13]\ : STD_LOGIC;
  signal \sum_reg_n_141_[16]\ : STD_LOGIC;
  signal \sum_reg_n_141_[17]\ : STD_LOGIC;
  signal \sum_reg_n_141_[18]\ : STD_LOGIC;
  signal \sum_reg_n_141_[19]\ : STD_LOGIC;
  signal \sum_reg_n_141_[1]\ : STD_LOGIC;
  signal \sum_reg_n_141_[20]\ : STD_LOGIC;
  signal \sum_reg_n_141_[21]\ : STD_LOGIC;
  signal \sum_reg_n_141_[24]\ : STD_LOGIC;
  signal \sum_reg_n_141_[25]\ : STD_LOGIC;
  signal \sum_reg_n_141_[28]\ : STD_LOGIC;
  signal \sum_reg_n_141_[32]\ : STD_LOGIC;
  signal \sum_reg_n_141_[33]\ : STD_LOGIC;
  signal \sum_reg_n_141_[36]\ : STD_LOGIC;
  signal \sum_reg_n_141_[4]\ : STD_LOGIC;
  signal \sum_reg_n_141_[5]\ : STD_LOGIC;
  signal \sum_reg_n_141_[9]\ : STD_LOGIC;
  signal \sum_reg_n_142_[12]\ : STD_LOGIC;
  signal \sum_reg_n_142_[13]\ : STD_LOGIC;
  signal \sum_reg_n_142_[16]\ : STD_LOGIC;
  signal \sum_reg_n_142_[17]\ : STD_LOGIC;
  signal \sum_reg_n_142_[18]\ : STD_LOGIC;
  signal \sum_reg_n_142_[19]\ : STD_LOGIC;
  signal \sum_reg_n_142_[1]\ : STD_LOGIC;
  signal \sum_reg_n_142_[20]\ : STD_LOGIC;
  signal \sum_reg_n_142_[21]\ : STD_LOGIC;
  signal \sum_reg_n_142_[24]\ : STD_LOGIC;
  signal \sum_reg_n_142_[25]\ : STD_LOGIC;
  signal \sum_reg_n_142_[28]\ : STD_LOGIC;
  signal \sum_reg_n_142_[32]\ : STD_LOGIC;
  signal \sum_reg_n_142_[33]\ : STD_LOGIC;
  signal \sum_reg_n_142_[36]\ : STD_LOGIC;
  signal \sum_reg_n_142_[4]\ : STD_LOGIC;
  signal \sum_reg_n_142_[5]\ : STD_LOGIC;
  signal \sum_reg_n_142_[9]\ : STD_LOGIC;
  signal \sum_reg_n_143_[12]\ : STD_LOGIC;
  signal \sum_reg_n_143_[13]\ : STD_LOGIC;
  signal \sum_reg_n_143_[16]\ : STD_LOGIC;
  signal \sum_reg_n_143_[17]\ : STD_LOGIC;
  signal \sum_reg_n_143_[18]\ : STD_LOGIC;
  signal \sum_reg_n_143_[19]\ : STD_LOGIC;
  signal \sum_reg_n_143_[1]\ : STD_LOGIC;
  signal \sum_reg_n_143_[20]\ : STD_LOGIC;
  signal \sum_reg_n_143_[21]\ : STD_LOGIC;
  signal \sum_reg_n_143_[24]\ : STD_LOGIC;
  signal \sum_reg_n_143_[25]\ : STD_LOGIC;
  signal \sum_reg_n_143_[28]\ : STD_LOGIC;
  signal \sum_reg_n_143_[32]\ : STD_LOGIC;
  signal \sum_reg_n_143_[33]\ : STD_LOGIC;
  signal \sum_reg_n_143_[36]\ : STD_LOGIC;
  signal \sum_reg_n_143_[4]\ : STD_LOGIC;
  signal \sum_reg_n_143_[5]\ : STD_LOGIC;
  signal \sum_reg_n_143_[9]\ : STD_LOGIC;
  signal \sum_reg_n_144_[12]\ : STD_LOGIC;
  signal \sum_reg_n_144_[13]\ : STD_LOGIC;
  signal \sum_reg_n_144_[16]\ : STD_LOGIC;
  signal \sum_reg_n_144_[17]\ : STD_LOGIC;
  signal \sum_reg_n_144_[18]\ : STD_LOGIC;
  signal \sum_reg_n_144_[19]\ : STD_LOGIC;
  signal \sum_reg_n_144_[1]\ : STD_LOGIC;
  signal \sum_reg_n_144_[20]\ : STD_LOGIC;
  signal \sum_reg_n_144_[21]\ : STD_LOGIC;
  signal \sum_reg_n_144_[24]\ : STD_LOGIC;
  signal \sum_reg_n_144_[25]\ : STD_LOGIC;
  signal \sum_reg_n_144_[28]\ : STD_LOGIC;
  signal \sum_reg_n_144_[32]\ : STD_LOGIC;
  signal \sum_reg_n_144_[33]\ : STD_LOGIC;
  signal \sum_reg_n_144_[36]\ : STD_LOGIC;
  signal \sum_reg_n_144_[4]\ : STD_LOGIC;
  signal \sum_reg_n_144_[5]\ : STD_LOGIC;
  signal \sum_reg_n_144_[9]\ : STD_LOGIC;
  signal \sum_reg_n_145_[12]\ : STD_LOGIC;
  signal \sum_reg_n_145_[13]\ : STD_LOGIC;
  signal \sum_reg_n_145_[16]\ : STD_LOGIC;
  signal \sum_reg_n_145_[17]\ : STD_LOGIC;
  signal \sum_reg_n_145_[18]\ : STD_LOGIC;
  signal \sum_reg_n_145_[19]\ : STD_LOGIC;
  signal \sum_reg_n_145_[1]\ : STD_LOGIC;
  signal \sum_reg_n_145_[20]\ : STD_LOGIC;
  signal \sum_reg_n_145_[21]\ : STD_LOGIC;
  signal \sum_reg_n_145_[24]\ : STD_LOGIC;
  signal \sum_reg_n_145_[25]\ : STD_LOGIC;
  signal \sum_reg_n_145_[28]\ : STD_LOGIC;
  signal \sum_reg_n_145_[32]\ : STD_LOGIC;
  signal \sum_reg_n_145_[33]\ : STD_LOGIC;
  signal \sum_reg_n_145_[36]\ : STD_LOGIC;
  signal \sum_reg_n_145_[4]\ : STD_LOGIC;
  signal \sum_reg_n_145_[5]\ : STD_LOGIC;
  signal \sum_reg_n_145_[9]\ : STD_LOGIC;
  signal \sum_reg_n_146_[12]\ : STD_LOGIC;
  signal \sum_reg_n_146_[13]\ : STD_LOGIC;
  signal \sum_reg_n_146_[16]\ : STD_LOGIC;
  signal \sum_reg_n_146_[17]\ : STD_LOGIC;
  signal \sum_reg_n_146_[18]\ : STD_LOGIC;
  signal \sum_reg_n_146_[19]\ : STD_LOGIC;
  signal \sum_reg_n_146_[1]\ : STD_LOGIC;
  signal \sum_reg_n_146_[20]\ : STD_LOGIC;
  signal \sum_reg_n_146_[21]\ : STD_LOGIC;
  signal \sum_reg_n_146_[24]\ : STD_LOGIC;
  signal \sum_reg_n_146_[25]\ : STD_LOGIC;
  signal \sum_reg_n_146_[28]\ : STD_LOGIC;
  signal \sum_reg_n_146_[32]\ : STD_LOGIC;
  signal \sum_reg_n_146_[33]\ : STD_LOGIC;
  signal \sum_reg_n_146_[36]\ : STD_LOGIC;
  signal \sum_reg_n_146_[4]\ : STD_LOGIC;
  signal \sum_reg_n_146_[5]\ : STD_LOGIC;
  signal \sum_reg_n_146_[9]\ : STD_LOGIC;
  signal \sum_reg_n_147_[12]\ : STD_LOGIC;
  signal \sum_reg_n_147_[13]\ : STD_LOGIC;
  signal \sum_reg_n_147_[16]\ : STD_LOGIC;
  signal \sum_reg_n_147_[17]\ : STD_LOGIC;
  signal \sum_reg_n_147_[18]\ : STD_LOGIC;
  signal \sum_reg_n_147_[19]\ : STD_LOGIC;
  signal \sum_reg_n_147_[1]\ : STD_LOGIC;
  signal \sum_reg_n_147_[20]\ : STD_LOGIC;
  signal \sum_reg_n_147_[21]\ : STD_LOGIC;
  signal \sum_reg_n_147_[24]\ : STD_LOGIC;
  signal \sum_reg_n_147_[25]\ : STD_LOGIC;
  signal \sum_reg_n_147_[28]\ : STD_LOGIC;
  signal \sum_reg_n_147_[32]\ : STD_LOGIC;
  signal \sum_reg_n_147_[33]\ : STD_LOGIC;
  signal \sum_reg_n_147_[36]\ : STD_LOGIC;
  signal \sum_reg_n_147_[4]\ : STD_LOGIC;
  signal \sum_reg_n_147_[5]\ : STD_LOGIC;
  signal \sum_reg_n_147_[9]\ : STD_LOGIC;
  signal \sum_reg_n_148_[12]\ : STD_LOGIC;
  signal \sum_reg_n_148_[13]\ : STD_LOGIC;
  signal \sum_reg_n_148_[16]\ : STD_LOGIC;
  signal \sum_reg_n_148_[17]\ : STD_LOGIC;
  signal \sum_reg_n_148_[18]\ : STD_LOGIC;
  signal \sum_reg_n_148_[19]\ : STD_LOGIC;
  signal \sum_reg_n_148_[1]\ : STD_LOGIC;
  signal \sum_reg_n_148_[20]\ : STD_LOGIC;
  signal \sum_reg_n_148_[21]\ : STD_LOGIC;
  signal \sum_reg_n_148_[24]\ : STD_LOGIC;
  signal \sum_reg_n_148_[25]\ : STD_LOGIC;
  signal \sum_reg_n_148_[28]\ : STD_LOGIC;
  signal \sum_reg_n_148_[32]\ : STD_LOGIC;
  signal \sum_reg_n_148_[33]\ : STD_LOGIC;
  signal \sum_reg_n_148_[36]\ : STD_LOGIC;
  signal \sum_reg_n_148_[4]\ : STD_LOGIC;
  signal \sum_reg_n_148_[5]\ : STD_LOGIC;
  signal \sum_reg_n_148_[9]\ : STD_LOGIC;
  signal \sum_reg_n_149_[12]\ : STD_LOGIC;
  signal \sum_reg_n_149_[13]\ : STD_LOGIC;
  signal \sum_reg_n_149_[16]\ : STD_LOGIC;
  signal \sum_reg_n_149_[17]\ : STD_LOGIC;
  signal \sum_reg_n_149_[18]\ : STD_LOGIC;
  signal \sum_reg_n_149_[19]\ : STD_LOGIC;
  signal \sum_reg_n_149_[1]\ : STD_LOGIC;
  signal \sum_reg_n_149_[20]\ : STD_LOGIC;
  signal \sum_reg_n_149_[21]\ : STD_LOGIC;
  signal \sum_reg_n_149_[24]\ : STD_LOGIC;
  signal \sum_reg_n_149_[25]\ : STD_LOGIC;
  signal \sum_reg_n_149_[28]\ : STD_LOGIC;
  signal \sum_reg_n_149_[32]\ : STD_LOGIC;
  signal \sum_reg_n_149_[33]\ : STD_LOGIC;
  signal \sum_reg_n_149_[36]\ : STD_LOGIC;
  signal \sum_reg_n_149_[4]\ : STD_LOGIC;
  signal \sum_reg_n_149_[5]\ : STD_LOGIC;
  signal \sum_reg_n_149_[9]\ : STD_LOGIC;
  signal \sum_reg_n_150_[12]\ : STD_LOGIC;
  signal \sum_reg_n_150_[13]\ : STD_LOGIC;
  signal \sum_reg_n_150_[16]\ : STD_LOGIC;
  signal \sum_reg_n_150_[17]\ : STD_LOGIC;
  signal \sum_reg_n_150_[18]\ : STD_LOGIC;
  signal \sum_reg_n_150_[19]\ : STD_LOGIC;
  signal \sum_reg_n_150_[1]\ : STD_LOGIC;
  signal \sum_reg_n_150_[20]\ : STD_LOGIC;
  signal \sum_reg_n_150_[21]\ : STD_LOGIC;
  signal \sum_reg_n_150_[24]\ : STD_LOGIC;
  signal \sum_reg_n_150_[25]\ : STD_LOGIC;
  signal \sum_reg_n_150_[28]\ : STD_LOGIC;
  signal \sum_reg_n_150_[32]\ : STD_LOGIC;
  signal \sum_reg_n_150_[33]\ : STD_LOGIC;
  signal \sum_reg_n_150_[36]\ : STD_LOGIC;
  signal \sum_reg_n_150_[4]\ : STD_LOGIC;
  signal \sum_reg_n_150_[5]\ : STD_LOGIC;
  signal \sum_reg_n_150_[9]\ : STD_LOGIC;
  signal \sum_reg_n_151_[12]\ : STD_LOGIC;
  signal \sum_reg_n_151_[13]\ : STD_LOGIC;
  signal \sum_reg_n_151_[16]\ : STD_LOGIC;
  signal \sum_reg_n_151_[17]\ : STD_LOGIC;
  signal \sum_reg_n_151_[18]\ : STD_LOGIC;
  signal \sum_reg_n_151_[19]\ : STD_LOGIC;
  signal \sum_reg_n_151_[1]\ : STD_LOGIC;
  signal \sum_reg_n_151_[20]\ : STD_LOGIC;
  signal \sum_reg_n_151_[21]\ : STD_LOGIC;
  signal \sum_reg_n_151_[24]\ : STD_LOGIC;
  signal \sum_reg_n_151_[25]\ : STD_LOGIC;
  signal \sum_reg_n_151_[28]\ : STD_LOGIC;
  signal \sum_reg_n_151_[32]\ : STD_LOGIC;
  signal \sum_reg_n_151_[33]\ : STD_LOGIC;
  signal \sum_reg_n_151_[36]\ : STD_LOGIC;
  signal \sum_reg_n_151_[4]\ : STD_LOGIC;
  signal \sum_reg_n_151_[5]\ : STD_LOGIC;
  signal \sum_reg_n_151_[9]\ : STD_LOGIC;
  signal \sum_reg_n_152_[12]\ : STD_LOGIC;
  signal \sum_reg_n_152_[13]\ : STD_LOGIC;
  signal \sum_reg_n_152_[16]\ : STD_LOGIC;
  signal \sum_reg_n_152_[17]\ : STD_LOGIC;
  signal \sum_reg_n_152_[18]\ : STD_LOGIC;
  signal \sum_reg_n_152_[19]\ : STD_LOGIC;
  signal \sum_reg_n_152_[1]\ : STD_LOGIC;
  signal \sum_reg_n_152_[20]\ : STD_LOGIC;
  signal \sum_reg_n_152_[21]\ : STD_LOGIC;
  signal \sum_reg_n_152_[24]\ : STD_LOGIC;
  signal \sum_reg_n_152_[25]\ : STD_LOGIC;
  signal \sum_reg_n_152_[28]\ : STD_LOGIC;
  signal \sum_reg_n_152_[32]\ : STD_LOGIC;
  signal \sum_reg_n_152_[33]\ : STD_LOGIC;
  signal \sum_reg_n_152_[36]\ : STD_LOGIC;
  signal \sum_reg_n_152_[4]\ : STD_LOGIC;
  signal \sum_reg_n_152_[5]\ : STD_LOGIC;
  signal \sum_reg_n_152_[9]\ : STD_LOGIC;
  signal \sum_reg_n_153_[12]\ : STD_LOGIC;
  signal \sum_reg_n_153_[13]\ : STD_LOGIC;
  signal \sum_reg_n_153_[16]\ : STD_LOGIC;
  signal \sum_reg_n_153_[17]\ : STD_LOGIC;
  signal \sum_reg_n_153_[18]\ : STD_LOGIC;
  signal \sum_reg_n_153_[19]\ : STD_LOGIC;
  signal \sum_reg_n_153_[1]\ : STD_LOGIC;
  signal \sum_reg_n_153_[20]\ : STD_LOGIC;
  signal \sum_reg_n_153_[21]\ : STD_LOGIC;
  signal \sum_reg_n_153_[24]\ : STD_LOGIC;
  signal \sum_reg_n_153_[25]\ : STD_LOGIC;
  signal \sum_reg_n_153_[28]\ : STD_LOGIC;
  signal \sum_reg_n_153_[32]\ : STD_LOGIC;
  signal \sum_reg_n_153_[33]\ : STD_LOGIC;
  signal \sum_reg_n_153_[36]\ : STD_LOGIC;
  signal \sum_reg_n_153_[4]\ : STD_LOGIC;
  signal \sum_reg_n_153_[5]\ : STD_LOGIC;
  signal \sum_reg_n_153_[9]\ : STD_LOGIC;
  signal \sum_reg_n_74_[0]\ : STD_LOGIC;
  signal \sum_reg_n_74_[11]\ : STD_LOGIC;
  signal \sum_reg_n_74_[12]\ : STD_LOGIC;
  signal \sum_reg_n_74_[15]\ : STD_LOGIC;
  signal \sum_reg_n_74_[16]\ : STD_LOGIC;
  signal \sum_reg_n_74_[17]\ : STD_LOGIC;
  signal \sum_reg_n_74_[18]\ : STD_LOGIC;
  signal \sum_reg_n_74_[19]\ : STD_LOGIC;
  signal \sum_reg_n_74_[20]\ : STD_LOGIC;
  signal \sum_reg_n_74_[23]\ : STD_LOGIC;
  signal \sum_reg_n_74_[24]\ : STD_LOGIC;
  signal \sum_reg_n_74_[27]\ : STD_LOGIC;
  signal \sum_reg_n_74_[31]\ : STD_LOGIC;
  signal \sum_reg_n_74_[32]\ : STD_LOGIC;
  signal \sum_reg_n_74_[35]\ : STD_LOGIC;
  signal \sum_reg_n_74_[3]\ : STD_LOGIC;
  signal \sum_reg_n_74_[4]\ : STD_LOGIC;
  signal \sum_reg_n_74_[8]\ : STD_LOGIC;
  signal \sum_reg_n_75_[0]\ : STD_LOGIC;
  signal \sum_reg_n_75_[11]\ : STD_LOGIC;
  signal \sum_reg_n_75_[12]\ : STD_LOGIC;
  signal \sum_reg_n_75_[15]\ : STD_LOGIC;
  signal \sum_reg_n_75_[16]\ : STD_LOGIC;
  signal \sum_reg_n_75_[17]\ : STD_LOGIC;
  signal \sum_reg_n_75_[18]\ : STD_LOGIC;
  signal \sum_reg_n_75_[19]\ : STD_LOGIC;
  signal \sum_reg_n_75_[20]\ : STD_LOGIC;
  signal \sum_reg_n_75_[23]\ : STD_LOGIC;
  signal \sum_reg_n_75_[24]\ : STD_LOGIC;
  signal \sum_reg_n_75_[27]\ : STD_LOGIC;
  signal \sum_reg_n_75_[31]\ : STD_LOGIC;
  signal \sum_reg_n_75_[32]\ : STD_LOGIC;
  signal \sum_reg_n_75_[35]\ : STD_LOGIC;
  signal \sum_reg_n_75_[3]\ : STD_LOGIC;
  signal \sum_reg_n_75_[4]\ : STD_LOGIC;
  signal \sum_reg_n_75_[8]\ : STD_LOGIC;
  signal \sum_reg_n_76_[0]\ : STD_LOGIC;
  signal \sum_reg_n_76_[11]\ : STD_LOGIC;
  signal \sum_reg_n_76_[12]\ : STD_LOGIC;
  signal \sum_reg_n_76_[15]\ : STD_LOGIC;
  signal \sum_reg_n_76_[16]\ : STD_LOGIC;
  signal \sum_reg_n_76_[17]\ : STD_LOGIC;
  signal \sum_reg_n_76_[18]\ : STD_LOGIC;
  signal \sum_reg_n_76_[19]\ : STD_LOGIC;
  signal \sum_reg_n_76_[20]\ : STD_LOGIC;
  signal \sum_reg_n_76_[23]\ : STD_LOGIC;
  signal \sum_reg_n_76_[24]\ : STD_LOGIC;
  signal \sum_reg_n_76_[27]\ : STD_LOGIC;
  signal \sum_reg_n_76_[31]\ : STD_LOGIC;
  signal \sum_reg_n_76_[32]\ : STD_LOGIC;
  signal \sum_reg_n_76_[35]\ : STD_LOGIC;
  signal \sum_reg_n_76_[3]\ : STD_LOGIC;
  signal \sum_reg_n_76_[4]\ : STD_LOGIC;
  signal \sum_reg_n_76_[8]\ : STD_LOGIC;
  signal \sum_reg_n_77_[0]\ : STD_LOGIC;
  signal \sum_reg_n_77_[11]\ : STD_LOGIC;
  signal \sum_reg_n_77_[12]\ : STD_LOGIC;
  signal \sum_reg_n_77_[15]\ : STD_LOGIC;
  signal \sum_reg_n_77_[16]\ : STD_LOGIC;
  signal \sum_reg_n_77_[17]\ : STD_LOGIC;
  signal \sum_reg_n_77_[18]\ : STD_LOGIC;
  signal \sum_reg_n_77_[19]\ : STD_LOGIC;
  signal \sum_reg_n_77_[20]\ : STD_LOGIC;
  signal \sum_reg_n_77_[23]\ : STD_LOGIC;
  signal \sum_reg_n_77_[24]\ : STD_LOGIC;
  signal \sum_reg_n_77_[27]\ : STD_LOGIC;
  signal \sum_reg_n_77_[31]\ : STD_LOGIC;
  signal \sum_reg_n_77_[32]\ : STD_LOGIC;
  signal \sum_reg_n_77_[35]\ : STD_LOGIC;
  signal \sum_reg_n_77_[3]\ : STD_LOGIC;
  signal \sum_reg_n_77_[4]\ : STD_LOGIC;
  signal \sum_reg_n_77_[8]\ : STD_LOGIC;
  signal \sum_reg_n_78_[0]\ : STD_LOGIC;
  signal \sum_reg_n_78_[11]\ : STD_LOGIC;
  signal \sum_reg_n_78_[12]\ : STD_LOGIC;
  signal \sum_reg_n_78_[15]\ : STD_LOGIC;
  signal \sum_reg_n_78_[16]\ : STD_LOGIC;
  signal \sum_reg_n_78_[17]\ : STD_LOGIC;
  signal \sum_reg_n_78_[18]\ : STD_LOGIC;
  signal \sum_reg_n_78_[19]\ : STD_LOGIC;
  signal \sum_reg_n_78_[20]\ : STD_LOGIC;
  signal \sum_reg_n_78_[23]\ : STD_LOGIC;
  signal \sum_reg_n_78_[24]\ : STD_LOGIC;
  signal \sum_reg_n_78_[27]\ : STD_LOGIC;
  signal \sum_reg_n_78_[31]\ : STD_LOGIC;
  signal \sum_reg_n_78_[32]\ : STD_LOGIC;
  signal \sum_reg_n_78_[35]\ : STD_LOGIC;
  signal \sum_reg_n_78_[3]\ : STD_LOGIC;
  signal \sum_reg_n_78_[4]\ : STD_LOGIC;
  signal \sum_reg_n_78_[8]\ : STD_LOGIC;
  signal \sum_reg_n_79_[0]\ : STD_LOGIC;
  signal \sum_reg_n_79_[11]\ : STD_LOGIC;
  signal \sum_reg_n_79_[12]\ : STD_LOGIC;
  signal \sum_reg_n_79_[15]\ : STD_LOGIC;
  signal \sum_reg_n_79_[16]\ : STD_LOGIC;
  signal \sum_reg_n_79_[17]\ : STD_LOGIC;
  signal \sum_reg_n_79_[18]\ : STD_LOGIC;
  signal \sum_reg_n_79_[19]\ : STD_LOGIC;
  signal \sum_reg_n_79_[20]\ : STD_LOGIC;
  signal \sum_reg_n_79_[23]\ : STD_LOGIC;
  signal \sum_reg_n_79_[24]\ : STD_LOGIC;
  signal \sum_reg_n_79_[27]\ : STD_LOGIC;
  signal \sum_reg_n_79_[31]\ : STD_LOGIC;
  signal \sum_reg_n_79_[32]\ : STD_LOGIC;
  signal \sum_reg_n_79_[35]\ : STD_LOGIC;
  signal \sum_reg_n_79_[3]\ : STD_LOGIC;
  signal \sum_reg_n_79_[4]\ : STD_LOGIC;
  signal \sum_reg_n_79_[8]\ : STD_LOGIC;
  signal \sum_reg_n_80_[0]\ : STD_LOGIC;
  signal \sum_reg_n_80_[11]\ : STD_LOGIC;
  signal \sum_reg_n_80_[12]\ : STD_LOGIC;
  signal \sum_reg_n_80_[15]\ : STD_LOGIC;
  signal \sum_reg_n_80_[16]\ : STD_LOGIC;
  signal \sum_reg_n_80_[17]\ : STD_LOGIC;
  signal \sum_reg_n_80_[18]\ : STD_LOGIC;
  signal \sum_reg_n_80_[19]\ : STD_LOGIC;
  signal \sum_reg_n_80_[20]\ : STD_LOGIC;
  signal \sum_reg_n_80_[23]\ : STD_LOGIC;
  signal \sum_reg_n_80_[24]\ : STD_LOGIC;
  signal \sum_reg_n_80_[27]\ : STD_LOGIC;
  signal \sum_reg_n_80_[31]\ : STD_LOGIC;
  signal \sum_reg_n_80_[32]\ : STD_LOGIC;
  signal \sum_reg_n_80_[35]\ : STD_LOGIC;
  signal \sum_reg_n_80_[3]\ : STD_LOGIC;
  signal \sum_reg_n_80_[4]\ : STD_LOGIC;
  signal \sum_reg_n_80_[8]\ : STD_LOGIC;
  signal \sum_reg_n_81_[0]\ : STD_LOGIC;
  signal \sum_reg_n_81_[11]\ : STD_LOGIC;
  signal \sum_reg_n_81_[12]\ : STD_LOGIC;
  signal \sum_reg_n_81_[15]\ : STD_LOGIC;
  signal \sum_reg_n_81_[16]\ : STD_LOGIC;
  signal \sum_reg_n_81_[17]\ : STD_LOGIC;
  signal \sum_reg_n_81_[18]\ : STD_LOGIC;
  signal \sum_reg_n_81_[19]\ : STD_LOGIC;
  signal \sum_reg_n_81_[20]\ : STD_LOGIC;
  signal \sum_reg_n_81_[23]\ : STD_LOGIC;
  signal \sum_reg_n_81_[24]\ : STD_LOGIC;
  signal \sum_reg_n_81_[27]\ : STD_LOGIC;
  signal \sum_reg_n_81_[31]\ : STD_LOGIC;
  signal \sum_reg_n_81_[32]\ : STD_LOGIC;
  signal \sum_reg_n_81_[35]\ : STD_LOGIC;
  signal \sum_reg_n_81_[3]\ : STD_LOGIC;
  signal \sum_reg_n_81_[4]\ : STD_LOGIC;
  signal \sum_reg_n_81_[8]\ : STD_LOGIC;
  signal \sum_reg_n_82_[0]\ : STD_LOGIC;
  signal \sum_reg_n_82_[11]\ : STD_LOGIC;
  signal \sum_reg_n_82_[12]\ : STD_LOGIC;
  signal \sum_reg_n_82_[15]\ : STD_LOGIC;
  signal \sum_reg_n_82_[16]\ : STD_LOGIC;
  signal \sum_reg_n_82_[17]\ : STD_LOGIC;
  signal \sum_reg_n_82_[18]\ : STD_LOGIC;
  signal \sum_reg_n_82_[19]\ : STD_LOGIC;
  signal \sum_reg_n_82_[20]\ : STD_LOGIC;
  signal \sum_reg_n_82_[23]\ : STD_LOGIC;
  signal \sum_reg_n_82_[24]\ : STD_LOGIC;
  signal \sum_reg_n_82_[27]\ : STD_LOGIC;
  signal \sum_reg_n_82_[31]\ : STD_LOGIC;
  signal \sum_reg_n_82_[32]\ : STD_LOGIC;
  signal \sum_reg_n_82_[35]\ : STD_LOGIC;
  signal \sum_reg_n_82_[3]\ : STD_LOGIC;
  signal \sum_reg_n_82_[4]\ : STD_LOGIC;
  signal \sum_reg_n_82_[8]\ : STD_LOGIC;
  signal \sum_reg_n_83_[0]\ : STD_LOGIC;
  signal \sum_reg_n_83_[11]\ : STD_LOGIC;
  signal \sum_reg_n_83_[12]\ : STD_LOGIC;
  signal \sum_reg_n_83_[15]\ : STD_LOGIC;
  signal \sum_reg_n_83_[16]\ : STD_LOGIC;
  signal \sum_reg_n_83_[17]\ : STD_LOGIC;
  signal \sum_reg_n_83_[18]\ : STD_LOGIC;
  signal \sum_reg_n_83_[19]\ : STD_LOGIC;
  signal \sum_reg_n_83_[20]\ : STD_LOGIC;
  signal \sum_reg_n_83_[23]\ : STD_LOGIC;
  signal \sum_reg_n_83_[24]\ : STD_LOGIC;
  signal \sum_reg_n_83_[27]\ : STD_LOGIC;
  signal \sum_reg_n_83_[31]\ : STD_LOGIC;
  signal \sum_reg_n_83_[32]\ : STD_LOGIC;
  signal \sum_reg_n_83_[35]\ : STD_LOGIC;
  signal \sum_reg_n_83_[3]\ : STD_LOGIC;
  signal \sum_reg_n_83_[4]\ : STD_LOGIC;
  signal \sum_reg_n_83_[8]\ : STD_LOGIC;
  signal \sum_reg_n_84_[0]\ : STD_LOGIC;
  signal \sum_reg_n_84_[11]\ : STD_LOGIC;
  signal \sum_reg_n_84_[12]\ : STD_LOGIC;
  signal \sum_reg_n_84_[15]\ : STD_LOGIC;
  signal \sum_reg_n_84_[16]\ : STD_LOGIC;
  signal \sum_reg_n_84_[17]\ : STD_LOGIC;
  signal \sum_reg_n_84_[18]\ : STD_LOGIC;
  signal \sum_reg_n_84_[19]\ : STD_LOGIC;
  signal \sum_reg_n_84_[20]\ : STD_LOGIC;
  signal \sum_reg_n_84_[23]\ : STD_LOGIC;
  signal \sum_reg_n_84_[24]\ : STD_LOGIC;
  signal \sum_reg_n_84_[27]\ : STD_LOGIC;
  signal \sum_reg_n_84_[31]\ : STD_LOGIC;
  signal \sum_reg_n_84_[32]\ : STD_LOGIC;
  signal \sum_reg_n_84_[35]\ : STD_LOGIC;
  signal \sum_reg_n_84_[3]\ : STD_LOGIC;
  signal \sum_reg_n_84_[4]\ : STD_LOGIC;
  signal \sum_reg_n_84_[8]\ : STD_LOGIC;
  signal \sum_reg_n_85_[0]\ : STD_LOGIC;
  signal \sum_reg_n_85_[11]\ : STD_LOGIC;
  signal \sum_reg_n_85_[12]\ : STD_LOGIC;
  signal \sum_reg_n_85_[15]\ : STD_LOGIC;
  signal \sum_reg_n_85_[16]\ : STD_LOGIC;
  signal \sum_reg_n_85_[17]\ : STD_LOGIC;
  signal \sum_reg_n_85_[18]\ : STD_LOGIC;
  signal \sum_reg_n_85_[19]\ : STD_LOGIC;
  signal \sum_reg_n_85_[20]\ : STD_LOGIC;
  signal \sum_reg_n_85_[23]\ : STD_LOGIC;
  signal \sum_reg_n_85_[24]\ : STD_LOGIC;
  signal \sum_reg_n_85_[27]\ : STD_LOGIC;
  signal \sum_reg_n_85_[31]\ : STD_LOGIC;
  signal \sum_reg_n_85_[32]\ : STD_LOGIC;
  signal \sum_reg_n_85_[35]\ : STD_LOGIC;
  signal \sum_reg_n_85_[3]\ : STD_LOGIC;
  signal \sum_reg_n_85_[4]\ : STD_LOGIC;
  signal \sum_reg_n_85_[8]\ : STD_LOGIC;
  signal \sum_reg_n_86_[0]\ : STD_LOGIC;
  signal \sum_reg_n_86_[11]\ : STD_LOGIC;
  signal \sum_reg_n_86_[12]\ : STD_LOGIC;
  signal \sum_reg_n_86_[15]\ : STD_LOGIC;
  signal \sum_reg_n_86_[16]\ : STD_LOGIC;
  signal \sum_reg_n_86_[17]\ : STD_LOGIC;
  signal \sum_reg_n_86_[18]\ : STD_LOGIC;
  signal \sum_reg_n_86_[19]\ : STD_LOGIC;
  signal \sum_reg_n_86_[20]\ : STD_LOGIC;
  signal \sum_reg_n_86_[23]\ : STD_LOGIC;
  signal \sum_reg_n_86_[24]\ : STD_LOGIC;
  signal \sum_reg_n_86_[27]\ : STD_LOGIC;
  signal \sum_reg_n_86_[31]\ : STD_LOGIC;
  signal \sum_reg_n_86_[32]\ : STD_LOGIC;
  signal \sum_reg_n_86_[35]\ : STD_LOGIC;
  signal \sum_reg_n_86_[3]\ : STD_LOGIC;
  signal \sum_reg_n_86_[4]\ : STD_LOGIC;
  signal \sum_reg_n_86_[8]\ : STD_LOGIC;
  signal \sum_reg_n_87_[0]\ : STD_LOGIC;
  signal \sum_reg_n_87_[11]\ : STD_LOGIC;
  signal \sum_reg_n_87_[12]\ : STD_LOGIC;
  signal \sum_reg_n_87_[15]\ : STD_LOGIC;
  signal \sum_reg_n_87_[16]\ : STD_LOGIC;
  signal \sum_reg_n_87_[17]\ : STD_LOGIC;
  signal \sum_reg_n_87_[18]\ : STD_LOGIC;
  signal \sum_reg_n_87_[19]\ : STD_LOGIC;
  signal \sum_reg_n_87_[20]\ : STD_LOGIC;
  signal \sum_reg_n_87_[23]\ : STD_LOGIC;
  signal \sum_reg_n_87_[24]\ : STD_LOGIC;
  signal \sum_reg_n_87_[27]\ : STD_LOGIC;
  signal \sum_reg_n_87_[31]\ : STD_LOGIC;
  signal \sum_reg_n_87_[32]\ : STD_LOGIC;
  signal \sum_reg_n_87_[35]\ : STD_LOGIC;
  signal \sum_reg_n_87_[3]\ : STD_LOGIC;
  signal \sum_reg_n_87_[4]\ : STD_LOGIC;
  signal \sum_reg_n_87_[8]\ : STD_LOGIC;
  signal \sum_reg_n_88_[0]\ : STD_LOGIC;
  signal \sum_reg_n_88_[11]\ : STD_LOGIC;
  signal \sum_reg_n_88_[12]\ : STD_LOGIC;
  signal \sum_reg_n_88_[15]\ : STD_LOGIC;
  signal \sum_reg_n_88_[16]\ : STD_LOGIC;
  signal \sum_reg_n_88_[17]\ : STD_LOGIC;
  signal \sum_reg_n_88_[18]\ : STD_LOGIC;
  signal \sum_reg_n_88_[19]\ : STD_LOGIC;
  signal \sum_reg_n_88_[20]\ : STD_LOGIC;
  signal \sum_reg_n_88_[23]\ : STD_LOGIC;
  signal \sum_reg_n_88_[24]\ : STD_LOGIC;
  signal \sum_reg_n_88_[27]\ : STD_LOGIC;
  signal \sum_reg_n_88_[31]\ : STD_LOGIC;
  signal \sum_reg_n_88_[32]\ : STD_LOGIC;
  signal \sum_reg_n_88_[35]\ : STD_LOGIC;
  signal \sum_reg_n_88_[3]\ : STD_LOGIC;
  signal \sum_reg_n_88_[4]\ : STD_LOGIC;
  signal \sum_reg_n_88_[8]\ : STD_LOGIC;
  signal \sum_reg_n_89_[0]\ : STD_LOGIC;
  signal \sum_reg_n_89_[11]\ : STD_LOGIC;
  signal \sum_reg_n_89_[12]\ : STD_LOGIC;
  signal \sum_reg_n_89_[15]\ : STD_LOGIC;
  signal \sum_reg_n_89_[16]\ : STD_LOGIC;
  signal \sum_reg_n_89_[17]\ : STD_LOGIC;
  signal \sum_reg_n_89_[18]\ : STD_LOGIC;
  signal \sum_reg_n_89_[19]\ : STD_LOGIC;
  signal \sum_reg_n_89_[20]\ : STD_LOGIC;
  signal \sum_reg_n_89_[23]\ : STD_LOGIC;
  signal \sum_reg_n_89_[24]\ : STD_LOGIC;
  signal \sum_reg_n_89_[27]\ : STD_LOGIC;
  signal \sum_reg_n_89_[31]\ : STD_LOGIC;
  signal \sum_reg_n_89_[32]\ : STD_LOGIC;
  signal \sum_reg_n_89_[35]\ : STD_LOGIC;
  signal \sum_reg_n_89_[3]\ : STD_LOGIC;
  signal \sum_reg_n_89_[4]\ : STD_LOGIC;
  signal \sum_reg_n_89_[8]\ : STD_LOGIC;
  signal \sum_reg_n_90_[0]\ : STD_LOGIC;
  signal \sum_reg_n_90_[11]\ : STD_LOGIC;
  signal \sum_reg_n_90_[12]\ : STD_LOGIC;
  signal \sum_reg_n_90_[15]\ : STD_LOGIC;
  signal \sum_reg_n_90_[16]\ : STD_LOGIC;
  signal \sum_reg_n_90_[17]\ : STD_LOGIC;
  signal \sum_reg_n_90_[18]\ : STD_LOGIC;
  signal \sum_reg_n_90_[19]\ : STD_LOGIC;
  signal \sum_reg_n_90_[20]\ : STD_LOGIC;
  signal \sum_reg_n_90_[23]\ : STD_LOGIC;
  signal \sum_reg_n_90_[24]\ : STD_LOGIC;
  signal \sum_reg_n_90_[27]\ : STD_LOGIC;
  signal \sum_reg_n_90_[31]\ : STD_LOGIC;
  signal \sum_reg_n_90_[32]\ : STD_LOGIC;
  signal \sum_reg_n_90_[35]\ : STD_LOGIC;
  signal \sum_reg_n_90_[3]\ : STD_LOGIC;
  signal \sum_reg_n_90_[4]\ : STD_LOGIC;
  signal \sum_reg_n_90_[8]\ : STD_LOGIC;
  signal \sum_reg_n_91_[0]\ : STD_LOGIC;
  signal \sum_reg_n_91_[11]\ : STD_LOGIC;
  signal \sum_reg_n_91_[12]\ : STD_LOGIC;
  signal \sum_reg_n_91_[15]\ : STD_LOGIC;
  signal \sum_reg_n_91_[16]\ : STD_LOGIC;
  signal \sum_reg_n_91_[17]\ : STD_LOGIC;
  signal \sum_reg_n_91_[18]\ : STD_LOGIC;
  signal \sum_reg_n_91_[19]\ : STD_LOGIC;
  signal \sum_reg_n_91_[20]\ : STD_LOGIC;
  signal \sum_reg_n_91_[23]\ : STD_LOGIC;
  signal \sum_reg_n_91_[24]\ : STD_LOGIC;
  signal \sum_reg_n_91_[27]\ : STD_LOGIC;
  signal \sum_reg_n_91_[31]\ : STD_LOGIC;
  signal \sum_reg_n_91_[32]\ : STD_LOGIC;
  signal \sum_reg_n_91_[35]\ : STD_LOGIC;
  signal \sum_reg_n_91_[3]\ : STD_LOGIC;
  signal \sum_reg_n_91_[4]\ : STD_LOGIC;
  signal \sum_reg_n_91_[8]\ : STD_LOGIC;
  signal \sum_reg_n_92_[0]\ : STD_LOGIC;
  signal \sum_reg_n_92_[11]\ : STD_LOGIC;
  signal \sum_reg_n_92_[12]\ : STD_LOGIC;
  signal \sum_reg_n_92_[15]\ : STD_LOGIC;
  signal \sum_reg_n_92_[16]\ : STD_LOGIC;
  signal \sum_reg_n_92_[17]\ : STD_LOGIC;
  signal \sum_reg_n_92_[18]\ : STD_LOGIC;
  signal \sum_reg_n_92_[19]\ : STD_LOGIC;
  signal \sum_reg_n_92_[20]\ : STD_LOGIC;
  signal \sum_reg_n_92_[23]\ : STD_LOGIC;
  signal \sum_reg_n_92_[24]\ : STD_LOGIC;
  signal \sum_reg_n_92_[27]\ : STD_LOGIC;
  signal \sum_reg_n_92_[31]\ : STD_LOGIC;
  signal \sum_reg_n_92_[32]\ : STD_LOGIC;
  signal \sum_reg_n_92_[35]\ : STD_LOGIC;
  signal \sum_reg_n_92_[3]\ : STD_LOGIC;
  signal \sum_reg_n_92_[4]\ : STD_LOGIC;
  signal \sum_reg_n_92_[8]\ : STD_LOGIC;
  signal \sum_reg_n_93_[0]\ : STD_LOGIC;
  signal \sum_reg_n_93_[11]\ : STD_LOGIC;
  signal \sum_reg_n_93_[12]\ : STD_LOGIC;
  signal \sum_reg_n_93_[15]\ : STD_LOGIC;
  signal \sum_reg_n_93_[16]\ : STD_LOGIC;
  signal \sum_reg_n_93_[17]\ : STD_LOGIC;
  signal \sum_reg_n_93_[18]\ : STD_LOGIC;
  signal \sum_reg_n_93_[19]\ : STD_LOGIC;
  signal \sum_reg_n_93_[20]\ : STD_LOGIC;
  signal \sum_reg_n_93_[23]\ : STD_LOGIC;
  signal \sum_reg_n_93_[24]\ : STD_LOGIC;
  signal \sum_reg_n_93_[27]\ : STD_LOGIC;
  signal \sum_reg_n_93_[31]\ : STD_LOGIC;
  signal \sum_reg_n_93_[32]\ : STD_LOGIC;
  signal \sum_reg_n_93_[35]\ : STD_LOGIC;
  signal \sum_reg_n_93_[3]\ : STD_LOGIC;
  signal \sum_reg_n_93_[4]\ : STD_LOGIC;
  signal \sum_reg_n_93_[8]\ : STD_LOGIC;
  signal \sum_reg_n_94_[0]\ : STD_LOGIC;
  signal \sum_reg_n_94_[11]\ : STD_LOGIC;
  signal \sum_reg_n_94_[12]\ : STD_LOGIC;
  signal \sum_reg_n_94_[15]\ : STD_LOGIC;
  signal \sum_reg_n_94_[16]\ : STD_LOGIC;
  signal \sum_reg_n_94_[17]\ : STD_LOGIC;
  signal \sum_reg_n_94_[18]\ : STD_LOGIC;
  signal \sum_reg_n_94_[19]\ : STD_LOGIC;
  signal \sum_reg_n_94_[20]\ : STD_LOGIC;
  signal \sum_reg_n_94_[23]\ : STD_LOGIC;
  signal \sum_reg_n_94_[24]\ : STD_LOGIC;
  signal \sum_reg_n_94_[27]\ : STD_LOGIC;
  signal \sum_reg_n_94_[31]\ : STD_LOGIC;
  signal \sum_reg_n_94_[32]\ : STD_LOGIC;
  signal \sum_reg_n_94_[35]\ : STD_LOGIC;
  signal \sum_reg_n_94_[3]\ : STD_LOGIC;
  signal \sum_reg_n_94_[4]\ : STD_LOGIC;
  signal \sum_reg_n_94_[8]\ : STD_LOGIC;
  signal \sum_reg_n_95_[0]\ : STD_LOGIC;
  signal \sum_reg_n_95_[11]\ : STD_LOGIC;
  signal \sum_reg_n_95_[12]\ : STD_LOGIC;
  signal \sum_reg_n_95_[15]\ : STD_LOGIC;
  signal \sum_reg_n_95_[16]\ : STD_LOGIC;
  signal \sum_reg_n_95_[17]\ : STD_LOGIC;
  signal \sum_reg_n_95_[18]\ : STD_LOGIC;
  signal \sum_reg_n_95_[19]\ : STD_LOGIC;
  signal \sum_reg_n_95_[20]\ : STD_LOGIC;
  signal \sum_reg_n_95_[23]\ : STD_LOGIC;
  signal \sum_reg_n_95_[24]\ : STD_LOGIC;
  signal \sum_reg_n_95_[27]\ : STD_LOGIC;
  signal \sum_reg_n_95_[31]\ : STD_LOGIC;
  signal \sum_reg_n_95_[32]\ : STD_LOGIC;
  signal \sum_reg_n_95_[35]\ : STD_LOGIC;
  signal \sum_reg_n_95_[3]\ : STD_LOGIC;
  signal \sum_reg_n_95_[4]\ : STD_LOGIC;
  signal \sum_reg_n_95_[8]\ : STD_LOGIC;
  signal \sum_reg_n_96_[0]\ : STD_LOGIC;
  signal \sum_reg_n_96_[11]\ : STD_LOGIC;
  signal \sum_reg_n_96_[12]\ : STD_LOGIC;
  signal \sum_reg_n_96_[15]\ : STD_LOGIC;
  signal \sum_reg_n_96_[16]\ : STD_LOGIC;
  signal \sum_reg_n_96_[17]\ : STD_LOGIC;
  signal \sum_reg_n_96_[18]\ : STD_LOGIC;
  signal \sum_reg_n_96_[19]\ : STD_LOGIC;
  signal \sum_reg_n_96_[20]\ : STD_LOGIC;
  signal \sum_reg_n_96_[23]\ : STD_LOGIC;
  signal \sum_reg_n_96_[24]\ : STD_LOGIC;
  signal \sum_reg_n_96_[27]\ : STD_LOGIC;
  signal \sum_reg_n_96_[31]\ : STD_LOGIC;
  signal \sum_reg_n_96_[32]\ : STD_LOGIC;
  signal \sum_reg_n_96_[35]\ : STD_LOGIC;
  signal \sum_reg_n_96_[3]\ : STD_LOGIC;
  signal \sum_reg_n_96_[4]\ : STD_LOGIC;
  signal \sum_reg_n_96_[8]\ : STD_LOGIC;
  signal \sum_reg_n_97_[0]\ : STD_LOGIC;
  signal \sum_reg_n_97_[11]\ : STD_LOGIC;
  signal \sum_reg_n_97_[12]\ : STD_LOGIC;
  signal \sum_reg_n_97_[15]\ : STD_LOGIC;
  signal \sum_reg_n_97_[16]\ : STD_LOGIC;
  signal \sum_reg_n_97_[17]\ : STD_LOGIC;
  signal \sum_reg_n_97_[18]\ : STD_LOGIC;
  signal \sum_reg_n_97_[19]\ : STD_LOGIC;
  signal \sum_reg_n_97_[20]\ : STD_LOGIC;
  signal \sum_reg_n_97_[23]\ : STD_LOGIC;
  signal \sum_reg_n_97_[24]\ : STD_LOGIC;
  signal \sum_reg_n_97_[27]\ : STD_LOGIC;
  signal \sum_reg_n_97_[31]\ : STD_LOGIC;
  signal \sum_reg_n_97_[32]\ : STD_LOGIC;
  signal \sum_reg_n_97_[35]\ : STD_LOGIC;
  signal \sum_reg_n_97_[3]\ : STD_LOGIC;
  signal \sum_reg_n_97_[4]\ : STD_LOGIC;
  signal \sum_reg_n_97_[8]\ : STD_LOGIC;
  signal \sum_reg_n_98_[0]\ : STD_LOGIC;
  signal \sum_reg_n_98_[11]\ : STD_LOGIC;
  signal \sum_reg_n_98_[12]\ : STD_LOGIC;
  signal \sum_reg_n_98_[15]\ : STD_LOGIC;
  signal \sum_reg_n_98_[16]\ : STD_LOGIC;
  signal \sum_reg_n_98_[17]\ : STD_LOGIC;
  signal \sum_reg_n_98_[18]\ : STD_LOGIC;
  signal \sum_reg_n_98_[19]\ : STD_LOGIC;
  signal \sum_reg_n_98_[20]\ : STD_LOGIC;
  signal \sum_reg_n_98_[23]\ : STD_LOGIC;
  signal \sum_reg_n_98_[24]\ : STD_LOGIC;
  signal \sum_reg_n_98_[27]\ : STD_LOGIC;
  signal \sum_reg_n_98_[31]\ : STD_LOGIC;
  signal \sum_reg_n_98_[32]\ : STD_LOGIC;
  signal \sum_reg_n_98_[35]\ : STD_LOGIC;
  signal \sum_reg_n_98_[3]\ : STD_LOGIC;
  signal \sum_reg_n_98_[4]\ : STD_LOGIC;
  signal \sum_reg_n_98_[8]\ : STD_LOGIC;
  signal \sum_reg_n_99_[0]\ : STD_LOGIC;
  signal \sum_reg_n_99_[11]\ : STD_LOGIC;
  signal \sum_reg_n_99_[12]\ : STD_LOGIC;
  signal \sum_reg_n_99_[15]\ : STD_LOGIC;
  signal \sum_reg_n_99_[16]\ : STD_LOGIC;
  signal \sum_reg_n_99_[17]\ : STD_LOGIC;
  signal \sum_reg_n_99_[18]\ : STD_LOGIC;
  signal \sum_reg_n_99_[19]\ : STD_LOGIC;
  signal \sum_reg_n_99_[20]\ : STD_LOGIC;
  signal \sum_reg_n_99_[23]\ : STD_LOGIC;
  signal \sum_reg_n_99_[24]\ : STD_LOGIC;
  signal \sum_reg_n_99_[27]\ : STD_LOGIC;
  signal \sum_reg_n_99_[31]\ : STD_LOGIC;
  signal \sum_reg_n_99_[32]\ : STD_LOGIC;
  signal \sum_reg_n_99_[35]\ : STD_LOGIC;
  signal \sum_reg_n_99_[3]\ : STD_LOGIC;
  signal \sum_reg_n_99_[4]\ : STD_LOGIC;
  signal \sum_reg_n_99_[8]\ : STD_LOGIC;
  signal \NLW_sum_reg[0]_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[0]_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[0]_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[0]_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[0]_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[0]_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[0]_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_sum_reg[0]_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_sum_reg[0]_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_reg[0]_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 32 );
  signal \NLW_sum_reg[0]_PCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal \NLW_sum_reg[11]_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[11]_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[11]_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[11]_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[11]_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[11]_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[11]_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_sum_reg[11]_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_sum_reg[11]_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_reg[11]_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 32 );
  signal \NLW_sum_reg[11]_PCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal \NLW_sum_reg[12]_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[12]_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[12]_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[12]_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[12]_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[12]_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[12]_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_sum_reg[12]_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_sum_reg[12]_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_reg[12]_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 32 );
  signal \NLW_sum_reg[13]_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[13]_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[13]_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[13]_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[13]_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[13]_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[13]_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_sum_reg[13]_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_sum_reg[13]_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_reg[13]_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal \NLW_sum_reg[15]_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[15]_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[15]_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[15]_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[15]_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[15]_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[15]_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_sum_reg[15]_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_sum_reg[15]_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_reg[15]_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 32 );
  signal \NLW_sum_reg[15]_PCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal \NLW_sum_reg[16]_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[16]_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[16]_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[16]_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[16]_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[16]_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[16]_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_sum_reg[16]_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_sum_reg[16]_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_reg[16]_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 32 );
  signal \NLW_sum_reg[17]_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[17]_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[17]_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[17]_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[17]_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[17]_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[17]_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_sum_reg[17]_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_sum_reg[17]_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_reg[17]_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 32 );
  signal \NLW_sum_reg[18]_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[18]_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[18]_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[18]_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[18]_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[18]_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[18]_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_sum_reg[18]_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_sum_reg[18]_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_reg[18]_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 32 );
  signal \NLW_sum_reg[19]_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[19]_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[19]_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[19]_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[19]_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[19]_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[19]_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_sum_reg[19]_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_sum_reg[19]_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_reg[19]_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 32 );
  signal \NLW_sum_reg[1]_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[1]_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[1]_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[1]_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[1]_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[1]_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[1]_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_sum_reg[1]_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_sum_reg[1]_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_reg[1]_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal \NLW_sum_reg[20]_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[20]_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[20]_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[20]_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[20]_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[20]_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[20]_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_sum_reg[20]_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_sum_reg[20]_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_reg[20]_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 32 );
  signal \NLW_sum_reg[21]_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[21]_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[21]_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[21]_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[21]_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[21]_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[21]_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_sum_reg[21]_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_sum_reg[21]_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_reg[21]_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal \NLW_sum_reg[23]_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[23]_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[23]_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[23]_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[23]_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[23]_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[23]_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_sum_reg[23]_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_sum_reg[23]_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_reg[23]_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 32 );
  signal \NLW_sum_reg[23]_PCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal \NLW_sum_reg[24]_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[24]_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[24]_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[24]_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[24]_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[24]_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[24]_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_sum_reg[24]_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_sum_reg[24]_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_reg[24]_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 32 );
  signal \NLW_sum_reg[25]_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[25]_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[25]_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[25]_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[25]_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[25]_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[25]_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_sum_reg[25]_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_sum_reg[25]_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_reg[25]_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal \NLW_sum_reg[27]_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[27]_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[27]_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[27]_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[27]_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[27]_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[27]_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_sum_reg[27]_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_sum_reg[27]_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_reg[27]_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 32 );
  signal \NLW_sum_reg[27]_PCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal \NLW_sum_reg[28]_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[28]_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[28]_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[28]_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[28]_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[28]_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[28]_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_sum_reg[28]_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_sum_reg[28]_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_reg[28]_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal \NLW_sum_reg[28]_i_2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_sum_reg[31]_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[31]_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[31]_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[31]_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[31]_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[31]_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[31]_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_sum_reg[31]_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_sum_reg[31]_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_reg[31]_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 32 );
  signal \NLW_sum_reg[31]_PCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal \NLW_sum_reg[32]_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[32]_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[32]_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[32]_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[32]_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[32]_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[32]_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_sum_reg[32]_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_sum_reg[32]_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_reg[32]_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 32 );
  signal \NLW_sum_reg[33]_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[33]_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[33]_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[33]_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[33]_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[33]_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[33]_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_sum_reg[33]_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_sum_reg[33]_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_reg[33]_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal \NLW_sum_reg[35]_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[35]_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[35]_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[35]_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[35]_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[35]_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[35]_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_sum_reg[35]_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_sum_reg[35]_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_reg[35]_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 32 );
  signal \NLW_sum_reg[35]_PCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal \NLW_sum_reg[36]_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[36]_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[36]_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[36]_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[36]_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[36]_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[36]_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_sum_reg[36]_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_sum_reg[36]_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_reg[36]_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal \NLW_sum_reg[3]_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[3]_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[3]_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[3]_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[3]_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[3]_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[3]_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_sum_reg[3]_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_sum_reg[3]_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_reg[3]_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 32 );
  signal \NLW_sum_reg[3]_PCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal \NLW_sum_reg[4]_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[4]_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[4]_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[4]_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[4]_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[4]_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[4]_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_sum_reg[4]_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_sum_reg[4]_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_reg[4]_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 32 );
  signal \NLW_sum_reg[5]_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[5]_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[5]_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[5]_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[5]_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[5]_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[5]_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_sum_reg[5]_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_sum_reg[5]_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_reg[5]_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal \NLW_sum_reg[7][31]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_sum_reg[8]_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[8]_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[8]_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[8]_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[8]_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[8]_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[8]_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_sum_reg[8]_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_sum_reg[8]_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_reg[8]_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 32 );
  signal \NLW_sum_reg[8]_PCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal \NLW_sum_reg[9]_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[9]_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[9]_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[9]_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[9]_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[9]_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[9]_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_sum_reg[9]_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_sum_reg[9]_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_reg[9]_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \data_out[0]_INST_0\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \data_out[10]_INST_0\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \data_out[11]_INST_0\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \data_out[12]_INST_0\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \data_out[13]_INST_0\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \data_out[14]_INST_0\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \data_out[15]_INST_0\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \data_out[1]_INST_0\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \data_out[2]_INST_0\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \data_out[3]_INST_0\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \data_out[4]_INST_0\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \data_out[5]_INST_0\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \data_out[6]_INST_0\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \data_out[7]_INST_0\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \data_out[8]_INST_0\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \data_out[9]_INST_0\ : label is "soft_lutpair3";
  attribute METHODOLOGY_DRC_VIOS : string;
  attribute METHODOLOGY_DRC_VIOS of \sum_reg[0]\ : label is "{SYNTH-12 {cell *THIS*}}";
  attribute METHODOLOGY_DRC_VIOS of \sum_reg[11]\ : label is "{SYNTH-12 {cell *THIS*}}";
  attribute METHODOLOGY_DRC_VIOS of \sum_reg[12]\ : label is "{SYNTH-12 {cell *THIS*}}";
  attribute METHODOLOGY_DRC_VIOS of \sum_reg[15]\ : label is "{SYNTH-12 {cell *THIS*}}";
  attribute METHODOLOGY_DRC_VIOS of \sum_reg[16]\ : label is "{SYNTH-12 {cell *THIS*}}";
  attribute METHODOLOGY_DRC_VIOS of \sum_reg[17]\ : label is "{SYNTH-12 {cell *THIS*}}";
  attribute METHODOLOGY_DRC_VIOS of \sum_reg[18]\ : label is "{SYNTH-12 {cell *THIS*}}";
  attribute METHODOLOGY_DRC_VIOS of \sum_reg[19]\ : label is "{SYNTH-12 {cell *THIS*}}";
  attribute METHODOLOGY_DRC_VIOS of \sum_reg[20]\ : label is "{SYNTH-12 {cell *THIS*}}";
  attribute METHODOLOGY_DRC_VIOS of \sum_reg[23]\ : label is "{SYNTH-12 {cell *THIS*}}";
  attribute METHODOLOGY_DRC_VIOS of \sum_reg[24]\ : label is "{SYNTH-12 {cell *THIS*}}";
  attribute METHODOLOGY_DRC_VIOS of \sum_reg[27]\ : label is "{SYNTH-12 {cell *THIS*}}";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \sum_reg[28]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \sum_reg[28]_i_3\ : label is 35;
  attribute ADDER_THRESHOLD of \sum_reg[28]_i_4\ : label is 35;
  attribute ADDER_THRESHOLD of \sum_reg[28]_i_5\ : label is 35;
  attribute ADDER_THRESHOLD of \sum_reg[28]_i_6\ : label is 35;
  attribute ADDER_THRESHOLD of \sum_reg[28]_i_7\ : label is 35;
  attribute METHODOLOGY_DRC_VIOS of \sum_reg[31]\ : label is "{SYNTH-12 {cell *THIS*}}";
  attribute METHODOLOGY_DRC_VIOS of \sum_reg[32]\ : label is "{SYNTH-12 {cell *THIS*}}";
  attribute METHODOLOGY_DRC_VIOS of \sum_reg[35]\ : label is "{SYNTH-12 {cell *THIS*}}";
  attribute METHODOLOGY_DRC_VIOS of \sum_reg[3]\ : label is "{SYNTH-12 {cell *THIS*}}";
  attribute METHODOLOGY_DRC_VIOS of \sum_reg[4]\ : label is "{SYNTH-12 {cell *THIS*}}";
  attribute ADDER_THRESHOLD of \sum_reg[7][11]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \sum_reg[7][15]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \sum_reg[7][19]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \sum_reg[7][23]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \sum_reg[7][27]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \sum_reg[7][31]_i_1\ : label is 35;
  attribute METHODOLOGY_DRC_VIOS of \sum_reg[8]\ : label is "{SYNTH-12 {cell *THIS*}}";
begin
  RSTM <= \^rstm\;
\data_out[0]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \sum_reg_n_89_[0]\,
      I1 => en,
      I2 => data_in(0),
      O => data_out(0)
    );
\data_out[10]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \sum_reg_n_79_[0]\,
      I1 => en,
      I2 => data_in(10),
      O => data_out(10)
    );
\data_out[11]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \sum_reg_n_78_[0]\,
      I1 => en,
      I2 => data_in(11),
      O => data_out(11)
    );
\data_out[12]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \sum_reg_n_77_[0]\,
      I1 => en,
      I2 => data_in(12),
      O => data_out(12)
    );
\data_out[13]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \sum_reg_n_76_[0]\,
      I1 => en,
      I2 => data_in(13),
      O => data_out(13)
    );
\data_out[14]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \sum_reg_n_75_[0]\,
      I1 => en,
      I2 => data_in(14),
      O => data_out(14)
    );
\data_out[15]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \sum_reg_n_74_[0]\,
      I1 => en,
      I2 => data_in(15),
      O => data_out(15)
    );
\data_out[1]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \sum_reg_n_88_[0]\,
      I1 => en,
      I2 => data_in(1),
      O => data_out(1)
    );
\data_out[2]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \sum_reg_n_87_[0]\,
      I1 => en,
      I2 => data_in(2),
      O => data_out(2)
    );
\data_out[3]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \sum_reg_n_86_[0]\,
      I1 => en,
      I2 => data_in(3),
      O => data_out(3)
    );
\data_out[4]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \sum_reg_n_85_[0]\,
      I1 => en,
      I2 => data_in(4),
      O => data_out(4)
    );
\data_out[5]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \sum_reg_n_84_[0]\,
      I1 => en,
      I2 => data_in(5),
      O => data_out(5)
    );
\data_out[6]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \sum_reg_n_83_[0]\,
      I1 => en,
      I2 => data_in(6),
      O => data_out(6)
    );
\data_out[7]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \sum_reg_n_82_[0]\,
      I1 => en,
      I2 => data_in(7),
      O => data_out(7)
    );
\data_out[8]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \sum_reg_n_81_[0]\,
      I1 => en,
      I2 => data_in(8),
      O => data_out(8)
    );
\data_out[9]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \sum_reg_n_80_[0]\,
      I1 => en,
      I2 => data_in(9),
      O => data_out(9)
    );
\samples[7][25]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => reset_n,
      O => \^rstm\
    );
\samples[7][25]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => din_rdy,
      I1 => din_rdy_d,
      O => din_rdy_posedge
    );
\samples_reg[7][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => data_in(2),
      Q => \samples_reg[7]\(10),
      R => \^rstm\
    );
\samples_reg[7][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => data_in(3),
      Q => \samples_reg[7]\(11),
      R => \^rstm\
    );
\samples_reg[7][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => data_in(4),
      Q => \samples_reg[7]\(12),
      R => \^rstm\
    );
\samples_reg[7][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => data_in(5),
      Q => \samples_reg[7]\(13),
      R => \^rstm\
    );
\samples_reg[7][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => data_in(6),
      Q => \samples_reg[7]\(14),
      R => \^rstm\
    );
\samples_reg[7][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => data_in(7),
      Q => \samples_reg[7]\(15),
      R => \^rstm\
    );
\samples_reg[7][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => data_in(8),
      Q => \samples_reg[7]\(16),
      R => \^rstm\
    );
\samples_reg[7][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => data_in(9),
      Q => \samples_reg[7]\(17),
      R => \^rstm\
    );
\samples_reg[7][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => data_in(10),
      Q => \samples_reg[7]\(18),
      R => \^rstm\
    );
\samples_reg[7][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => data_in(11),
      Q => \samples_reg[7]\(19),
      R => \^rstm\
    );
\samples_reg[7][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => data_in(12),
      Q => \samples_reg[7]\(20),
      R => \^rstm\
    );
\samples_reg[7][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => data_in(13),
      Q => \samples_reg[7]\(21),
      R => \^rstm\
    );
\samples_reg[7][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => data_in(14),
      Q => \samples_reg[7]\(22),
      R => \^rstm\
    );
\samples_reg[7][25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => data_in(15),
      Q => \samples_reg[7]\(25),
      R => \^rstm\
    );
\samples_reg[7][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => data_in(0),
      Q => \samples_reg[7]\(8),
      R => \^rstm\
    );
\samples_reg[7][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => data_in(1),
      Q => \samples_reg[7]\(9),
      R => \^rstm\
    );
\sum[7][11]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg_n_94_[8]\,
      I1 => \samples_reg[7]\(11),
      O => \sum[7][11]_i_2_n_0\
    );
\sum[7][11]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg_n_95_[8]\,
      I1 => \samples_reg[7]\(10),
      O => \sum[7][11]_i_3_n_0\
    );
\sum[7][11]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg_n_96_[8]\,
      I1 => \samples_reg[7]\(9),
      O => \sum[7][11]_i_4_n_0\
    );
\sum[7][11]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg_n_97_[8]\,
      I1 => \samples_reg[7]\(8),
      O => \sum[7][11]_i_5_n_0\
    );
\sum[7][15]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg_n_90_[8]\,
      I1 => \samples_reg[7]\(15),
      O => \sum[7][15]_i_2_n_0\
    );
\sum[7][15]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg_n_91_[8]\,
      I1 => \samples_reg[7]\(14),
      O => \sum[7][15]_i_3_n_0\
    );
\sum[7][15]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg_n_92_[8]\,
      I1 => \samples_reg[7]\(13),
      O => \sum[7][15]_i_4_n_0\
    );
\sum[7][15]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg_n_93_[8]\,
      I1 => \samples_reg[7]\(12),
      O => \sum[7][15]_i_5_n_0\
    );
\sum[7][19]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg_n_86_[8]\,
      I1 => \samples_reg[7]\(19),
      O => \sum[7][19]_i_2_n_0\
    );
\sum[7][19]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg_n_87_[8]\,
      I1 => \samples_reg[7]\(18),
      O => \sum[7][19]_i_3_n_0\
    );
\sum[7][19]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg_n_88_[8]\,
      I1 => \samples_reg[7]\(17),
      O => \sum[7][19]_i_4_n_0\
    );
\sum[7][19]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg_n_89_[8]\,
      I1 => \samples_reg[7]\(16),
      O => \sum[7][19]_i_5_n_0\
    );
\sum[7][23]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg_n_82_[8]\,
      I1 => \samples_reg[7]\(25),
      O => \sum[7][23]_i_2_n_0\
    );
\sum[7][23]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg_n_83_[8]\,
      I1 => \samples_reg[7]\(22),
      O => \sum[7][23]_i_3_n_0\
    );
\sum[7][23]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg_n_84_[8]\,
      I1 => \samples_reg[7]\(21),
      O => \sum[7][23]_i_4_n_0\
    );
\sum[7][23]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg_n_85_[8]\,
      I1 => \samples_reg[7]\(20),
      O => \sum[7][23]_i_5_n_0\
    );
\sum[7][27]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \samples_reg[7]\(25),
      O => \sum[7][27]_i_2_n_0\
    );
\sum[7][27]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \sum_reg_n_79_[8]\,
      I1 => \sum_reg_n_78_[8]\,
      O => \sum[7][27]_i_3_n_0\
    );
\sum[7][27]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[7]\(25),
      I1 => \sum_reg_n_79_[8]\,
      O => \sum[7][27]_i_4_n_0\
    );
\sum[7][27]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[7]\(25),
      I1 => \sum_reg_n_80_[8]\,
      O => \sum[7][27]_i_5_n_0\
    );
\sum[7][27]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg_n_81_[8]\,
      I1 => \samples_reg[7]\(25),
      O => \sum[7][27]_i_6_n_0\
    );
\sum[7][31]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \sum_reg_n_75_[8]\,
      I1 => \sum_reg_n_74_[8]\,
      O => \sum[7][31]_i_2_n_0\
    );
\sum[7][31]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \sum_reg_n_76_[8]\,
      I1 => \sum_reg_n_75_[8]\,
      O => \sum[7][31]_i_3_n_0\
    );
\sum[7][31]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \sum_reg_n_77_[8]\,
      I1 => \sum_reg_n_76_[8]\,
      O => \sum[7][31]_i_4_n_0\
    );
\sum[7][31]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \sum_reg_n_78_[8]\,
      I1 => \sum_reg_n_77_[8]\,
      O => \sum[7][31]_i_5_n_0\
    );
\sum_reg[0]\: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => data_in(15),
      A(28) => data_in(15),
      A(27) => data_in(15),
      A(26) => data_in(15),
      A(25) => data_in(15),
      A(24) => data_in(15),
      A(23) => data_in(15),
      A(22) => data_in(15),
      A(21) => data_in(15),
      A(20) => data_in(15),
      A(19) => data_in(15),
      A(18) => data_in(15),
      A(17) => data_in(15),
      A(16) => data_in(15),
      A(15 downto 0) => data_in(15 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => \NLW_sum_reg[0]_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"000000000000101110",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[0]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_sum_reg[0]_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_sum_reg[0]_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => \sum_reg[5]_i_1_n_0\,
      CEP => \sum_reg[5]_i_1_n_0\,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[0]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0010101",
      OVERFLOW => \NLW_sum_reg[0]_OVERFLOW_UNCONNECTED\,
      P(47 downto 32) => \NLW_sum_reg[0]_P_UNCONNECTED\(47 downto 32),
      P(31) => \sum_reg_n_74_[0]\,
      P(30) => \sum_reg_n_75_[0]\,
      P(29) => \sum_reg_n_76_[0]\,
      P(28) => \sum_reg_n_77_[0]\,
      P(27) => \sum_reg_n_78_[0]\,
      P(26) => \sum_reg_n_79_[0]\,
      P(25) => \sum_reg_n_80_[0]\,
      P(24) => \sum_reg_n_81_[0]\,
      P(23) => \sum_reg_n_82_[0]\,
      P(22) => \sum_reg_n_83_[0]\,
      P(21) => \sum_reg_n_84_[0]\,
      P(20) => \sum_reg_n_85_[0]\,
      P(19) => \sum_reg_n_86_[0]\,
      P(18) => \sum_reg_n_87_[0]\,
      P(17) => \sum_reg_n_88_[0]\,
      P(16) => \sum_reg_n_89_[0]\,
      P(15) => \sum_reg_n_90_[0]\,
      P(14) => \sum_reg_n_91_[0]\,
      P(13) => \sum_reg_n_92_[0]\,
      P(12) => \sum_reg_n_93_[0]\,
      P(11) => \sum_reg_n_94_[0]\,
      P(10) => \sum_reg_n_95_[0]\,
      P(9) => \sum_reg_n_96_[0]\,
      P(8) => \sum_reg_n_97_[0]\,
      P(7) => \sum_reg_n_98_[0]\,
      P(6) => \sum_reg_n_99_[0]\,
      P(5) => \sum_reg_n_100_[0]\,
      P(4) => \sum_reg_n_101_[0]\,
      P(3) => \sum_reg_n_102_[0]\,
      P(2) => \sum_reg_n_103_[0]\,
      P(1) => \sum_reg_n_104_[0]\,
      P(0) => \sum_reg_n_105_[0]\,
      PATTERNBDETECT => \NLW_sum_reg[0]_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_sum_reg[0]_PATTERNDETECT_UNCONNECTED\,
      PCIN(47) => \sum_reg_n_106_[1]\,
      PCIN(46) => \sum_reg_n_107_[1]\,
      PCIN(45) => \sum_reg_n_108_[1]\,
      PCIN(44) => \sum_reg_n_109_[1]\,
      PCIN(43) => \sum_reg_n_110_[1]\,
      PCIN(42) => \sum_reg_n_111_[1]\,
      PCIN(41) => \sum_reg_n_112_[1]\,
      PCIN(40) => \sum_reg_n_113_[1]\,
      PCIN(39) => \sum_reg_n_114_[1]\,
      PCIN(38) => \sum_reg_n_115_[1]\,
      PCIN(37) => \sum_reg_n_116_[1]\,
      PCIN(36) => \sum_reg_n_117_[1]\,
      PCIN(35) => \sum_reg_n_118_[1]\,
      PCIN(34) => \sum_reg_n_119_[1]\,
      PCIN(33) => \sum_reg_n_120_[1]\,
      PCIN(32) => \sum_reg_n_121_[1]\,
      PCIN(31) => \sum_reg_n_122_[1]\,
      PCIN(30) => \sum_reg_n_123_[1]\,
      PCIN(29) => \sum_reg_n_124_[1]\,
      PCIN(28) => \sum_reg_n_125_[1]\,
      PCIN(27) => \sum_reg_n_126_[1]\,
      PCIN(26) => \sum_reg_n_127_[1]\,
      PCIN(25) => \sum_reg_n_128_[1]\,
      PCIN(24) => \sum_reg_n_129_[1]\,
      PCIN(23) => \sum_reg_n_130_[1]\,
      PCIN(22) => \sum_reg_n_131_[1]\,
      PCIN(21) => \sum_reg_n_132_[1]\,
      PCIN(20) => \sum_reg_n_133_[1]\,
      PCIN(19) => \sum_reg_n_134_[1]\,
      PCIN(18) => \sum_reg_n_135_[1]\,
      PCIN(17) => \sum_reg_n_136_[1]\,
      PCIN(16) => \sum_reg_n_137_[1]\,
      PCIN(15) => \sum_reg_n_138_[1]\,
      PCIN(14) => \sum_reg_n_139_[1]\,
      PCIN(13) => \sum_reg_n_140_[1]\,
      PCIN(12) => \sum_reg_n_141_[1]\,
      PCIN(11) => \sum_reg_n_142_[1]\,
      PCIN(10) => \sum_reg_n_143_[1]\,
      PCIN(9) => \sum_reg_n_144_[1]\,
      PCIN(8) => \sum_reg_n_145_[1]\,
      PCIN(7) => \sum_reg_n_146_[1]\,
      PCIN(6) => \sum_reg_n_147_[1]\,
      PCIN(5) => \sum_reg_n_148_[1]\,
      PCIN(4) => \sum_reg_n_149_[1]\,
      PCIN(3) => \sum_reg_n_150_[1]\,
      PCIN(2) => \sum_reg_n_151_[1]\,
      PCIN(1) => \sum_reg_n_152_[1]\,
      PCIN(0) => \sum_reg_n_153_[1]\,
      PCOUT(47 downto 0) => \NLW_sum_reg[0]_PCOUT_UNCONNECTED\(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => \^rstm\,
      RSTP => \^rstm\,
      UNDERFLOW => \NLW_sum_reg[0]_UNDERFLOW_UNCONNECTED\
    );
\sum_reg[11]\: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => data_in(15),
      A(28) => data_in(15),
      A(27) => data_in(15),
      A(26) => data_in(15),
      A(25) => data_in(15),
      A(24) => data_in(15),
      A(23) => data_in(15),
      A(22) => data_in(15),
      A(21) => data_in(15),
      A(20) => data_in(15),
      A(19) => data_in(15),
      A(18) => data_in(15),
      A(17) => data_in(15),
      A(16) => data_in(15),
      A(15 downto 0) => data_in(15 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => \NLW_sum_reg[11]_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"111111110100100010",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[11]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_sum_reg[11]_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_sum_reg[11]_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => \sum_reg[12]_i_1_n_0\,
      CEP => \sum_reg[12]_i_1_n_0\,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[11]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0010101",
      OVERFLOW => \NLW_sum_reg[11]_OVERFLOW_UNCONNECTED\,
      P(47 downto 32) => \NLW_sum_reg[11]_P_UNCONNECTED\(47 downto 32),
      P(31) => \sum_reg_n_74_[11]\,
      P(30) => \sum_reg_n_75_[11]\,
      P(29) => \sum_reg_n_76_[11]\,
      P(28) => \sum_reg_n_77_[11]\,
      P(27) => \sum_reg_n_78_[11]\,
      P(26) => \sum_reg_n_79_[11]\,
      P(25) => \sum_reg_n_80_[11]\,
      P(24) => \sum_reg_n_81_[11]\,
      P(23) => \sum_reg_n_82_[11]\,
      P(22) => \sum_reg_n_83_[11]\,
      P(21) => \sum_reg_n_84_[11]\,
      P(20) => \sum_reg_n_85_[11]\,
      P(19) => \sum_reg_n_86_[11]\,
      P(18) => \sum_reg_n_87_[11]\,
      P(17) => \sum_reg_n_88_[11]\,
      P(16) => \sum_reg_n_89_[11]\,
      P(15) => \sum_reg_n_90_[11]\,
      P(14) => \sum_reg_n_91_[11]\,
      P(13) => \sum_reg_n_92_[11]\,
      P(12) => \sum_reg_n_93_[11]\,
      P(11) => \sum_reg_n_94_[11]\,
      P(10) => \sum_reg_n_95_[11]\,
      P(9) => \sum_reg_n_96_[11]\,
      P(8) => \sum_reg_n_97_[11]\,
      P(7) => \sum_reg_n_98_[11]\,
      P(6) => \sum_reg_n_99_[11]\,
      P(5) => \sum_reg_n_100_[11]\,
      P(4) => \sum_reg_n_101_[11]\,
      P(3) => \sum_reg_n_102_[11]\,
      P(2) => \sum_reg_n_103_[11]\,
      P(1) => \sum_reg_n_104_[11]\,
      P(0) => \sum_reg_n_105_[11]\,
      PATTERNBDETECT => \NLW_sum_reg[11]_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_sum_reg[11]_PATTERNDETECT_UNCONNECTED\,
      PCIN(47) => \sum_reg_n_106_[12]\,
      PCIN(46) => \sum_reg_n_107_[12]\,
      PCIN(45) => \sum_reg_n_108_[12]\,
      PCIN(44) => \sum_reg_n_109_[12]\,
      PCIN(43) => \sum_reg_n_110_[12]\,
      PCIN(42) => \sum_reg_n_111_[12]\,
      PCIN(41) => \sum_reg_n_112_[12]\,
      PCIN(40) => \sum_reg_n_113_[12]\,
      PCIN(39) => \sum_reg_n_114_[12]\,
      PCIN(38) => \sum_reg_n_115_[12]\,
      PCIN(37) => \sum_reg_n_116_[12]\,
      PCIN(36) => \sum_reg_n_117_[12]\,
      PCIN(35) => \sum_reg_n_118_[12]\,
      PCIN(34) => \sum_reg_n_119_[12]\,
      PCIN(33) => \sum_reg_n_120_[12]\,
      PCIN(32) => \sum_reg_n_121_[12]\,
      PCIN(31) => \sum_reg_n_122_[12]\,
      PCIN(30) => \sum_reg_n_123_[12]\,
      PCIN(29) => \sum_reg_n_124_[12]\,
      PCIN(28) => \sum_reg_n_125_[12]\,
      PCIN(27) => \sum_reg_n_126_[12]\,
      PCIN(26) => \sum_reg_n_127_[12]\,
      PCIN(25) => \sum_reg_n_128_[12]\,
      PCIN(24) => \sum_reg_n_129_[12]\,
      PCIN(23) => \sum_reg_n_130_[12]\,
      PCIN(22) => \sum_reg_n_131_[12]\,
      PCIN(21) => \sum_reg_n_132_[12]\,
      PCIN(20) => \sum_reg_n_133_[12]\,
      PCIN(19) => \sum_reg_n_134_[12]\,
      PCIN(18) => \sum_reg_n_135_[12]\,
      PCIN(17) => \sum_reg_n_136_[12]\,
      PCIN(16) => \sum_reg_n_137_[12]\,
      PCIN(15) => \sum_reg_n_138_[12]\,
      PCIN(14) => \sum_reg_n_139_[12]\,
      PCIN(13) => \sum_reg_n_140_[12]\,
      PCIN(12) => \sum_reg_n_141_[12]\,
      PCIN(11) => \sum_reg_n_142_[12]\,
      PCIN(10) => \sum_reg_n_143_[12]\,
      PCIN(9) => \sum_reg_n_144_[12]\,
      PCIN(8) => \sum_reg_n_145_[12]\,
      PCIN(7) => \sum_reg_n_146_[12]\,
      PCIN(6) => \sum_reg_n_147_[12]\,
      PCIN(5) => \sum_reg_n_148_[12]\,
      PCIN(4) => \sum_reg_n_149_[12]\,
      PCIN(3) => \sum_reg_n_150_[12]\,
      PCIN(2) => \sum_reg_n_151_[12]\,
      PCIN(1) => \sum_reg_n_152_[12]\,
      PCIN(0) => \sum_reg_n_153_[12]\,
      PCOUT(47 downto 0) => \NLW_sum_reg[11]_PCOUT_UNCONNECTED\(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => \^rstm\,
      RSTP => \^rstm\,
      UNDERFLOW => \NLW_sum_reg[11]_UNDERFLOW_UNCONNECTED\
    );
\sum_reg[12]\: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => data_in(15),
      A(28) => data_in(15),
      A(27) => data_in(15),
      A(26) => data_in(15),
      A(25) => data_in(15),
      A(24) => data_in(15),
      A(23) => data_in(15),
      A(22) => data_in(15),
      A(21) => data_in(15),
      A(20) => data_in(15),
      A(19) => data_in(15),
      A(18) => data_in(15),
      A(17) => data_in(15),
      A(16) => data_in(15),
      A(15 downto 0) => data_in(15 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => \NLW_sum_reg[12]_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"111111101011000111",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[12]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_sum_reg[12]_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_sum_reg[12]_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => \sum_reg[12]_i_1_n_0\,
      CEP => \sum_reg[17]_i_1_n_0\,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[12]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0010101",
      OVERFLOW => \NLW_sum_reg[12]_OVERFLOW_UNCONNECTED\,
      P(47 downto 32) => \NLW_sum_reg[12]_P_UNCONNECTED\(47 downto 32),
      P(31) => \sum_reg_n_74_[12]\,
      P(30) => \sum_reg_n_75_[12]\,
      P(29) => \sum_reg_n_76_[12]\,
      P(28) => \sum_reg_n_77_[12]\,
      P(27) => \sum_reg_n_78_[12]\,
      P(26) => \sum_reg_n_79_[12]\,
      P(25) => \sum_reg_n_80_[12]\,
      P(24) => \sum_reg_n_81_[12]\,
      P(23) => \sum_reg_n_82_[12]\,
      P(22) => \sum_reg_n_83_[12]\,
      P(21) => \sum_reg_n_84_[12]\,
      P(20) => \sum_reg_n_85_[12]\,
      P(19) => \sum_reg_n_86_[12]\,
      P(18) => \sum_reg_n_87_[12]\,
      P(17) => \sum_reg_n_88_[12]\,
      P(16) => \sum_reg_n_89_[12]\,
      P(15) => \sum_reg_n_90_[12]\,
      P(14) => \sum_reg_n_91_[12]\,
      P(13) => \sum_reg_n_92_[12]\,
      P(12) => \sum_reg_n_93_[12]\,
      P(11) => \sum_reg_n_94_[12]\,
      P(10) => \sum_reg_n_95_[12]\,
      P(9) => \sum_reg_n_96_[12]\,
      P(8) => \sum_reg_n_97_[12]\,
      P(7) => \sum_reg_n_98_[12]\,
      P(6) => \sum_reg_n_99_[12]\,
      P(5) => \sum_reg_n_100_[12]\,
      P(4) => \sum_reg_n_101_[12]\,
      P(3) => \sum_reg_n_102_[12]\,
      P(2) => \sum_reg_n_103_[12]\,
      P(1) => \sum_reg_n_104_[12]\,
      P(0) => \sum_reg_n_105_[12]\,
      PATTERNBDETECT => \NLW_sum_reg[12]_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_sum_reg[12]_PATTERNDETECT_UNCONNECTED\,
      PCIN(47) => \sum_reg_n_106_[13]\,
      PCIN(46) => \sum_reg_n_107_[13]\,
      PCIN(45) => \sum_reg_n_108_[13]\,
      PCIN(44) => \sum_reg_n_109_[13]\,
      PCIN(43) => \sum_reg_n_110_[13]\,
      PCIN(42) => \sum_reg_n_111_[13]\,
      PCIN(41) => \sum_reg_n_112_[13]\,
      PCIN(40) => \sum_reg_n_113_[13]\,
      PCIN(39) => \sum_reg_n_114_[13]\,
      PCIN(38) => \sum_reg_n_115_[13]\,
      PCIN(37) => \sum_reg_n_116_[13]\,
      PCIN(36) => \sum_reg_n_117_[13]\,
      PCIN(35) => \sum_reg_n_118_[13]\,
      PCIN(34) => \sum_reg_n_119_[13]\,
      PCIN(33) => \sum_reg_n_120_[13]\,
      PCIN(32) => \sum_reg_n_121_[13]\,
      PCIN(31) => \sum_reg_n_122_[13]\,
      PCIN(30) => \sum_reg_n_123_[13]\,
      PCIN(29) => \sum_reg_n_124_[13]\,
      PCIN(28) => \sum_reg_n_125_[13]\,
      PCIN(27) => \sum_reg_n_126_[13]\,
      PCIN(26) => \sum_reg_n_127_[13]\,
      PCIN(25) => \sum_reg_n_128_[13]\,
      PCIN(24) => \sum_reg_n_129_[13]\,
      PCIN(23) => \sum_reg_n_130_[13]\,
      PCIN(22) => \sum_reg_n_131_[13]\,
      PCIN(21) => \sum_reg_n_132_[13]\,
      PCIN(20) => \sum_reg_n_133_[13]\,
      PCIN(19) => \sum_reg_n_134_[13]\,
      PCIN(18) => \sum_reg_n_135_[13]\,
      PCIN(17) => \sum_reg_n_136_[13]\,
      PCIN(16) => \sum_reg_n_137_[13]\,
      PCIN(15) => \sum_reg_n_138_[13]\,
      PCIN(14) => \sum_reg_n_139_[13]\,
      PCIN(13) => \sum_reg_n_140_[13]\,
      PCIN(12) => \sum_reg_n_141_[13]\,
      PCIN(11) => \sum_reg_n_142_[13]\,
      PCIN(10) => \sum_reg_n_143_[13]\,
      PCIN(9) => \sum_reg_n_144_[13]\,
      PCIN(8) => \sum_reg_n_145_[13]\,
      PCIN(7) => \sum_reg_n_146_[13]\,
      PCIN(6) => \sum_reg_n_147_[13]\,
      PCIN(5) => \sum_reg_n_148_[13]\,
      PCIN(4) => \sum_reg_n_149_[13]\,
      PCIN(3) => \sum_reg_n_150_[13]\,
      PCIN(2) => \sum_reg_n_151_[13]\,
      PCIN(1) => \sum_reg_n_152_[13]\,
      PCIN(0) => \sum_reg_n_153_[13]\,
      PCOUT(47) => \sum_reg_n_106_[12]\,
      PCOUT(46) => \sum_reg_n_107_[12]\,
      PCOUT(45) => \sum_reg_n_108_[12]\,
      PCOUT(44) => \sum_reg_n_109_[12]\,
      PCOUT(43) => \sum_reg_n_110_[12]\,
      PCOUT(42) => \sum_reg_n_111_[12]\,
      PCOUT(41) => \sum_reg_n_112_[12]\,
      PCOUT(40) => \sum_reg_n_113_[12]\,
      PCOUT(39) => \sum_reg_n_114_[12]\,
      PCOUT(38) => \sum_reg_n_115_[12]\,
      PCOUT(37) => \sum_reg_n_116_[12]\,
      PCOUT(36) => \sum_reg_n_117_[12]\,
      PCOUT(35) => \sum_reg_n_118_[12]\,
      PCOUT(34) => \sum_reg_n_119_[12]\,
      PCOUT(33) => \sum_reg_n_120_[12]\,
      PCOUT(32) => \sum_reg_n_121_[12]\,
      PCOUT(31) => \sum_reg_n_122_[12]\,
      PCOUT(30) => \sum_reg_n_123_[12]\,
      PCOUT(29) => \sum_reg_n_124_[12]\,
      PCOUT(28) => \sum_reg_n_125_[12]\,
      PCOUT(27) => \sum_reg_n_126_[12]\,
      PCOUT(26) => \sum_reg_n_127_[12]\,
      PCOUT(25) => \sum_reg_n_128_[12]\,
      PCOUT(24) => \sum_reg_n_129_[12]\,
      PCOUT(23) => \sum_reg_n_130_[12]\,
      PCOUT(22) => \sum_reg_n_131_[12]\,
      PCOUT(21) => \sum_reg_n_132_[12]\,
      PCOUT(20) => \sum_reg_n_133_[12]\,
      PCOUT(19) => \sum_reg_n_134_[12]\,
      PCOUT(18) => \sum_reg_n_135_[12]\,
      PCOUT(17) => \sum_reg_n_136_[12]\,
      PCOUT(16) => \sum_reg_n_137_[12]\,
      PCOUT(15) => \sum_reg_n_138_[12]\,
      PCOUT(14) => \sum_reg_n_139_[12]\,
      PCOUT(13) => \sum_reg_n_140_[12]\,
      PCOUT(12) => \sum_reg_n_141_[12]\,
      PCOUT(11) => \sum_reg_n_142_[12]\,
      PCOUT(10) => \sum_reg_n_143_[12]\,
      PCOUT(9) => \sum_reg_n_144_[12]\,
      PCOUT(8) => \sum_reg_n_145_[12]\,
      PCOUT(7) => \sum_reg_n_146_[12]\,
      PCOUT(6) => \sum_reg_n_147_[12]\,
      PCOUT(5) => \sum_reg_n_148_[12]\,
      PCOUT(4) => \sum_reg_n_149_[12]\,
      PCOUT(3) => \sum_reg_n_150_[12]\,
      PCOUT(2) => \sum_reg_n_151_[12]\,
      PCOUT(1) => \sum_reg_n_152_[12]\,
      PCOUT(0) => \sum_reg_n_153_[12]\,
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => \^rstm\,
      RSTP => \^rstm\,
      UNDERFLOW => \NLW_sum_reg[12]_UNDERFLOW_UNCONNECTED\
    );
\sum_reg[12]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => din_rdy,
      I1 => din_rdy_d,
      O => \sum_reg[12]_i_1_n_0\
    );
\sum_reg[13]\: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => data_in(15),
      A(28) => data_in(15),
      A(27) => data_in(15),
      A(26) => data_in(15),
      A(25) => data_in(15),
      A(24) => data_in(15),
      A(23) => data_in(15),
      A(22) => data_in(15),
      A(21) => data_in(15),
      A(20) => data_in(15),
      A(19) => data_in(15),
      A(18) => data_in(15),
      A(17) => data_in(15),
      A(16) => data_in(15),
      A(15 downto 0) => data_in(15 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => \NLW_sum_reg[13]_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"111111101100110001",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[13]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47) => \sum_reg_n_74_[15]\,
      C(46) => \sum_reg_n_74_[15]\,
      C(45) => \sum_reg_n_74_[15]\,
      C(44) => \sum_reg_n_74_[15]\,
      C(43) => \sum_reg_n_74_[15]\,
      C(42) => \sum_reg_n_74_[15]\,
      C(41) => \sum_reg_n_74_[15]\,
      C(40) => \sum_reg_n_74_[15]\,
      C(39) => \sum_reg_n_74_[15]\,
      C(38) => \sum_reg_n_74_[15]\,
      C(37) => \sum_reg_n_74_[15]\,
      C(36) => \sum_reg_n_74_[15]\,
      C(35) => \sum_reg_n_74_[15]\,
      C(34) => \sum_reg_n_74_[15]\,
      C(33) => \sum_reg_n_74_[15]\,
      C(32) => \sum_reg_n_74_[15]\,
      C(31) => \sum_reg_n_74_[15]\,
      C(30) => \sum_reg_n_75_[15]\,
      C(29) => \sum_reg_n_76_[15]\,
      C(28) => \sum_reg_n_77_[15]\,
      C(27) => \sum_reg_n_78_[15]\,
      C(26) => \sum_reg_n_79_[15]\,
      C(25) => \sum_reg_n_80_[15]\,
      C(24) => \sum_reg_n_81_[15]\,
      C(23) => \sum_reg_n_82_[15]\,
      C(22) => \sum_reg_n_83_[15]\,
      C(21) => \sum_reg_n_84_[15]\,
      C(20) => \sum_reg_n_85_[15]\,
      C(19) => \sum_reg_n_86_[15]\,
      C(18) => \sum_reg_n_87_[15]\,
      C(17) => \sum_reg_n_88_[15]\,
      C(16) => \sum_reg_n_89_[15]\,
      C(15) => \sum_reg_n_90_[15]\,
      C(14) => \sum_reg_n_91_[15]\,
      C(13) => \sum_reg_n_92_[15]\,
      C(12) => \sum_reg_n_93_[15]\,
      C(11) => \sum_reg_n_94_[15]\,
      C(10) => \sum_reg_n_95_[15]\,
      C(9) => \sum_reg_n_96_[15]\,
      C(8) => \sum_reg_n_97_[15]\,
      C(7) => \sum_reg_n_98_[15]\,
      C(6) => \sum_reg_n_99_[15]\,
      C(5) => \sum_reg_n_100_[15]\,
      C(4) => \sum_reg_n_101_[15]\,
      C(3) => \sum_reg_n_102_[15]\,
      C(2) => \sum_reg_n_103_[15]\,
      C(1) => \sum_reg_n_104_[15]\,
      C(0) => \sum_reg_n_105_[15]\,
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_sum_reg[13]_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_sum_reg[13]_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => \sum_reg[17]_i_1_n_0\,
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => \sum_reg[17]_i_1_n_0\,
      CEP => \sum_reg[17]_i_1_n_0\,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[13]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0110101",
      OVERFLOW => \NLW_sum_reg[13]_OVERFLOW_UNCONNECTED\,
      P(47 downto 0) => \NLW_sum_reg[13]_P_UNCONNECTED\(47 downto 0),
      PATTERNBDETECT => \NLW_sum_reg[13]_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_sum_reg[13]_PATTERNDETECT_UNCONNECTED\,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47) => \sum_reg_n_106_[13]\,
      PCOUT(46) => \sum_reg_n_107_[13]\,
      PCOUT(45) => \sum_reg_n_108_[13]\,
      PCOUT(44) => \sum_reg_n_109_[13]\,
      PCOUT(43) => \sum_reg_n_110_[13]\,
      PCOUT(42) => \sum_reg_n_111_[13]\,
      PCOUT(41) => \sum_reg_n_112_[13]\,
      PCOUT(40) => \sum_reg_n_113_[13]\,
      PCOUT(39) => \sum_reg_n_114_[13]\,
      PCOUT(38) => \sum_reg_n_115_[13]\,
      PCOUT(37) => \sum_reg_n_116_[13]\,
      PCOUT(36) => \sum_reg_n_117_[13]\,
      PCOUT(35) => \sum_reg_n_118_[13]\,
      PCOUT(34) => \sum_reg_n_119_[13]\,
      PCOUT(33) => \sum_reg_n_120_[13]\,
      PCOUT(32) => \sum_reg_n_121_[13]\,
      PCOUT(31) => \sum_reg_n_122_[13]\,
      PCOUT(30) => \sum_reg_n_123_[13]\,
      PCOUT(29) => \sum_reg_n_124_[13]\,
      PCOUT(28) => \sum_reg_n_125_[13]\,
      PCOUT(27) => \sum_reg_n_126_[13]\,
      PCOUT(26) => \sum_reg_n_127_[13]\,
      PCOUT(25) => \sum_reg_n_128_[13]\,
      PCOUT(24) => \sum_reg_n_129_[13]\,
      PCOUT(23) => \sum_reg_n_130_[13]\,
      PCOUT(22) => \sum_reg_n_131_[13]\,
      PCOUT(21) => \sum_reg_n_132_[13]\,
      PCOUT(20) => \sum_reg_n_133_[13]\,
      PCOUT(19) => \sum_reg_n_134_[13]\,
      PCOUT(18) => \sum_reg_n_135_[13]\,
      PCOUT(17) => \sum_reg_n_136_[13]\,
      PCOUT(16) => \sum_reg_n_137_[13]\,
      PCOUT(15) => \sum_reg_n_138_[13]\,
      PCOUT(14) => \sum_reg_n_139_[13]\,
      PCOUT(13) => \sum_reg_n_140_[13]\,
      PCOUT(12) => \sum_reg_n_141_[13]\,
      PCOUT(11) => \sum_reg_n_142_[13]\,
      PCOUT(10) => \sum_reg_n_143_[13]\,
      PCOUT(9) => \sum_reg_n_144_[13]\,
      PCOUT(8) => \sum_reg_n_145_[13]\,
      PCOUT(7) => \sum_reg_n_146_[13]\,
      PCOUT(6) => \sum_reg_n_147_[13]\,
      PCOUT(5) => \sum_reg_n_148_[13]\,
      PCOUT(4) => \sum_reg_n_149_[13]\,
      PCOUT(3) => \sum_reg_n_150_[13]\,
      PCOUT(2) => \sum_reg_n_151_[13]\,
      PCOUT(1) => \sum_reg_n_152_[13]\,
      PCOUT(0) => \sum_reg_n_153_[13]\,
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => \^rstm\,
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => \^rstm\,
      RSTP => \^rstm\,
      UNDERFLOW => \NLW_sum_reg[13]_UNDERFLOW_UNCONNECTED\
    );
\sum_reg[15]\: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => data_in(15),
      A(28) => data_in(15),
      A(27) => data_in(15),
      A(26) => data_in(15),
      A(25) => data_in(15),
      A(24) => data_in(15),
      A(23) => data_in(15),
      A(22) => data_in(15),
      A(21) => data_in(15),
      A(20) => data_in(15),
      A(19) => data_in(15),
      A(18) => data_in(15),
      A(17) => data_in(15),
      A(16) => data_in(15),
      A(15 downto 0) => data_in(15 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => \NLW_sum_reg[15]_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"000000100100000000",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[15]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_sum_reg[15]_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_sum_reg[15]_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => \sum_reg[17]_i_1_n_0\,
      CEP => \sum_reg[17]_i_1_n_0\,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[15]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0010101",
      OVERFLOW => \NLW_sum_reg[15]_OVERFLOW_UNCONNECTED\,
      P(47 downto 32) => \NLW_sum_reg[15]_P_UNCONNECTED\(47 downto 32),
      P(31) => \sum_reg_n_74_[15]\,
      P(30) => \sum_reg_n_75_[15]\,
      P(29) => \sum_reg_n_76_[15]\,
      P(28) => \sum_reg_n_77_[15]\,
      P(27) => \sum_reg_n_78_[15]\,
      P(26) => \sum_reg_n_79_[15]\,
      P(25) => \sum_reg_n_80_[15]\,
      P(24) => \sum_reg_n_81_[15]\,
      P(23) => \sum_reg_n_82_[15]\,
      P(22) => \sum_reg_n_83_[15]\,
      P(21) => \sum_reg_n_84_[15]\,
      P(20) => \sum_reg_n_85_[15]\,
      P(19) => \sum_reg_n_86_[15]\,
      P(18) => \sum_reg_n_87_[15]\,
      P(17) => \sum_reg_n_88_[15]\,
      P(16) => \sum_reg_n_89_[15]\,
      P(15) => \sum_reg_n_90_[15]\,
      P(14) => \sum_reg_n_91_[15]\,
      P(13) => \sum_reg_n_92_[15]\,
      P(12) => \sum_reg_n_93_[15]\,
      P(11) => \sum_reg_n_94_[15]\,
      P(10) => \sum_reg_n_95_[15]\,
      P(9) => \sum_reg_n_96_[15]\,
      P(8) => \sum_reg_n_97_[15]\,
      P(7) => \sum_reg_n_98_[15]\,
      P(6) => \sum_reg_n_99_[15]\,
      P(5) => \sum_reg_n_100_[15]\,
      P(4) => \sum_reg_n_101_[15]\,
      P(3) => \sum_reg_n_102_[15]\,
      P(2) => \sum_reg_n_103_[15]\,
      P(1) => \sum_reg_n_104_[15]\,
      P(0) => \sum_reg_n_105_[15]\,
      PATTERNBDETECT => \NLW_sum_reg[15]_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_sum_reg[15]_PATTERNDETECT_UNCONNECTED\,
      PCIN(47) => \sum_reg_n_106_[16]\,
      PCIN(46) => \sum_reg_n_107_[16]\,
      PCIN(45) => \sum_reg_n_108_[16]\,
      PCIN(44) => \sum_reg_n_109_[16]\,
      PCIN(43) => \sum_reg_n_110_[16]\,
      PCIN(42) => \sum_reg_n_111_[16]\,
      PCIN(41) => \sum_reg_n_112_[16]\,
      PCIN(40) => \sum_reg_n_113_[16]\,
      PCIN(39) => \sum_reg_n_114_[16]\,
      PCIN(38) => \sum_reg_n_115_[16]\,
      PCIN(37) => \sum_reg_n_116_[16]\,
      PCIN(36) => \sum_reg_n_117_[16]\,
      PCIN(35) => \sum_reg_n_118_[16]\,
      PCIN(34) => \sum_reg_n_119_[16]\,
      PCIN(33) => \sum_reg_n_120_[16]\,
      PCIN(32) => \sum_reg_n_121_[16]\,
      PCIN(31) => \sum_reg_n_122_[16]\,
      PCIN(30) => \sum_reg_n_123_[16]\,
      PCIN(29) => \sum_reg_n_124_[16]\,
      PCIN(28) => \sum_reg_n_125_[16]\,
      PCIN(27) => \sum_reg_n_126_[16]\,
      PCIN(26) => \sum_reg_n_127_[16]\,
      PCIN(25) => \sum_reg_n_128_[16]\,
      PCIN(24) => \sum_reg_n_129_[16]\,
      PCIN(23) => \sum_reg_n_130_[16]\,
      PCIN(22) => \sum_reg_n_131_[16]\,
      PCIN(21) => \sum_reg_n_132_[16]\,
      PCIN(20) => \sum_reg_n_133_[16]\,
      PCIN(19) => \sum_reg_n_134_[16]\,
      PCIN(18) => \sum_reg_n_135_[16]\,
      PCIN(17) => \sum_reg_n_136_[16]\,
      PCIN(16) => \sum_reg_n_137_[16]\,
      PCIN(15) => \sum_reg_n_138_[16]\,
      PCIN(14) => \sum_reg_n_139_[16]\,
      PCIN(13) => \sum_reg_n_140_[16]\,
      PCIN(12) => \sum_reg_n_141_[16]\,
      PCIN(11) => \sum_reg_n_142_[16]\,
      PCIN(10) => \sum_reg_n_143_[16]\,
      PCIN(9) => \sum_reg_n_144_[16]\,
      PCIN(8) => \sum_reg_n_145_[16]\,
      PCIN(7) => \sum_reg_n_146_[16]\,
      PCIN(6) => \sum_reg_n_147_[16]\,
      PCIN(5) => \sum_reg_n_148_[16]\,
      PCIN(4) => \sum_reg_n_149_[16]\,
      PCIN(3) => \sum_reg_n_150_[16]\,
      PCIN(2) => \sum_reg_n_151_[16]\,
      PCIN(1) => \sum_reg_n_152_[16]\,
      PCIN(0) => \sum_reg_n_153_[16]\,
      PCOUT(47 downto 0) => \NLW_sum_reg[15]_PCOUT_UNCONNECTED\(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => \^rstm\,
      RSTP => \^rstm\,
      UNDERFLOW => \NLW_sum_reg[15]_UNDERFLOW_UNCONNECTED\
    );
\sum_reg[16]\: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => data_in(15),
      A(28) => data_in(15),
      A(27) => data_in(15),
      A(26) => data_in(15),
      A(25) => data_in(15),
      A(24) => data_in(15),
      A(23) => data_in(15),
      A(22) => data_in(15),
      A(21) => data_in(15),
      A(20) => data_in(15),
      A(19) => data_in(15),
      A(18) => data_in(15),
      A(17) => data_in(15),
      A(16) => data_in(15),
      A(15 downto 0) => data_in(15 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => \NLW_sum_reg[16]_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"000001001111000111",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[16]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_sum_reg[16]_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_sum_reg[16]_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => \sum_reg[17]_i_1_n_0\,
      CEP => \sum_reg[17]_i_1_n_0\,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[16]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0010101",
      OVERFLOW => \NLW_sum_reg[16]_OVERFLOW_UNCONNECTED\,
      P(47 downto 32) => \NLW_sum_reg[16]_P_UNCONNECTED\(47 downto 32),
      P(31) => \sum_reg_n_74_[16]\,
      P(30) => \sum_reg_n_75_[16]\,
      P(29) => \sum_reg_n_76_[16]\,
      P(28) => \sum_reg_n_77_[16]\,
      P(27) => \sum_reg_n_78_[16]\,
      P(26) => \sum_reg_n_79_[16]\,
      P(25) => \sum_reg_n_80_[16]\,
      P(24) => \sum_reg_n_81_[16]\,
      P(23) => \sum_reg_n_82_[16]\,
      P(22) => \sum_reg_n_83_[16]\,
      P(21) => \sum_reg_n_84_[16]\,
      P(20) => \sum_reg_n_85_[16]\,
      P(19) => \sum_reg_n_86_[16]\,
      P(18) => \sum_reg_n_87_[16]\,
      P(17) => \sum_reg_n_88_[16]\,
      P(16) => \sum_reg_n_89_[16]\,
      P(15) => \sum_reg_n_90_[16]\,
      P(14) => \sum_reg_n_91_[16]\,
      P(13) => \sum_reg_n_92_[16]\,
      P(12) => \sum_reg_n_93_[16]\,
      P(11) => \sum_reg_n_94_[16]\,
      P(10) => \sum_reg_n_95_[16]\,
      P(9) => \sum_reg_n_96_[16]\,
      P(8) => \sum_reg_n_97_[16]\,
      P(7) => \sum_reg_n_98_[16]\,
      P(6) => \sum_reg_n_99_[16]\,
      P(5) => \sum_reg_n_100_[16]\,
      P(4) => \sum_reg_n_101_[16]\,
      P(3) => \sum_reg_n_102_[16]\,
      P(2) => \sum_reg_n_103_[16]\,
      P(1) => \sum_reg_n_104_[16]\,
      P(0) => \sum_reg_n_105_[16]\,
      PATTERNBDETECT => \NLW_sum_reg[16]_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_sum_reg[16]_PATTERNDETECT_UNCONNECTED\,
      PCIN(47) => \sum_reg_n_106_[17]\,
      PCIN(46) => \sum_reg_n_107_[17]\,
      PCIN(45) => \sum_reg_n_108_[17]\,
      PCIN(44) => \sum_reg_n_109_[17]\,
      PCIN(43) => \sum_reg_n_110_[17]\,
      PCIN(42) => \sum_reg_n_111_[17]\,
      PCIN(41) => \sum_reg_n_112_[17]\,
      PCIN(40) => \sum_reg_n_113_[17]\,
      PCIN(39) => \sum_reg_n_114_[17]\,
      PCIN(38) => \sum_reg_n_115_[17]\,
      PCIN(37) => \sum_reg_n_116_[17]\,
      PCIN(36) => \sum_reg_n_117_[17]\,
      PCIN(35) => \sum_reg_n_118_[17]\,
      PCIN(34) => \sum_reg_n_119_[17]\,
      PCIN(33) => \sum_reg_n_120_[17]\,
      PCIN(32) => \sum_reg_n_121_[17]\,
      PCIN(31) => \sum_reg_n_122_[17]\,
      PCIN(30) => \sum_reg_n_123_[17]\,
      PCIN(29) => \sum_reg_n_124_[17]\,
      PCIN(28) => \sum_reg_n_125_[17]\,
      PCIN(27) => \sum_reg_n_126_[17]\,
      PCIN(26) => \sum_reg_n_127_[17]\,
      PCIN(25) => \sum_reg_n_128_[17]\,
      PCIN(24) => \sum_reg_n_129_[17]\,
      PCIN(23) => \sum_reg_n_130_[17]\,
      PCIN(22) => \sum_reg_n_131_[17]\,
      PCIN(21) => \sum_reg_n_132_[17]\,
      PCIN(20) => \sum_reg_n_133_[17]\,
      PCIN(19) => \sum_reg_n_134_[17]\,
      PCIN(18) => \sum_reg_n_135_[17]\,
      PCIN(17) => \sum_reg_n_136_[17]\,
      PCIN(16) => \sum_reg_n_137_[17]\,
      PCIN(15) => \sum_reg_n_138_[17]\,
      PCIN(14) => \sum_reg_n_139_[17]\,
      PCIN(13) => \sum_reg_n_140_[17]\,
      PCIN(12) => \sum_reg_n_141_[17]\,
      PCIN(11) => \sum_reg_n_142_[17]\,
      PCIN(10) => \sum_reg_n_143_[17]\,
      PCIN(9) => \sum_reg_n_144_[17]\,
      PCIN(8) => \sum_reg_n_145_[17]\,
      PCIN(7) => \sum_reg_n_146_[17]\,
      PCIN(6) => \sum_reg_n_147_[17]\,
      PCIN(5) => \sum_reg_n_148_[17]\,
      PCIN(4) => \sum_reg_n_149_[17]\,
      PCIN(3) => \sum_reg_n_150_[17]\,
      PCIN(2) => \sum_reg_n_151_[17]\,
      PCIN(1) => \sum_reg_n_152_[17]\,
      PCIN(0) => \sum_reg_n_153_[17]\,
      PCOUT(47) => \sum_reg_n_106_[16]\,
      PCOUT(46) => \sum_reg_n_107_[16]\,
      PCOUT(45) => \sum_reg_n_108_[16]\,
      PCOUT(44) => \sum_reg_n_109_[16]\,
      PCOUT(43) => \sum_reg_n_110_[16]\,
      PCOUT(42) => \sum_reg_n_111_[16]\,
      PCOUT(41) => \sum_reg_n_112_[16]\,
      PCOUT(40) => \sum_reg_n_113_[16]\,
      PCOUT(39) => \sum_reg_n_114_[16]\,
      PCOUT(38) => \sum_reg_n_115_[16]\,
      PCOUT(37) => \sum_reg_n_116_[16]\,
      PCOUT(36) => \sum_reg_n_117_[16]\,
      PCOUT(35) => \sum_reg_n_118_[16]\,
      PCOUT(34) => \sum_reg_n_119_[16]\,
      PCOUT(33) => \sum_reg_n_120_[16]\,
      PCOUT(32) => \sum_reg_n_121_[16]\,
      PCOUT(31) => \sum_reg_n_122_[16]\,
      PCOUT(30) => \sum_reg_n_123_[16]\,
      PCOUT(29) => \sum_reg_n_124_[16]\,
      PCOUT(28) => \sum_reg_n_125_[16]\,
      PCOUT(27) => \sum_reg_n_126_[16]\,
      PCOUT(26) => \sum_reg_n_127_[16]\,
      PCOUT(25) => \sum_reg_n_128_[16]\,
      PCOUT(24) => \sum_reg_n_129_[16]\,
      PCOUT(23) => \sum_reg_n_130_[16]\,
      PCOUT(22) => \sum_reg_n_131_[16]\,
      PCOUT(21) => \sum_reg_n_132_[16]\,
      PCOUT(20) => \sum_reg_n_133_[16]\,
      PCOUT(19) => \sum_reg_n_134_[16]\,
      PCOUT(18) => \sum_reg_n_135_[16]\,
      PCOUT(17) => \sum_reg_n_136_[16]\,
      PCOUT(16) => \sum_reg_n_137_[16]\,
      PCOUT(15) => \sum_reg_n_138_[16]\,
      PCOUT(14) => \sum_reg_n_139_[16]\,
      PCOUT(13) => \sum_reg_n_140_[16]\,
      PCOUT(12) => \sum_reg_n_141_[16]\,
      PCOUT(11) => \sum_reg_n_142_[16]\,
      PCOUT(10) => \sum_reg_n_143_[16]\,
      PCOUT(9) => \sum_reg_n_144_[16]\,
      PCOUT(8) => \sum_reg_n_145_[16]\,
      PCOUT(7) => \sum_reg_n_146_[16]\,
      PCOUT(6) => \sum_reg_n_147_[16]\,
      PCOUT(5) => \sum_reg_n_148_[16]\,
      PCOUT(4) => \sum_reg_n_149_[16]\,
      PCOUT(3) => \sum_reg_n_150_[16]\,
      PCOUT(2) => \sum_reg_n_151_[16]\,
      PCOUT(1) => \sum_reg_n_152_[16]\,
      PCOUT(0) => \sum_reg_n_153_[16]\,
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => \^rstm\,
      RSTP => \^rstm\,
      UNDERFLOW => \NLW_sum_reg[16]_UNDERFLOW_UNCONNECTED\
    );
\sum_reg[17]\: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => data_in(15),
      A(28) => data_in(15),
      A(27) => data_in(15),
      A(26) => data_in(15),
      A(25) => data_in(15),
      A(24) => data_in(15),
      A(23) => data_in(15),
      A(22) => data_in(15),
      A(21) => data_in(15),
      A(20) => data_in(15),
      A(19) => data_in(15),
      A(18) => data_in(15),
      A(17) => data_in(15),
      A(16) => data_in(15),
      A(15 downto 0) => data_in(15 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => \NLW_sum_reg[17]_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"000001110010010010",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[17]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_sum_reg[17]_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_sum_reg[17]_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => \sum_reg[17]_i_1_n_0\,
      CEP => \sum_reg[17]_i_1_n_0\,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[17]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0010101",
      OVERFLOW => \NLW_sum_reg[17]_OVERFLOW_UNCONNECTED\,
      P(47 downto 32) => \NLW_sum_reg[17]_P_UNCONNECTED\(47 downto 32),
      P(31) => \sum_reg_n_74_[17]\,
      P(30) => \sum_reg_n_75_[17]\,
      P(29) => \sum_reg_n_76_[17]\,
      P(28) => \sum_reg_n_77_[17]\,
      P(27) => \sum_reg_n_78_[17]\,
      P(26) => \sum_reg_n_79_[17]\,
      P(25) => \sum_reg_n_80_[17]\,
      P(24) => \sum_reg_n_81_[17]\,
      P(23) => \sum_reg_n_82_[17]\,
      P(22) => \sum_reg_n_83_[17]\,
      P(21) => \sum_reg_n_84_[17]\,
      P(20) => \sum_reg_n_85_[17]\,
      P(19) => \sum_reg_n_86_[17]\,
      P(18) => \sum_reg_n_87_[17]\,
      P(17) => \sum_reg_n_88_[17]\,
      P(16) => \sum_reg_n_89_[17]\,
      P(15) => \sum_reg_n_90_[17]\,
      P(14) => \sum_reg_n_91_[17]\,
      P(13) => \sum_reg_n_92_[17]\,
      P(12) => \sum_reg_n_93_[17]\,
      P(11) => \sum_reg_n_94_[17]\,
      P(10) => \sum_reg_n_95_[17]\,
      P(9) => \sum_reg_n_96_[17]\,
      P(8) => \sum_reg_n_97_[17]\,
      P(7) => \sum_reg_n_98_[17]\,
      P(6) => \sum_reg_n_99_[17]\,
      P(5) => \sum_reg_n_100_[17]\,
      P(4) => \sum_reg_n_101_[17]\,
      P(3) => \sum_reg_n_102_[17]\,
      P(2) => \sum_reg_n_103_[17]\,
      P(1) => \sum_reg_n_104_[17]\,
      P(0) => \sum_reg_n_105_[17]\,
      PATTERNBDETECT => \NLW_sum_reg[17]_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_sum_reg[17]_PATTERNDETECT_UNCONNECTED\,
      PCIN(47) => \sum_reg_n_106_[18]\,
      PCIN(46) => \sum_reg_n_107_[18]\,
      PCIN(45) => \sum_reg_n_108_[18]\,
      PCIN(44) => \sum_reg_n_109_[18]\,
      PCIN(43) => \sum_reg_n_110_[18]\,
      PCIN(42) => \sum_reg_n_111_[18]\,
      PCIN(41) => \sum_reg_n_112_[18]\,
      PCIN(40) => \sum_reg_n_113_[18]\,
      PCIN(39) => \sum_reg_n_114_[18]\,
      PCIN(38) => \sum_reg_n_115_[18]\,
      PCIN(37) => \sum_reg_n_116_[18]\,
      PCIN(36) => \sum_reg_n_117_[18]\,
      PCIN(35) => \sum_reg_n_118_[18]\,
      PCIN(34) => \sum_reg_n_119_[18]\,
      PCIN(33) => \sum_reg_n_120_[18]\,
      PCIN(32) => \sum_reg_n_121_[18]\,
      PCIN(31) => \sum_reg_n_122_[18]\,
      PCIN(30) => \sum_reg_n_123_[18]\,
      PCIN(29) => \sum_reg_n_124_[18]\,
      PCIN(28) => \sum_reg_n_125_[18]\,
      PCIN(27) => \sum_reg_n_126_[18]\,
      PCIN(26) => \sum_reg_n_127_[18]\,
      PCIN(25) => \sum_reg_n_128_[18]\,
      PCIN(24) => \sum_reg_n_129_[18]\,
      PCIN(23) => \sum_reg_n_130_[18]\,
      PCIN(22) => \sum_reg_n_131_[18]\,
      PCIN(21) => \sum_reg_n_132_[18]\,
      PCIN(20) => \sum_reg_n_133_[18]\,
      PCIN(19) => \sum_reg_n_134_[18]\,
      PCIN(18) => \sum_reg_n_135_[18]\,
      PCIN(17) => \sum_reg_n_136_[18]\,
      PCIN(16) => \sum_reg_n_137_[18]\,
      PCIN(15) => \sum_reg_n_138_[18]\,
      PCIN(14) => \sum_reg_n_139_[18]\,
      PCIN(13) => \sum_reg_n_140_[18]\,
      PCIN(12) => \sum_reg_n_141_[18]\,
      PCIN(11) => \sum_reg_n_142_[18]\,
      PCIN(10) => \sum_reg_n_143_[18]\,
      PCIN(9) => \sum_reg_n_144_[18]\,
      PCIN(8) => \sum_reg_n_145_[18]\,
      PCIN(7) => \sum_reg_n_146_[18]\,
      PCIN(6) => \sum_reg_n_147_[18]\,
      PCIN(5) => \sum_reg_n_148_[18]\,
      PCIN(4) => \sum_reg_n_149_[18]\,
      PCIN(3) => \sum_reg_n_150_[18]\,
      PCIN(2) => \sum_reg_n_151_[18]\,
      PCIN(1) => \sum_reg_n_152_[18]\,
      PCIN(0) => \sum_reg_n_153_[18]\,
      PCOUT(47) => \sum_reg_n_106_[17]\,
      PCOUT(46) => \sum_reg_n_107_[17]\,
      PCOUT(45) => \sum_reg_n_108_[17]\,
      PCOUT(44) => \sum_reg_n_109_[17]\,
      PCOUT(43) => \sum_reg_n_110_[17]\,
      PCOUT(42) => \sum_reg_n_111_[17]\,
      PCOUT(41) => \sum_reg_n_112_[17]\,
      PCOUT(40) => \sum_reg_n_113_[17]\,
      PCOUT(39) => \sum_reg_n_114_[17]\,
      PCOUT(38) => \sum_reg_n_115_[17]\,
      PCOUT(37) => \sum_reg_n_116_[17]\,
      PCOUT(36) => \sum_reg_n_117_[17]\,
      PCOUT(35) => \sum_reg_n_118_[17]\,
      PCOUT(34) => \sum_reg_n_119_[17]\,
      PCOUT(33) => \sum_reg_n_120_[17]\,
      PCOUT(32) => \sum_reg_n_121_[17]\,
      PCOUT(31) => \sum_reg_n_122_[17]\,
      PCOUT(30) => \sum_reg_n_123_[17]\,
      PCOUT(29) => \sum_reg_n_124_[17]\,
      PCOUT(28) => \sum_reg_n_125_[17]\,
      PCOUT(27) => \sum_reg_n_126_[17]\,
      PCOUT(26) => \sum_reg_n_127_[17]\,
      PCOUT(25) => \sum_reg_n_128_[17]\,
      PCOUT(24) => \sum_reg_n_129_[17]\,
      PCOUT(23) => \sum_reg_n_130_[17]\,
      PCOUT(22) => \sum_reg_n_131_[17]\,
      PCOUT(21) => \sum_reg_n_132_[17]\,
      PCOUT(20) => \sum_reg_n_133_[17]\,
      PCOUT(19) => \sum_reg_n_134_[17]\,
      PCOUT(18) => \sum_reg_n_135_[17]\,
      PCOUT(17) => \sum_reg_n_136_[17]\,
      PCOUT(16) => \sum_reg_n_137_[17]\,
      PCOUT(15) => \sum_reg_n_138_[17]\,
      PCOUT(14) => \sum_reg_n_139_[17]\,
      PCOUT(13) => \sum_reg_n_140_[17]\,
      PCOUT(12) => \sum_reg_n_141_[17]\,
      PCOUT(11) => \sum_reg_n_142_[17]\,
      PCOUT(10) => \sum_reg_n_143_[17]\,
      PCOUT(9) => \sum_reg_n_144_[17]\,
      PCOUT(8) => \sum_reg_n_145_[17]\,
      PCOUT(7) => \sum_reg_n_146_[17]\,
      PCOUT(6) => \sum_reg_n_147_[17]\,
      PCOUT(5) => \sum_reg_n_148_[17]\,
      PCOUT(4) => \sum_reg_n_149_[17]\,
      PCOUT(3) => \sum_reg_n_150_[17]\,
      PCOUT(2) => \sum_reg_n_151_[17]\,
      PCOUT(1) => \sum_reg_n_152_[17]\,
      PCOUT(0) => \sum_reg_n_153_[17]\,
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => \^rstm\,
      RSTP => \^rstm\,
      UNDERFLOW => \NLW_sum_reg[17]_UNDERFLOW_UNCONNECTED\
    );
\sum_reg[17]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => din_rdy,
      I1 => din_rdy_d,
      O => \sum_reg[17]_i_1_n_0\
    );
\sum_reg[18]\: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => data_in(15),
      A(28) => data_in(15),
      A(27) => data_in(15),
      A(26) => data_in(15),
      A(25) => data_in(15),
      A(24) => data_in(15),
      A(23) => data_in(15),
      A(22) => data_in(15),
      A(21) => data_in(15),
      A(20) => data_in(15),
      A(19) => data_in(15),
      A(18) => data_in(15),
      A(17) => data_in(15),
      A(16) => data_in(15),
      A(15 downto 0) => data_in(15 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => \NLW_sum_reg[18]_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"000001111111110101",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[18]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_sum_reg[18]_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_sum_reg[18]_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => \sum_reg[23]_i_1_n_0\,
      CEP => \sum_reg[23]_i_1_n_0\,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[18]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0010101",
      OVERFLOW => \NLW_sum_reg[18]_OVERFLOW_UNCONNECTED\,
      P(47 downto 32) => \NLW_sum_reg[18]_P_UNCONNECTED\(47 downto 32),
      P(31) => \sum_reg_n_74_[18]\,
      P(30) => \sum_reg_n_75_[18]\,
      P(29) => \sum_reg_n_76_[18]\,
      P(28) => \sum_reg_n_77_[18]\,
      P(27) => \sum_reg_n_78_[18]\,
      P(26) => \sum_reg_n_79_[18]\,
      P(25) => \sum_reg_n_80_[18]\,
      P(24) => \sum_reg_n_81_[18]\,
      P(23) => \sum_reg_n_82_[18]\,
      P(22) => \sum_reg_n_83_[18]\,
      P(21) => \sum_reg_n_84_[18]\,
      P(20) => \sum_reg_n_85_[18]\,
      P(19) => \sum_reg_n_86_[18]\,
      P(18) => \sum_reg_n_87_[18]\,
      P(17) => \sum_reg_n_88_[18]\,
      P(16) => \sum_reg_n_89_[18]\,
      P(15) => \sum_reg_n_90_[18]\,
      P(14) => \sum_reg_n_91_[18]\,
      P(13) => \sum_reg_n_92_[18]\,
      P(12) => \sum_reg_n_93_[18]\,
      P(11) => \sum_reg_n_94_[18]\,
      P(10) => \sum_reg_n_95_[18]\,
      P(9) => \sum_reg_n_96_[18]\,
      P(8) => \sum_reg_n_97_[18]\,
      P(7) => \sum_reg_n_98_[18]\,
      P(6) => \sum_reg_n_99_[18]\,
      P(5) => \sum_reg_n_100_[18]\,
      P(4) => \sum_reg_n_101_[18]\,
      P(3) => \sum_reg_n_102_[18]\,
      P(2) => \sum_reg_n_103_[18]\,
      P(1) => \sum_reg_n_104_[18]\,
      P(0) => \sum_reg_n_105_[18]\,
      PATTERNBDETECT => \NLW_sum_reg[18]_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_sum_reg[18]_PATTERNDETECT_UNCONNECTED\,
      PCIN(47) => \sum_reg_n_106_[19]\,
      PCIN(46) => \sum_reg_n_107_[19]\,
      PCIN(45) => \sum_reg_n_108_[19]\,
      PCIN(44) => \sum_reg_n_109_[19]\,
      PCIN(43) => \sum_reg_n_110_[19]\,
      PCIN(42) => \sum_reg_n_111_[19]\,
      PCIN(41) => \sum_reg_n_112_[19]\,
      PCIN(40) => \sum_reg_n_113_[19]\,
      PCIN(39) => \sum_reg_n_114_[19]\,
      PCIN(38) => \sum_reg_n_115_[19]\,
      PCIN(37) => \sum_reg_n_116_[19]\,
      PCIN(36) => \sum_reg_n_117_[19]\,
      PCIN(35) => \sum_reg_n_118_[19]\,
      PCIN(34) => \sum_reg_n_119_[19]\,
      PCIN(33) => \sum_reg_n_120_[19]\,
      PCIN(32) => \sum_reg_n_121_[19]\,
      PCIN(31) => \sum_reg_n_122_[19]\,
      PCIN(30) => \sum_reg_n_123_[19]\,
      PCIN(29) => \sum_reg_n_124_[19]\,
      PCIN(28) => \sum_reg_n_125_[19]\,
      PCIN(27) => \sum_reg_n_126_[19]\,
      PCIN(26) => \sum_reg_n_127_[19]\,
      PCIN(25) => \sum_reg_n_128_[19]\,
      PCIN(24) => \sum_reg_n_129_[19]\,
      PCIN(23) => \sum_reg_n_130_[19]\,
      PCIN(22) => \sum_reg_n_131_[19]\,
      PCIN(21) => \sum_reg_n_132_[19]\,
      PCIN(20) => \sum_reg_n_133_[19]\,
      PCIN(19) => \sum_reg_n_134_[19]\,
      PCIN(18) => \sum_reg_n_135_[19]\,
      PCIN(17) => \sum_reg_n_136_[19]\,
      PCIN(16) => \sum_reg_n_137_[19]\,
      PCIN(15) => \sum_reg_n_138_[19]\,
      PCIN(14) => \sum_reg_n_139_[19]\,
      PCIN(13) => \sum_reg_n_140_[19]\,
      PCIN(12) => \sum_reg_n_141_[19]\,
      PCIN(11) => \sum_reg_n_142_[19]\,
      PCIN(10) => \sum_reg_n_143_[19]\,
      PCIN(9) => \sum_reg_n_144_[19]\,
      PCIN(8) => \sum_reg_n_145_[19]\,
      PCIN(7) => \sum_reg_n_146_[19]\,
      PCIN(6) => \sum_reg_n_147_[19]\,
      PCIN(5) => \sum_reg_n_148_[19]\,
      PCIN(4) => \sum_reg_n_149_[19]\,
      PCIN(3) => \sum_reg_n_150_[19]\,
      PCIN(2) => \sum_reg_n_151_[19]\,
      PCIN(1) => \sum_reg_n_152_[19]\,
      PCIN(0) => \sum_reg_n_153_[19]\,
      PCOUT(47) => \sum_reg_n_106_[18]\,
      PCOUT(46) => \sum_reg_n_107_[18]\,
      PCOUT(45) => \sum_reg_n_108_[18]\,
      PCOUT(44) => \sum_reg_n_109_[18]\,
      PCOUT(43) => \sum_reg_n_110_[18]\,
      PCOUT(42) => \sum_reg_n_111_[18]\,
      PCOUT(41) => \sum_reg_n_112_[18]\,
      PCOUT(40) => \sum_reg_n_113_[18]\,
      PCOUT(39) => \sum_reg_n_114_[18]\,
      PCOUT(38) => \sum_reg_n_115_[18]\,
      PCOUT(37) => \sum_reg_n_116_[18]\,
      PCOUT(36) => \sum_reg_n_117_[18]\,
      PCOUT(35) => \sum_reg_n_118_[18]\,
      PCOUT(34) => \sum_reg_n_119_[18]\,
      PCOUT(33) => \sum_reg_n_120_[18]\,
      PCOUT(32) => \sum_reg_n_121_[18]\,
      PCOUT(31) => \sum_reg_n_122_[18]\,
      PCOUT(30) => \sum_reg_n_123_[18]\,
      PCOUT(29) => \sum_reg_n_124_[18]\,
      PCOUT(28) => \sum_reg_n_125_[18]\,
      PCOUT(27) => \sum_reg_n_126_[18]\,
      PCOUT(26) => \sum_reg_n_127_[18]\,
      PCOUT(25) => \sum_reg_n_128_[18]\,
      PCOUT(24) => \sum_reg_n_129_[18]\,
      PCOUT(23) => \sum_reg_n_130_[18]\,
      PCOUT(22) => \sum_reg_n_131_[18]\,
      PCOUT(21) => \sum_reg_n_132_[18]\,
      PCOUT(20) => \sum_reg_n_133_[18]\,
      PCOUT(19) => \sum_reg_n_134_[18]\,
      PCOUT(18) => \sum_reg_n_135_[18]\,
      PCOUT(17) => \sum_reg_n_136_[18]\,
      PCOUT(16) => \sum_reg_n_137_[18]\,
      PCOUT(15) => \sum_reg_n_138_[18]\,
      PCOUT(14) => \sum_reg_n_139_[18]\,
      PCOUT(13) => \sum_reg_n_140_[18]\,
      PCOUT(12) => \sum_reg_n_141_[18]\,
      PCOUT(11) => \sum_reg_n_142_[18]\,
      PCOUT(10) => \sum_reg_n_143_[18]\,
      PCOUT(9) => \sum_reg_n_144_[18]\,
      PCOUT(8) => \sum_reg_n_145_[18]\,
      PCOUT(7) => \sum_reg_n_146_[18]\,
      PCOUT(6) => \sum_reg_n_147_[18]\,
      PCOUT(5) => \sum_reg_n_148_[18]\,
      PCOUT(4) => \sum_reg_n_149_[18]\,
      PCOUT(3) => \sum_reg_n_150_[18]\,
      PCOUT(2) => \sum_reg_n_151_[18]\,
      PCOUT(1) => \sum_reg_n_152_[18]\,
      PCOUT(0) => \sum_reg_n_153_[18]\,
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => \^rstm\,
      RSTP => \^rstm\,
      UNDERFLOW => \NLW_sum_reg[18]_UNDERFLOW_UNCONNECTED\
    );
\sum_reg[19]\: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => data_in(15),
      A(28) => data_in(15),
      A(27) => data_in(15),
      A(26) => data_in(15),
      A(25) => data_in(15),
      A(24) => data_in(15),
      A(23) => data_in(15),
      A(22) => data_in(15),
      A(21) => data_in(15),
      A(20) => data_in(15),
      A(19) => data_in(15),
      A(18) => data_in(15),
      A(17) => data_in(15),
      A(16) => data_in(15),
      A(15 downto 0) => data_in(15 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => \NLW_sum_reg[19]_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"000001110010010010",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[19]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_sum_reg[19]_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_sum_reg[19]_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => \sum_reg[23]_i_1_n_0\,
      CEP => \sum_reg[23]_i_1_n_0\,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[19]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0010101",
      OVERFLOW => \NLW_sum_reg[19]_OVERFLOW_UNCONNECTED\,
      P(47 downto 32) => \NLW_sum_reg[19]_P_UNCONNECTED\(47 downto 32),
      P(31) => \sum_reg_n_74_[19]\,
      P(30) => \sum_reg_n_75_[19]\,
      P(29) => \sum_reg_n_76_[19]\,
      P(28) => \sum_reg_n_77_[19]\,
      P(27) => \sum_reg_n_78_[19]\,
      P(26) => \sum_reg_n_79_[19]\,
      P(25) => \sum_reg_n_80_[19]\,
      P(24) => \sum_reg_n_81_[19]\,
      P(23) => \sum_reg_n_82_[19]\,
      P(22) => \sum_reg_n_83_[19]\,
      P(21) => \sum_reg_n_84_[19]\,
      P(20) => \sum_reg_n_85_[19]\,
      P(19) => \sum_reg_n_86_[19]\,
      P(18) => \sum_reg_n_87_[19]\,
      P(17) => \sum_reg_n_88_[19]\,
      P(16) => \sum_reg_n_89_[19]\,
      P(15) => \sum_reg_n_90_[19]\,
      P(14) => \sum_reg_n_91_[19]\,
      P(13) => \sum_reg_n_92_[19]\,
      P(12) => \sum_reg_n_93_[19]\,
      P(11) => \sum_reg_n_94_[19]\,
      P(10) => \sum_reg_n_95_[19]\,
      P(9) => \sum_reg_n_96_[19]\,
      P(8) => \sum_reg_n_97_[19]\,
      P(7) => \sum_reg_n_98_[19]\,
      P(6) => \sum_reg_n_99_[19]\,
      P(5) => \sum_reg_n_100_[19]\,
      P(4) => \sum_reg_n_101_[19]\,
      P(3) => \sum_reg_n_102_[19]\,
      P(2) => \sum_reg_n_103_[19]\,
      P(1) => \sum_reg_n_104_[19]\,
      P(0) => \sum_reg_n_105_[19]\,
      PATTERNBDETECT => \NLW_sum_reg[19]_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_sum_reg[19]_PATTERNDETECT_UNCONNECTED\,
      PCIN(47) => \sum_reg_n_106_[20]\,
      PCIN(46) => \sum_reg_n_107_[20]\,
      PCIN(45) => \sum_reg_n_108_[20]\,
      PCIN(44) => \sum_reg_n_109_[20]\,
      PCIN(43) => \sum_reg_n_110_[20]\,
      PCIN(42) => \sum_reg_n_111_[20]\,
      PCIN(41) => \sum_reg_n_112_[20]\,
      PCIN(40) => \sum_reg_n_113_[20]\,
      PCIN(39) => \sum_reg_n_114_[20]\,
      PCIN(38) => \sum_reg_n_115_[20]\,
      PCIN(37) => \sum_reg_n_116_[20]\,
      PCIN(36) => \sum_reg_n_117_[20]\,
      PCIN(35) => \sum_reg_n_118_[20]\,
      PCIN(34) => \sum_reg_n_119_[20]\,
      PCIN(33) => \sum_reg_n_120_[20]\,
      PCIN(32) => \sum_reg_n_121_[20]\,
      PCIN(31) => \sum_reg_n_122_[20]\,
      PCIN(30) => \sum_reg_n_123_[20]\,
      PCIN(29) => \sum_reg_n_124_[20]\,
      PCIN(28) => \sum_reg_n_125_[20]\,
      PCIN(27) => \sum_reg_n_126_[20]\,
      PCIN(26) => \sum_reg_n_127_[20]\,
      PCIN(25) => \sum_reg_n_128_[20]\,
      PCIN(24) => \sum_reg_n_129_[20]\,
      PCIN(23) => \sum_reg_n_130_[20]\,
      PCIN(22) => \sum_reg_n_131_[20]\,
      PCIN(21) => \sum_reg_n_132_[20]\,
      PCIN(20) => \sum_reg_n_133_[20]\,
      PCIN(19) => \sum_reg_n_134_[20]\,
      PCIN(18) => \sum_reg_n_135_[20]\,
      PCIN(17) => \sum_reg_n_136_[20]\,
      PCIN(16) => \sum_reg_n_137_[20]\,
      PCIN(15) => \sum_reg_n_138_[20]\,
      PCIN(14) => \sum_reg_n_139_[20]\,
      PCIN(13) => \sum_reg_n_140_[20]\,
      PCIN(12) => \sum_reg_n_141_[20]\,
      PCIN(11) => \sum_reg_n_142_[20]\,
      PCIN(10) => \sum_reg_n_143_[20]\,
      PCIN(9) => \sum_reg_n_144_[20]\,
      PCIN(8) => \sum_reg_n_145_[20]\,
      PCIN(7) => \sum_reg_n_146_[20]\,
      PCIN(6) => \sum_reg_n_147_[20]\,
      PCIN(5) => \sum_reg_n_148_[20]\,
      PCIN(4) => \sum_reg_n_149_[20]\,
      PCIN(3) => \sum_reg_n_150_[20]\,
      PCIN(2) => \sum_reg_n_151_[20]\,
      PCIN(1) => \sum_reg_n_152_[20]\,
      PCIN(0) => \sum_reg_n_153_[20]\,
      PCOUT(47) => \sum_reg_n_106_[19]\,
      PCOUT(46) => \sum_reg_n_107_[19]\,
      PCOUT(45) => \sum_reg_n_108_[19]\,
      PCOUT(44) => \sum_reg_n_109_[19]\,
      PCOUT(43) => \sum_reg_n_110_[19]\,
      PCOUT(42) => \sum_reg_n_111_[19]\,
      PCOUT(41) => \sum_reg_n_112_[19]\,
      PCOUT(40) => \sum_reg_n_113_[19]\,
      PCOUT(39) => \sum_reg_n_114_[19]\,
      PCOUT(38) => \sum_reg_n_115_[19]\,
      PCOUT(37) => \sum_reg_n_116_[19]\,
      PCOUT(36) => \sum_reg_n_117_[19]\,
      PCOUT(35) => \sum_reg_n_118_[19]\,
      PCOUT(34) => \sum_reg_n_119_[19]\,
      PCOUT(33) => \sum_reg_n_120_[19]\,
      PCOUT(32) => \sum_reg_n_121_[19]\,
      PCOUT(31) => \sum_reg_n_122_[19]\,
      PCOUT(30) => \sum_reg_n_123_[19]\,
      PCOUT(29) => \sum_reg_n_124_[19]\,
      PCOUT(28) => \sum_reg_n_125_[19]\,
      PCOUT(27) => \sum_reg_n_126_[19]\,
      PCOUT(26) => \sum_reg_n_127_[19]\,
      PCOUT(25) => \sum_reg_n_128_[19]\,
      PCOUT(24) => \sum_reg_n_129_[19]\,
      PCOUT(23) => \sum_reg_n_130_[19]\,
      PCOUT(22) => \sum_reg_n_131_[19]\,
      PCOUT(21) => \sum_reg_n_132_[19]\,
      PCOUT(20) => \sum_reg_n_133_[19]\,
      PCOUT(19) => \sum_reg_n_134_[19]\,
      PCOUT(18) => \sum_reg_n_135_[19]\,
      PCOUT(17) => \sum_reg_n_136_[19]\,
      PCOUT(16) => \sum_reg_n_137_[19]\,
      PCOUT(15) => \sum_reg_n_138_[19]\,
      PCOUT(14) => \sum_reg_n_139_[19]\,
      PCOUT(13) => \sum_reg_n_140_[19]\,
      PCOUT(12) => \sum_reg_n_141_[19]\,
      PCOUT(11) => \sum_reg_n_142_[19]\,
      PCOUT(10) => \sum_reg_n_143_[19]\,
      PCOUT(9) => \sum_reg_n_144_[19]\,
      PCOUT(8) => \sum_reg_n_145_[19]\,
      PCOUT(7) => \sum_reg_n_146_[19]\,
      PCOUT(6) => \sum_reg_n_147_[19]\,
      PCOUT(5) => \sum_reg_n_148_[19]\,
      PCOUT(4) => \sum_reg_n_149_[19]\,
      PCOUT(3) => \sum_reg_n_150_[19]\,
      PCOUT(2) => \sum_reg_n_151_[19]\,
      PCOUT(1) => \sum_reg_n_152_[19]\,
      PCOUT(0) => \sum_reg_n_153_[19]\,
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => \^rstm\,
      RSTP => \^rstm\,
      UNDERFLOW => \NLW_sum_reg[19]_UNDERFLOW_UNCONNECTED\
    );
\sum_reg[1]\: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => data_in(15),
      A(28) => data_in(15),
      A(27) => data_in(15),
      A(26) => data_in(15),
      A(25) => data_in(15),
      A(24) => data_in(15),
      A(23) => data_in(15),
      A(22) => data_in(15),
      A(21) => data_in(15),
      A(20) => data_in(15),
      A(19) => data_in(15),
      A(18) => data_in(15),
      A(17) => data_in(15),
      A(16) => data_in(15),
      A(15 downto 0) => data_in(15 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => \NLW_sum_reg[1]_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"000000000000100110",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[1]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47) => \sum_reg_n_74_[3]\,
      C(46) => \sum_reg_n_74_[3]\,
      C(45) => \sum_reg_n_74_[3]\,
      C(44) => \sum_reg_n_74_[3]\,
      C(43) => \sum_reg_n_74_[3]\,
      C(42) => \sum_reg_n_74_[3]\,
      C(41) => \sum_reg_n_74_[3]\,
      C(40) => \sum_reg_n_74_[3]\,
      C(39) => \sum_reg_n_74_[3]\,
      C(38) => \sum_reg_n_74_[3]\,
      C(37) => \sum_reg_n_74_[3]\,
      C(36) => \sum_reg_n_74_[3]\,
      C(35) => \sum_reg_n_74_[3]\,
      C(34) => \sum_reg_n_74_[3]\,
      C(33) => \sum_reg_n_74_[3]\,
      C(32) => \sum_reg_n_74_[3]\,
      C(31) => \sum_reg_n_74_[3]\,
      C(30) => \sum_reg_n_75_[3]\,
      C(29) => \sum_reg_n_76_[3]\,
      C(28) => \sum_reg_n_77_[3]\,
      C(27) => \sum_reg_n_78_[3]\,
      C(26) => \sum_reg_n_79_[3]\,
      C(25) => \sum_reg_n_80_[3]\,
      C(24) => \sum_reg_n_81_[3]\,
      C(23) => \sum_reg_n_82_[3]\,
      C(22) => \sum_reg_n_83_[3]\,
      C(21) => \sum_reg_n_84_[3]\,
      C(20) => \sum_reg_n_85_[3]\,
      C(19) => \sum_reg_n_86_[3]\,
      C(18) => \sum_reg_n_87_[3]\,
      C(17) => \sum_reg_n_88_[3]\,
      C(16) => \sum_reg_n_89_[3]\,
      C(15) => \sum_reg_n_90_[3]\,
      C(14) => \sum_reg_n_91_[3]\,
      C(13) => \sum_reg_n_92_[3]\,
      C(12) => \sum_reg_n_93_[3]\,
      C(11) => \sum_reg_n_94_[3]\,
      C(10) => \sum_reg_n_95_[3]\,
      C(9) => \sum_reg_n_96_[3]\,
      C(8) => \sum_reg_n_97_[3]\,
      C(7) => \sum_reg_n_98_[3]\,
      C(6) => \sum_reg_n_99_[3]\,
      C(5) => \sum_reg_n_100_[3]\,
      C(4) => \sum_reg_n_101_[3]\,
      C(3) => \sum_reg_n_102_[3]\,
      C(2) => \sum_reg_n_103_[3]\,
      C(1) => \sum_reg_n_104_[3]\,
      C(0) => \sum_reg_n_105_[3]\,
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_sum_reg[1]_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_sum_reg[1]_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => \sum_reg[5]_i_1_n_0\,
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => \sum_reg[5]_i_1_n_0\,
      CEP => \sum_reg[5]_i_1_n_0\,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[1]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0110101",
      OVERFLOW => \NLW_sum_reg[1]_OVERFLOW_UNCONNECTED\,
      P(47 downto 0) => \NLW_sum_reg[1]_P_UNCONNECTED\(47 downto 0),
      PATTERNBDETECT => \NLW_sum_reg[1]_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_sum_reg[1]_PATTERNDETECT_UNCONNECTED\,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47) => \sum_reg_n_106_[1]\,
      PCOUT(46) => \sum_reg_n_107_[1]\,
      PCOUT(45) => \sum_reg_n_108_[1]\,
      PCOUT(44) => \sum_reg_n_109_[1]\,
      PCOUT(43) => \sum_reg_n_110_[1]\,
      PCOUT(42) => \sum_reg_n_111_[1]\,
      PCOUT(41) => \sum_reg_n_112_[1]\,
      PCOUT(40) => \sum_reg_n_113_[1]\,
      PCOUT(39) => \sum_reg_n_114_[1]\,
      PCOUT(38) => \sum_reg_n_115_[1]\,
      PCOUT(37) => \sum_reg_n_116_[1]\,
      PCOUT(36) => \sum_reg_n_117_[1]\,
      PCOUT(35) => \sum_reg_n_118_[1]\,
      PCOUT(34) => \sum_reg_n_119_[1]\,
      PCOUT(33) => \sum_reg_n_120_[1]\,
      PCOUT(32) => \sum_reg_n_121_[1]\,
      PCOUT(31) => \sum_reg_n_122_[1]\,
      PCOUT(30) => \sum_reg_n_123_[1]\,
      PCOUT(29) => \sum_reg_n_124_[1]\,
      PCOUT(28) => \sum_reg_n_125_[1]\,
      PCOUT(27) => \sum_reg_n_126_[1]\,
      PCOUT(26) => \sum_reg_n_127_[1]\,
      PCOUT(25) => \sum_reg_n_128_[1]\,
      PCOUT(24) => \sum_reg_n_129_[1]\,
      PCOUT(23) => \sum_reg_n_130_[1]\,
      PCOUT(22) => \sum_reg_n_131_[1]\,
      PCOUT(21) => \sum_reg_n_132_[1]\,
      PCOUT(20) => \sum_reg_n_133_[1]\,
      PCOUT(19) => \sum_reg_n_134_[1]\,
      PCOUT(18) => \sum_reg_n_135_[1]\,
      PCOUT(17) => \sum_reg_n_136_[1]\,
      PCOUT(16) => \sum_reg_n_137_[1]\,
      PCOUT(15) => \sum_reg_n_138_[1]\,
      PCOUT(14) => \sum_reg_n_139_[1]\,
      PCOUT(13) => \sum_reg_n_140_[1]\,
      PCOUT(12) => \sum_reg_n_141_[1]\,
      PCOUT(11) => \sum_reg_n_142_[1]\,
      PCOUT(10) => \sum_reg_n_143_[1]\,
      PCOUT(9) => \sum_reg_n_144_[1]\,
      PCOUT(8) => \sum_reg_n_145_[1]\,
      PCOUT(7) => \sum_reg_n_146_[1]\,
      PCOUT(6) => \sum_reg_n_147_[1]\,
      PCOUT(5) => \sum_reg_n_148_[1]\,
      PCOUT(4) => \sum_reg_n_149_[1]\,
      PCOUT(3) => \sum_reg_n_150_[1]\,
      PCOUT(2) => \sum_reg_n_151_[1]\,
      PCOUT(1) => \sum_reg_n_152_[1]\,
      PCOUT(0) => \sum_reg_n_153_[1]\,
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => \^rstm\,
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => \^rstm\,
      RSTP => \^rstm\,
      UNDERFLOW => \NLW_sum_reg[1]_UNDERFLOW_UNCONNECTED\
    );
\sum_reg[20]\: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => data_in(15),
      A(28) => data_in(15),
      A(27) => data_in(15),
      A(26) => data_in(15),
      A(25) => data_in(15),
      A(24) => data_in(15),
      A(23) => data_in(15),
      A(22) => data_in(15),
      A(21) => data_in(15),
      A(20) => data_in(15),
      A(19) => data_in(15),
      A(18) => data_in(15),
      A(17) => data_in(15),
      A(16) => data_in(15),
      A(15 downto 0) => data_in(15 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => \NLW_sum_reg[20]_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"000001001111000111",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[20]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_sum_reg[20]_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_sum_reg[20]_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => \sum_reg[23]_i_1_n_0\,
      CEP => \sum_reg[23]_i_1_n_0\,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[20]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0010101",
      OVERFLOW => \NLW_sum_reg[20]_OVERFLOW_UNCONNECTED\,
      P(47 downto 32) => \NLW_sum_reg[20]_P_UNCONNECTED\(47 downto 32),
      P(31) => \sum_reg_n_74_[20]\,
      P(30) => \sum_reg_n_75_[20]\,
      P(29) => \sum_reg_n_76_[20]\,
      P(28) => \sum_reg_n_77_[20]\,
      P(27) => \sum_reg_n_78_[20]\,
      P(26) => \sum_reg_n_79_[20]\,
      P(25) => \sum_reg_n_80_[20]\,
      P(24) => \sum_reg_n_81_[20]\,
      P(23) => \sum_reg_n_82_[20]\,
      P(22) => \sum_reg_n_83_[20]\,
      P(21) => \sum_reg_n_84_[20]\,
      P(20) => \sum_reg_n_85_[20]\,
      P(19) => \sum_reg_n_86_[20]\,
      P(18) => \sum_reg_n_87_[20]\,
      P(17) => \sum_reg_n_88_[20]\,
      P(16) => \sum_reg_n_89_[20]\,
      P(15) => \sum_reg_n_90_[20]\,
      P(14) => \sum_reg_n_91_[20]\,
      P(13) => \sum_reg_n_92_[20]\,
      P(12) => \sum_reg_n_93_[20]\,
      P(11) => \sum_reg_n_94_[20]\,
      P(10) => \sum_reg_n_95_[20]\,
      P(9) => \sum_reg_n_96_[20]\,
      P(8) => \sum_reg_n_97_[20]\,
      P(7) => \sum_reg_n_98_[20]\,
      P(6) => \sum_reg_n_99_[20]\,
      P(5) => \sum_reg_n_100_[20]\,
      P(4) => \sum_reg_n_101_[20]\,
      P(3) => \sum_reg_n_102_[20]\,
      P(2) => \sum_reg_n_103_[20]\,
      P(1) => \sum_reg_n_104_[20]\,
      P(0) => \sum_reg_n_105_[20]\,
      PATTERNBDETECT => \NLW_sum_reg[20]_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_sum_reg[20]_PATTERNDETECT_UNCONNECTED\,
      PCIN(47) => \sum_reg_n_106_[21]\,
      PCIN(46) => \sum_reg_n_107_[21]\,
      PCIN(45) => \sum_reg_n_108_[21]\,
      PCIN(44) => \sum_reg_n_109_[21]\,
      PCIN(43) => \sum_reg_n_110_[21]\,
      PCIN(42) => \sum_reg_n_111_[21]\,
      PCIN(41) => \sum_reg_n_112_[21]\,
      PCIN(40) => \sum_reg_n_113_[21]\,
      PCIN(39) => \sum_reg_n_114_[21]\,
      PCIN(38) => \sum_reg_n_115_[21]\,
      PCIN(37) => \sum_reg_n_116_[21]\,
      PCIN(36) => \sum_reg_n_117_[21]\,
      PCIN(35) => \sum_reg_n_118_[21]\,
      PCIN(34) => \sum_reg_n_119_[21]\,
      PCIN(33) => \sum_reg_n_120_[21]\,
      PCIN(32) => \sum_reg_n_121_[21]\,
      PCIN(31) => \sum_reg_n_122_[21]\,
      PCIN(30) => \sum_reg_n_123_[21]\,
      PCIN(29) => \sum_reg_n_124_[21]\,
      PCIN(28) => \sum_reg_n_125_[21]\,
      PCIN(27) => \sum_reg_n_126_[21]\,
      PCIN(26) => \sum_reg_n_127_[21]\,
      PCIN(25) => \sum_reg_n_128_[21]\,
      PCIN(24) => \sum_reg_n_129_[21]\,
      PCIN(23) => \sum_reg_n_130_[21]\,
      PCIN(22) => \sum_reg_n_131_[21]\,
      PCIN(21) => \sum_reg_n_132_[21]\,
      PCIN(20) => \sum_reg_n_133_[21]\,
      PCIN(19) => \sum_reg_n_134_[21]\,
      PCIN(18) => \sum_reg_n_135_[21]\,
      PCIN(17) => \sum_reg_n_136_[21]\,
      PCIN(16) => \sum_reg_n_137_[21]\,
      PCIN(15) => \sum_reg_n_138_[21]\,
      PCIN(14) => \sum_reg_n_139_[21]\,
      PCIN(13) => \sum_reg_n_140_[21]\,
      PCIN(12) => \sum_reg_n_141_[21]\,
      PCIN(11) => \sum_reg_n_142_[21]\,
      PCIN(10) => \sum_reg_n_143_[21]\,
      PCIN(9) => \sum_reg_n_144_[21]\,
      PCIN(8) => \sum_reg_n_145_[21]\,
      PCIN(7) => \sum_reg_n_146_[21]\,
      PCIN(6) => \sum_reg_n_147_[21]\,
      PCIN(5) => \sum_reg_n_148_[21]\,
      PCIN(4) => \sum_reg_n_149_[21]\,
      PCIN(3) => \sum_reg_n_150_[21]\,
      PCIN(2) => \sum_reg_n_151_[21]\,
      PCIN(1) => \sum_reg_n_152_[21]\,
      PCIN(0) => \sum_reg_n_153_[21]\,
      PCOUT(47) => \sum_reg_n_106_[20]\,
      PCOUT(46) => \sum_reg_n_107_[20]\,
      PCOUT(45) => \sum_reg_n_108_[20]\,
      PCOUT(44) => \sum_reg_n_109_[20]\,
      PCOUT(43) => \sum_reg_n_110_[20]\,
      PCOUT(42) => \sum_reg_n_111_[20]\,
      PCOUT(41) => \sum_reg_n_112_[20]\,
      PCOUT(40) => \sum_reg_n_113_[20]\,
      PCOUT(39) => \sum_reg_n_114_[20]\,
      PCOUT(38) => \sum_reg_n_115_[20]\,
      PCOUT(37) => \sum_reg_n_116_[20]\,
      PCOUT(36) => \sum_reg_n_117_[20]\,
      PCOUT(35) => \sum_reg_n_118_[20]\,
      PCOUT(34) => \sum_reg_n_119_[20]\,
      PCOUT(33) => \sum_reg_n_120_[20]\,
      PCOUT(32) => \sum_reg_n_121_[20]\,
      PCOUT(31) => \sum_reg_n_122_[20]\,
      PCOUT(30) => \sum_reg_n_123_[20]\,
      PCOUT(29) => \sum_reg_n_124_[20]\,
      PCOUT(28) => \sum_reg_n_125_[20]\,
      PCOUT(27) => \sum_reg_n_126_[20]\,
      PCOUT(26) => \sum_reg_n_127_[20]\,
      PCOUT(25) => \sum_reg_n_128_[20]\,
      PCOUT(24) => \sum_reg_n_129_[20]\,
      PCOUT(23) => \sum_reg_n_130_[20]\,
      PCOUT(22) => \sum_reg_n_131_[20]\,
      PCOUT(21) => \sum_reg_n_132_[20]\,
      PCOUT(20) => \sum_reg_n_133_[20]\,
      PCOUT(19) => \sum_reg_n_134_[20]\,
      PCOUT(18) => \sum_reg_n_135_[20]\,
      PCOUT(17) => \sum_reg_n_136_[20]\,
      PCOUT(16) => \sum_reg_n_137_[20]\,
      PCOUT(15) => \sum_reg_n_138_[20]\,
      PCOUT(14) => \sum_reg_n_139_[20]\,
      PCOUT(13) => \sum_reg_n_140_[20]\,
      PCOUT(12) => \sum_reg_n_141_[20]\,
      PCOUT(11) => \sum_reg_n_142_[20]\,
      PCOUT(10) => \sum_reg_n_143_[20]\,
      PCOUT(9) => \sum_reg_n_144_[20]\,
      PCOUT(8) => \sum_reg_n_145_[20]\,
      PCOUT(7) => \sum_reg_n_146_[20]\,
      PCOUT(6) => \sum_reg_n_147_[20]\,
      PCOUT(5) => \sum_reg_n_148_[20]\,
      PCOUT(4) => \sum_reg_n_149_[20]\,
      PCOUT(3) => \sum_reg_n_150_[20]\,
      PCOUT(2) => \sum_reg_n_151_[20]\,
      PCOUT(1) => \sum_reg_n_152_[20]\,
      PCOUT(0) => \sum_reg_n_153_[20]\,
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => \^rstm\,
      RSTP => \^rstm\,
      UNDERFLOW => \NLW_sum_reg[20]_UNDERFLOW_UNCONNECTED\
    );
\sum_reg[21]\: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => data_in(15),
      A(28) => data_in(15),
      A(27) => data_in(15),
      A(26) => data_in(15),
      A(25) => data_in(15),
      A(24) => data_in(15),
      A(23) => data_in(15),
      A(22) => data_in(15),
      A(21) => data_in(15),
      A(20) => data_in(15),
      A(19) => data_in(15),
      A(18) => data_in(15),
      A(17) => data_in(15),
      A(16) => data_in(15),
      A(15 downto 0) => data_in(15 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => \NLW_sum_reg[21]_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"000000100100000000",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[21]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47) => \sum_reg_n_74_[23]\,
      C(46) => \sum_reg_n_74_[23]\,
      C(45) => \sum_reg_n_74_[23]\,
      C(44) => \sum_reg_n_74_[23]\,
      C(43) => \sum_reg_n_74_[23]\,
      C(42) => \sum_reg_n_74_[23]\,
      C(41) => \sum_reg_n_74_[23]\,
      C(40) => \sum_reg_n_74_[23]\,
      C(39) => \sum_reg_n_74_[23]\,
      C(38) => \sum_reg_n_74_[23]\,
      C(37) => \sum_reg_n_74_[23]\,
      C(36) => \sum_reg_n_74_[23]\,
      C(35) => \sum_reg_n_74_[23]\,
      C(34) => \sum_reg_n_74_[23]\,
      C(33) => \sum_reg_n_74_[23]\,
      C(32) => \sum_reg_n_74_[23]\,
      C(31) => \sum_reg_n_74_[23]\,
      C(30) => \sum_reg_n_75_[23]\,
      C(29) => \sum_reg_n_76_[23]\,
      C(28) => \sum_reg_n_77_[23]\,
      C(27) => \sum_reg_n_78_[23]\,
      C(26) => \sum_reg_n_79_[23]\,
      C(25) => \sum_reg_n_80_[23]\,
      C(24) => \sum_reg_n_81_[23]\,
      C(23) => \sum_reg_n_82_[23]\,
      C(22) => \sum_reg_n_83_[23]\,
      C(21) => \sum_reg_n_84_[23]\,
      C(20) => \sum_reg_n_85_[23]\,
      C(19) => \sum_reg_n_86_[23]\,
      C(18) => \sum_reg_n_87_[23]\,
      C(17) => \sum_reg_n_88_[23]\,
      C(16) => \sum_reg_n_89_[23]\,
      C(15) => \sum_reg_n_90_[23]\,
      C(14) => \sum_reg_n_91_[23]\,
      C(13) => \sum_reg_n_92_[23]\,
      C(12) => \sum_reg_n_93_[23]\,
      C(11) => \sum_reg_n_94_[23]\,
      C(10) => \sum_reg_n_95_[23]\,
      C(9) => \sum_reg_n_96_[23]\,
      C(8) => \sum_reg_n_97_[23]\,
      C(7) => \sum_reg_n_98_[23]\,
      C(6) => \sum_reg_n_99_[23]\,
      C(5) => \sum_reg_n_100_[23]\,
      C(4) => \sum_reg_n_101_[23]\,
      C(3) => \sum_reg_n_102_[23]\,
      C(2) => \sum_reg_n_103_[23]\,
      C(1) => \sum_reg_n_104_[23]\,
      C(0) => \sum_reg_n_105_[23]\,
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_sum_reg[21]_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_sum_reg[21]_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => \sum_reg[23]_i_1_n_0\,
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => \sum_reg[23]_i_1_n_0\,
      CEP => \sum_reg[23]_i_1_n_0\,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[21]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0110101",
      OVERFLOW => \NLW_sum_reg[21]_OVERFLOW_UNCONNECTED\,
      P(47 downto 0) => \NLW_sum_reg[21]_P_UNCONNECTED\(47 downto 0),
      PATTERNBDETECT => \NLW_sum_reg[21]_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_sum_reg[21]_PATTERNDETECT_UNCONNECTED\,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47) => \sum_reg_n_106_[21]\,
      PCOUT(46) => \sum_reg_n_107_[21]\,
      PCOUT(45) => \sum_reg_n_108_[21]\,
      PCOUT(44) => \sum_reg_n_109_[21]\,
      PCOUT(43) => \sum_reg_n_110_[21]\,
      PCOUT(42) => \sum_reg_n_111_[21]\,
      PCOUT(41) => \sum_reg_n_112_[21]\,
      PCOUT(40) => \sum_reg_n_113_[21]\,
      PCOUT(39) => \sum_reg_n_114_[21]\,
      PCOUT(38) => \sum_reg_n_115_[21]\,
      PCOUT(37) => \sum_reg_n_116_[21]\,
      PCOUT(36) => \sum_reg_n_117_[21]\,
      PCOUT(35) => \sum_reg_n_118_[21]\,
      PCOUT(34) => \sum_reg_n_119_[21]\,
      PCOUT(33) => \sum_reg_n_120_[21]\,
      PCOUT(32) => \sum_reg_n_121_[21]\,
      PCOUT(31) => \sum_reg_n_122_[21]\,
      PCOUT(30) => \sum_reg_n_123_[21]\,
      PCOUT(29) => \sum_reg_n_124_[21]\,
      PCOUT(28) => \sum_reg_n_125_[21]\,
      PCOUT(27) => \sum_reg_n_126_[21]\,
      PCOUT(26) => \sum_reg_n_127_[21]\,
      PCOUT(25) => \sum_reg_n_128_[21]\,
      PCOUT(24) => \sum_reg_n_129_[21]\,
      PCOUT(23) => \sum_reg_n_130_[21]\,
      PCOUT(22) => \sum_reg_n_131_[21]\,
      PCOUT(21) => \sum_reg_n_132_[21]\,
      PCOUT(20) => \sum_reg_n_133_[21]\,
      PCOUT(19) => \sum_reg_n_134_[21]\,
      PCOUT(18) => \sum_reg_n_135_[21]\,
      PCOUT(17) => \sum_reg_n_136_[21]\,
      PCOUT(16) => \sum_reg_n_137_[21]\,
      PCOUT(15) => \sum_reg_n_138_[21]\,
      PCOUT(14) => \sum_reg_n_139_[21]\,
      PCOUT(13) => \sum_reg_n_140_[21]\,
      PCOUT(12) => \sum_reg_n_141_[21]\,
      PCOUT(11) => \sum_reg_n_142_[21]\,
      PCOUT(10) => \sum_reg_n_143_[21]\,
      PCOUT(9) => \sum_reg_n_144_[21]\,
      PCOUT(8) => \sum_reg_n_145_[21]\,
      PCOUT(7) => \sum_reg_n_146_[21]\,
      PCOUT(6) => \sum_reg_n_147_[21]\,
      PCOUT(5) => \sum_reg_n_148_[21]\,
      PCOUT(4) => \sum_reg_n_149_[21]\,
      PCOUT(3) => \sum_reg_n_150_[21]\,
      PCOUT(2) => \sum_reg_n_151_[21]\,
      PCOUT(1) => \sum_reg_n_152_[21]\,
      PCOUT(0) => \sum_reg_n_153_[21]\,
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => \^rstm\,
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => \^rstm\,
      RSTP => \^rstm\,
      UNDERFLOW => \NLW_sum_reg[21]_UNDERFLOW_UNCONNECTED\
    );
\sum_reg[23]\: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => data_in(15),
      A(28) => data_in(15),
      A(27) => data_in(15),
      A(26) => data_in(15),
      A(25) => data_in(15),
      A(24) => data_in(15),
      A(23) => data_in(15),
      A(22) => data_in(15),
      A(21) => data_in(15),
      A(20) => data_in(15),
      A(19) => data_in(15),
      A(18) => data_in(15),
      A(17) => data_in(15),
      A(16) => data_in(15),
      A(15 downto 0) => data_in(15 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => \NLW_sum_reg[23]_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"111111101100110001",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[23]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_sum_reg[23]_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_sum_reg[23]_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => \sum_reg[23]_i_1_n_0\,
      CEP => \sum_reg[28]_i_1_n_0\,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[23]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0010101",
      OVERFLOW => \NLW_sum_reg[23]_OVERFLOW_UNCONNECTED\,
      P(47 downto 32) => \NLW_sum_reg[23]_P_UNCONNECTED\(47 downto 32),
      P(31) => \sum_reg_n_74_[23]\,
      P(30) => \sum_reg_n_75_[23]\,
      P(29) => \sum_reg_n_76_[23]\,
      P(28) => \sum_reg_n_77_[23]\,
      P(27) => \sum_reg_n_78_[23]\,
      P(26) => \sum_reg_n_79_[23]\,
      P(25) => \sum_reg_n_80_[23]\,
      P(24) => \sum_reg_n_81_[23]\,
      P(23) => \sum_reg_n_82_[23]\,
      P(22) => \sum_reg_n_83_[23]\,
      P(21) => \sum_reg_n_84_[23]\,
      P(20) => \sum_reg_n_85_[23]\,
      P(19) => \sum_reg_n_86_[23]\,
      P(18) => \sum_reg_n_87_[23]\,
      P(17) => \sum_reg_n_88_[23]\,
      P(16) => \sum_reg_n_89_[23]\,
      P(15) => \sum_reg_n_90_[23]\,
      P(14) => \sum_reg_n_91_[23]\,
      P(13) => \sum_reg_n_92_[23]\,
      P(12) => \sum_reg_n_93_[23]\,
      P(11) => \sum_reg_n_94_[23]\,
      P(10) => \sum_reg_n_95_[23]\,
      P(9) => \sum_reg_n_96_[23]\,
      P(8) => \sum_reg_n_97_[23]\,
      P(7) => \sum_reg_n_98_[23]\,
      P(6) => \sum_reg_n_99_[23]\,
      P(5) => \sum_reg_n_100_[23]\,
      P(4) => \sum_reg_n_101_[23]\,
      P(3) => \sum_reg_n_102_[23]\,
      P(2) => \sum_reg_n_103_[23]\,
      P(1) => \sum_reg_n_104_[23]\,
      P(0) => \sum_reg_n_105_[23]\,
      PATTERNBDETECT => \NLW_sum_reg[23]_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_sum_reg[23]_PATTERNDETECT_UNCONNECTED\,
      PCIN(47) => \sum_reg_n_106_[24]\,
      PCIN(46) => \sum_reg_n_107_[24]\,
      PCIN(45) => \sum_reg_n_108_[24]\,
      PCIN(44) => \sum_reg_n_109_[24]\,
      PCIN(43) => \sum_reg_n_110_[24]\,
      PCIN(42) => \sum_reg_n_111_[24]\,
      PCIN(41) => \sum_reg_n_112_[24]\,
      PCIN(40) => \sum_reg_n_113_[24]\,
      PCIN(39) => \sum_reg_n_114_[24]\,
      PCIN(38) => \sum_reg_n_115_[24]\,
      PCIN(37) => \sum_reg_n_116_[24]\,
      PCIN(36) => \sum_reg_n_117_[24]\,
      PCIN(35) => \sum_reg_n_118_[24]\,
      PCIN(34) => \sum_reg_n_119_[24]\,
      PCIN(33) => \sum_reg_n_120_[24]\,
      PCIN(32) => \sum_reg_n_121_[24]\,
      PCIN(31) => \sum_reg_n_122_[24]\,
      PCIN(30) => \sum_reg_n_123_[24]\,
      PCIN(29) => \sum_reg_n_124_[24]\,
      PCIN(28) => \sum_reg_n_125_[24]\,
      PCIN(27) => \sum_reg_n_126_[24]\,
      PCIN(26) => \sum_reg_n_127_[24]\,
      PCIN(25) => \sum_reg_n_128_[24]\,
      PCIN(24) => \sum_reg_n_129_[24]\,
      PCIN(23) => \sum_reg_n_130_[24]\,
      PCIN(22) => \sum_reg_n_131_[24]\,
      PCIN(21) => \sum_reg_n_132_[24]\,
      PCIN(20) => \sum_reg_n_133_[24]\,
      PCIN(19) => \sum_reg_n_134_[24]\,
      PCIN(18) => \sum_reg_n_135_[24]\,
      PCIN(17) => \sum_reg_n_136_[24]\,
      PCIN(16) => \sum_reg_n_137_[24]\,
      PCIN(15) => \sum_reg_n_138_[24]\,
      PCIN(14) => \sum_reg_n_139_[24]\,
      PCIN(13) => \sum_reg_n_140_[24]\,
      PCIN(12) => \sum_reg_n_141_[24]\,
      PCIN(11) => \sum_reg_n_142_[24]\,
      PCIN(10) => \sum_reg_n_143_[24]\,
      PCIN(9) => \sum_reg_n_144_[24]\,
      PCIN(8) => \sum_reg_n_145_[24]\,
      PCIN(7) => \sum_reg_n_146_[24]\,
      PCIN(6) => \sum_reg_n_147_[24]\,
      PCIN(5) => \sum_reg_n_148_[24]\,
      PCIN(4) => \sum_reg_n_149_[24]\,
      PCIN(3) => \sum_reg_n_150_[24]\,
      PCIN(2) => \sum_reg_n_151_[24]\,
      PCIN(1) => \sum_reg_n_152_[24]\,
      PCIN(0) => \sum_reg_n_153_[24]\,
      PCOUT(47 downto 0) => \NLW_sum_reg[23]_PCOUT_UNCONNECTED\(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => \^rstm\,
      RSTP => \^rstm\,
      UNDERFLOW => \NLW_sum_reg[23]_UNDERFLOW_UNCONNECTED\
    );
\sum_reg[23]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => din_rdy,
      I1 => din_rdy_d,
      O => \sum_reg[23]_i_1_n_0\
    );
\sum_reg[24]\: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => data_in(15),
      A(28) => data_in(15),
      A(27) => data_in(15),
      A(26) => data_in(15),
      A(25) => data_in(15),
      A(24) => data_in(15),
      A(23) => data_in(15),
      A(22) => data_in(15),
      A(21) => data_in(15),
      A(20) => data_in(15),
      A(19) => data_in(15),
      A(18) => data_in(15),
      A(17) => data_in(15),
      A(16) => data_in(15),
      A(15 downto 0) => data_in(15 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => \NLW_sum_reg[24]_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"111111101011000111",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[24]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_sum_reg[24]_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_sum_reg[24]_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => \sum_reg[28]_i_1_n_0\,
      CEP => \sum_reg[28]_i_1_n_0\,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[24]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0010101",
      OVERFLOW => \NLW_sum_reg[24]_OVERFLOW_UNCONNECTED\,
      P(47 downto 32) => \NLW_sum_reg[24]_P_UNCONNECTED\(47 downto 32),
      P(31) => \sum_reg_n_74_[24]\,
      P(30) => \sum_reg_n_75_[24]\,
      P(29) => \sum_reg_n_76_[24]\,
      P(28) => \sum_reg_n_77_[24]\,
      P(27) => \sum_reg_n_78_[24]\,
      P(26) => \sum_reg_n_79_[24]\,
      P(25) => \sum_reg_n_80_[24]\,
      P(24) => \sum_reg_n_81_[24]\,
      P(23) => \sum_reg_n_82_[24]\,
      P(22) => \sum_reg_n_83_[24]\,
      P(21) => \sum_reg_n_84_[24]\,
      P(20) => \sum_reg_n_85_[24]\,
      P(19) => \sum_reg_n_86_[24]\,
      P(18) => \sum_reg_n_87_[24]\,
      P(17) => \sum_reg_n_88_[24]\,
      P(16) => \sum_reg_n_89_[24]\,
      P(15) => \sum_reg_n_90_[24]\,
      P(14) => \sum_reg_n_91_[24]\,
      P(13) => \sum_reg_n_92_[24]\,
      P(12) => \sum_reg_n_93_[24]\,
      P(11) => \sum_reg_n_94_[24]\,
      P(10) => \sum_reg_n_95_[24]\,
      P(9) => \sum_reg_n_96_[24]\,
      P(8) => \sum_reg_n_97_[24]\,
      P(7) => \sum_reg_n_98_[24]\,
      P(6) => \sum_reg_n_99_[24]\,
      P(5) => \sum_reg_n_100_[24]\,
      P(4) => \sum_reg_n_101_[24]\,
      P(3) => \sum_reg_n_102_[24]\,
      P(2) => \sum_reg_n_103_[24]\,
      P(1) => \sum_reg_n_104_[24]\,
      P(0) => \sum_reg_n_105_[24]\,
      PATTERNBDETECT => \NLW_sum_reg[24]_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_sum_reg[24]_PATTERNDETECT_UNCONNECTED\,
      PCIN(47) => \sum_reg_n_106_[25]\,
      PCIN(46) => \sum_reg_n_107_[25]\,
      PCIN(45) => \sum_reg_n_108_[25]\,
      PCIN(44) => \sum_reg_n_109_[25]\,
      PCIN(43) => \sum_reg_n_110_[25]\,
      PCIN(42) => \sum_reg_n_111_[25]\,
      PCIN(41) => \sum_reg_n_112_[25]\,
      PCIN(40) => \sum_reg_n_113_[25]\,
      PCIN(39) => \sum_reg_n_114_[25]\,
      PCIN(38) => \sum_reg_n_115_[25]\,
      PCIN(37) => \sum_reg_n_116_[25]\,
      PCIN(36) => \sum_reg_n_117_[25]\,
      PCIN(35) => \sum_reg_n_118_[25]\,
      PCIN(34) => \sum_reg_n_119_[25]\,
      PCIN(33) => \sum_reg_n_120_[25]\,
      PCIN(32) => \sum_reg_n_121_[25]\,
      PCIN(31) => \sum_reg_n_122_[25]\,
      PCIN(30) => \sum_reg_n_123_[25]\,
      PCIN(29) => \sum_reg_n_124_[25]\,
      PCIN(28) => \sum_reg_n_125_[25]\,
      PCIN(27) => \sum_reg_n_126_[25]\,
      PCIN(26) => \sum_reg_n_127_[25]\,
      PCIN(25) => \sum_reg_n_128_[25]\,
      PCIN(24) => \sum_reg_n_129_[25]\,
      PCIN(23) => \sum_reg_n_130_[25]\,
      PCIN(22) => \sum_reg_n_131_[25]\,
      PCIN(21) => \sum_reg_n_132_[25]\,
      PCIN(20) => \sum_reg_n_133_[25]\,
      PCIN(19) => \sum_reg_n_134_[25]\,
      PCIN(18) => \sum_reg_n_135_[25]\,
      PCIN(17) => \sum_reg_n_136_[25]\,
      PCIN(16) => \sum_reg_n_137_[25]\,
      PCIN(15) => \sum_reg_n_138_[25]\,
      PCIN(14) => \sum_reg_n_139_[25]\,
      PCIN(13) => \sum_reg_n_140_[25]\,
      PCIN(12) => \sum_reg_n_141_[25]\,
      PCIN(11) => \sum_reg_n_142_[25]\,
      PCIN(10) => \sum_reg_n_143_[25]\,
      PCIN(9) => \sum_reg_n_144_[25]\,
      PCIN(8) => \sum_reg_n_145_[25]\,
      PCIN(7) => \sum_reg_n_146_[25]\,
      PCIN(6) => \sum_reg_n_147_[25]\,
      PCIN(5) => \sum_reg_n_148_[25]\,
      PCIN(4) => \sum_reg_n_149_[25]\,
      PCIN(3) => \sum_reg_n_150_[25]\,
      PCIN(2) => \sum_reg_n_151_[25]\,
      PCIN(1) => \sum_reg_n_152_[25]\,
      PCIN(0) => \sum_reg_n_153_[25]\,
      PCOUT(47) => \sum_reg_n_106_[24]\,
      PCOUT(46) => \sum_reg_n_107_[24]\,
      PCOUT(45) => \sum_reg_n_108_[24]\,
      PCOUT(44) => \sum_reg_n_109_[24]\,
      PCOUT(43) => \sum_reg_n_110_[24]\,
      PCOUT(42) => \sum_reg_n_111_[24]\,
      PCOUT(41) => \sum_reg_n_112_[24]\,
      PCOUT(40) => \sum_reg_n_113_[24]\,
      PCOUT(39) => \sum_reg_n_114_[24]\,
      PCOUT(38) => \sum_reg_n_115_[24]\,
      PCOUT(37) => \sum_reg_n_116_[24]\,
      PCOUT(36) => \sum_reg_n_117_[24]\,
      PCOUT(35) => \sum_reg_n_118_[24]\,
      PCOUT(34) => \sum_reg_n_119_[24]\,
      PCOUT(33) => \sum_reg_n_120_[24]\,
      PCOUT(32) => \sum_reg_n_121_[24]\,
      PCOUT(31) => \sum_reg_n_122_[24]\,
      PCOUT(30) => \sum_reg_n_123_[24]\,
      PCOUT(29) => \sum_reg_n_124_[24]\,
      PCOUT(28) => \sum_reg_n_125_[24]\,
      PCOUT(27) => \sum_reg_n_126_[24]\,
      PCOUT(26) => \sum_reg_n_127_[24]\,
      PCOUT(25) => \sum_reg_n_128_[24]\,
      PCOUT(24) => \sum_reg_n_129_[24]\,
      PCOUT(23) => \sum_reg_n_130_[24]\,
      PCOUT(22) => \sum_reg_n_131_[24]\,
      PCOUT(21) => \sum_reg_n_132_[24]\,
      PCOUT(20) => \sum_reg_n_133_[24]\,
      PCOUT(19) => \sum_reg_n_134_[24]\,
      PCOUT(18) => \sum_reg_n_135_[24]\,
      PCOUT(17) => \sum_reg_n_136_[24]\,
      PCOUT(16) => \sum_reg_n_137_[24]\,
      PCOUT(15) => \sum_reg_n_138_[24]\,
      PCOUT(14) => \sum_reg_n_139_[24]\,
      PCOUT(13) => \sum_reg_n_140_[24]\,
      PCOUT(12) => \sum_reg_n_141_[24]\,
      PCOUT(11) => \sum_reg_n_142_[24]\,
      PCOUT(10) => \sum_reg_n_143_[24]\,
      PCOUT(9) => \sum_reg_n_144_[24]\,
      PCOUT(8) => \sum_reg_n_145_[24]\,
      PCOUT(7) => \sum_reg_n_146_[24]\,
      PCOUT(6) => \sum_reg_n_147_[24]\,
      PCOUT(5) => \sum_reg_n_148_[24]\,
      PCOUT(4) => \sum_reg_n_149_[24]\,
      PCOUT(3) => \sum_reg_n_150_[24]\,
      PCOUT(2) => \sum_reg_n_151_[24]\,
      PCOUT(1) => \sum_reg_n_152_[24]\,
      PCOUT(0) => \sum_reg_n_153_[24]\,
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => \^rstm\,
      RSTP => \^rstm\,
      UNDERFLOW => \NLW_sum_reg[24]_UNDERFLOW_UNCONNECTED\
    );
\sum_reg[25]\: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => data_in(15),
      A(28) => data_in(15),
      A(27) => data_in(15),
      A(26) => data_in(15),
      A(25) => data_in(15),
      A(24) => data_in(15),
      A(23) => data_in(15),
      A(22) => data_in(15),
      A(21) => data_in(15),
      A(20) => data_in(15),
      A(19) => data_in(15),
      A(18) => data_in(15),
      A(17) => data_in(15),
      A(16) => data_in(15),
      A(15 downto 0) => data_in(15 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => \NLW_sum_reg[25]_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"111111110100100010",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[25]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47) => \sum_reg_n_74_[27]\,
      C(46) => \sum_reg_n_74_[27]\,
      C(45) => \sum_reg_n_74_[27]\,
      C(44) => \sum_reg_n_74_[27]\,
      C(43) => \sum_reg_n_74_[27]\,
      C(42) => \sum_reg_n_74_[27]\,
      C(41) => \sum_reg_n_74_[27]\,
      C(40) => \sum_reg_n_74_[27]\,
      C(39) => \sum_reg_n_74_[27]\,
      C(38) => \sum_reg_n_74_[27]\,
      C(37) => \sum_reg_n_74_[27]\,
      C(36) => \sum_reg_n_74_[27]\,
      C(35) => \sum_reg_n_74_[27]\,
      C(34) => \sum_reg_n_74_[27]\,
      C(33) => \sum_reg_n_74_[27]\,
      C(32) => \sum_reg_n_74_[27]\,
      C(31) => \sum_reg_n_74_[27]\,
      C(30) => \sum_reg_n_75_[27]\,
      C(29) => \sum_reg_n_76_[27]\,
      C(28) => \sum_reg_n_77_[27]\,
      C(27) => \sum_reg_n_78_[27]\,
      C(26) => \sum_reg_n_79_[27]\,
      C(25) => \sum_reg_n_80_[27]\,
      C(24) => \sum_reg_n_81_[27]\,
      C(23) => \sum_reg_n_82_[27]\,
      C(22) => \sum_reg_n_83_[27]\,
      C(21) => \sum_reg_n_84_[27]\,
      C(20) => \sum_reg_n_85_[27]\,
      C(19) => \sum_reg_n_86_[27]\,
      C(18) => \sum_reg_n_87_[27]\,
      C(17) => \sum_reg_n_88_[27]\,
      C(16) => \sum_reg_n_89_[27]\,
      C(15) => \sum_reg_n_90_[27]\,
      C(14) => \sum_reg_n_91_[27]\,
      C(13) => \sum_reg_n_92_[27]\,
      C(12) => \sum_reg_n_93_[27]\,
      C(11) => \sum_reg_n_94_[27]\,
      C(10) => \sum_reg_n_95_[27]\,
      C(9) => \sum_reg_n_96_[27]\,
      C(8) => \sum_reg_n_97_[27]\,
      C(7) => \sum_reg_n_98_[27]\,
      C(6) => \sum_reg_n_99_[27]\,
      C(5) => \sum_reg_n_100_[27]\,
      C(4) => \sum_reg_n_101_[27]\,
      C(3) => \sum_reg_n_102_[27]\,
      C(2) => \sum_reg_n_103_[27]\,
      C(1) => \sum_reg_n_104_[27]\,
      C(0) => \sum_reg_n_105_[27]\,
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_sum_reg[25]_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_sum_reg[25]_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => \sum_reg[28]_i_1_n_0\,
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => \sum_reg[28]_i_1_n_0\,
      CEP => \sum_reg[28]_i_1_n_0\,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[25]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0110101",
      OVERFLOW => \NLW_sum_reg[25]_OVERFLOW_UNCONNECTED\,
      P(47 downto 0) => \NLW_sum_reg[25]_P_UNCONNECTED\(47 downto 0),
      PATTERNBDETECT => \NLW_sum_reg[25]_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_sum_reg[25]_PATTERNDETECT_UNCONNECTED\,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47) => \sum_reg_n_106_[25]\,
      PCOUT(46) => \sum_reg_n_107_[25]\,
      PCOUT(45) => \sum_reg_n_108_[25]\,
      PCOUT(44) => \sum_reg_n_109_[25]\,
      PCOUT(43) => \sum_reg_n_110_[25]\,
      PCOUT(42) => \sum_reg_n_111_[25]\,
      PCOUT(41) => \sum_reg_n_112_[25]\,
      PCOUT(40) => \sum_reg_n_113_[25]\,
      PCOUT(39) => \sum_reg_n_114_[25]\,
      PCOUT(38) => \sum_reg_n_115_[25]\,
      PCOUT(37) => \sum_reg_n_116_[25]\,
      PCOUT(36) => \sum_reg_n_117_[25]\,
      PCOUT(35) => \sum_reg_n_118_[25]\,
      PCOUT(34) => \sum_reg_n_119_[25]\,
      PCOUT(33) => \sum_reg_n_120_[25]\,
      PCOUT(32) => \sum_reg_n_121_[25]\,
      PCOUT(31) => \sum_reg_n_122_[25]\,
      PCOUT(30) => \sum_reg_n_123_[25]\,
      PCOUT(29) => \sum_reg_n_124_[25]\,
      PCOUT(28) => \sum_reg_n_125_[25]\,
      PCOUT(27) => \sum_reg_n_126_[25]\,
      PCOUT(26) => \sum_reg_n_127_[25]\,
      PCOUT(25) => \sum_reg_n_128_[25]\,
      PCOUT(24) => \sum_reg_n_129_[25]\,
      PCOUT(23) => \sum_reg_n_130_[25]\,
      PCOUT(22) => \sum_reg_n_131_[25]\,
      PCOUT(21) => \sum_reg_n_132_[25]\,
      PCOUT(20) => \sum_reg_n_133_[25]\,
      PCOUT(19) => \sum_reg_n_134_[25]\,
      PCOUT(18) => \sum_reg_n_135_[25]\,
      PCOUT(17) => \sum_reg_n_136_[25]\,
      PCOUT(16) => \sum_reg_n_137_[25]\,
      PCOUT(15) => \sum_reg_n_138_[25]\,
      PCOUT(14) => \sum_reg_n_139_[25]\,
      PCOUT(13) => \sum_reg_n_140_[25]\,
      PCOUT(12) => \sum_reg_n_141_[25]\,
      PCOUT(11) => \sum_reg_n_142_[25]\,
      PCOUT(10) => \sum_reg_n_143_[25]\,
      PCOUT(9) => \sum_reg_n_144_[25]\,
      PCOUT(8) => \sum_reg_n_145_[25]\,
      PCOUT(7) => \sum_reg_n_146_[25]\,
      PCOUT(6) => \sum_reg_n_147_[25]\,
      PCOUT(5) => \sum_reg_n_148_[25]\,
      PCOUT(4) => \sum_reg_n_149_[25]\,
      PCOUT(3) => \sum_reg_n_150_[25]\,
      PCOUT(2) => \sum_reg_n_151_[25]\,
      PCOUT(1) => \sum_reg_n_152_[25]\,
      PCOUT(0) => \sum_reg_n_153_[25]\,
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => \^rstm\,
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => \^rstm\,
      RSTP => \^rstm\,
      UNDERFLOW => \NLW_sum_reg[25]_UNDERFLOW_UNCONNECTED\
    );
\sum_reg[27]\: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => data_in(15),
      A(28) => data_in(15),
      A(27) => data_in(15),
      A(26) => data_in(15),
      A(25) => data_in(15),
      A(24) => data_in(15),
      A(23) => data_in(15),
      A(22) => data_in(15),
      A(21) => data_in(15),
      A(20) => data_in(15),
      A(19) => data_in(15),
      A(18) => data_in(15),
      A(17) => data_in(15),
      A(16) => data_in(15),
      A(15 downto 0) => data_in(15 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => \NLW_sum_reg[27]_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"000000000110111010",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[27]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_sum_reg[27]_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_sum_reg[27]_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => \sum_reg[28]_i_1_n_0\,
      CEP => \sum_reg[28]_i_1_n_0\,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[27]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0010101",
      OVERFLOW => \NLW_sum_reg[27]_OVERFLOW_UNCONNECTED\,
      P(47 downto 32) => \NLW_sum_reg[27]_P_UNCONNECTED\(47 downto 32),
      P(31) => \sum_reg_n_74_[27]\,
      P(30) => \sum_reg_n_75_[27]\,
      P(29) => \sum_reg_n_76_[27]\,
      P(28) => \sum_reg_n_77_[27]\,
      P(27) => \sum_reg_n_78_[27]\,
      P(26) => \sum_reg_n_79_[27]\,
      P(25) => \sum_reg_n_80_[27]\,
      P(24) => \sum_reg_n_81_[27]\,
      P(23) => \sum_reg_n_82_[27]\,
      P(22) => \sum_reg_n_83_[27]\,
      P(21) => \sum_reg_n_84_[27]\,
      P(20) => \sum_reg_n_85_[27]\,
      P(19) => \sum_reg_n_86_[27]\,
      P(18) => \sum_reg_n_87_[27]\,
      P(17) => \sum_reg_n_88_[27]\,
      P(16) => \sum_reg_n_89_[27]\,
      P(15) => \sum_reg_n_90_[27]\,
      P(14) => \sum_reg_n_91_[27]\,
      P(13) => \sum_reg_n_92_[27]\,
      P(12) => \sum_reg_n_93_[27]\,
      P(11) => \sum_reg_n_94_[27]\,
      P(10) => \sum_reg_n_95_[27]\,
      P(9) => \sum_reg_n_96_[27]\,
      P(8) => \sum_reg_n_97_[27]\,
      P(7) => \sum_reg_n_98_[27]\,
      P(6) => \sum_reg_n_99_[27]\,
      P(5) => \sum_reg_n_100_[27]\,
      P(4) => \sum_reg_n_101_[27]\,
      P(3) => \sum_reg_n_102_[27]\,
      P(2) => \sum_reg_n_103_[27]\,
      P(1) => \sum_reg_n_104_[27]\,
      P(0) => \sum_reg_n_105_[27]\,
      PATTERNBDETECT => \NLW_sum_reg[27]_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_sum_reg[27]_PATTERNDETECT_UNCONNECTED\,
      PCIN(47) => \sum_reg_n_106_[28]\,
      PCIN(46) => \sum_reg_n_107_[28]\,
      PCIN(45) => \sum_reg_n_108_[28]\,
      PCIN(44) => \sum_reg_n_109_[28]\,
      PCIN(43) => \sum_reg_n_110_[28]\,
      PCIN(42) => \sum_reg_n_111_[28]\,
      PCIN(41) => \sum_reg_n_112_[28]\,
      PCIN(40) => \sum_reg_n_113_[28]\,
      PCIN(39) => \sum_reg_n_114_[28]\,
      PCIN(38) => \sum_reg_n_115_[28]\,
      PCIN(37) => \sum_reg_n_116_[28]\,
      PCIN(36) => \sum_reg_n_117_[28]\,
      PCIN(35) => \sum_reg_n_118_[28]\,
      PCIN(34) => \sum_reg_n_119_[28]\,
      PCIN(33) => \sum_reg_n_120_[28]\,
      PCIN(32) => \sum_reg_n_121_[28]\,
      PCIN(31) => \sum_reg_n_122_[28]\,
      PCIN(30) => \sum_reg_n_123_[28]\,
      PCIN(29) => \sum_reg_n_124_[28]\,
      PCIN(28) => \sum_reg_n_125_[28]\,
      PCIN(27) => \sum_reg_n_126_[28]\,
      PCIN(26) => \sum_reg_n_127_[28]\,
      PCIN(25) => \sum_reg_n_128_[28]\,
      PCIN(24) => \sum_reg_n_129_[28]\,
      PCIN(23) => \sum_reg_n_130_[28]\,
      PCIN(22) => \sum_reg_n_131_[28]\,
      PCIN(21) => \sum_reg_n_132_[28]\,
      PCIN(20) => \sum_reg_n_133_[28]\,
      PCIN(19) => \sum_reg_n_134_[28]\,
      PCIN(18) => \sum_reg_n_135_[28]\,
      PCIN(17) => \sum_reg_n_136_[28]\,
      PCIN(16) => \sum_reg_n_137_[28]\,
      PCIN(15) => \sum_reg_n_138_[28]\,
      PCIN(14) => \sum_reg_n_139_[28]\,
      PCIN(13) => \sum_reg_n_140_[28]\,
      PCIN(12) => \sum_reg_n_141_[28]\,
      PCIN(11) => \sum_reg_n_142_[28]\,
      PCIN(10) => \sum_reg_n_143_[28]\,
      PCIN(9) => \sum_reg_n_144_[28]\,
      PCIN(8) => \sum_reg_n_145_[28]\,
      PCIN(7) => \sum_reg_n_146_[28]\,
      PCIN(6) => \sum_reg_n_147_[28]\,
      PCIN(5) => \sum_reg_n_148_[28]\,
      PCIN(4) => \sum_reg_n_149_[28]\,
      PCIN(3) => \sum_reg_n_150_[28]\,
      PCIN(2) => \sum_reg_n_151_[28]\,
      PCIN(1) => \sum_reg_n_152_[28]\,
      PCIN(0) => \sum_reg_n_153_[28]\,
      PCOUT(47 downto 0) => \NLW_sum_reg[27]_PCOUT_UNCONNECTED\(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => \^rstm\,
      RSTP => \^rstm\,
      UNDERFLOW => \NLW_sum_reg[27]_UNDERFLOW_UNCONNECTED\
    );
\sum_reg[28]\: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => data_in(15),
      A(28) => data_in(15),
      A(27) => data_in(15),
      A(26) => data_in(15),
      A(25) => data_in(15),
      A(24) => data_in(15),
      A(23) => data_in(15),
      A(22) => data_in(15),
      A(21) => data_in(15),
      A(20) => data_in(15),
      A(19) => data_in(15),
      A(18) => data_in(15),
      A(17) => data_in(15),
      A(16) => data_in(15),
      A(15 downto 0) => data_in(15 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => \NLW_sum_reg[28]_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"000000000111011111",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[28]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47) => \sum_reg[28]_i_2_n_4\,
      C(46) => \sum_reg[28]_i_2_n_4\,
      C(45) => \sum_reg[28]_i_2_n_4\,
      C(44) => \sum_reg[28]_i_2_n_4\,
      C(43) => \sum_reg[28]_i_2_n_4\,
      C(42) => \sum_reg[28]_i_2_n_4\,
      C(41) => \sum_reg[28]_i_2_n_4\,
      C(40) => \sum_reg[28]_i_2_n_4\,
      C(39) => \sum_reg[28]_i_2_n_4\,
      C(38) => \sum_reg[28]_i_2_n_4\,
      C(37) => \sum_reg[28]_i_2_n_4\,
      C(36) => \sum_reg[28]_i_2_n_4\,
      C(35) => \sum_reg[28]_i_2_n_4\,
      C(34) => \sum_reg[28]_i_2_n_4\,
      C(33) => \sum_reg[28]_i_2_n_4\,
      C(32) => \sum_reg[28]_i_2_n_4\,
      C(31) => \sum_reg[28]_i_2_n_4\,
      C(30) => \sum_reg[28]_i_2_n_5\,
      C(29) => \sum_reg[28]_i_2_n_6\,
      C(28) => \sum_reg[28]_i_2_n_7\,
      C(27) => \sum_reg[28]_i_3_n_4\,
      C(26) => \sum_reg[28]_i_3_n_5\,
      C(25) => \sum_reg[28]_i_3_n_6\,
      C(24) => \sum_reg[28]_i_3_n_7\,
      C(23) => \sum_reg[28]_i_4_n_4\,
      C(22) => \sum_reg[28]_i_4_n_5\,
      C(21) => \sum_reg[28]_i_4_n_6\,
      C(20) => \sum_reg[28]_i_4_n_7\,
      C(19) => \sum_reg[28]_i_5_n_4\,
      C(18) => \sum_reg[28]_i_5_n_5\,
      C(17) => \sum_reg[28]_i_5_n_6\,
      C(16) => \sum_reg[28]_i_5_n_7\,
      C(15) => \sum_reg[28]_i_6_n_4\,
      C(14) => \sum_reg[28]_i_6_n_5\,
      C(13) => \sum_reg[28]_i_6_n_6\,
      C(12) => \sum_reg[28]_i_6_n_7\,
      C(11) => \sum_reg[28]_i_7_n_4\,
      C(10) => \sum_reg[28]_i_7_n_5\,
      C(9) => \sum_reg[28]_i_7_n_6\,
      C(8) => \sum_reg[28]_i_7_n_7\,
      C(7) => \sum_reg_n_0_[30][7]\,
      C(6) => \sum_reg_n_0_[30][6]\,
      C(5) => \sum_reg_n_0_[30][5]\,
      C(4) => \sum_reg_n_0_[30][4]\,
      C(3) => \sum_reg_n_0_[30][3]\,
      C(2) => \sum_reg_n_0_[30][2]\,
      C(1) => \sum_reg_n_0_[30][1]\,
      C(0) => \sum_reg_n_0_[30][0]\,
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_sum_reg[28]_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_sum_reg[28]_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => \sum_reg[28]_i_1_n_0\,
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => \sum_reg[28]_i_1_n_0\,
      CEP => \sum_reg[35]_i_1_n_0\,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[28]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0110101",
      OVERFLOW => \NLW_sum_reg[28]_OVERFLOW_UNCONNECTED\,
      P(47 downto 0) => \NLW_sum_reg[28]_P_UNCONNECTED\(47 downto 0),
      PATTERNBDETECT => \NLW_sum_reg[28]_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_sum_reg[28]_PATTERNDETECT_UNCONNECTED\,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47) => \sum_reg_n_106_[28]\,
      PCOUT(46) => \sum_reg_n_107_[28]\,
      PCOUT(45) => \sum_reg_n_108_[28]\,
      PCOUT(44) => \sum_reg_n_109_[28]\,
      PCOUT(43) => \sum_reg_n_110_[28]\,
      PCOUT(42) => \sum_reg_n_111_[28]\,
      PCOUT(41) => \sum_reg_n_112_[28]\,
      PCOUT(40) => \sum_reg_n_113_[28]\,
      PCOUT(39) => \sum_reg_n_114_[28]\,
      PCOUT(38) => \sum_reg_n_115_[28]\,
      PCOUT(37) => \sum_reg_n_116_[28]\,
      PCOUT(36) => \sum_reg_n_117_[28]\,
      PCOUT(35) => \sum_reg_n_118_[28]\,
      PCOUT(34) => \sum_reg_n_119_[28]\,
      PCOUT(33) => \sum_reg_n_120_[28]\,
      PCOUT(32) => \sum_reg_n_121_[28]\,
      PCOUT(31) => \sum_reg_n_122_[28]\,
      PCOUT(30) => \sum_reg_n_123_[28]\,
      PCOUT(29) => \sum_reg_n_124_[28]\,
      PCOUT(28) => \sum_reg_n_125_[28]\,
      PCOUT(27) => \sum_reg_n_126_[28]\,
      PCOUT(26) => \sum_reg_n_127_[28]\,
      PCOUT(25) => \sum_reg_n_128_[28]\,
      PCOUT(24) => \sum_reg_n_129_[28]\,
      PCOUT(23) => \sum_reg_n_130_[28]\,
      PCOUT(22) => \sum_reg_n_131_[28]\,
      PCOUT(21) => \sum_reg_n_132_[28]\,
      PCOUT(20) => \sum_reg_n_133_[28]\,
      PCOUT(19) => \sum_reg_n_134_[28]\,
      PCOUT(18) => \sum_reg_n_135_[28]\,
      PCOUT(17) => \sum_reg_n_136_[28]\,
      PCOUT(16) => \sum_reg_n_137_[28]\,
      PCOUT(15) => \sum_reg_n_138_[28]\,
      PCOUT(14) => \sum_reg_n_139_[28]\,
      PCOUT(13) => \sum_reg_n_140_[28]\,
      PCOUT(12) => \sum_reg_n_141_[28]\,
      PCOUT(11) => \sum_reg_n_142_[28]\,
      PCOUT(10) => \sum_reg_n_143_[28]\,
      PCOUT(9) => \sum_reg_n_144_[28]\,
      PCOUT(8) => \sum_reg_n_145_[28]\,
      PCOUT(7) => \sum_reg_n_146_[28]\,
      PCOUT(6) => \sum_reg_n_147_[28]\,
      PCOUT(5) => \sum_reg_n_148_[28]\,
      PCOUT(4) => \sum_reg_n_149_[28]\,
      PCOUT(3) => \sum_reg_n_150_[28]\,
      PCOUT(2) => \sum_reg_n_151_[28]\,
      PCOUT(1) => \sum_reg_n_152_[28]\,
      PCOUT(0) => \sum_reg_n_153_[28]\,
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => \^rstm\,
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => \^rstm\,
      RSTP => \^rstm\,
      UNDERFLOW => \NLW_sum_reg[28]_UNDERFLOW_UNCONNECTED\
    );
\sum_reg[28]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => din_rdy,
      I1 => din_rdy_d,
      O => \sum_reg[28]_i_1_n_0\
    );
\sum_reg[28]_i_10\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \sum_reg_n_0_[30][28]\,
      I1 => \sum_reg_n_0_[30][29]\,
      O => \sum_reg[28]_i_10_n_0\
    );
\sum_reg[28]_i_11\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \sum_reg_n_0_[30][27]\,
      I1 => \sum_reg_n_0_[30][28]\,
      O => \sum_reg[28]_i_11_n_0\
    );
\sum_reg[28]_i_12\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \samples_reg[7]\(25),
      O => \sum_reg[28]_i_12_n_0\
    );
\sum_reg[28]_i_13\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \sum_reg_n_0_[30][26]\,
      I1 => \sum_reg_n_0_[30][27]\,
      O => \sum_reg[28]_i_13_n_0\
    );
\sum_reg[28]_i_14\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[7]\(25),
      I1 => \sum_reg_n_0_[30][26]\,
      O => \sum_reg[28]_i_14_n_0\
    );
\sum_reg[28]_i_15\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[7]\(25),
      I1 => \sum_reg_n_0_[30][25]\,
      O => \sum_reg[28]_i_15_n_0\
    );
\sum_reg[28]_i_16\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg_n_0_[30][24]\,
      I1 => \samples_reg[7]\(25),
      O => \sum_reg[28]_i_16_n_0\
    );
\sum_reg[28]_i_17\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg_n_0_[30][23]\,
      I1 => \samples_reg[7]\(25),
      O => \sum_reg[28]_i_17_n_0\
    );
\sum_reg[28]_i_18\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg_n_0_[30][22]\,
      I1 => \samples_reg[7]\(22),
      O => \sum_reg[28]_i_18_n_0\
    );
\sum_reg[28]_i_19\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg_n_0_[30][21]\,
      I1 => \samples_reg[7]\(21),
      O => \sum_reg[28]_i_19_n_0\
    );
\sum_reg[28]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \sum_reg[28]_i_3_n_0\,
      CO(3) => \NLW_sum_reg[28]_i_2_CO_UNCONNECTED\(3),
      CO(2) => \sum_reg[28]_i_2_n_1\,
      CO(1) => \sum_reg[28]_i_2_n_2\,
      CO(0) => \sum_reg[28]_i_2_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => \sum_reg_n_0_[30][29]\,
      DI(1) => \sum_reg_n_0_[30][28]\,
      DI(0) => \sum_reg_n_0_[30][27]\,
      O(3) => \sum_reg[28]_i_2_n_4\,
      O(2) => \sum_reg[28]_i_2_n_5\,
      O(1) => \sum_reg[28]_i_2_n_6\,
      O(0) => \sum_reg[28]_i_2_n_7\,
      S(3) => \sum_reg[28]_i_8_n_0\,
      S(2) => \sum_reg[28]_i_9_n_0\,
      S(1) => \sum_reg[28]_i_10_n_0\,
      S(0) => \sum_reg[28]_i_11_n_0\
    );
\sum_reg[28]_i_20\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg_n_0_[30][20]\,
      I1 => \samples_reg[7]\(20),
      O => \sum_reg[28]_i_20_n_0\
    );
\sum_reg[28]_i_21\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg_n_0_[30][19]\,
      I1 => \samples_reg[7]\(19),
      O => \sum_reg[28]_i_21_n_0\
    );
\sum_reg[28]_i_22\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg_n_0_[30][18]\,
      I1 => \samples_reg[7]\(18),
      O => \sum_reg[28]_i_22_n_0\
    );
\sum_reg[28]_i_23\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg_n_0_[30][17]\,
      I1 => \samples_reg[7]\(17),
      O => \sum_reg[28]_i_23_n_0\
    );
\sum_reg[28]_i_24\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg_n_0_[30][16]\,
      I1 => \samples_reg[7]\(16),
      O => \sum_reg[28]_i_24_n_0\
    );
\sum_reg[28]_i_25\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg_n_0_[30][15]\,
      I1 => \samples_reg[7]\(15),
      O => \sum_reg[28]_i_25_n_0\
    );
\sum_reg[28]_i_26\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg_n_0_[30][14]\,
      I1 => \samples_reg[7]\(14),
      O => \sum_reg[28]_i_26_n_0\
    );
\sum_reg[28]_i_27\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg_n_0_[30][13]\,
      I1 => \samples_reg[7]\(13),
      O => \sum_reg[28]_i_27_n_0\
    );
\sum_reg[28]_i_28\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg_n_0_[30][12]\,
      I1 => \samples_reg[7]\(12),
      O => \sum_reg[28]_i_28_n_0\
    );
\sum_reg[28]_i_29\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg_n_0_[30][11]\,
      I1 => \samples_reg[7]\(11),
      O => \sum_reg[28]_i_29_n_0\
    );
\sum_reg[28]_i_3\: unisim.vcomponents.CARRY4
     port map (
      CI => \sum_reg[28]_i_4_n_0\,
      CO(3) => \sum_reg[28]_i_3_n_0\,
      CO(2) => \sum_reg[28]_i_3_n_1\,
      CO(1) => \sum_reg[28]_i_3_n_2\,
      CO(0) => \sum_reg[28]_i_3_n_3\,
      CYINIT => '0',
      DI(3) => \sum_reg_n_0_[30][26]\,
      DI(2) => \sum_reg[28]_i_12_n_0\,
      DI(1) => \samples_reg[7]\(25),
      DI(0) => \sum_reg_n_0_[30][24]\,
      O(3) => \sum_reg[28]_i_3_n_4\,
      O(2) => \sum_reg[28]_i_3_n_5\,
      O(1) => \sum_reg[28]_i_3_n_6\,
      O(0) => \sum_reg[28]_i_3_n_7\,
      S(3) => \sum_reg[28]_i_13_n_0\,
      S(2) => \sum_reg[28]_i_14_n_0\,
      S(1) => \sum_reg[28]_i_15_n_0\,
      S(0) => \sum_reg[28]_i_16_n_0\
    );
\sum_reg[28]_i_30\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg_n_0_[30][10]\,
      I1 => \samples_reg[7]\(10),
      O => \sum_reg[28]_i_30_n_0\
    );
\sum_reg[28]_i_31\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg_n_0_[30][9]\,
      I1 => \samples_reg[7]\(9),
      O => \sum_reg[28]_i_31_n_0\
    );
\sum_reg[28]_i_32\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg_n_0_[30][8]\,
      I1 => \samples_reg[7]\(8),
      O => \sum_reg[28]_i_32_n_0\
    );
\sum_reg[28]_i_4\: unisim.vcomponents.CARRY4
     port map (
      CI => \sum_reg[28]_i_5_n_0\,
      CO(3) => \sum_reg[28]_i_4_n_0\,
      CO(2) => \sum_reg[28]_i_4_n_1\,
      CO(1) => \sum_reg[28]_i_4_n_2\,
      CO(0) => \sum_reg[28]_i_4_n_3\,
      CYINIT => '0',
      DI(3) => \sum_reg_n_0_[30][23]\,
      DI(2) => \sum_reg_n_0_[30][22]\,
      DI(1) => \sum_reg_n_0_[30][21]\,
      DI(0) => \sum_reg_n_0_[30][20]\,
      O(3) => \sum_reg[28]_i_4_n_4\,
      O(2) => \sum_reg[28]_i_4_n_5\,
      O(1) => \sum_reg[28]_i_4_n_6\,
      O(0) => \sum_reg[28]_i_4_n_7\,
      S(3) => \sum_reg[28]_i_17_n_0\,
      S(2) => \sum_reg[28]_i_18_n_0\,
      S(1) => \sum_reg[28]_i_19_n_0\,
      S(0) => \sum_reg[28]_i_20_n_0\
    );
\sum_reg[28]_i_5\: unisim.vcomponents.CARRY4
     port map (
      CI => \sum_reg[28]_i_6_n_0\,
      CO(3) => \sum_reg[28]_i_5_n_0\,
      CO(2) => \sum_reg[28]_i_5_n_1\,
      CO(1) => \sum_reg[28]_i_5_n_2\,
      CO(0) => \sum_reg[28]_i_5_n_3\,
      CYINIT => '0',
      DI(3) => \sum_reg_n_0_[30][19]\,
      DI(2) => \sum_reg_n_0_[30][18]\,
      DI(1) => \sum_reg_n_0_[30][17]\,
      DI(0) => \sum_reg_n_0_[30][16]\,
      O(3) => \sum_reg[28]_i_5_n_4\,
      O(2) => \sum_reg[28]_i_5_n_5\,
      O(1) => \sum_reg[28]_i_5_n_6\,
      O(0) => \sum_reg[28]_i_5_n_7\,
      S(3) => \sum_reg[28]_i_21_n_0\,
      S(2) => \sum_reg[28]_i_22_n_0\,
      S(1) => \sum_reg[28]_i_23_n_0\,
      S(0) => \sum_reg[28]_i_24_n_0\
    );
\sum_reg[28]_i_6\: unisim.vcomponents.CARRY4
     port map (
      CI => \sum_reg[28]_i_7_n_0\,
      CO(3) => \sum_reg[28]_i_6_n_0\,
      CO(2) => \sum_reg[28]_i_6_n_1\,
      CO(1) => \sum_reg[28]_i_6_n_2\,
      CO(0) => \sum_reg[28]_i_6_n_3\,
      CYINIT => '0',
      DI(3) => \sum_reg_n_0_[30][15]\,
      DI(2) => \sum_reg_n_0_[30][14]\,
      DI(1) => \sum_reg_n_0_[30][13]\,
      DI(0) => \sum_reg_n_0_[30][12]\,
      O(3) => \sum_reg[28]_i_6_n_4\,
      O(2) => \sum_reg[28]_i_6_n_5\,
      O(1) => \sum_reg[28]_i_6_n_6\,
      O(0) => \sum_reg[28]_i_6_n_7\,
      S(3) => \sum_reg[28]_i_25_n_0\,
      S(2) => \sum_reg[28]_i_26_n_0\,
      S(1) => \sum_reg[28]_i_27_n_0\,
      S(0) => \sum_reg[28]_i_28_n_0\
    );
\sum_reg[28]_i_7\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \sum_reg[28]_i_7_n_0\,
      CO(2) => \sum_reg[28]_i_7_n_1\,
      CO(1) => \sum_reg[28]_i_7_n_2\,
      CO(0) => \sum_reg[28]_i_7_n_3\,
      CYINIT => '0',
      DI(3) => \sum_reg_n_0_[30][11]\,
      DI(2) => \sum_reg_n_0_[30][10]\,
      DI(1) => \sum_reg_n_0_[30][9]\,
      DI(0) => \sum_reg_n_0_[30][8]\,
      O(3) => \sum_reg[28]_i_7_n_4\,
      O(2) => \sum_reg[28]_i_7_n_5\,
      O(1) => \sum_reg[28]_i_7_n_6\,
      O(0) => \sum_reg[28]_i_7_n_7\,
      S(3) => \sum_reg[28]_i_29_n_0\,
      S(2) => \sum_reg[28]_i_30_n_0\,
      S(1) => \sum_reg[28]_i_31_n_0\,
      S(0) => \sum_reg[28]_i_32_n_0\
    );
\sum_reg[28]_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \sum_reg_n_0_[30][30]\,
      I1 => \sum_reg_n_0_[30][31]\,
      O => \sum_reg[28]_i_8_n_0\
    );
\sum_reg[28]_i_9\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \sum_reg_n_0_[30][29]\,
      I1 => \sum_reg_n_0_[30][30]\,
      O => \sum_reg[28]_i_9_n_0\
    );
\sum_reg[30][0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_105_[31]\,
      Q => \sum_reg_n_0_[30][0]\,
      R => \^rstm\
    );
\sum_reg[30][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_95_[31]\,
      Q => \sum_reg_n_0_[30][10]\,
      R => \^rstm\
    );
\sum_reg[30][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_94_[31]\,
      Q => \sum_reg_n_0_[30][11]\,
      R => \^rstm\
    );
\sum_reg[30][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_93_[31]\,
      Q => \sum_reg_n_0_[30][12]\,
      R => \^rstm\
    );
\sum_reg[30][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_92_[31]\,
      Q => \sum_reg_n_0_[30][13]\,
      R => \^rstm\
    );
\sum_reg[30][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_91_[31]\,
      Q => \sum_reg_n_0_[30][14]\,
      R => \^rstm\
    );
\sum_reg[30][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_90_[31]\,
      Q => \sum_reg_n_0_[30][15]\,
      R => \^rstm\
    );
\sum_reg[30][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_89_[31]\,
      Q => \sum_reg_n_0_[30][16]\,
      R => \^rstm\
    );
\sum_reg[30][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_88_[31]\,
      Q => \sum_reg_n_0_[30][17]\,
      R => \^rstm\
    );
\sum_reg[30][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_87_[31]\,
      Q => \sum_reg_n_0_[30][18]\,
      R => \^rstm\
    );
\sum_reg[30][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_86_[31]\,
      Q => \sum_reg_n_0_[30][19]\,
      R => \^rstm\
    );
\sum_reg[30][1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_104_[31]\,
      Q => \sum_reg_n_0_[30][1]\,
      R => \^rstm\
    );
\sum_reg[30][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_85_[31]\,
      Q => \sum_reg_n_0_[30][20]\,
      R => \^rstm\
    );
\sum_reg[30][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_84_[31]\,
      Q => \sum_reg_n_0_[30][21]\,
      R => \^rstm\
    );
\sum_reg[30][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_83_[31]\,
      Q => \sum_reg_n_0_[30][22]\,
      R => \^rstm\
    );
\sum_reg[30][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_82_[31]\,
      Q => \sum_reg_n_0_[30][23]\,
      R => \^rstm\
    );
\sum_reg[30][24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_81_[31]\,
      Q => \sum_reg_n_0_[30][24]\,
      R => \^rstm\
    );
\sum_reg[30][25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_80_[31]\,
      Q => \sum_reg_n_0_[30][25]\,
      R => \^rstm\
    );
\sum_reg[30][26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_79_[31]\,
      Q => \sum_reg_n_0_[30][26]\,
      R => \^rstm\
    );
\sum_reg[30][27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_78_[31]\,
      Q => \sum_reg_n_0_[30][27]\,
      R => \^rstm\
    );
\sum_reg[30][28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_77_[31]\,
      Q => \sum_reg_n_0_[30][28]\,
      R => \^rstm\
    );
\sum_reg[30][29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_76_[31]\,
      Q => \sum_reg_n_0_[30][29]\,
      R => \^rstm\
    );
\sum_reg[30][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_103_[31]\,
      Q => \sum_reg_n_0_[30][2]\,
      R => \^rstm\
    );
\sum_reg[30][30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_75_[31]\,
      Q => \sum_reg_n_0_[30][30]\,
      R => \^rstm\
    );
\sum_reg[30][31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_74_[31]\,
      Q => \sum_reg_n_0_[30][31]\,
      R => \^rstm\
    );
\sum_reg[30][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_102_[31]\,
      Q => \sum_reg_n_0_[30][3]\,
      R => \^rstm\
    );
\sum_reg[30][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_101_[31]\,
      Q => \sum_reg_n_0_[30][4]\,
      R => \^rstm\
    );
\sum_reg[30][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_100_[31]\,
      Q => \sum_reg_n_0_[30][5]\,
      R => \^rstm\
    );
\sum_reg[30][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_99_[31]\,
      Q => \sum_reg_n_0_[30][6]\,
      R => \^rstm\
    );
\sum_reg[30][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_98_[31]\,
      Q => \sum_reg_n_0_[30][7]\,
      R => \^rstm\
    );
\sum_reg[30][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_97_[31]\,
      Q => \sum_reg_n_0_[30][8]\,
      R => \^rstm\
    );
\sum_reg[30][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_96_[31]\,
      Q => \sum_reg_n_0_[30][9]\,
      R => \^rstm\
    );
\sum_reg[31]\: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => data_in(15),
      A(28) => data_in(15),
      A(27) => data_in(15),
      A(26) => data_in(15),
      A(25) => data_in(15),
      A(24) => data_in(15),
      A(23) => data_in(15),
      A(22) => data_in(15),
      A(21) => data_in(15),
      A(20) => data_in(15),
      A(19) => data_in(15),
      A(18) => data_in(15),
      A(17) => data_in(15),
      A(16) => data_in(15),
      A(15 downto 0) => data_in(15 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => \NLW_sum_reg[31]_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"111111111101110110",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[31]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_sum_reg[31]_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_sum_reg[31]_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => \sum_reg[35]_i_1_n_0\,
      CEP => \sum_reg[35]_i_1_n_0\,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[31]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0010101",
      OVERFLOW => \NLW_sum_reg[31]_OVERFLOW_UNCONNECTED\,
      P(47 downto 32) => \NLW_sum_reg[31]_P_UNCONNECTED\(47 downto 32),
      P(31) => \sum_reg_n_74_[31]\,
      P(30) => \sum_reg_n_75_[31]\,
      P(29) => \sum_reg_n_76_[31]\,
      P(28) => \sum_reg_n_77_[31]\,
      P(27) => \sum_reg_n_78_[31]\,
      P(26) => \sum_reg_n_79_[31]\,
      P(25) => \sum_reg_n_80_[31]\,
      P(24) => \sum_reg_n_81_[31]\,
      P(23) => \sum_reg_n_82_[31]\,
      P(22) => \sum_reg_n_83_[31]\,
      P(21) => \sum_reg_n_84_[31]\,
      P(20) => \sum_reg_n_85_[31]\,
      P(19) => \sum_reg_n_86_[31]\,
      P(18) => \sum_reg_n_87_[31]\,
      P(17) => \sum_reg_n_88_[31]\,
      P(16) => \sum_reg_n_89_[31]\,
      P(15) => \sum_reg_n_90_[31]\,
      P(14) => \sum_reg_n_91_[31]\,
      P(13) => \sum_reg_n_92_[31]\,
      P(12) => \sum_reg_n_93_[31]\,
      P(11) => \sum_reg_n_94_[31]\,
      P(10) => \sum_reg_n_95_[31]\,
      P(9) => \sum_reg_n_96_[31]\,
      P(8) => \sum_reg_n_97_[31]\,
      P(7) => \sum_reg_n_98_[31]\,
      P(6) => \sum_reg_n_99_[31]\,
      P(5) => \sum_reg_n_100_[31]\,
      P(4) => \sum_reg_n_101_[31]\,
      P(3) => \sum_reg_n_102_[31]\,
      P(2) => \sum_reg_n_103_[31]\,
      P(1) => \sum_reg_n_104_[31]\,
      P(0) => \sum_reg_n_105_[31]\,
      PATTERNBDETECT => \NLW_sum_reg[31]_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_sum_reg[31]_PATTERNDETECT_UNCONNECTED\,
      PCIN(47) => \sum_reg_n_106_[32]\,
      PCIN(46) => \sum_reg_n_107_[32]\,
      PCIN(45) => \sum_reg_n_108_[32]\,
      PCIN(44) => \sum_reg_n_109_[32]\,
      PCIN(43) => \sum_reg_n_110_[32]\,
      PCIN(42) => \sum_reg_n_111_[32]\,
      PCIN(41) => \sum_reg_n_112_[32]\,
      PCIN(40) => \sum_reg_n_113_[32]\,
      PCIN(39) => \sum_reg_n_114_[32]\,
      PCIN(38) => \sum_reg_n_115_[32]\,
      PCIN(37) => \sum_reg_n_116_[32]\,
      PCIN(36) => \sum_reg_n_117_[32]\,
      PCIN(35) => \sum_reg_n_118_[32]\,
      PCIN(34) => \sum_reg_n_119_[32]\,
      PCIN(33) => \sum_reg_n_120_[32]\,
      PCIN(32) => \sum_reg_n_121_[32]\,
      PCIN(31) => \sum_reg_n_122_[32]\,
      PCIN(30) => \sum_reg_n_123_[32]\,
      PCIN(29) => \sum_reg_n_124_[32]\,
      PCIN(28) => \sum_reg_n_125_[32]\,
      PCIN(27) => \sum_reg_n_126_[32]\,
      PCIN(26) => \sum_reg_n_127_[32]\,
      PCIN(25) => \sum_reg_n_128_[32]\,
      PCIN(24) => \sum_reg_n_129_[32]\,
      PCIN(23) => \sum_reg_n_130_[32]\,
      PCIN(22) => \sum_reg_n_131_[32]\,
      PCIN(21) => \sum_reg_n_132_[32]\,
      PCIN(20) => \sum_reg_n_133_[32]\,
      PCIN(19) => \sum_reg_n_134_[32]\,
      PCIN(18) => \sum_reg_n_135_[32]\,
      PCIN(17) => \sum_reg_n_136_[32]\,
      PCIN(16) => \sum_reg_n_137_[32]\,
      PCIN(15) => \sum_reg_n_138_[32]\,
      PCIN(14) => \sum_reg_n_139_[32]\,
      PCIN(13) => \sum_reg_n_140_[32]\,
      PCIN(12) => \sum_reg_n_141_[32]\,
      PCIN(11) => \sum_reg_n_142_[32]\,
      PCIN(10) => \sum_reg_n_143_[32]\,
      PCIN(9) => \sum_reg_n_144_[32]\,
      PCIN(8) => \sum_reg_n_145_[32]\,
      PCIN(7) => \sum_reg_n_146_[32]\,
      PCIN(6) => \sum_reg_n_147_[32]\,
      PCIN(5) => \sum_reg_n_148_[32]\,
      PCIN(4) => \sum_reg_n_149_[32]\,
      PCIN(3) => \sum_reg_n_150_[32]\,
      PCIN(2) => \sum_reg_n_151_[32]\,
      PCIN(1) => \sum_reg_n_152_[32]\,
      PCIN(0) => \sum_reg_n_153_[32]\,
      PCOUT(47 downto 0) => \NLW_sum_reg[31]_PCOUT_UNCONNECTED\(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => \^rstm\,
      RSTP => \^rstm\,
      UNDERFLOW => \NLW_sum_reg[31]_UNDERFLOW_UNCONNECTED\
    );
\sum_reg[32]\: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => data_in(15),
      A(28) => data_in(15),
      A(27) => data_in(15),
      A(26) => data_in(15),
      A(25) => data_in(15),
      A(24) => data_in(15),
      A(23) => data_in(15),
      A(22) => data_in(15),
      A(21) => data_in(15),
      A(20) => data_in(15),
      A(19) => data_in(15),
      A(18) => data_in(15),
      A(17) => data_in(15),
      A(16) => data_in(15),
      A(15 downto 0) => data_in(15 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => \NLW_sum_reg[32]_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"111111111101110100",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[32]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_sum_reg[32]_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_sum_reg[32]_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => \sum_reg[35]_i_1_n_0\,
      CEP => \sum_reg[35]_i_1_n_0\,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[32]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0010101",
      OVERFLOW => \NLW_sum_reg[32]_OVERFLOW_UNCONNECTED\,
      P(47 downto 32) => \NLW_sum_reg[32]_P_UNCONNECTED\(47 downto 32),
      P(31) => \sum_reg_n_74_[32]\,
      P(30) => \sum_reg_n_75_[32]\,
      P(29) => \sum_reg_n_76_[32]\,
      P(28) => \sum_reg_n_77_[32]\,
      P(27) => \sum_reg_n_78_[32]\,
      P(26) => \sum_reg_n_79_[32]\,
      P(25) => \sum_reg_n_80_[32]\,
      P(24) => \sum_reg_n_81_[32]\,
      P(23) => \sum_reg_n_82_[32]\,
      P(22) => \sum_reg_n_83_[32]\,
      P(21) => \sum_reg_n_84_[32]\,
      P(20) => \sum_reg_n_85_[32]\,
      P(19) => \sum_reg_n_86_[32]\,
      P(18) => \sum_reg_n_87_[32]\,
      P(17) => \sum_reg_n_88_[32]\,
      P(16) => \sum_reg_n_89_[32]\,
      P(15) => \sum_reg_n_90_[32]\,
      P(14) => \sum_reg_n_91_[32]\,
      P(13) => \sum_reg_n_92_[32]\,
      P(12) => \sum_reg_n_93_[32]\,
      P(11) => \sum_reg_n_94_[32]\,
      P(10) => \sum_reg_n_95_[32]\,
      P(9) => \sum_reg_n_96_[32]\,
      P(8) => \sum_reg_n_97_[32]\,
      P(7) => \sum_reg_n_98_[32]\,
      P(6) => \sum_reg_n_99_[32]\,
      P(5) => \sum_reg_n_100_[32]\,
      P(4) => \sum_reg_n_101_[32]\,
      P(3) => \sum_reg_n_102_[32]\,
      P(2) => \sum_reg_n_103_[32]\,
      P(1) => \sum_reg_n_104_[32]\,
      P(0) => \sum_reg_n_105_[32]\,
      PATTERNBDETECT => \NLW_sum_reg[32]_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_sum_reg[32]_PATTERNDETECT_UNCONNECTED\,
      PCIN(47) => \sum_reg_n_106_[33]\,
      PCIN(46) => \sum_reg_n_107_[33]\,
      PCIN(45) => \sum_reg_n_108_[33]\,
      PCIN(44) => \sum_reg_n_109_[33]\,
      PCIN(43) => \sum_reg_n_110_[33]\,
      PCIN(42) => \sum_reg_n_111_[33]\,
      PCIN(41) => \sum_reg_n_112_[33]\,
      PCIN(40) => \sum_reg_n_113_[33]\,
      PCIN(39) => \sum_reg_n_114_[33]\,
      PCIN(38) => \sum_reg_n_115_[33]\,
      PCIN(37) => \sum_reg_n_116_[33]\,
      PCIN(36) => \sum_reg_n_117_[33]\,
      PCIN(35) => \sum_reg_n_118_[33]\,
      PCIN(34) => \sum_reg_n_119_[33]\,
      PCIN(33) => \sum_reg_n_120_[33]\,
      PCIN(32) => \sum_reg_n_121_[33]\,
      PCIN(31) => \sum_reg_n_122_[33]\,
      PCIN(30) => \sum_reg_n_123_[33]\,
      PCIN(29) => \sum_reg_n_124_[33]\,
      PCIN(28) => \sum_reg_n_125_[33]\,
      PCIN(27) => \sum_reg_n_126_[33]\,
      PCIN(26) => \sum_reg_n_127_[33]\,
      PCIN(25) => \sum_reg_n_128_[33]\,
      PCIN(24) => \sum_reg_n_129_[33]\,
      PCIN(23) => \sum_reg_n_130_[33]\,
      PCIN(22) => \sum_reg_n_131_[33]\,
      PCIN(21) => \sum_reg_n_132_[33]\,
      PCIN(20) => \sum_reg_n_133_[33]\,
      PCIN(19) => \sum_reg_n_134_[33]\,
      PCIN(18) => \sum_reg_n_135_[33]\,
      PCIN(17) => \sum_reg_n_136_[33]\,
      PCIN(16) => \sum_reg_n_137_[33]\,
      PCIN(15) => \sum_reg_n_138_[33]\,
      PCIN(14) => \sum_reg_n_139_[33]\,
      PCIN(13) => \sum_reg_n_140_[33]\,
      PCIN(12) => \sum_reg_n_141_[33]\,
      PCIN(11) => \sum_reg_n_142_[33]\,
      PCIN(10) => \sum_reg_n_143_[33]\,
      PCIN(9) => \sum_reg_n_144_[33]\,
      PCIN(8) => \sum_reg_n_145_[33]\,
      PCIN(7) => \sum_reg_n_146_[33]\,
      PCIN(6) => \sum_reg_n_147_[33]\,
      PCIN(5) => \sum_reg_n_148_[33]\,
      PCIN(4) => \sum_reg_n_149_[33]\,
      PCIN(3) => \sum_reg_n_150_[33]\,
      PCIN(2) => \sum_reg_n_151_[33]\,
      PCIN(1) => \sum_reg_n_152_[33]\,
      PCIN(0) => \sum_reg_n_153_[33]\,
      PCOUT(47) => \sum_reg_n_106_[32]\,
      PCOUT(46) => \sum_reg_n_107_[32]\,
      PCOUT(45) => \sum_reg_n_108_[32]\,
      PCOUT(44) => \sum_reg_n_109_[32]\,
      PCOUT(43) => \sum_reg_n_110_[32]\,
      PCOUT(42) => \sum_reg_n_111_[32]\,
      PCOUT(41) => \sum_reg_n_112_[32]\,
      PCOUT(40) => \sum_reg_n_113_[32]\,
      PCOUT(39) => \sum_reg_n_114_[32]\,
      PCOUT(38) => \sum_reg_n_115_[32]\,
      PCOUT(37) => \sum_reg_n_116_[32]\,
      PCOUT(36) => \sum_reg_n_117_[32]\,
      PCOUT(35) => \sum_reg_n_118_[32]\,
      PCOUT(34) => \sum_reg_n_119_[32]\,
      PCOUT(33) => \sum_reg_n_120_[32]\,
      PCOUT(32) => \sum_reg_n_121_[32]\,
      PCOUT(31) => \sum_reg_n_122_[32]\,
      PCOUT(30) => \sum_reg_n_123_[32]\,
      PCOUT(29) => \sum_reg_n_124_[32]\,
      PCOUT(28) => \sum_reg_n_125_[32]\,
      PCOUT(27) => \sum_reg_n_126_[32]\,
      PCOUT(26) => \sum_reg_n_127_[32]\,
      PCOUT(25) => \sum_reg_n_128_[32]\,
      PCOUT(24) => \sum_reg_n_129_[32]\,
      PCOUT(23) => \sum_reg_n_130_[32]\,
      PCOUT(22) => \sum_reg_n_131_[32]\,
      PCOUT(21) => \sum_reg_n_132_[32]\,
      PCOUT(20) => \sum_reg_n_133_[32]\,
      PCOUT(19) => \sum_reg_n_134_[32]\,
      PCOUT(18) => \sum_reg_n_135_[32]\,
      PCOUT(17) => \sum_reg_n_136_[32]\,
      PCOUT(16) => \sum_reg_n_137_[32]\,
      PCOUT(15) => \sum_reg_n_138_[32]\,
      PCOUT(14) => \sum_reg_n_139_[32]\,
      PCOUT(13) => \sum_reg_n_140_[32]\,
      PCOUT(12) => \sum_reg_n_141_[32]\,
      PCOUT(11) => \sum_reg_n_142_[32]\,
      PCOUT(10) => \sum_reg_n_143_[32]\,
      PCOUT(9) => \sum_reg_n_144_[32]\,
      PCOUT(8) => \sum_reg_n_145_[32]\,
      PCOUT(7) => \sum_reg_n_146_[32]\,
      PCOUT(6) => \sum_reg_n_147_[32]\,
      PCOUT(5) => \sum_reg_n_148_[32]\,
      PCOUT(4) => \sum_reg_n_149_[32]\,
      PCOUT(3) => \sum_reg_n_150_[32]\,
      PCOUT(2) => \sum_reg_n_151_[32]\,
      PCOUT(1) => \sum_reg_n_152_[32]\,
      PCOUT(0) => \sum_reg_n_153_[32]\,
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => \^rstm\,
      RSTP => \^rstm\,
      UNDERFLOW => \NLW_sum_reg[32]_UNDERFLOW_UNCONNECTED\
    );
\sum_reg[33]\: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => data_in(15),
      A(28) => data_in(15),
      A(27) => data_in(15),
      A(26) => data_in(15),
      A(25) => data_in(15),
      A(24) => data_in(15),
      A(23) => data_in(15),
      A(22) => data_in(15),
      A(21) => data_in(15),
      A(20) => data_in(15),
      A(19) => data_in(15),
      A(18) => data_in(15),
      A(17) => data_in(15),
      A(16) => data_in(15),
      A(15 downto 0) => data_in(15 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => \NLW_sum_reg[33]_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"111111111110111010",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[33]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47) => \sum_reg_n_74_[35]\,
      C(46) => \sum_reg_n_74_[35]\,
      C(45) => \sum_reg_n_74_[35]\,
      C(44) => \sum_reg_n_74_[35]\,
      C(43) => \sum_reg_n_74_[35]\,
      C(42) => \sum_reg_n_74_[35]\,
      C(41) => \sum_reg_n_74_[35]\,
      C(40) => \sum_reg_n_74_[35]\,
      C(39) => \sum_reg_n_74_[35]\,
      C(38) => \sum_reg_n_74_[35]\,
      C(37) => \sum_reg_n_74_[35]\,
      C(36) => \sum_reg_n_74_[35]\,
      C(35) => \sum_reg_n_74_[35]\,
      C(34) => \sum_reg_n_74_[35]\,
      C(33) => \sum_reg_n_74_[35]\,
      C(32) => \sum_reg_n_74_[35]\,
      C(31) => \sum_reg_n_74_[35]\,
      C(30) => \sum_reg_n_75_[35]\,
      C(29) => \sum_reg_n_76_[35]\,
      C(28) => \sum_reg_n_77_[35]\,
      C(27) => \sum_reg_n_78_[35]\,
      C(26) => \sum_reg_n_79_[35]\,
      C(25) => \sum_reg_n_80_[35]\,
      C(24) => \sum_reg_n_81_[35]\,
      C(23) => \sum_reg_n_82_[35]\,
      C(22) => \sum_reg_n_83_[35]\,
      C(21) => \sum_reg_n_84_[35]\,
      C(20) => \sum_reg_n_85_[35]\,
      C(19) => \sum_reg_n_86_[35]\,
      C(18) => \sum_reg_n_87_[35]\,
      C(17) => \sum_reg_n_88_[35]\,
      C(16) => \sum_reg_n_89_[35]\,
      C(15) => \sum_reg_n_90_[35]\,
      C(14) => \sum_reg_n_91_[35]\,
      C(13) => \sum_reg_n_92_[35]\,
      C(12) => \sum_reg_n_93_[35]\,
      C(11) => \sum_reg_n_94_[35]\,
      C(10) => \sum_reg_n_95_[35]\,
      C(9) => \sum_reg_n_96_[35]\,
      C(8) => \sum_reg_n_97_[35]\,
      C(7) => \sum_reg_n_98_[35]\,
      C(6) => \sum_reg_n_99_[35]\,
      C(5) => \sum_reg_n_100_[35]\,
      C(4) => \sum_reg_n_101_[35]\,
      C(3) => \sum_reg_n_102_[35]\,
      C(2) => \sum_reg_n_103_[35]\,
      C(1) => \sum_reg_n_104_[35]\,
      C(0) => \sum_reg_n_105_[35]\,
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_sum_reg[33]_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_sum_reg[33]_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => \sum_reg[35]_i_1_n_0\,
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => \sum_reg[35]_i_1_n_0\,
      CEP => \sum_reg[35]_i_1_n_0\,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[33]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0110101",
      OVERFLOW => \NLW_sum_reg[33]_OVERFLOW_UNCONNECTED\,
      P(47 downto 0) => \NLW_sum_reg[33]_P_UNCONNECTED\(47 downto 0),
      PATTERNBDETECT => \NLW_sum_reg[33]_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_sum_reg[33]_PATTERNDETECT_UNCONNECTED\,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47) => \sum_reg_n_106_[33]\,
      PCOUT(46) => \sum_reg_n_107_[33]\,
      PCOUT(45) => \sum_reg_n_108_[33]\,
      PCOUT(44) => \sum_reg_n_109_[33]\,
      PCOUT(43) => \sum_reg_n_110_[33]\,
      PCOUT(42) => \sum_reg_n_111_[33]\,
      PCOUT(41) => \sum_reg_n_112_[33]\,
      PCOUT(40) => \sum_reg_n_113_[33]\,
      PCOUT(39) => \sum_reg_n_114_[33]\,
      PCOUT(38) => \sum_reg_n_115_[33]\,
      PCOUT(37) => \sum_reg_n_116_[33]\,
      PCOUT(36) => \sum_reg_n_117_[33]\,
      PCOUT(35) => \sum_reg_n_118_[33]\,
      PCOUT(34) => \sum_reg_n_119_[33]\,
      PCOUT(33) => \sum_reg_n_120_[33]\,
      PCOUT(32) => \sum_reg_n_121_[33]\,
      PCOUT(31) => \sum_reg_n_122_[33]\,
      PCOUT(30) => \sum_reg_n_123_[33]\,
      PCOUT(29) => \sum_reg_n_124_[33]\,
      PCOUT(28) => \sum_reg_n_125_[33]\,
      PCOUT(27) => \sum_reg_n_126_[33]\,
      PCOUT(26) => \sum_reg_n_127_[33]\,
      PCOUT(25) => \sum_reg_n_128_[33]\,
      PCOUT(24) => \sum_reg_n_129_[33]\,
      PCOUT(23) => \sum_reg_n_130_[33]\,
      PCOUT(22) => \sum_reg_n_131_[33]\,
      PCOUT(21) => \sum_reg_n_132_[33]\,
      PCOUT(20) => \sum_reg_n_133_[33]\,
      PCOUT(19) => \sum_reg_n_134_[33]\,
      PCOUT(18) => \sum_reg_n_135_[33]\,
      PCOUT(17) => \sum_reg_n_136_[33]\,
      PCOUT(16) => \sum_reg_n_137_[33]\,
      PCOUT(15) => \sum_reg_n_138_[33]\,
      PCOUT(14) => \sum_reg_n_139_[33]\,
      PCOUT(13) => \sum_reg_n_140_[33]\,
      PCOUT(12) => \sum_reg_n_141_[33]\,
      PCOUT(11) => \sum_reg_n_142_[33]\,
      PCOUT(10) => \sum_reg_n_143_[33]\,
      PCOUT(9) => \sum_reg_n_144_[33]\,
      PCOUT(8) => \sum_reg_n_145_[33]\,
      PCOUT(7) => \sum_reg_n_146_[33]\,
      PCOUT(6) => \sum_reg_n_147_[33]\,
      PCOUT(5) => \sum_reg_n_148_[33]\,
      PCOUT(4) => \sum_reg_n_149_[33]\,
      PCOUT(3) => \sum_reg_n_150_[33]\,
      PCOUT(2) => \sum_reg_n_151_[33]\,
      PCOUT(1) => \sum_reg_n_152_[33]\,
      PCOUT(0) => \sum_reg_n_153_[33]\,
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => \^rstm\,
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => \^rstm\,
      RSTP => \^rstm\,
      UNDERFLOW => \NLW_sum_reg[33]_UNDERFLOW_UNCONNECTED\
    );
\sum_reg[35]\: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => data_in(15),
      A(28) => data_in(15),
      A(27) => data_in(15),
      A(26) => data_in(15),
      A(25) => data_in(15),
      A(24) => data_in(15),
      A(23) => data_in(15),
      A(22) => data_in(15),
      A(21) => data_in(15),
      A(20) => data_in(15),
      A(19) => data_in(15),
      A(18) => data_in(15),
      A(17) => data_in(15),
      A(16) => data_in(15),
      A(15 downto 0) => data_in(15 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => \NLW_sum_reg[35]_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"000000000000100110",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[35]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_sum_reg[35]_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_sum_reg[35]_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => \sum_reg[35]_i_1_n_0\,
      CEP => \sum_reg[35]_i_1_n_0\,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[35]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0010101",
      OVERFLOW => \NLW_sum_reg[35]_OVERFLOW_UNCONNECTED\,
      P(47 downto 32) => \NLW_sum_reg[35]_P_UNCONNECTED\(47 downto 32),
      P(31) => \sum_reg_n_74_[35]\,
      P(30) => \sum_reg_n_75_[35]\,
      P(29) => \sum_reg_n_76_[35]\,
      P(28) => \sum_reg_n_77_[35]\,
      P(27) => \sum_reg_n_78_[35]\,
      P(26) => \sum_reg_n_79_[35]\,
      P(25) => \sum_reg_n_80_[35]\,
      P(24) => \sum_reg_n_81_[35]\,
      P(23) => \sum_reg_n_82_[35]\,
      P(22) => \sum_reg_n_83_[35]\,
      P(21) => \sum_reg_n_84_[35]\,
      P(20) => \sum_reg_n_85_[35]\,
      P(19) => \sum_reg_n_86_[35]\,
      P(18) => \sum_reg_n_87_[35]\,
      P(17) => \sum_reg_n_88_[35]\,
      P(16) => \sum_reg_n_89_[35]\,
      P(15) => \sum_reg_n_90_[35]\,
      P(14) => \sum_reg_n_91_[35]\,
      P(13) => \sum_reg_n_92_[35]\,
      P(12) => \sum_reg_n_93_[35]\,
      P(11) => \sum_reg_n_94_[35]\,
      P(10) => \sum_reg_n_95_[35]\,
      P(9) => \sum_reg_n_96_[35]\,
      P(8) => \sum_reg_n_97_[35]\,
      P(7) => \sum_reg_n_98_[35]\,
      P(6) => \sum_reg_n_99_[35]\,
      P(5) => \sum_reg_n_100_[35]\,
      P(4) => \sum_reg_n_101_[35]\,
      P(3) => \sum_reg_n_102_[35]\,
      P(2) => \sum_reg_n_103_[35]\,
      P(1) => \sum_reg_n_104_[35]\,
      P(0) => \sum_reg_n_105_[35]\,
      PATTERNBDETECT => \NLW_sum_reg[35]_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_sum_reg[35]_PATTERNDETECT_UNCONNECTED\,
      PCIN(47) => \sum_reg_n_106_[36]\,
      PCIN(46) => \sum_reg_n_107_[36]\,
      PCIN(45) => \sum_reg_n_108_[36]\,
      PCIN(44) => \sum_reg_n_109_[36]\,
      PCIN(43) => \sum_reg_n_110_[36]\,
      PCIN(42) => \sum_reg_n_111_[36]\,
      PCIN(41) => \sum_reg_n_112_[36]\,
      PCIN(40) => \sum_reg_n_113_[36]\,
      PCIN(39) => \sum_reg_n_114_[36]\,
      PCIN(38) => \sum_reg_n_115_[36]\,
      PCIN(37) => \sum_reg_n_116_[36]\,
      PCIN(36) => \sum_reg_n_117_[36]\,
      PCIN(35) => \sum_reg_n_118_[36]\,
      PCIN(34) => \sum_reg_n_119_[36]\,
      PCIN(33) => \sum_reg_n_120_[36]\,
      PCIN(32) => \sum_reg_n_121_[36]\,
      PCIN(31) => \sum_reg_n_122_[36]\,
      PCIN(30) => \sum_reg_n_123_[36]\,
      PCIN(29) => \sum_reg_n_124_[36]\,
      PCIN(28) => \sum_reg_n_125_[36]\,
      PCIN(27) => \sum_reg_n_126_[36]\,
      PCIN(26) => \sum_reg_n_127_[36]\,
      PCIN(25) => \sum_reg_n_128_[36]\,
      PCIN(24) => \sum_reg_n_129_[36]\,
      PCIN(23) => \sum_reg_n_130_[36]\,
      PCIN(22) => \sum_reg_n_131_[36]\,
      PCIN(21) => \sum_reg_n_132_[36]\,
      PCIN(20) => \sum_reg_n_133_[36]\,
      PCIN(19) => \sum_reg_n_134_[36]\,
      PCIN(18) => \sum_reg_n_135_[36]\,
      PCIN(17) => \sum_reg_n_136_[36]\,
      PCIN(16) => \sum_reg_n_137_[36]\,
      PCIN(15) => \sum_reg_n_138_[36]\,
      PCIN(14) => \sum_reg_n_139_[36]\,
      PCIN(13) => \sum_reg_n_140_[36]\,
      PCIN(12) => \sum_reg_n_141_[36]\,
      PCIN(11) => \sum_reg_n_142_[36]\,
      PCIN(10) => \sum_reg_n_143_[36]\,
      PCIN(9) => \sum_reg_n_144_[36]\,
      PCIN(8) => \sum_reg_n_145_[36]\,
      PCIN(7) => \sum_reg_n_146_[36]\,
      PCIN(6) => \sum_reg_n_147_[36]\,
      PCIN(5) => \sum_reg_n_148_[36]\,
      PCIN(4) => \sum_reg_n_149_[36]\,
      PCIN(3) => \sum_reg_n_150_[36]\,
      PCIN(2) => \sum_reg_n_151_[36]\,
      PCIN(1) => \sum_reg_n_152_[36]\,
      PCIN(0) => \sum_reg_n_153_[36]\,
      PCOUT(47 downto 0) => \NLW_sum_reg[35]_PCOUT_UNCONNECTED\(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => \^rstm\,
      RSTP => \^rstm\,
      UNDERFLOW => \NLW_sum_reg[35]_UNDERFLOW_UNCONNECTED\
    );
\sum_reg[35]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => din_rdy,
      I1 => din_rdy_d,
      O => \sum_reg[35]_i_1_n_0\
    );
\sum_reg[36]\: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => data_in(15),
      A(28) => data_in(15),
      A(27) => data_in(15),
      A(26) => data_in(15),
      A(25) => data_in(15),
      A(24) => data_in(15),
      A(23) => data_in(15),
      A(22) => data_in(15),
      A(21) => data_in(15),
      A(20) => data_in(15),
      A(19) => data_in(15),
      A(18) => data_in(15),
      A(17) => data_in(15),
      A(16) => data_in(15),
      A(15 downto 0) => data_in(15 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => \NLW_sum_reg[36]_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"000000000000101110",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[36]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_sum_reg[36]_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_sum_reg[36]_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => \sum_reg[36]_i_1_n_0\,
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => \sum_reg[36]_i_1_n_0\,
      CEP => \sum_reg[36]_i_1_n_0\,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[36]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0110101",
      OVERFLOW => \NLW_sum_reg[36]_OVERFLOW_UNCONNECTED\,
      P(47 downto 0) => \NLW_sum_reg[36]_P_UNCONNECTED\(47 downto 0),
      PATTERNBDETECT => \NLW_sum_reg[36]_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_sum_reg[36]_PATTERNDETECT_UNCONNECTED\,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47) => \sum_reg_n_106_[36]\,
      PCOUT(46) => \sum_reg_n_107_[36]\,
      PCOUT(45) => \sum_reg_n_108_[36]\,
      PCOUT(44) => \sum_reg_n_109_[36]\,
      PCOUT(43) => \sum_reg_n_110_[36]\,
      PCOUT(42) => \sum_reg_n_111_[36]\,
      PCOUT(41) => \sum_reg_n_112_[36]\,
      PCOUT(40) => \sum_reg_n_113_[36]\,
      PCOUT(39) => \sum_reg_n_114_[36]\,
      PCOUT(38) => \sum_reg_n_115_[36]\,
      PCOUT(37) => \sum_reg_n_116_[36]\,
      PCOUT(36) => \sum_reg_n_117_[36]\,
      PCOUT(35) => \sum_reg_n_118_[36]\,
      PCOUT(34) => \sum_reg_n_119_[36]\,
      PCOUT(33) => \sum_reg_n_120_[36]\,
      PCOUT(32) => \sum_reg_n_121_[36]\,
      PCOUT(31) => \sum_reg_n_122_[36]\,
      PCOUT(30) => \sum_reg_n_123_[36]\,
      PCOUT(29) => \sum_reg_n_124_[36]\,
      PCOUT(28) => \sum_reg_n_125_[36]\,
      PCOUT(27) => \sum_reg_n_126_[36]\,
      PCOUT(26) => \sum_reg_n_127_[36]\,
      PCOUT(25) => \sum_reg_n_128_[36]\,
      PCOUT(24) => \sum_reg_n_129_[36]\,
      PCOUT(23) => \sum_reg_n_130_[36]\,
      PCOUT(22) => \sum_reg_n_131_[36]\,
      PCOUT(21) => \sum_reg_n_132_[36]\,
      PCOUT(20) => \sum_reg_n_133_[36]\,
      PCOUT(19) => \sum_reg_n_134_[36]\,
      PCOUT(18) => \sum_reg_n_135_[36]\,
      PCOUT(17) => \sum_reg_n_136_[36]\,
      PCOUT(16) => \sum_reg_n_137_[36]\,
      PCOUT(15) => \sum_reg_n_138_[36]\,
      PCOUT(14) => \sum_reg_n_139_[36]\,
      PCOUT(13) => \sum_reg_n_140_[36]\,
      PCOUT(12) => \sum_reg_n_141_[36]\,
      PCOUT(11) => \sum_reg_n_142_[36]\,
      PCOUT(10) => \sum_reg_n_143_[36]\,
      PCOUT(9) => \sum_reg_n_144_[36]\,
      PCOUT(8) => \sum_reg_n_145_[36]\,
      PCOUT(7) => \sum_reg_n_146_[36]\,
      PCOUT(6) => \sum_reg_n_147_[36]\,
      PCOUT(5) => \sum_reg_n_148_[36]\,
      PCOUT(4) => \sum_reg_n_149_[36]\,
      PCOUT(3) => \sum_reg_n_150_[36]\,
      PCOUT(2) => \sum_reg_n_151_[36]\,
      PCOUT(1) => \sum_reg_n_152_[36]\,
      PCOUT(0) => \sum_reg_n_153_[36]\,
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => \^rstm\,
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => \^rstm\,
      RSTP => \^rstm\,
      UNDERFLOW => \NLW_sum_reg[36]_UNDERFLOW_UNCONNECTED\
    );
\sum_reg[36]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => din_rdy,
      I1 => din_rdy_d,
      O => \sum_reg[36]_i_1_n_0\
    );
\sum_reg[3]\: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => data_in(15),
      A(28) => data_in(15),
      A(27) => data_in(15),
      A(26) => data_in(15),
      A(25) => data_in(15),
      A(24) => data_in(15),
      A(23) => data_in(15),
      A(22) => data_in(15),
      A(21) => data_in(15),
      A(20) => data_in(15),
      A(19) => data_in(15),
      A(18) => data_in(15),
      A(17) => data_in(15),
      A(16) => data_in(15),
      A(15 downto 0) => data_in(15 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => \NLW_sum_reg[3]_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"111111111110111010",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[3]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_sum_reg[3]_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_sum_reg[3]_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => \sum_reg[5]_i_1_n_0\,
      CEP => \sum_reg[5]_i_1_n_0\,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[3]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0010101",
      OVERFLOW => \NLW_sum_reg[3]_OVERFLOW_UNCONNECTED\,
      P(47 downto 32) => \NLW_sum_reg[3]_P_UNCONNECTED\(47 downto 32),
      P(31) => \sum_reg_n_74_[3]\,
      P(30) => \sum_reg_n_75_[3]\,
      P(29) => \sum_reg_n_76_[3]\,
      P(28) => \sum_reg_n_77_[3]\,
      P(27) => \sum_reg_n_78_[3]\,
      P(26) => \sum_reg_n_79_[3]\,
      P(25) => \sum_reg_n_80_[3]\,
      P(24) => \sum_reg_n_81_[3]\,
      P(23) => \sum_reg_n_82_[3]\,
      P(22) => \sum_reg_n_83_[3]\,
      P(21) => \sum_reg_n_84_[3]\,
      P(20) => \sum_reg_n_85_[3]\,
      P(19) => \sum_reg_n_86_[3]\,
      P(18) => \sum_reg_n_87_[3]\,
      P(17) => \sum_reg_n_88_[3]\,
      P(16) => \sum_reg_n_89_[3]\,
      P(15) => \sum_reg_n_90_[3]\,
      P(14) => \sum_reg_n_91_[3]\,
      P(13) => \sum_reg_n_92_[3]\,
      P(12) => \sum_reg_n_93_[3]\,
      P(11) => \sum_reg_n_94_[3]\,
      P(10) => \sum_reg_n_95_[3]\,
      P(9) => \sum_reg_n_96_[3]\,
      P(8) => \sum_reg_n_97_[3]\,
      P(7) => \sum_reg_n_98_[3]\,
      P(6) => \sum_reg_n_99_[3]\,
      P(5) => \sum_reg_n_100_[3]\,
      P(4) => \sum_reg_n_101_[3]\,
      P(3) => \sum_reg_n_102_[3]\,
      P(2) => \sum_reg_n_103_[3]\,
      P(1) => \sum_reg_n_104_[3]\,
      P(0) => \sum_reg_n_105_[3]\,
      PATTERNBDETECT => \NLW_sum_reg[3]_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_sum_reg[3]_PATTERNDETECT_UNCONNECTED\,
      PCIN(47) => \sum_reg_n_106_[4]\,
      PCIN(46) => \sum_reg_n_107_[4]\,
      PCIN(45) => \sum_reg_n_108_[4]\,
      PCIN(44) => \sum_reg_n_109_[4]\,
      PCIN(43) => \sum_reg_n_110_[4]\,
      PCIN(42) => \sum_reg_n_111_[4]\,
      PCIN(41) => \sum_reg_n_112_[4]\,
      PCIN(40) => \sum_reg_n_113_[4]\,
      PCIN(39) => \sum_reg_n_114_[4]\,
      PCIN(38) => \sum_reg_n_115_[4]\,
      PCIN(37) => \sum_reg_n_116_[4]\,
      PCIN(36) => \sum_reg_n_117_[4]\,
      PCIN(35) => \sum_reg_n_118_[4]\,
      PCIN(34) => \sum_reg_n_119_[4]\,
      PCIN(33) => \sum_reg_n_120_[4]\,
      PCIN(32) => \sum_reg_n_121_[4]\,
      PCIN(31) => \sum_reg_n_122_[4]\,
      PCIN(30) => \sum_reg_n_123_[4]\,
      PCIN(29) => \sum_reg_n_124_[4]\,
      PCIN(28) => \sum_reg_n_125_[4]\,
      PCIN(27) => \sum_reg_n_126_[4]\,
      PCIN(26) => \sum_reg_n_127_[4]\,
      PCIN(25) => \sum_reg_n_128_[4]\,
      PCIN(24) => \sum_reg_n_129_[4]\,
      PCIN(23) => \sum_reg_n_130_[4]\,
      PCIN(22) => \sum_reg_n_131_[4]\,
      PCIN(21) => \sum_reg_n_132_[4]\,
      PCIN(20) => \sum_reg_n_133_[4]\,
      PCIN(19) => \sum_reg_n_134_[4]\,
      PCIN(18) => \sum_reg_n_135_[4]\,
      PCIN(17) => \sum_reg_n_136_[4]\,
      PCIN(16) => \sum_reg_n_137_[4]\,
      PCIN(15) => \sum_reg_n_138_[4]\,
      PCIN(14) => \sum_reg_n_139_[4]\,
      PCIN(13) => \sum_reg_n_140_[4]\,
      PCIN(12) => \sum_reg_n_141_[4]\,
      PCIN(11) => \sum_reg_n_142_[4]\,
      PCIN(10) => \sum_reg_n_143_[4]\,
      PCIN(9) => \sum_reg_n_144_[4]\,
      PCIN(8) => \sum_reg_n_145_[4]\,
      PCIN(7) => \sum_reg_n_146_[4]\,
      PCIN(6) => \sum_reg_n_147_[4]\,
      PCIN(5) => \sum_reg_n_148_[4]\,
      PCIN(4) => \sum_reg_n_149_[4]\,
      PCIN(3) => \sum_reg_n_150_[4]\,
      PCIN(2) => \sum_reg_n_151_[4]\,
      PCIN(1) => \sum_reg_n_152_[4]\,
      PCIN(0) => \sum_reg_n_153_[4]\,
      PCOUT(47 downto 0) => \NLW_sum_reg[3]_PCOUT_UNCONNECTED\(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => \^rstm\,
      RSTP => \^rstm\,
      UNDERFLOW => \NLW_sum_reg[3]_UNDERFLOW_UNCONNECTED\
    );
\sum_reg[4]\: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => data_in(15),
      A(28) => data_in(15),
      A(27) => data_in(15),
      A(26) => data_in(15),
      A(25) => data_in(15),
      A(24) => data_in(15),
      A(23) => data_in(15),
      A(22) => data_in(15),
      A(21) => data_in(15),
      A(20) => data_in(15),
      A(19) => data_in(15),
      A(18) => data_in(15),
      A(17) => data_in(15),
      A(16) => data_in(15),
      A(15 downto 0) => data_in(15 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => \NLW_sum_reg[4]_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"111111111101110100",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[4]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_sum_reg[4]_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_sum_reg[4]_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => \sum_reg[5]_i_1_n_0\,
      CEP => \sum_reg[5]_i_1_n_0\,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[4]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0010101",
      OVERFLOW => \NLW_sum_reg[4]_OVERFLOW_UNCONNECTED\,
      P(47 downto 32) => \NLW_sum_reg[4]_P_UNCONNECTED\(47 downto 32),
      P(31) => \sum_reg_n_74_[4]\,
      P(30) => \sum_reg_n_75_[4]\,
      P(29) => \sum_reg_n_76_[4]\,
      P(28) => \sum_reg_n_77_[4]\,
      P(27) => \sum_reg_n_78_[4]\,
      P(26) => \sum_reg_n_79_[4]\,
      P(25) => \sum_reg_n_80_[4]\,
      P(24) => \sum_reg_n_81_[4]\,
      P(23) => \sum_reg_n_82_[4]\,
      P(22) => \sum_reg_n_83_[4]\,
      P(21) => \sum_reg_n_84_[4]\,
      P(20) => \sum_reg_n_85_[4]\,
      P(19) => \sum_reg_n_86_[4]\,
      P(18) => \sum_reg_n_87_[4]\,
      P(17) => \sum_reg_n_88_[4]\,
      P(16) => \sum_reg_n_89_[4]\,
      P(15) => \sum_reg_n_90_[4]\,
      P(14) => \sum_reg_n_91_[4]\,
      P(13) => \sum_reg_n_92_[4]\,
      P(12) => \sum_reg_n_93_[4]\,
      P(11) => \sum_reg_n_94_[4]\,
      P(10) => \sum_reg_n_95_[4]\,
      P(9) => \sum_reg_n_96_[4]\,
      P(8) => \sum_reg_n_97_[4]\,
      P(7) => \sum_reg_n_98_[4]\,
      P(6) => \sum_reg_n_99_[4]\,
      P(5) => \sum_reg_n_100_[4]\,
      P(4) => \sum_reg_n_101_[4]\,
      P(3) => \sum_reg_n_102_[4]\,
      P(2) => \sum_reg_n_103_[4]\,
      P(1) => \sum_reg_n_104_[4]\,
      P(0) => \sum_reg_n_105_[4]\,
      PATTERNBDETECT => \NLW_sum_reg[4]_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_sum_reg[4]_PATTERNDETECT_UNCONNECTED\,
      PCIN(47) => \sum_reg_n_106_[5]\,
      PCIN(46) => \sum_reg_n_107_[5]\,
      PCIN(45) => \sum_reg_n_108_[5]\,
      PCIN(44) => \sum_reg_n_109_[5]\,
      PCIN(43) => \sum_reg_n_110_[5]\,
      PCIN(42) => \sum_reg_n_111_[5]\,
      PCIN(41) => \sum_reg_n_112_[5]\,
      PCIN(40) => \sum_reg_n_113_[5]\,
      PCIN(39) => \sum_reg_n_114_[5]\,
      PCIN(38) => \sum_reg_n_115_[5]\,
      PCIN(37) => \sum_reg_n_116_[5]\,
      PCIN(36) => \sum_reg_n_117_[5]\,
      PCIN(35) => \sum_reg_n_118_[5]\,
      PCIN(34) => \sum_reg_n_119_[5]\,
      PCIN(33) => \sum_reg_n_120_[5]\,
      PCIN(32) => \sum_reg_n_121_[5]\,
      PCIN(31) => \sum_reg_n_122_[5]\,
      PCIN(30) => \sum_reg_n_123_[5]\,
      PCIN(29) => \sum_reg_n_124_[5]\,
      PCIN(28) => \sum_reg_n_125_[5]\,
      PCIN(27) => \sum_reg_n_126_[5]\,
      PCIN(26) => \sum_reg_n_127_[5]\,
      PCIN(25) => \sum_reg_n_128_[5]\,
      PCIN(24) => \sum_reg_n_129_[5]\,
      PCIN(23) => \sum_reg_n_130_[5]\,
      PCIN(22) => \sum_reg_n_131_[5]\,
      PCIN(21) => \sum_reg_n_132_[5]\,
      PCIN(20) => \sum_reg_n_133_[5]\,
      PCIN(19) => \sum_reg_n_134_[5]\,
      PCIN(18) => \sum_reg_n_135_[5]\,
      PCIN(17) => \sum_reg_n_136_[5]\,
      PCIN(16) => \sum_reg_n_137_[5]\,
      PCIN(15) => \sum_reg_n_138_[5]\,
      PCIN(14) => \sum_reg_n_139_[5]\,
      PCIN(13) => \sum_reg_n_140_[5]\,
      PCIN(12) => \sum_reg_n_141_[5]\,
      PCIN(11) => \sum_reg_n_142_[5]\,
      PCIN(10) => \sum_reg_n_143_[5]\,
      PCIN(9) => \sum_reg_n_144_[5]\,
      PCIN(8) => \sum_reg_n_145_[5]\,
      PCIN(7) => \sum_reg_n_146_[5]\,
      PCIN(6) => \sum_reg_n_147_[5]\,
      PCIN(5) => \sum_reg_n_148_[5]\,
      PCIN(4) => \sum_reg_n_149_[5]\,
      PCIN(3) => \sum_reg_n_150_[5]\,
      PCIN(2) => \sum_reg_n_151_[5]\,
      PCIN(1) => \sum_reg_n_152_[5]\,
      PCIN(0) => \sum_reg_n_153_[5]\,
      PCOUT(47) => \sum_reg_n_106_[4]\,
      PCOUT(46) => \sum_reg_n_107_[4]\,
      PCOUT(45) => \sum_reg_n_108_[4]\,
      PCOUT(44) => \sum_reg_n_109_[4]\,
      PCOUT(43) => \sum_reg_n_110_[4]\,
      PCOUT(42) => \sum_reg_n_111_[4]\,
      PCOUT(41) => \sum_reg_n_112_[4]\,
      PCOUT(40) => \sum_reg_n_113_[4]\,
      PCOUT(39) => \sum_reg_n_114_[4]\,
      PCOUT(38) => \sum_reg_n_115_[4]\,
      PCOUT(37) => \sum_reg_n_116_[4]\,
      PCOUT(36) => \sum_reg_n_117_[4]\,
      PCOUT(35) => \sum_reg_n_118_[4]\,
      PCOUT(34) => \sum_reg_n_119_[4]\,
      PCOUT(33) => \sum_reg_n_120_[4]\,
      PCOUT(32) => \sum_reg_n_121_[4]\,
      PCOUT(31) => \sum_reg_n_122_[4]\,
      PCOUT(30) => \sum_reg_n_123_[4]\,
      PCOUT(29) => \sum_reg_n_124_[4]\,
      PCOUT(28) => \sum_reg_n_125_[4]\,
      PCOUT(27) => \sum_reg_n_126_[4]\,
      PCOUT(26) => \sum_reg_n_127_[4]\,
      PCOUT(25) => \sum_reg_n_128_[4]\,
      PCOUT(24) => \sum_reg_n_129_[4]\,
      PCOUT(23) => \sum_reg_n_130_[4]\,
      PCOUT(22) => \sum_reg_n_131_[4]\,
      PCOUT(21) => \sum_reg_n_132_[4]\,
      PCOUT(20) => \sum_reg_n_133_[4]\,
      PCOUT(19) => \sum_reg_n_134_[4]\,
      PCOUT(18) => \sum_reg_n_135_[4]\,
      PCOUT(17) => \sum_reg_n_136_[4]\,
      PCOUT(16) => \sum_reg_n_137_[4]\,
      PCOUT(15) => \sum_reg_n_138_[4]\,
      PCOUT(14) => \sum_reg_n_139_[4]\,
      PCOUT(13) => \sum_reg_n_140_[4]\,
      PCOUT(12) => \sum_reg_n_141_[4]\,
      PCOUT(11) => \sum_reg_n_142_[4]\,
      PCOUT(10) => \sum_reg_n_143_[4]\,
      PCOUT(9) => \sum_reg_n_144_[4]\,
      PCOUT(8) => \sum_reg_n_145_[4]\,
      PCOUT(7) => \sum_reg_n_146_[4]\,
      PCOUT(6) => \sum_reg_n_147_[4]\,
      PCOUT(5) => \sum_reg_n_148_[4]\,
      PCOUT(4) => \sum_reg_n_149_[4]\,
      PCOUT(3) => \sum_reg_n_150_[4]\,
      PCOUT(2) => \sum_reg_n_151_[4]\,
      PCOUT(1) => \sum_reg_n_152_[4]\,
      PCOUT(0) => \sum_reg_n_153_[4]\,
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => \^rstm\,
      RSTP => \^rstm\,
      UNDERFLOW => \NLW_sum_reg[4]_UNDERFLOW_UNCONNECTED\
    );
\sum_reg[5]\: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => data_in(15),
      A(28) => data_in(15),
      A(27) => data_in(15),
      A(26) => data_in(15),
      A(25) => data_in(15),
      A(24) => data_in(15),
      A(23) => data_in(15),
      A(22) => data_in(15),
      A(21) => data_in(15),
      A(20) => data_in(15),
      A(19) => data_in(15),
      A(18) => data_in(15),
      A(17) => data_in(15),
      A(16) => data_in(15),
      A(15 downto 0) => data_in(15 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => \NLW_sum_reg[5]_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"111111111101110110",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[5]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47) => \sum_reg[7]\(31),
      C(46) => \sum_reg[7]\(31),
      C(45) => \sum_reg[7]\(31),
      C(44) => \sum_reg[7]\(31),
      C(43) => \sum_reg[7]\(31),
      C(42) => \sum_reg[7]\(31),
      C(41) => \sum_reg[7]\(31),
      C(40) => \sum_reg[7]\(31),
      C(39) => \sum_reg[7]\(31),
      C(38) => \sum_reg[7]\(31),
      C(37) => \sum_reg[7]\(31),
      C(36) => \sum_reg[7]\(31),
      C(35) => \sum_reg[7]\(31),
      C(34) => \sum_reg[7]\(31),
      C(33) => \sum_reg[7]\(31),
      C(32) => \sum_reg[7]\(31),
      C(31 downto 0) => \sum_reg[7]\(31 downto 0),
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_sum_reg[5]_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_sum_reg[5]_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => \sum_reg[5]_i_1_n_0\,
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => \sum_reg[12]_i_1_n_0\,
      CEP => \sum_reg[12]_i_1_n_0\,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[5]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0110101",
      OVERFLOW => \NLW_sum_reg[5]_OVERFLOW_UNCONNECTED\,
      P(47 downto 0) => \NLW_sum_reg[5]_P_UNCONNECTED\(47 downto 0),
      PATTERNBDETECT => \NLW_sum_reg[5]_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_sum_reg[5]_PATTERNDETECT_UNCONNECTED\,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47) => \sum_reg_n_106_[5]\,
      PCOUT(46) => \sum_reg_n_107_[5]\,
      PCOUT(45) => \sum_reg_n_108_[5]\,
      PCOUT(44) => \sum_reg_n_109_[5]\,
      PCOUT(43) => \sum_reg_n_110_[5]\,
      PCOUT(42) => \sum_reg_n_111_[5]\,
      PCOUT(41) => \sum_reg_n_112_[5]\,
      PCOUT(40) => \sum_reg_n_113_[5]\,
      PCOUT(39) => \sum_reg_n_114_[5]\,
      PCOUT(38) => \sum_reg_n_115_[5]\,
      PCOUT(37) => \sum_reg_n_116_[5]\,
      PCOUT(36) => \sum_reg_n_117_[5]\,
      PCOUT(35) => \sum_reg_n_118_[5]\,
      PCOUT(34) => \sum_reg_n_119_[5]\,
      PCOUT(33) => \sum_reg_n_120_[5]\,
      PCOUT(32) => \sum_reg_n_121_[5]\,
      PCOUT(31) => \sum_reg_n_122_[5]\,
      PCOUT(30) => \sum_reg_n_123_[5]\,
      PCOUT(29) => \sum_reg_n_124_[5]\,
      PCOUT(28) => \sum_reg_n_125_[5]\,
      PCOUT(27) => \sum_reg_n_126_[5]\,
      PCOUT(26) => \sum_reg_n_127_[5]\,
      PCOUT(25) => \sum_reg_n_128_[5]\,
      PCOUT(24) => \sum_reg_n_129_[5]\,
      PCOUT(23) => \sum_reg_n_130_[5]\,
      PCOUT(22) => \sum_reg_n_131_[5]\,
      PCOUT(21) => \sum_reg_n_132_[5]\,
      PCOUT(20) => \sum_reg_n_133_[5]\,
      PCOUT(19) => \sum_reg_n_134_[5]\,
      PCOUT(18) => \sum_reg_n_135_[5]\,
      PCOUT(17) => \sum_reg_n_136_[5]\,
      PCOUT(16) => \sum_reg_n_137_[5]\,
      PCOUT(15) => \sum_reg_n_138_[5]\,
      PCOUT(14) => \sum_reg_n_139_[5]\,
      PCOUT(13) => \sum_reg_n_140_[5]\,
      PCOUT(12) => \sum_reg_n_141_[5]\,
      PCOUT(11) => \sum_reg_n_142_[5]\,
      PCOUT(10) => \sum_reg_n_143_[5]\,
      PCOUT(9) => \sum_reg_n_144_[5]\,
      PCOUT(8) => \sum_reg_n_145_[5]\,
      PCOUT(7) => \sum_reg_n_146_[5]\,
      PCOUT(6) => \sum_reg_n_147_[5]\,
      PCOUT(5) => \sum_reg_n_148_[5]\,
      PCOUT(4) => \sum_reg_n_149_[5]\,
      PCOUT(3) => \sum_reg_n_150_[5]\,
      PCOUT(2) => \sum_reg_n_151_[5]\,
      PCOUT(1) => \sum_reg_n_152_[5]\,
      PCOUT(0) => \sum_reg_n_153_[5]\,
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => \^rstm\,
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => \^rstm\,
      RSTP => \^rstm\,
      UNDERFLOW => \NLW_sum_reg[5]_UNDERFLOW_UNCONNECTED\
    );
\sum_reg[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => din_rdy,
      I1 => din_rdy_d,
      O => \sum_reg[5]_i_1_n_0\
    );
\sum_reg[7][0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_105_[8]\,
      Q => \sum_reg[7]\(0),
      R => \^rstm\
    );
\sum_reg[7][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_0_out(10),
      Q => \sum_reg[7]\(10),
      R => \^rstm\
    );
\sum_reg[7][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_0_out(11),
      Q => \sum_reg[7]\(11),
      R => \^rstm\
    );
\sum_reg[7][11]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \sum_reg[7][11]_i_1_n_0\,
      CO(2) => \sum_reg[7][11]_i_1_n_1\,
      CO(1) => \sum_reg[7][11]_i_1_n_2\,
      CO(0) => \sum_reg[7][11]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \sum_reg_n_94_[8]\,
      DI(2) => \sum_reg_n_95_[8]\,
      DI(1) => \sum_reg_n_96_[8]\,
      DI(0) => \sum_reg_n_97_[8]\,
      O(3 downto 0) => p_0_out(11 downto 8),
      S(3) => \sum[7][11]_i_2_n_0\,
      S(2) => \sum[7][11]_i_3_n_0\,
      S(1) => \sum[7][11]_i_4_n_0\,
      S(0) => \sum[7][11]_i_5_n_0\
    );
\sum_reg[7][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_0_out(12),
      Q => \sum_reg[7]\(12),
      R => \^rstm\
    );
\sum_reg[7][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_0_out(13),
      Q => \sum_reg[7]\(13),
      R => \^rstm\
    );
\sum_reg[7][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_0_out(14),
      Q => \sum_reg[7]\(14),
      R => \^rstm\
    );
\sum_reg[7][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_0_out(15),
      Q => \sum_reg[7]\(15),
      R => \^rstm\
    );
\sum_reg[7][15]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \sum_reg[7][11]_i_1_n_0\,
      CO(3) => \sum_reg[7][15]_i_1_n_0\,
      CO(2) => \sum_reg[7][15]_i_1_n_1\,
      CO(1) => \sum_reg[7][15]_i_1_n_2\,
      CO(0) => \sum_reg[7][15]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \sum_reg_n_90_[8]\,
      DI(2) => \sum_reg_n_91_[8]\,
      DI(1) => \sum_reg_n_92_[8]\,
      DI(0) => \sum_reg_n_93_[8]\,
      O(3 downto 0) => p_0_out(15 downto 12),
      S(3) => \sum[7][15]_i_2_n_0\,
      S(2) => \sum[7][15]_i_3_n_0\,
      S(1) => \sum[7][15]_i_4_n_0\,
      S(0) => \sum[7][15]_i_5_n_0\
    );
\sum_reg[7][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_0_out(16),
      Q => \sum_reg[7]\(16),
      R => \^rstm\
    );
\sum_reg[7][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_0_out(17),
      Q => \sum_reg[7]\(17),
      R => \^rstm\
    );
\sum_reg[7][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_0_out(18),
      Q => \sum_reg[7]\(18),
      R => \^rstm\
    );
\sum_reg[7][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_0_out(19),
      Q => \sum_reg[7]\(19),
      R => \^rstm\
    );
\sum_reg[7][19]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \sum_reg[7][15]_i_1_n_0\,
      CO(3) => \sum_reg[7][19]_i_1_n_0\,
      CO(2) => \sum_reg[7][19]_i_1_n_1\,
      CO(1) => \sum_reg[7][19]_i_1_n_2\,
      CO(0) => \sum_reg[7][19]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \sum_reg_n_86_[8]\,
      DI(2) => \sum_reg_n_87_[8]\,
      DI(1) => \sum_reg_n_88_[8]\,
      DI(0) => \sum_reg_n_89_[8]\,
      O(3 downto 0) => p_0_out(19 downto 16),
      S(3) => \sum[7][19]_i_2_n_0\,
      S(2) => \sum[7][19]_i_3_n_0\,
      S(1) => \sum[7][19]_i_4_n_0\,
      S(0) => \sum[7][19]_i_5_n_0\
    );
\sum_reg[7][1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_104_[8]\,
      Q => \sum_reg[7]\(1),
      R => \^rstm\
    );
\sum_reg[7][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_0_out(20),
      Q => \sum_reg[7]\(20),
      R => \^rstm\
    );
\sum_reg[7][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_0_out(21),
      Q => \sum_reg[7]\(21),
      R => \^rstm\
    );
\sum_reg[7][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_0_out(22),
      Q => \sum_reg[7]\(22),
      R => \^rstm\
    );
\sum_reg[7][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_0_out(23),
      Q => \sum_reg[7]\(23),
      R => \^rstm\
    );
\sum_reg[7][23]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \sum_reg[7][19]_i_1_n_0\,
      CO(3) => \sum_reg[7][23]_i_1_n_0\,
      CO(2) => \sum_reg[7][23]_i_1_n_1\,
      CO(1) => \sum_reg[7][23]_i_1_n_2\,
      CO(0) => \sum_reg[7][23]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \sum_reg_n_82_[8]\,
      DI(2) => \sum_reg_n_83_[8]\,
      DI(1) => \sum_reg_n_84_[8]\,
      DI(0) => \sum_reg_n_85_[8]\,
      O(3 downto 0) => p_0_out(23 downto 20),
      S(3) => \sum[7][23]_i_2_n_0\,
      S(2) => \sum[7][23]_i_3_n_0\,
      S(1) => \sum[7][23]_i_4_n_0\,
      S(0) => \sum[7][23]_i_5_n_0\
    );
\sum_reg[7][24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_0_out(24),
      Q => \sum_reg[7]\(24),
      R => \^rstm\
    );
\sum_reg[7][25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_0_out(25),
      Q => \sum_reg[7]\(25),
      R => \^rstm\
    );
\sum_reg[7][26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_0_out(26),
      Q => \sum_reg[7]\(26),
      R => \^rstm\
    );
\sum_reg[7][27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_0_out(27),
      Q => \sum_reg[7]\(27),
      R => \^rstm\
    );
\sum_reg[7][27]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \sum_reg[7][23]_i_1_n_0\,
      CO(3) => \sum_reg[7][27]_i_1_n_0\,
      CO(2) => \sum_reg[7][27]_i_1_n_1\,
      CO(1) => \sum_reg[7][27]_i_1_n_2\,
      CO(0) => \sum_reg[7][27]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \sum_reg_n_79_[8]\,
      DI(2) => \sum[7][27]_i_2_n_0\,
      DI(1) => \samples_reg[7]\(25),
      DI(0) => \sum_reg_n_81_[8]\,
      O(3 downto 0) => p_0_out(27 downto 24),
      S(3) => \sum[7][27]_i_3_n_0\,
      S(2) => \sum[7][27]_i_4_n_0\,
      S(1) => \sum[7][27]_i_5_n_0\,
      S(0) => \sum[7][27]_i_6_n_0\
    );
\sum_reg[7][28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_0_out(28),
      Q => \sum_reg[7]\(28),
      R => \^rstm\
    );
\sum_reg[7][29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_0_out(29),
      Q => \sum_reg[7]\(29),
      R => \^rstm\
    );
\sum_reg[7][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_103_[8]\,
      Q => \sum_reg[7]\(2),
      R => \^rstm\
    );
\sum_reg[7][30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_0_out(30),
      Q => \sum_reg[7]\(30),
      R => \^rstm\
    );
\sum_reg[7][31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_0_out(31),
      Q => \sum_reg[7]\(31),
      R => \^rstm\
    );
\sum_reg[7][31]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \sum_reg[7][27]_i_1_n_0\,
      CO(3) => \NLW_sum_reg[7][31]_i_1_CO_UNCONNECTED\(3),
      CO(2) => \sum_reg[7][31]_i_1_n_1\,
      CO(1) => \sum_reg[7][31]_i_1_n_2\,
      CO(0) => \sum_reg[7][31]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => \sum_reg_n_76_[8]\,
      DI(1) => \sum_reg_n_77_[8]\,
      DI(0) => \sum_reg_n_78_[8]\,
      O(3 downto 0) => p_0_out(31 downto 28),
      S(3) => \sum[7][31]_i_2_n_0\,
      S(2) => \sum[7][31]_i_3_n_0\,
      S(1) => \sum[7][31]_i_4_n_0\,
      S(0) => \sum[7][31]_i_5_n_0\
    );
\sum_reg[7][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_102_[8]\,
      Q => \sum_reg[7]\(3),
      R => \^rstm\
    );
\sum_reg[7][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_101_[8]\,
      Q => \sum_reg[7]\(4),
      R => \^rstm\
    );
\sum_reg[7][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_100_[8]\,
      Q => \sum_reg[7]\(5),
      R => \^rstm\
    );
\sum_reg[7][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_99_[8]\,
      Q => \sum_reg[7]\(6),
      R => \^rstm\
    );
\sum_reg[7][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_n_98_[8]\,
      Q => \sum_reg[7]\(7),
      R => \^rstm\
    );
\sum_reg[7][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_0_out(8),
      Q => \sum_reg[7]\(8),
      R => \^rstm\
    );
\sum_reg[7][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_0_out(9),
      Q => \sum_reg[7]\(9),
      R => \^rstm\
    );
\sum_reg[8]\: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => data_in(15),
      A(28) => data_in(15),
      A(27) => data_in(15),
      A(26) => data_in(15),
      A(25) => data_in(15),
      A(24) => data_in(15),
      A(23) => data_in(15),
      A(22) => data_in(15),
      A(21) => data_in(15),
      A(20) => data_in(15),
      A(19) => data_in(15),
      A(18) => data_in(15),
      A(17) => data_in(15),
      A(16) => data_in(15),
      A(15 downto 0) => data_in(15 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => \NLW_sum_reg[8]_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"000000000111011111",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[8]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_sum_reg[8]_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_sum_reg[8]_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => \sum_reg[12]_i_1_n_0\,
      CEP => \sum_reg[12]_i_1_n_0\,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[8]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0010101",
      OVERFLOW => \NLW_sum_reg[8]_OVERFLOW_UNCONNECTED\,
      P(47 downto 32) => \NLW_sum_reg[8]_P_UNCONNECTED\(47 downto 32),
      P(31) => \sum_reg_n_74_[8]\,
      P(30) => \sum_reg_n_75_[8]\,
      P(29) => \sum_reg_n_76_[8]\,
      P(28) => \sum_reg_n_77_[8]\,
      P(27) => \sum_reg_n_78_[8]\,
      P(26) => \sum_reg_n_79_[8]\,
      P(25) => \sum_reg_n_80_[8]\,
      P(24) => \sum_reg_n_81_[8]\,
      P(23) => \sum_reg_n_82_[8]\,
      P(22) => \sum_reg_n_83_[8]\,
      P(21) => \sum_reg_n_84_[8]\,
      P(20) => \sum_reg_n_85_[8]\,
      P(19) => \sum_reg_n_86_[8]\,
      P(18) => \sum_reg_n_87_[8]\,
      P(17) => \sum_reg_n_88_[8]\,
      P(16) => \sum_reg_n_89_[8]\,
      P(15) => \sum_reg_n_90_[8]\,
      P(14) => \sum_reg_n_91_[8]\,
      P(13) => \sum_reg_n_92_[8]\,
      P(12) => \sum_reg_n_93_[8]\,
      P(11) => \sum_reg_n_94_[8]\,
      P(10) => \sum_reg_n_95_[8]\,
      P(9) => \sum_reg_n_96_[8]\,
      P(8) => \sum_reg_n_97_[8]\,
      P(7) => \sum_reg_n_98_[8]\,
      P(6) => \sum_reg_n_99_[8]\,
      P(5) => \sum_reg_n_100_[8]\,
      P(4) => \sum_reg_n_101_[8]\,
      P(3) => \sum_reg_n_102_[8]\,
      P(2) => \sum_reg_n_103_[8]\,
      P(1) => \sum_reg_n_104_[8]\,
      P(0) => \sum_reg_n_105_[8]\,
      PATTERNBDETECT => \NLW_sum_reg[8]_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_sum_reg[8]_PATTERNDETECT_UNCONNECTED\,
      PCIN(47) => \sum_reg_n_106_[9]\,
      PCIN(46) => \sum_reg_n_107_[9]\,
      PCIN(45) => \sum_reg_n_108_[9]\,
      PCIN(44) => \sum_reg_n_109_[9]\,
      PCIN(43) => \sum_reg_n_110_[9]\,
      PCIN(42) => \sum_reg_n_111_[9]\,
      PCIN(41) => \sum_reg_n_112_[9]\,
      PCIN(40) => \sum_reg_n_113_[9]\,
      PCIN(39) => \sum_reg_n_114_[9]\,
      PCIN(38) => \sum_reg_n_115_[9]\,
      PCIN(37) => \sum_reg_n_116_[9]\,
      PCIN(36) => \sum_reg_n_117_[9]\,
      PCIN(35) => \sum_reg_n_118_[9]\,
      PCIN(34) => \sum_reg_n_119_[9]\,
      PCIN(33) => \sum_reg_n_120_[9]\,
      PCIN(32) => \sum_reg_n_121_[9]\,
      PCIN(31) => \sum_reg_n_122_[9]\,
      PCIN(30) => \sum_reg_n_123_[9]\,
      PCIN(29) => \sum_reg_n_124_[9]\,
      PCIN(28) => \sum_reg_n_125_[9]\,
      PCIN(27) => \sum_reg_n_126_[9]\,
      PCIN(26) => \sum_reg_n_127_[9]\,
      PCIN(25) => \sum_reg_n_128_[9]\,
      PCIN(24) => \sum_reg_n_129_[9]\,
      PCIN(23) => \sum_reg_n_130_[9]\,
      PCIN(22) => \sum_reg_n_131_[9]\,
      PCIN(21) => \sum_reg_n_132_[9]\,
      PCIN(20) => \sum_reg_n_133_[9]\,
      PCIN(19) => \sum_reg_n_134_[9]\,
      PCIN(18) => \sum_reg_n_135_[9]\,
      PCIN(17) => \sum_reg_n_136_[9]\,
      PCIN(16) => \sum_reg_n_137_[9]\,
      PCIN(15) => \sum_reg_n_138_[9]\,
      PCIN(14) => \sum_reg_n_139_[9]\,
      PCIN(13) => \sum_reg_n_140_[9]\,
      PCIN(12) => \sum_reg_n_141_[9]\,
      PCIN(11) => \sum_reg_n_142_[9]\,
      PCIN(10) => \sum_reg_n_143_[9]\,
      PCIN(9) => \sum_reg_n_144_[9]\,
      PCIN(8) => \sum_reg_n_145_[9]\,
      PCIN(7) => \sum_reg_n_146_[9]\,
      PCIN(6) => \sum_reg_n_147_[9]\,
      PCIN(5) => \sum_reg_n_148_[9]\,
      PCIN(4) => \sum_reg_n_149_[9]\,
      PCIN(3) => \sum_reg_n_150_[9]\,
      PCIN(2) => \sum_reg_n_151_[9]\,
      PCIN(1) => \sum_reg_n_152_[9]\,
      PCIN(0) => \sum_reg_n_153_[9]\,
      PCOUT(47 downto 0) => \NLW_sum_reg[8]_PCOUT_UNCONNECTED\(47 downto 0),
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => '0',
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => \^rstm\,
      RSTP => \^rstm\,
      UNDERFLOW => \NLW_sum_reg[8]_UNDERFLOW_UNCONNECTED\
    );
\sum_reg[9]\: unisim.vcomponents.DSP48E1
    generic map(
      ACASCREG => 0,
      ADREG => 1,
      ALUMODEREG => 0,
      AREG => 0,
      AUTORESET_PATDET => "NO_RESET",
      A_INPUT => "DIRECT",
      BCASCREG => 0,
      BREG => 0,
      B_INPUT => "DIRECT",
      CARRYINREG => 0,
      CARRYINSELREG => 0,
      CREG => 1,
      DREG => 1,
      INMODEREG => 0,
      MASK => X"3FFFFFFFFFFF",
      MREG => 1,
      OPMODEREG => 0,
      PATTERN => X"000000000000",
      PREG => 1,
      SEL_MASK => "MASK",
      SEL_PATTERN => "PATTERN",
      USE_DPORT => false,
      USE_MULT => "MULTIPLY",
      USE_PATTERN_DETECT => "NO_PATDET",
      USE_SIMD => "ONE48"
    )
        port map (
      A(29) => data_in(15),
      A(28) => data_in(15),
      A(27) => data_in(15),
      A(26) => data_in(15),
      A(25) => data_in(15),
      A(24) => data_in(15),
      A(23) => data_in(15),
      A(22) => data_in(15),
      A(21) => data_in(15),
      A(20) => data_in(15),
      A(19) => data_in(15),
      A(18) => data_in(15),
      A(17) => data_in(15),
      A(16) => data_in(15),
      A(15 downto 0) => data_in(15 downto 0),
      ACIN(29 downto 0) => B"000000000000000000000000000000",
      ACOUT(29 downto 0) => \NLW_sum_reg[9]_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"000000000110111010",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[9]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47) => \sum_reg_n_74_[11]\,
      C(46) => \sum_reg_n_74_[11]\,
      C(45) => \sum_reg_n_74_[11]\,
      C(44) => \sum_reg_n_74_[11]\,
      C(43) => \sum_reg_n_74_[11]\,
      C(42) => \sum_reg_n_74_[11]\,
      C(41) => \sum_reg_n_74_[11]\,
      C(40) => \sum_reg_n_74_[11]\,
      C(39) => \sum_reg_n_74_[11]\,
      C(38) => \sum_reg_n_74_[11]\,
      C(37) => \sum_reg_n_74_[11]\,
      C(36) => \sum_reg_n_74_[11]\,
      C(35) => \sum_reg_n_74_[11]\,
      C(34) => \sum_reg_n_74_[11]\,
      C(33) => \sum_reg_n_74_[11]\,
      C(32) => \sum_reg_n_74_[11]\,
      C(31) => \sum_reg_n_74_[11]\,
      C(30) => \sum_reg_n_75_[11]\,
      C(29) => \sum_reg_n_76_[11]\,
      C(28) => \sum_reg_n_77_[11]\,
      C(27) => \sum_reg_n_78_[11]\,
      C(26) => \sum_reg_n_79_[11]\,
      C(25) => \sum_reg_n_80_[11]\,
      C(24) => \sum_reg_n_81_[11]\,
      C(23) => \sum_reg_n_82_[11]\,
      C(22) => \sum_reg_n_83_[11]\,
      C(21) => \sum_reg_n_84_[11]\,
      C(20) => \sum_reg_n_85_[11]\,
      C(19) => \sum_reg_n_86_[11]\,
      C(18) => \sum_reg_n_87_[11]\,
      C(17) => \sum_reg_n_88_[11]\,
      C(16) => \sum_reg_n_89_[11]\,
      C(15) => \sum_reg_n_90_[11]\,
      C(14) => \sum_reg_n_91_[11]\,
      C(13) => \sum_reg_n_92_[11]\,
      C(12) => \sum_reg_n_93_[11]\,
      C(11) => \sum_reg_n_94_[11]\,
      C(10) => \sum_reg_n_95_[11]\,
      C(9) => \sum_reg_n_96_[11]\,
      C(8) => \sum_reg_n_97_[11]\,
      C(7) => \sum_reg_n_98_[11]\,
      C(6) => \sum_reg_n_99_[11]\,
      C(5) => \sum_reg_n_100_[11]\,
      C(4) => \sum_reg_n_101_[11]\,
      C(3) => \sum_reg_n_102_[11]\,
      C(2) => \sum_reg_n_103_[11]\,
      C(1) => \sum_reg_n_104_[11]\,
      C(0) => \sum_reg_n_105_[11]\,
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_sum_reg[9]_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_sum_reg[9]_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => \sum_reg[12]_i_1_n_0\,
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => \sum_reg[12]_i_1_n_0\,
      CEP => \sum_reg[12]_i_1_n_0\,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[9]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0110101",
      OVERFLOW => \NLW_sum_reg[9]_OVERFLOW_UNCONNECTED\,
      P(47 downto 0) => \NLW_sum_reg[9]_P_UNCONNECTED\(47 downto 0),
      PATTERNBDETECT => \NLW_sum_reg[9]_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_sum_reg[9]_PATTERNDETECT_UNCONNECTED\,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47) => \sum_reg_n_106_[9]\,
      PCOUT(46) => \sum_reg_n_107_[9]\,
      PCOUT(45) => \sum_reg_n_108_[9]\,
      PCOUT(44) => \sum_reg_n_109_[9]\,
      PCOUT(43) => \sum_reg_n_110_[9]\,
      PCOUT(42) => \sum_reg_n_111_[9]\,
      PCOUT(41) => \sum_reg_n_112_[9]\,
      PCOUT(40) => \sum_reg_n_113_[9]\,
      PCOUT(39) => \sum_reg_n_114_[9]\,
      PCOUT(38) => \sum_reg_n_115_[9]\,
      PCOUT(37) => \sum_reg_n_116_[9]\,
      PCOUT(36) => \sum_reg_n_117_[9]\,
      PCOUT(35) => \sum_reg_n_118_[9]\,
      PCOUT(34) => \sum_reg_n_119_[9]\,
      PCOUT(33) => \sum_reg_n_120_[9]\,
      PCOUT(32) => \sum_reg_n_121_[9]\,
      PCOUT(31) => \sum_reg_n_122_[9]\,
      PCOUT(30) => \sum_reg_n_123_[9]\,
      PCOUT(29) => \sum_reg_n_124_[9]\,
      PCOUT(28) => \sum_reg_n_125_[9]\,
      PCOUT(27) => \sum_reg_n_126_[9]\,
      PCOUT(26) => \sum_reg_n_127_[9]\,
      PCOUT(25) => \sum_reg_n_128_[9]\,
      PCOUT(24) => \sum_reg_n_129_[9]\,
      PCOUT(23) => \sum_reg_n_130_[9]\,
      PCOUT(22) => \sum_reg_n_131_[9]\,
      PCOUT(21) => \sum_reg_n_132_[9]\,
      PCOUT(20) => \sum_reg_n_133_[9]\,
      PCOUT(19) => \sum_reg_n_134_[9]\,
      PCOUT(18) => \sum_reg_n_135_[9]\,
      PCOUT(17) => \sum_reg_n_136_[9]\,
      PCOUT(16) => \sum_reg_n_137_[9]\,
      PCOUT(15) => \sum_reg_n_138_[9]\,
      PCOUT(14) => \sum_reg_n_139_[9]\,
      PCOUT(13) => \sum_reg_n_140_[9]\,
      PCOUT(12) => \sum_reg_n_141_[9]\,
      PCOUT(11) => \sum_reg_n_142_[9]\,
      PCOUT(10) => \sum_reg_n_143_[9]\,
      PCOUT(9) => \sum_reg_n_144_[9]\,
      PCOUT(8) => \sum_reg_n_145_[9]\,
      PCOUT(7) => \sum_reg_n_146_[9]\,
      PCOUT(6) => \sum_reg_n_147_[9]\,
      PCOUT(5) => \sum_reg_n_148_[9]\,
      PCOUT(4) => \sum_reg_n_149_[9]\,
      PCOUT(3) => \sum_reg_n_150_[9]\,
      PCOUT(2) => \sum_reg_n_151_[9]\,
      PCOUT(1) => \sum_reg_n_152_[9]\,
      PCOUT(0) => \sum_reg_n_153_[9]\,
      RSTA => '0',
      RSTALLCARRYIN => '0',
      RSTALUMODE => '0',
      RSTB => '0',
      RSTC => \^rstm\,
      RSTCTRL => '0',
      RSTD => '0',
      RSTINMODE => '0',
      RSTM => \^rstm\,
      RSTP => \^rstm\,
      UNDERFLOW => \NLW_sum_reg[9]_UNDERFLOW_UNCONNECTED\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_Decim4 is
  port (
    dout_rdy : out STD_LOGIC;
    data_out : out STD_LOGIC_VECTOR ( 15 downto 0 );
    din_rdy : in STD_LOGIC;
    en : in STD_LOGIC;
    data_in : in STD_LOGIC_VECTOR ( 15 downto 0 );
    clk : in STD_LOGIC;
    reset_n : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_Decim4;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_Decim4 is
  signal RSTM : STD_LOGIC;
  signal din_rdy_d : STD_LOGIC;
  signal dout_rdy_flg_i_1_n_0 : STD_LOGIC;
  signal dout_rdy_flg_reg_n_0 : STD_LOGIC;
  signal sample_count : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \sample_count[0]_i_1_n_0\ : STD_LOGIC;
  signal \sample_count[1]_i_1_n_0\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \sample_count[0]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \sample_count[1]_i_1\ : label is "soft_lutpair8";
begin
din_rdy_d_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => RSTM,
      D => din_rdy,
      Q => din_rdy_d
    );
dout_rdy_INST_0: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => dout_rdy_flg_reg_n_0,
      I1 => en,
      I2 => din_rdy,
      O => dout_rdy
    );
dout_rdy_flg_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FDDD000020000000"
    )
        port map (
      I0 => din_rdy,
      I1 => din_rdy_d,
      I2 => sample_count(1),
      I3 => sample_count(0),
      I4 => en,
      I5 => dout_rdy_flg_reg_n_0,
      O => dout_rdy_flg_i_1_n_0
    );
dout_rdy_flg_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => RSTM,
      D => dout_rdy_flg_i_1_n_0,
      Q => dout_rdy_flg_reg_n_0
    );
fir_filter_inst: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fir_filter
     port map (
      RSTM => RSTM,
      clk => clk,
      data_in(15 downto 0) => data_in(15 downto 0),
      data_out(15 downto 0) => data_out(15 downto 0),
      din_rdy => din_rdy,
      din_rdy_d => din_rdy_d,
      en => en,
      reset_n => reset_n
    );
\sample_count[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"DF20"
    )
        port map (
      I0 => din_rdy,
      I1 => din_rdy_d,
      I2 => en,
      I3 => sample_count(0),
      O => \sample_count[0]_i_1_n_0\
    );
\sample_count[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"DFFF2000"
    )
        port map (
      I0 => din_rdy,
      I1 => din_rdy_d,
      I2 => sample_count(0),
      I3 => en,
      I4 => sample_count(1),
      O => \sample_count[1]_i_1_n_0\
    );
\sample_count_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => RSTM,
      D => \sample_count[0]_i_1_n_0\,
      Q => sample_count(0)
    );
\sample_count_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => RSTM,
      D => \sample_count[1]_i_1_n_0\,
      Q => sample_count(1)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  port (
    clk : in STD_LOGIC;
    reset_n : in STD_LOGIC;
    data_in : in STD_LOGIC_VECTOR ( 15 downto 0 );
    data_out : out STD_LOGIC_VECTOR ( 15 downto 0 );
    din_rdy : in STD_LOGIC;
    dout_rdy : out STD_LOGIC;
    en : in STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "adcv3_Decim4_0_0,Decim4,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "Decim4,Vivado 2024.1.2";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN adcv3_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of reset_n : signal is "xilinx.com:signal:reset:1.0 reset_n RST";
  attribute X_INTERFACE_PARAMETER of reset_n : signal is "XIL_INTERFACENAME reset_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
inst: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_Decim4
     port map (
      clk => clk,
      data_in(15 downto 0) => data_in(15 downto 0),
      data_out(15 downto 0) => data_out(15 downto 0),
      din_rdy => din_rdy,
      dout_rdy => dout_rdy,
      en => en,
      reset_n => reset_n
    );
end STRUCTURE;
