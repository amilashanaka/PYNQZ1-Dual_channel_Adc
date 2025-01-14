-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2024.1.2 (win64) Build 5164865 Thu Sep  5 14:37:11 MDT 2024
-- Date        : Mon Jan 13 14:04:32 2025
-- Host        : DonGun running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ adcv3_Decim2_0_0_sim_netlist.vhdl
-- Design      : adcv3_Decim2_0_0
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
  signal \sum_reg_n_100_[0]\ : STD_LOGIC;
  signal \sum_reg_n_100_[12]\ : STD_LOGIC;
  signal \sum_reg_n_100_[14]\ : STD_LOGIC;
  signal \sum_reg_n_100_[16]\ : STD_LOGIC;
  signal \sum_reg_n_100_[18]\ : STD_LOGIC;
  signal \sum_reg_n_100_[2]\ : STD_LOGIC;
  signal \sum_reg_n_100_[4]\ : STD_LOGIC;
  signal \sum_reg_n_100_[6]\ : STD_LOGIC;
  signal \sum_reg_n_100_[8]\ : STD_LOGIC;
  signal \sum_reg_n_100_[9]\ : STD_LOGIC;
  signal \sum_reg_n_101_[0]\ : STD_LOGIC;
  signal \sum_reg_n_101_[12]\ : STD_LOGIC;
  signal \sum_reg_n_101_[14]\ : STD_LOGIC;
  signal \sum_reg_n_101_[16]\ : STD_LOGIC;
  signal \sum_reg_n_101_[18]\ : STD_LOGIC;
  signal \sum_reg_n_101_[2]\ : STD_LOGIC;
  signal \sum_reg_n_101_[4]\ : STD_LOGIC;
  signal \sum_reg_n_101_[6]\ : STD_LOGIC;
  signal \sum_reg_n_101_[8]\ : STD_LOGIC;
  signal \sum_reg_n_101_[9]\ : STD_LOGIC;
  signal \sum_reg_n_102_[0]\ : STD_LOGIC;
  signal \sum_reg_n_102_[12]\ : STD_LOGIC;
  signal \sum_reg_n_102_[14]\ : STD_LOGIC;
  signal \sum_reg_n_102_[16]\ : STD_LOGIC;
  signal \sum_reg_n_102_[18]\ : STD_LOGIC;
  signal \sum_reg_n_102_[2]\ : STD_LOGIC;
  signal \sum_reg_n_102_[4]\ : STD_LOGIC;
  signal \sum_reg_n_102_[6]\ : STD_LOGIC;
  signal \sum_reg_n_102_[8]\ : STD_LOGIC;
  signal \sum_reg_n_102_[9]\ : STD_LOGIC;
  signal \sum_reg_n_103_[0]\ : STD_LOGIC;
  signal \sum_reg_n_103_[12]\ : STD_LOGIC;
  signal \sum_reg_n_103_[14]\ : STD_LOGIC;
  signal \sum_reg_n_103_[16]\ : STD_LOGIC;
  signal \sum_reg_n_103_[18]\ : STD_LOGIC;
  signal \sum_reg_n_103_[2]\ : STD_LOGIC;
  signal \sum_reg_n_103_[4]\ : STD_LOGIC;
  signal \sum_reg_n_103_[6]\ : STD_LOGIC;
  signal \sum_reg_n_103_[8]\ : STD_LOGIC;
  signal \sum_reg_n_103_[9]\ : STD_LOGIC;
  signal \sum_reg_n_104_[0]\ : STD_LOGIC;
  signal \sum_reg_n_104_[12]\ : STD_LOGIC;
  signal \sum_reg_n_104_[14]\ : STD_LOGIC;
  signal \sum_reg_n_104_[16]\ : STD_LOGIC;
  signal \sum_reg_n_104_[18]\ : STD_LOGIC;
  signal \sum_reg_n_104_[2]\ : STD_LOGIC;
  signal \sum_reg_n_104_[4]\ : STD_LOGIC;
  signal \sum_reg_n_104_[6]\ : STD_LOGIC;
  signal \sum_reg_n_104_[8]\ : STD_LOGIC;
  signal \sum_reg_n_104_[9]\ : STD_LOGIC;
  signal \sum_reg_n_105_[0]\ : STD_LOGIC;
  signal \sum_reg_n_105_[12]\ : STD_LOGIC;
  signal \sum_reg_n_105_[14]\ : STD_LOGIC;
  signal \sum_reg_n_105_[16]\ : STD_LOGIC;
  signal \sum_reg_n_105_[18]\ : STD_LOGIC;
  signal \sum_reg_n_105_[2]\ : STD_LOGIC;
  signal \sum_reg_n_105_[4]\ : STD_LOGIC;
  signal \sum_reg_n_105_[6]\ : STD_LOGIC;
  signal \sum_reg_n_105_[8]\ : STD_LOGIC;
  signal \sum_reg_n_105_[9]\ : STD_LOGIC;
  signal \sum_reg_n_106_[10]\ : STD_LOGIC;
  signal \sum_reg_n_106_[9]\ : STD_LOGIC;
  signal \sum_reg_n_107_[10]\ : STD_LOGIC;
  signal \sum_reg_n_107_[9]\ : STD_LOGIC;
  signal \sum_reg_n_108_[10]\ : STD_LOGIC;
  signal \sum_reg_n_108_[9]\ : STD_LOGIC;
  signal \sum_reg_n_109_[10]\ : STD_LOGIC;
  signal \sum_reg_n_109_[9]\ : STD_LOGIC;
  signal \sum_reg_n_110_[10]\ : STD_LOGIC;
  signal \sum_reg_n_110_[9]\ : STD_LOGIC;
  signal \sum_reg_n_111_[10]\ : STD_LOGIC;
  signal \sum_reg_n_111_[9]\ : STD_LOGIC;
  signal \sum_reg_n_112_[10]\ : STD_LOGIC;
  signal \sum_reg_n_112_[9]\ : STD_LOGIC;
  signal \sum_reg_n_113_[10]\ : STD_LOGIC;
  signal \sum_reg_n_113_[9]\ : STD_LOGIC;
  signal \sum_reg_n_114_[10]\ : STD_LOGIC;
  signal \sum_reg_n_114_[9]\ : STD_LOGIC;
  signal \sum_reg_n_115_[10]\ : STD_LOGIC;
  signal \sum_reg_n_115_[9]\ : STD_LOGIC;
  signal \sum_reg_n_116_[10]\ : STD_LOGIC;
  signal \sum_reg_n_116_[9]\ : STD_LOGIC;
  signal \sum_reg_n_117_[10]\ : STD_LOGIC;
  signal \sum_reg_n_117_[9]\ : STD_LOGIC;
  signal \sum_reg_n_118_[10]\ : STD_LOGIC;
  signal \sum_reg_n_118_[9]\ : STD_LOGIC;
  signal \sum_reg_n_119_[10]\ : STD_LOGIC;
  signal \sum_reg_n_119_[9]\ : STD_LOGIC;
  signal \sum_reg_n_120_[10]\ : STD_LOGIC;
  signal \sum_reg_n_120_[9]\ : STD_LOGIC;
  signal \sum_reg_n_121_[10]\ : STD_LOGIC;
  signal \sum_reg_n_121_[9]\ : STD_LOGIC;
  signal \sum_reg_n_122_[10]\ : STD_LOGIC;
  signal \sum_reg_n_122_[9]\ : STD_LOGIC;
  signal \sum_reg_n_123_[10]\ : STD_LOGIC;
  signal \sum_reg_n_123_[9]\ : STD_LOGIC;
  signal \sum_reg_n_124_[10]\ : STD_LOGIC;
  signal \sum_reg_n_124_[9]\ : STD_LOGIC;
  signal \sum_reg_n_125_[10]\ : STD_LOGIC;
  signal \sum_reg_n_125_[9]\ : STD_LOGIC;
  signal \sum_reg_n_126_[10]\ : STD_LOGIC;
  signal \sum_reg_n_126_[9]\ : STD_LOGIC;
  signal \sum_reg_n_127_[10]\ : STD_LOGIC;
  signal \sum_reg_n_127_[9]\ : STD_LOGIC;
  signal \sum_reg_n_128_[10]\ : STD_LOGIC;
  signal \sum_reg_n_128_[9]\ : STD_LOGIC;
  signal \sum_reg_n_129_[10]\ : STD_LOGIC;
  signal \sum_reg_n_129_[9]\ : STD_LOGIC;
  signal \sum_reg_n_130_[10]\ : STD_LOGIC;
  signal \sum_reg_n_130_[9]\ : STD_LOGIC;
  signal \sum_reg_n_131_[10]\ : STD_LOGIC;
  signal \sum_reg_n_131_[9]\ : STD_LOGIC;
  signal \sum_reg_n_132_[10]\ : STD_LOGIC;
  signal \sum_reg_n_132_[9]\ : STD_LOGIC;
  signal \sum_reg_n_133_[10]\ : STD_LOGIC;
  signal \sum_reg_n_133_[9]\ : STD_LOGIC;
  signal \sum_reg_n_134_[10]\ : STD_LOGIC;
  signal \sum_reg_n_134_[9]\ : STD_LOGIC;
  signal \sum_reg_n_135_[10]\ : STD_LOGIC;
  signal \sum_reg_n_135_[9]\ : STD_LOGIC;
  signal \sum_reg_n_136_[10]\ : STD_LOGIC;
  signal \sum_reg_n_136_[9]\ : STD_LOGIC;
  signal \sum_reg_n_137_[10]\ : STD_LOGIC;
  signal \sum_reg_n_137_[9]\ : STD_LOGIC;
  signal \sum_reg_n_138_[10]\ : STD_LOGIC;
  signal \sum_reg_n_138_[9]\ : STD_LOGIC;
  signal \sum_reg_n_139_[10]\ : STD_LOGIC;
  signal \sum_reg_n_139_[9]\ : STD_LOGIC;
  signal \sum_reg_n_140_[10]\ : STD_LOGIC;
  signal \sum_reg_n_140_[9]\ : STD_LOGIC;
  signal \sum_reg_n_141_[10]\ : STD_LOGIC;
  signal \sum_reg_n_141_[9]\ : STD_LOGIC;
  signal \sum_reg_n_142_[10]\ : STD_LOGIC;
  signal \sum_reg_n_142_[9]\ : STD_LOGIC;
  signal \sum_reg_n_143_[10]\ : STD_LOGIC;
  signal \sum_reg_n_143_[9]\ : STD_LOGIC;
  signal \sum_reg_n_144_[10]\ : STD_LOGIC;
  signal \sum_reg_n_144_[9]\ : STD_LOGIC;
  signal \sum_reg_n_145_[10]\ : STD_LOGIC;
  signal \sum_reg_n_145_[9]\ : STD_LOGIC;
  signal \sum_reg_n_146_[10]\ : STD_LOGIC;
  signal \sum_reg_n_146_[9]\ : STD_LOGIC;
  signal \sum_reg_n_147_[10]\ : STD_LOGIC;
  signal \sum_reg_n_147_[9]\ : STD_LOGIC;
  signal \sum_reg_n_148_[10]\ : STD_LOGIC;
  signal \sum_reg_n_148_[9]\ : STD_LOGIC;
  signal \sum_reg_n_149_[10]\ : STD_LOGIC;
  signal \sum_reg_n_149_[9]\ : STD_LOGIC;
  signal \sum_reg_n_150_[10]\ : STD_LOGIC;
  signal \sum_reg_n_150_[9]\ : STD_LOGIC;
  signal \sum_reg_n_151_[10]\ : STD_LOGIC;
  signal \sum_reg_n_151_[9]\ : STD_LOGIC;
  signal \sum_reg_n_152_[10]\ : STD_LOGIC;
  signal \sum_reg_n_152_[9]\ : STD_LOGIC;
  signal \sum_reg_n_153_[10]\ : STD_LOGIC;
  signal \sum_reg_n_153_[9]\ : STD_LOGIC;
  signal \sum_reg_n_74_[0]\ : STD_LOGIC;
  signal \sum_reg_n_74_[12]\ : STD_LOGIC;
  signal \sum_reg_n_74_[14]\ : STD_LOGIC;
  signal \sum_reg_n_74_[16]\ : STD_LOGIC;
  signal \sum_reg_n_74_[18]\ : STD_LOGIC;
  signal \sum_reg_n_74_[2]\ : STD_LOGIC;
  signal \sum_reg_n_74_[4]\ : STD_LOGIC;
  signal \sum_reg_n_74_[6]\ : STD_LOGIC;
  signal \sum_reg_n_74_[8]\ : STD_LOGIC;
  signal \sum_reg_n_74_[9]\ : STD_LOGIC;
  signal \sum_reg_n_75_[0]\ : STD_LOGIC;
  signal \sum_reg_n_75_[12]\ : STD_LOGIC;
  signal \sum_reg_n_75_[14]\ : STD_LOGIC;
  signal \sum_reg_n_75_[16]\ : STD_LOGIC;
  signal \sum_reg_n_75_[18]\ : STD_LOGIC;
  signal \sum_reg_n_75_[2]\ : STD_LOGIC;
  signal \sum_reg_n_75_[4]\ : STD_LOGIC;
  signal \sum_reg_n_75_[6]\ : STD_LOGIC;
  signal \sum_reg_n_75_[8]\ : STD_LOGIC;
  signal \sum_reg_n_75_[9]\ : STD_LOGIC;
  signal \sum_reg_n_76_[0]\ : STD_LOGIC;
  signal \sum_reg_n_76_[12]\ : STD_LOGIC;
  signal \sum_reg_n_76_[14]\ : STD_LOGIC;
  signal \sum_reg_n_76_[16]\ : STD_LOGIC;
  signal \sum_reg_n_76_[18]\ : STD_LOGIC;
  signal \sum_reg_n_76_[2]\ : STD_LOGIC;
  signal \sum_reg_n_76_[4]\ : STD_LOGIC;
  signal \sum_reg_n_76_[6]\ : STD_LOGIC;
  signal \sum_reg_n_76_[8]\ : STD_LOGIC;
  signal \sum_reg_n_76_[9]\ : STD_LOGIC;
  signal \sum_reg_n_77_[0]\ : STD_LOGIC;
  signal \sum_reg_n_77_[12]\ : STD_LOGIC;
  signal \sum_reg_n_77_[14]\ : STD_LOGIC;
  signal \sum_reg_n_77_[16]\ : STD_LOGIC;
  signal \sum_reg_n_77_[18]\ : STD_LOGIC;
  signal \sum_reg_n_77_[2]\ : STD_LOGIC;
  signal \sum_reg_n_77_[4]\ : STD_LOGIC;
  signal \sum_reg_n_77_[6]\ : STD_LOGIC;
  signal \sum_reg_n_77_[8]\ : STD_LOGIC;
  signal \sum_reg_n_77_[9]\ : STD_LOGIC;
  signal \sum_reg_n_78_[0]\ : STD_LOGIC;
  signal \sum_reg_n_78_[12]\ : STD_LOGIC;
  signal \sum_reg_n_78_[14]\ : STD_LOGIC;
  signal \sum_reg_n_78_[16]\ : STD_LOGIC;
  signal \sum_reg_n_78_[18]\ : STD_LOGIC;
  signal \sum_reg_n_78_[2]\ : STD_LOGIC;
  signal \sum_reg_n_78_[4]\ : STD_LOGIC;
  signal \sum_reg_n_78_[6]\ : STD_LOGIC;
  signal \sum_reg_n_78_[8]\ : STD_LOGIC;
  signal \sum_reg_n_78_[9]\ : STD_LOGIC;
  signal \sum_reg_n_79_[0]\ : STD_LOGIC;
  signal \sum_reg_n_79_[12]\ : STD_LOGIC;
  signal \sum_reg_n_79_[14]\ : STD_LOGIC;
  signal \sum_reg_n_79_[16]\ : STD_LOGIC;
  signal \sum_reg_n_79_[18]\ : STD_LOGIC;
  signal \sum_reg_n_79_[2]\ : STD_LOGIC;
  signal \sum_reg_n_79_[4]\ : STD_LOGIC;
  signal \sum_reg_n_79_[6]\ : STD_LOGIC;
  signal \sum_reg_n_79_[8]\ : STD_LOGIC;
  signal \sum_reg_n_79_[9]\ : STD_LOGIC;
  signal \sum_reg_n_80_[0]\ : STD_LOGIC;
  signal \sum_reg_n_80_[12]\ : STD_LOGIC;
  signal \sum_reg_n_80_[14]\ : STD_LOGIC;
  signal \sum_reg_n_80_[16]\ : STD_LOGIC;
  signal \sum_reg_n_80_[18]\ : STD_LOGIC;
  signal \sum_reg_n_80_[2]\ : STD_LOGIC;
  signal \sum_reg_n_80_[4]\ : STD_LOGIC;
  signal \sum_reg_n_80_[6]\ : STD_LOGIC;
  signal \sum_reg_n_80_[8]\ : STD_LOGIC;
  signal \sum_reg_n_80_[9]\ : STD_LOGIC;
  signal \sum_reg_n_81_[0]\ : STD_LOGIC;
  signal \sum_reg_n_81_[12]\ : STD_LOGIC;
  signal \sum_reg_n_81_[14]\ : STD_LOGIC;
  signal \sum_reg_n_81_[16]\ : STD_LOGIC;
  signal \sum_reg_n_81_[18]\ : STD_LOGIC;
  signal \sum_reg_n_81_[2]\ : STD_LOGIC;
  signal \sum_reg_n_81_[4]\ : STD_LOGIC;
  signal \sum_reg_n_81_[6]\ : STD_LOGIC;
  signal \sum_reg_n_81_[8]\ : STD_LOGIC;
  signal \sum_reg_n_81_[9]\ : STD_LOGIC;
  signal \sum_reg_n_82_[0]\ : STD_LOGIC;
  signal \sum_reg_n_82_[12]\ : STD_LOGIC;
  signal \sum_reg_n_82_[14]\ : STD_LOGIC;
  signal \sum_reg_n_82_[16]\ : STD_LOGIC;
  signal \sum_reg_n_82_[18]\ : STD_LOGIC;
  signal \sum_reg_n_82_[2]\ : STD_LOGIC;
  signal \sum_reg_n_82_[4]\ : STD_LOGIC;
  signal \sum_reg_n_82_[6]\ : STD_LOGIC;
  signal \sum_reg_n_82_[8]\ : STD_LOGIC;
  signal \sum_reg_n_82_[9]\ : STD_LOGIC;
  signal \sum_reg_n_83_[0]\ : STD_LOGIC;
  signal \sum_reg_n_83_[12]\ : STD_LOGIC;
  signal \sum_reg_n_83_[14]\ : STD_LOGIC;
  signal \sum_reg_n_83_[16]\ : STD_LOGIC;
  signal \sum_reg_n_83_[18]\ : STD_LOGIC;
  signal \sum_reg_n_83_[2]\ : STD_LOGIC;
  signal \sum_reg_n_83_[4]\ : STD_LOGIC;
  signal \sum_reg_n_83_[6]\ : STD_LOGIC;
  signal \sum_reg_n_83_[8]\ : STD_LOGIC;
  signal \sum_reg_n_83_[9]\ : STD_LOGIC;
  signal \sum_reg_n_84_[0]\ : STD_LOGIC;
  signal \sum_reg_n_84_[12]\ : STD_LOGIC;
  signal \sum_reg_n_84_[14]\ : STD_LOGIC;
  signal \sum_reg_n_84_[16]\ : STD_LOGIC;
  signal \sum_reg_n_84_[18]\ : STD_LOGIC;
  signal \sum_reg_n_84_[2]\ : STD_LOGIC;
  signal \sum_reg_n_84_[4]\ : STD_LOGIC;
  signal \sum_reg_n_84_[6]\ : STD_LOGIC;
  signal \sum_reg_n_84_[8]\ : STD_LOGIC;
  signal \sum_reg_n_84_[9]\ : STD_LOGIC;
  signal \sum_reg_n_85_[0]\ : STD_LOGIC;
  signal \sum_reg_n_85_[12]\ : STD_LOGIC;
  signal \sum_reg_n_85_[14]\ : STD_LOGIC;
  signal \sum_reg_n_85_[16]\ : STD_LOGIC;
  signal \sum_reg_n_85_[18]\ : STD_LOGIC;
  signal \sum_reg_n_85_[2]\ : STD_LOGIC;
  signal \sum_reg_n_85_[4]\ : STD_LOGIC;
  signal \sum_reg_n_85_[6]\ : STD_LOGIC;
  signal \sum_reg_n_85_[8]\ : STD_LOGIC;
  signal \sum_reg_n_85_[9]\ : STD_LOGIC;
  signal \sum_reg_n_86_[0]\ : STD_LOGIC;
  signal \sum_reg_n_86_[12]\ : STD_LOGIC;
  signal \sum_reg_n_86_[14]\ : STD_LOGIC;
  signal \sum_reg_n_86_[16]\ : STD_LOGIC;
  signal \sum_reg_n_86_[18]\ : STD_LOGIC;
  signal \sum_reg_n_86_[2]\ : STD_LOGIC;
  signal \sum_reg_n_86_[4]\ : STD_LOGIC;
  signal \sum_reg_n_86_[6]\ : STD_LOGIC;
  signal \sum_reg_n_86_[8]\ : STD_LOGIC;
  signal \sum_reg_n_86_[9]\ : STD_LOGIC;
  signal \sum_reg_n_87_[0]\ : STD_LOGIC;
  signal \sum_reg_n_87_[12]\ : STD_LOGIC;
  signal \sum_reg_n_87_[14]\ : STD_LOGIC;
  signal \sum_reg_n_87_[16]\ : STD_LOGIC;
  signal \sum_reg_n_87_[18]\ : STD_LOGIC;
  signal \sum_reg_n_87_[2]\ : STD_LOGIC;
  signal \sum_reg_n_87_[4]\ : STD_LOGIC;
  signal \sum_reg_n_87_[6]\ : STD_LOGIC;
  signal \sum_reg_n_87_[8]\ : STD_LOGIC;
  signal \sum_reg_n_87_[9]\ : STD_LOGIC;
  signal \sum_reg_n_88_[0]\ : STD_LOGIC;
  signal \sum_reg_n_88_[12]\ : STD_LOGIC;
  signal \sum_reg_n_88_[14]\ : STD_LOGIC;
  signal \sum_reg_n_88_[16]\ : STD_LOGIC;
  signal \sum_reg_n_88_[18]\ : STD_LOGIC;
  signal \sum_reg_n_88_[2]\ : STD_LOGIC;
  signal \sum_reg_n_88_[4]\ : STD_LOGIC;
  signal \sum_reg_n_88_[6]\ : STD_LOGIC;
  signal \sum_reg_n_88_[8]\ : STD_LOGIC;
  signal \sum_reg_n_88_[9]\ : STD_LOGIC;
  signal \sum_reg_n_89_[0]\ : STD_LOGIC;
  signal \sum_reg_n_89_[12]\ : STD_LOGIC;
  signal \sum_reg_n_89_[14]\ : STD_LOGIC;
  signal \sum_reg_n_89_[16]\ : STD_LOGIC;
  signal \sum_reg_n_89_[18]\ : STD_LOGIC;
  signal \sum_reg_n_89_[2]\ : STD_LOGIC;
  signal \sum_reg_n_89_[4]\ : STD_LOGIC;
  signal \sum_reg_n_89_[6]\ : STD_LOGIC;
  signal \sum_reg_n_89_[8]\ : STD_LOGIC;
  signal \sum_reg_n_89_[9]\ : STD_LOGIC;
  signal \sum_reg_n_90_[0]\ : STD_LOGIC;
  signal \sum_reg_n_90_[12]\ : STD_LOGIC;
  signal \sum_reg_n_90_[14]\ : STD_LOGIC;
  signal \sum_reg_n_90_[16]\ : STD_LOGIC;
  signal \sum_reg_n_90_[18]\ : STD_LOGIC;
  signal \sum_reg_n_90_[2]\ : STD_LOGIC;
  signal \sum_reg_n_90_[4]\ : STD_LOGIC;
  signal \sum_reg_n_90_[6]\ : STD_LOGIC;
  signal \sum_reg_n_90_[8]\ : STD_LOGIC;
  signal \sum_reg_n_90_[9]\ : STD_LOGIC;
  signal \sum_reg_n_91_[0]\ : STD_LOGIC;
  signal \sum_reg_n_91_[12]\ : STD_LOGIC;
  signal \sum_reg_n_91_[14]\ : STD_LOGIC;
  signal \sum_reg_n_91_[16]\ : STD_LOGIC;
  signal \sum_reg_n_91_[18]\ : STD_LOGIC;
  signal \sum_reg_n_91_[2]\ : STD_LOGIC;
  signal \sum_reg_n_91_[4]\ : STD_LOGIC;
  signal \sum_reg_n_91_[6]\ : STD_LOGIC;
  signal \sum_reg_n_91_[8]\ : STD_LOGIC;
  signal \sum_reg_n_91_[9]\ : STD_LOGIC;
  signal \sum_reg_n_92_[0]\ : STD_LOGIC;
  signal \sum_reg_n_92_[12]\ : STD_LOGIC;
  signal \sum_reg_n_92_[14]\ : STD_LOGIC;
  signal \sum_reg_n_92_[16]\ : STD_LOGIC;
  signal \sum_reg_n_92_[18]\ : STD_LOGIC;
  signal \sum_reg_n_92_[2]\ : STD_LOGIC;
  signal \sum_reg_n_92_[4]\ : STD_LOGIC;
  signal \sum_reg_n_92_[6]\ : STD_LOGIC;
  signal \sum_reg_n_92_[8]\ : STD_LOGIC;
  signal \sum_reg_n_92_[9]\ : STD_LOGIC;
  signal \sum_reg_n_93_[0]\ : STD_LOGIC;
  signal \sum_reg_n_93_[12]\ : STD_LOGIC;
  signal \sum_reg_n_93_[14]\ : STD_LOGIC;
  signal \sum_reg_n_93_[16]\ : STD_LOGIC;
  signal \sum_reg_n_93_[18]\ : STD_LOGIC;
  signal \sum_reg_n_93_[2]\ : STD_LOGIC;
  signal \sum_reg_n_93_[4]\ : STD_LOGIC;
  signal \sum_reg_n_93_[6]\ : STD_LOGIC;
  signal \sum_reg_n_93_[8]\ : STD_LOGIC;
  signal \sum_reg_n_93_[9]\ : STD_LOGIC;
  signal \sum_reg_n_94_[0]\ : STD_LOGIC;
  signal \sum_reg_n_94_[12]\ : STD_LOGIC;
  signal \sum_reg_n_94_[14]\ : STD_LOGIC;
  signal \sum_reg_n_94_[16]\ : STD_LOGIC;
  signal \sum_reg_n_94_[18]\ : STD_LOGIC;
  signal \sum_reg_n_94_[2]\ : STD_LOGIC;
  signal \sum_reg_n_94_[4]\ : STD_LOGIC;
  signal \sum_reg_n_94_[6]\ : STD_LOGIC;
  signal \sum_reg_n_94_[8]\ : STD_LOGIC;
  signal \sum_reg_n_94_[9]\ : STD_LOGIC;
  signal \sum_reg_n_95_[0]\ : STD_LOGIC;
  signal \sum_reg_n_95_[12]\ : STD_LOGIC;
  signal \sum_reg_n_95_[14]\ : STD_LOGIC;
  signal \sum_reg_n_95_[16]\ : STD_LOGIC;
  signal \sum_reg_n_95_[18]\ : STD_LOGIC;
  signal \sum_reg_n_95_[2]\ : STD_LOGIC;
  signal \sum_reg_n_95_[4]\ : STD_LOGIC;
  signal \sum_reg_n_95_[6]\ : STD_LOGIC;
  signal \sum_reg_n_95_[8]\ : STD_LOGIC;
  signal \sum_reg_n_95_[9]\ : STD_LOGIC;
  signal \sum_reg_n_96_[0]\ : STD_LOGIC;
  signal \sum_reg_n_96_[12]\ : STD_LOGIC;
  signal \sum_reg_n_96_[14]\ : STD_LOGIC;
  signal \sum_reg_n_96_[16]\ : STD_LOGIC;
  signal \sum_reg_n_96_[18]\ : STD_LOGIC;
  signal \sum_reg_n_96_[2]\ : STD_LOGIC;
  signal \sum_reg_n_96_[4]\ : STD_LOGIC;
  signal \sum_reg_n_96_[6]\ : STD_LOGIC;
  signal \sum_reg_n_96_[8]\ : STD_LOGIC;
  signal \sum_reg_n_96_[9]\ : STD_LOGIC;
  signal \sum_reg_n_97_[0]\ : STD_LOGIC;
  signal \sum_reg_n_97_[12]\ : STD_LOGIC;
  signal \sum_reg_n_97_[14]\ : STD_LOGIC;
  signal \sum_reg_n_97_[16]\ : STD_LOGIC;
  signal \sum_reg_n_97_[18]\ : STD_LOGIC;
  signal \sum_reg_n_97_[2]\ : STD_LOGIC;
  signal \sum_reg_n_97_[4]\ : STD_LOGIC;
  signal \sum_reg_n_97_[6]\ : STD_LOGIC;
  signal \sum_reg_n_97_[8]\ : STD_LOGIC;
  signal \sum_reg_n_97_[9]\ : STD_LOGIC;
  signal \sum_reg_n_98_[0]\ : STD_LOGIC;
  signal \sum_reg_n_98_[12]\ : STD_LOGIC;
  signal \sum_reg_n_98_[14]\ : STD_LOGIC;
  signal \sum_reg_n_98_[16]\ : STD_LOGIC;
  signal \sum_reg_n_98_[18]\ : STD_LOGIC;
  signal \sum_reg_n_98_[2]\ : STD_LOGIC;
  signal \sum_reg_n_98_[4]\ : STD_LOGIC;
  signal \sum_reg_n_98_[6]\ : STD_LOGIC;
  signal \sum_reg_n_98_[8]\ : STD_LOGIC;
  signal \sum_reg_n_98_[9]\ : STD_LOGIC;
  signal \sum_reg_n_99_[0]\ : STD_LOGIC;
  signal \sum_reg_n_99_[12]\ : STD_LOGIC;
  signal \sum_reg_n_99_[14]\ : STD_LOGIC;
  signal \sum_reg_n_99_[16]\ : STD_LOGIC;
  signal \sum_reg_n_99_[18]\ : STD_LOGIC;
  signal \sum_reg_n_99_[2]\ : STD_LOGIC;
  signal \sum_reg_n_99_[4]\ : STD_LOGIC;
  signal \sum_reg_n_99_[6]\ : STD_LOGIC;
  signal \sum_reg_n_99_[8]\ : STD_LOGIC;
  signal \sum_reg_n_99_[9]\ : STD_LOGIC;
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
  signal \NLW_sum_reg[10]_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[10]_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[10]_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[10]_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[10]_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[10]_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[10]_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_sum_reg[10]_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_sum_reg[10]_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_reg[10]_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 0 );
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
  signal \NLW_sum_reg[12]_PCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal \NLW_sum_reg[14]_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[14]_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[14]_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[14]_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[14]_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[14]_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[14]_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_sum_reg[14]_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_sum_reg[14]_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_reg[14]_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 32 );
  signal \NLW_sum_reg[14]_PCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 0 );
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
  signal \NLW_sum_reg[16]_PCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 0 );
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
  signal \NLW_sum_reg[18]_PCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal \NLW_sum_reg[2]_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[2]_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[2]_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[2]_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[2]_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[2]_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[2]_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_sum_reg[2]_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_sum_reg[2]_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_reg[2]_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 32 );
  signal \NLW_sum_reg[2]_PCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 0 );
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
  signal \NLW_sum_reg[4]_PCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 0 );
  signal \NLW_sum_reg[6]_CARRYCASCOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[6]_MULTSIGNOUT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[6]_OVERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[6]_PATTERNBDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[6]_PATTERNDETECT_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[6]_UNDERFLOW_UNCONNECTED\ : STD_LOGIC;
  signal \NLW_sum_reg[6]_ACOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 29 downto 0 );
  signal \NLW_sum_reg[6]_BCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 17 downto 0 );
  signal \NLW_sum_reg[6]_CARRYOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_reg[6]_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 32 );
  signal \NLW_sum_reg[6]_PCOUT_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 0 );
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
  signal \NLW_sum_reg[9]_P_UNCONNECTED\ : STD_LOGIC_VECTOR ( 47 downto 32 );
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
  attribute METHODOLOGY_DRC_VIOS of \sum_reg[8]\ : label is "{SYNTH-12 {cell *THIS*}}";
  attribute METHODOLOGY_DRC_VIOS of \sum_reg[9]\ : label is "{SYNTH-12 {cell *THIS*}}";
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
      B(17 downto 0) => B"000000000001011100",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[0]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47) => \sum_reg_n_74_[2]\,
      C(46) => \sum_reg_n_74_[2]\,
      C(45) => \sum_reg_n_74_[2]\,
      C(44) => \sum_reg_n_74_[2]\,
      C(43) => \sum_reg_n_74_[2]\,
      C(42) => \sum_reg_n_74_[2]\,
      C(41) => \sum_reg_n_74_[2]\,
      C(40) => \sum_reg_n_74_[2]\,
      C(39) => \sum_reg_n_74_[2]\,
      C(38) => \sum_reg_n_74_[2]\,
      C(37) => \sum_reg_n_74_[2]\,
      C(36) => \sum_reg_n_74_[2]\,
      C(35) => \sum_reg_n_74_[2]\,
      C(34) => \sum_reg_n_74_[2]\,
      C(33) => \sum_reg_n_74_[2]\,
      C(32) => \sum_reg_n_74_[2]\,
      C(31) => \sum_reg_n_74_[2]\,
      C(30) => \sum_reg_n_75_[2]\,
      C(29) => \sum_reg_n_76_[2]\,
      C(28) => \sum_reg_n_77_[2]\,
      C(27) => \sum_reg_n_78_[2]\,
      C(26) => \sum_reg_n_79_[2]\,
      C(25) => \sum_reg_n_80_[2]\,
      C(24) => \sum_reg_n_81_[2]\,
      C(23) => \sum_reg_n_82_[2]\,
      C(22) => \sum_reg_n_83_[2]\,
      C(21) => \sum_reg_n_84_[2]\,
      C(20) => \sum_reg_n_85_[2]\,
      C(19) => \sum_reg_n_86_[2]\,
      C(18) => \sum_reg_n_87_[2]\,
      C(17) => \sum_reg_n_88_[2]\,
      C(16) => \sum_reg_n_89_[2]\,
      C(15) => \sum_reg_n_90_[2]\,
      C(14) => \sum_reg_n_91_[2]\,
      C(13) => \sum_reg_n_92_[2]\,
      C(12) => \sum_reg_n_93_[2]\,
      C(11) => \sum_reg_n_94_[2]\,
      C(10) => \sum_reg_n_95_[2]\,
      C(9) => \sum_reg_n_96_[2]\,
      C(8) => \sum_reg_n_97_[2]\,
      C(7) => \sum_reg_n_98_[2]\,
      C(6) => \sum_reg_n_99_[2]\,
      C(5) => \sum_reg_n_100_[2]\,
      C(4) => \sum_reg_n_101_[2]\,
      C(3) => \sum_reg_n_102_[2]\,
      C(2) => \sum_reg_n_103_[2]\,
      C(1) => \sum_reg_n_104_[2]\,
      C(0) => \sum_reg_n_105_[2]\,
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
      CEC => din_rdy_posedge,
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => din_rdy_posedge,
      CEP => din_rdy_posedge,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[0]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0110101",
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
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47 downto 0) => \NLW_sum_reg[0]_PCOUT_UNCONNECTED\(47 downto 0),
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
      UNDERFLOW => \NLW_sum_reg[0]_UNDERFLOW_UNCONNECTED\
    );
\sum_reg[10]\: unisim.vcomponents.DSP48E1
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
      ACOUT(29 downto 0) => \NLW_sum_reg[10]_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"000010011110000001",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[10]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47) => \sum_reg_n_74_[12]\,
      C(46) => \sum_reg_n_74_[12]\,
      C(45) => \sum_reg_n_74_[12]\,
      C(44) => \sum_reg_n_74_[12]\,
      C(43) => \sum_reg_n_74_[12]\,
      C(42) => \sum_reg_n_74_[12]\,
      C(41) => \sum_reg_n_74_[12]\,
      C(40) => \sum_reg_n_74_[12]\,
      C(39) => \sum_reg_n_74_[12]\,
      C(38) => \sum_reg_n_74_[12]\,
      C(37) => \sum_reg_n_74_[12]\,
      C(36) => \sum_reg_n_74_[12]\,
      C(35) => \sum_reg_n_74_[12]\,
      C(34) => \sum_reg_n_74_[12]\,
      C(33) => \sum_reg_n_74_[12]\,
      C(32) => \sum_reg_n_74_[12]\,
      C(31) => \sum_reg_n_74_[12]\,
      C(30) => \sum_reg_n_75_[12]\,
      C(29) => \sum_reg_n_76_[12]\,
      C(28) => \sum_reg_n_77_[12]\,
      C(27) => \sum_reg_n_78_[12]\,
      C(26) => \sum_reg_n_79_[12]\,
      C(25) => \sum_reg_n_80_[12]\,
      C(24) => \sum_reg_n_81_[12]\,
      C(23) => \sum_reg_n_82_[12]\,
      C(22) => \sum_reg_n_83_[12]\,
      C(21) => \sum_reg_n_84_[12]\,
      C(20) => \sum_reg_n_85_[12]\,
      C(19) => \sum_reg_n_86_[12]\,
      C(18) => \sum_reg_n_87_[12]\,
      C(17) => \sum_reg_n_88_[12]\,
      C(16) => \sum_reg_n_89_[12]\,
      C(15) => \sum_reg_n_90_[12]\,
      C(14) => \sum_reg_n_91_[12]\,
      C(13) => \sum_reg_n_92_[12]\,
      C(12) => \sum_reg_n_93_[12]\,
      C(11) => \sum_reg_n_94_[12]\,
      C(10) => \sum_reg_n_95_[12]\,
      C(9) => \sum_reg_n_96_[12]\,
      C(8) => \sum_reg_n_97_[12]\,
      C(7) => \sum_reg_n_98_[12]\,
      C(6) => \sum_reg_n_99_[12]\,
      C(5) => \sum_reg_n_100_[12]\,
      C(4) => \sum_reg_n_101_[12]\,
      C(3) => \sum_reg_n_102_[12]\,
      C(2) => \sum_reg_n_103_[12]\,
      C(1) => \sum_reg_n_104_[12]\,
      C(0) => \sum_reg_n_105_[12]\,
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_sum_reg[10]_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_sum_reg[10]_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => din_rdy_posedge,
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => din_rdy_posedge,
      CEP => din_rdy_posedge,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[10]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0110101",
      OVERFLOW => \NLW_sum_reg[10]_OVERFLOW_UNCONNECTED\,
      P(47 downto 0) => \NLW_sum_reg[10]_P_UNCONNECTED\(47 downto 0),
      PATTERNBDETECT => \NLW_sum_reg[10]_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_sum_reg[10]_PATTERNDETECT_UNCONNECTED\,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47) => \sum_reg_n_106_[10]\,
      PCOUT(46) => \sum_reg_n_107_[10]\,
      PCOUT(45) => \sum_reg_n_108_[10]\,
      PCOUT(44) => \sum_reg_n_109_[10]\,
      PCOUT(43) => \sum_reg_n_110_[10]\,
      PCOUT(42) => \sum_reg_n_111_[10]\,
      PCOUT(41) => \sum_reg_n_112_[10]\,
      PCOUT(40) => \sum_reg_n_113_[10]\,
      PCOUT(39) => \sum_reg_n_114_[10]\,
      PCOUT(38) => \sum_reg_n_115_[10]\,
      PCOUT(37) => \sum_reg_n_116_[10]\,
      PCOUT(36) => \sum_reg_n_117_[10]\,
      PCOUT(35) => \sum_reg_n_118_[10]\,
      PCOUT(34) => \sum_reg_n_119_[10]\,
      PCOUT(33) => \sum_reg_n_120_[10]\,
      PCOUT(32) => \sum_reg_n_121_[10]\,
      PCOUT(31) => \sum_reg_n_122_[10]\,
      PCOUT(30) => \sum_reg_n_123_[10]\,
      PCOUT(29) => \sum_reg_n_124_[10]\,
      PCOUT(28) => \sum_reg_n_125_[10]\,
      PCOUT(27) => \sum_reg_n_126_[10]\,
      PCOUT(26) => \sum_reg_n_127_[10]\,
      PCOUT(25) => \sum_reg_n_128_[10]\,
      PCOUT(24) => \sum_reg_n_129_[10]\,
      PCOUT(23) => \sum_reg_n_130_[10]\,
      PCOUT(22) => \sum_reg_n_131_[10]\,
      PCOUT(21) => \sum_reg_n_132_[10]\,
      PCOUT(20) => \sum_reg_n_133_[10]\,
      PCOUT(19) => \sum_reg_n_134_[10]\,
      PCOUT(18) => \sum_reg_n_135_[10]\,
      PCOUT(17) => \sum_reg_n_136_[10]\,
      PCOUT(16) => \sum_reg_n_137_[10]\,
      PCOUT(15) => \sum_reg_n_138_[10]\,
      PCOUT(14) => \sum_reg_n_139_[10]\,
      PCOUT(13) => \sum_reg_n_140_[10]\,
      PCOUT(12) => \sum_reg_n_141_[10]\,
      PCOUT(11) => \sum_reg_n_142_[10]\,
      PCOUT(10) => \sum_reg_n_143_[10]\,
      PCOUT(9) => \sum_reg_n_144_[10]\,
      PCOUT(8) => \sum_reg_n_145_[10]\,
      PCOUT(7) => \sum_reg_n_146_[10]\,
      PCOUT(6) => \sum_reg_n_147_[10]\,
      PCOUT(5) => \sum_reg_n_148_[10]\,
      PCOUT(4) => \sum_reg_n_149_[10]\,
      PCOUT(3) => \sum_reg_n_150_[10]\,
      PCOUT(2) => \sum_reg_n_151_[10]\,
      PCOUT(1) => \sum_reg_n_152_[10]\,
      PCOUT(0) => \sum_reg_n_153_[10]\,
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
      UNDERFLOW => \NLW_sum_reg[10]_UNDERFLOW_UNCONNECTED\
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
      B(17 downto 0) => B"111111010110010010",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[12]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47) => \sum_reg_n_74_[14]\,
      C(46) => \sum_reg_n_74_[14]\,
      C(45) => \sum_reg_n_74_[14]\,
      C(44) => \sum_reg_n_74_[14]\,
      C(43) => \sum_reg_n_74_[14]\,
      C(42) => \sum_reg_n_74_[14]\,
      C(41) => \sum_reg_n_74_[14]\,
      C(40) => \sum_reg_n_74_[14]\,
      C(39) => \sum_reg_n_74_[14]\,
      C(38) => \sum_reg_n_74_[14]\,
      C(37) => \sum_reg_n_74_[14]\,
      C(36) => \sum_reg_n_74_[14]\,
      C(35) => \sum_reg_n_74_[14]\,
      C(34) => \sum_reg_n_74_[14]\,
      C(33) => \sum_reg_n_74_[14]\,
      C(32) => \sum_reg_n_74_[14]\,
      C(31) => \sum_reg_n_74_[14]\,
      C(30) => \sum_reg_n_75_[14]\,
      C(29) => \sum_reg_n_76_[14]\,
      C(28) => \sum_reg_n_77_[14]\,
      C(27) => \sum_reg_n_78_[14]\,
      C(26) => \sum_reg_n_79_[14]\,
      C(25) => \sum_reg_n_80_[14]\,
      C(24) => \sum_reg_n_81_[14]\,
      C(23) => \sum_reg_n_82_[14]\,
      C(22) => \sum_reg_n_83_[14]\,
      C(21) => \sum_reg_n_84_[14]\,
      C(20) => \sum_reg_n_85_[14]\,
      C(19) => \sum_reg_n_86_[14]\,
      C(18) => \sum_reg_n_87_[14]\,
      C(17) => \sum_reg_n_88_[14]\,
      C(16) => \sum_reg_n_89_[14]\,
      C(15) => \sum_reg_n_90_[14]\,
      C(14) => \sum_reg_n_91_[14]\,
      C(13) => \sum_reg_n_92_[14]\,
      C(12) => \sum_reg_n_93_[14]\,
      C(11) => \sum_reg_n_94_[14]\,
      C(10) => \sum_reg_n_95_[14]\,
      C(9) => \sum_reg_n_96_[14]\,
      C(8) => \sum_reg_n_97_[14]\,
      C(7) => \sum_reg_n_98_[14]\,
      C(6) => \sum_reg_n_99_[14]\,
      C(5) => \sum_reg_n_100_[14]\,
      C(4) => \sum_reg_n_101_[14]\,
      C(3) => \sum_reg_n_102_[14]\,
      C(2) => \sum_reg_n_103_[14]\,
      C(1) => \sum_reg_n_104_[14]\,
      C(0) => \sum_reg_n_105_[14]\,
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
      CEC => din_rdy_posedge,
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => din_rdy_posedge,
      CEP => din_rdy_posedge,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[12]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0110101",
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
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47 downto 0) => \NLW_sum_reg[12]_PCOUT_UNCONNECTED\(47 downto 0),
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
      UNDERFLOW => \NLW_sum_reg[12]_UNDERFLOW_UNCONNECTED\
    );
\sum_reg[14]\: unisim.vcomponents.DSP48E1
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
      ACOUT(29 downto 0) => \NLW_sum_reg[14]_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"000000001110111101",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[14]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47) => \sum_reg_n_74_[16]\,
      C(46) => \sum_reg_n_74_[16]\,
      C(45) => \sum_reg_n_74_[16]\,
      C(44) => \sum_reg_n_74_[16]\,
      C(43) => \sum_reg_n_74_[16]\,
      C(42) => \sum_reg_n_74_[16]\,
      C(41) => \sum_reg_n_74_[16]\,
      C(40) => \sum_reg_n_74_[16]\,
      C(39) => \sum_reg_n_74_[16]\,
      C(38) => \sum_reg_n_74_[16]\,
      C(37) => \sum_reg_n_74_[16]\,
      C(36) => \sum_reg_n_74_[16]\,
      C(35) => \sum_reg_n_74_[16]\,
      C(34) => \sum_reg_n_74_[16]\,
      C(33) => \sum_reg_n_74_[16]\,
      C(32) => \sum_reg_n_74_[16]\,
      C(31) => \sum_reg_n_74_[16]\,
      C(30) => \sum_reg_n_75_[16]\,
      C(29) => \sum_reg_n_76_[16]\,
      C(28) => \sum_reg_n_77_[16]\,
      C(27) => \sum_reg_n_78_[16]\,
      C(26) => \sum_reg_n_79_[16]\,
      C(25) => \sum_reg_n_80_[16]\,
      C(24) => \sum_reg_n_81_[16]\,
      C(23) => \sum_reg_n_82_[16]\,
      C(22) => \sum_reg_n_83_[16]\,
      C(21) => \sum_reg_n_84_[16]\,
      C(20) => \sum_reg_n_85_[16]\,
      C(19) => \sum_reg_n_86_[16]\,
      C(18) => \sum_reg_n_87_[16]\,
      C(17) => \sum_reg_n_88_[16]\,
      C(16) => \sum_reg_n_89_[16]\,
      C(15) => \sum_reg_n_90_[16]\,
      C(14) => \sum_reg_n_91_[16]\,
      C(13) => \sum_reg_n_92_[16]\,
      C(12) => \sum_reg_n_93_[16]\,
      C(11) => \sum_reg_n_94_[16]\,
      C(10) => \sum_reg_n_95_[16]\,
      C(9) => \sum_reg_n_96_[16]\,
      C(8) => \sum_reg_n_97_[16]\,
      C(7) => \sum_reg_n_98_[16]\,
      C(6) => \sum_reg_n_99_[16]\,
      C(5) => \sum_reg_n_100_[16]\,
      C(4) => \sum_reg_n_101_[16]\,
      C(3) => \sum_reg_n_102_[16]\,
      C(2) => \sum_reg_n_103_[16]\,
      C(1) => \sum_reg_n_104_[16]\,
      C(0) => \sum_reg_n_105_[16]\,
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_sum_reg[14]_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_sum_reg[14]_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => din_rdy_posedge,
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => din_rdy_posedge,
      CEP => din_rdy_posedge,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[14]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0110101",
      OVERFLOW => \NLW_sum_reg[14]_OVERFLOW_UNCONNECTED\,
      P(47 downto 32) => \NLW_sum_reg[14]_P_UNCONNECTED\(47 downto 32),
      P(31) => \sum_reg_n_74_[14]\,
      P(30) => \sum_reg_n_75_[14]\,
      P(29) => \sum_reg_n_76_[14]\,
      P(28) => \sum_reg_n_77_[14]\,
      P(27) => \sum_reg_n_78_[14]\,
      P(26) => \sum_reg_n_79_[14]\,
      P(25) => \sum_reg_n_80_[14]\,
      P(24) => \sum_reg_n_81_[14]\,
      P(23) => \sum_reg_n_82_[14]\,
      P(22) => \sum_reg_n_83_[14]\,
      P(21) => \sum_reg_n_84_[14]\,
      P(20) => \sum_reg_n_85_[14]\,
      P(19) => \sum_reg_n_86_[14]\,
      P(18) => \sum_reg_n_87_[14]\,
      P(17) => \sum_reg_n_88_[14]\,
      P(16) => \sum_reg_n_89_[14]\,
      P(15) => \sum_reg_n_90_[14]\,
      P(14) => \sum_reg_n_91_[14]\,
      P(13) => \sum_reg_n_92_[14]\,
      P(12) => \sum_reg_n_93_[14]\,
      P(11) => \sum_reg_n_94_[14]\,
      P(10) => \sum_reg_n_95_[14]\,
      P(9) => \sum_reg_n_96_[14]\,
      P(8) => \sum_reg_n_97_[14]\,
      P(7) => \sum_reg_n_98_[14]\,
      P(6) => \sum_reg_n_99_[14]\,
      P(5) => \sum_reg_n_100_[14]\,
      P(4) => \sum_reg_n_101_[14]\,
      P(3) => \sum_reg_n_102_[14]\,
      P(2) => \sum_reg_n_103_[14]\,
      P(1) => \sum_reg_n_104_[14]\,
      P(0) => \sum_reg_n_105_[14]\,
      PATTERNBDETECT => \NLW_sum_reg[14]_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_sum_reg[14]_PATTERNDETECT_UNCONNECTED\,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47 downto 0) => \NLW_sum_reg[14]_PCOUT_UNCONNECTED\(47 downto 0),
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
      UNDERFLOW => \NLW_sum_reg[14]_UNDERFLOW_UNCONNECTED\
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
      B(17 downto 0) => B"111111111011101001",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[16]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47) => \sum_reg_n_74_[18]\,
      C(46) => \sum_reg_n_74_[18]\,
      C(45) => \sum_reg_n_74_[18]\,
      C(44) => \sum_reg_n_74_[18]\,
      C(43) => \sum_reg_n_74_[18]\,
      C(42) => \sum_reg_n_74_[18]\,
      C(41) => \sum_reg_n_74_[18]\,
      C(40) => \sum_reg_n_74_[18]\,
      C(39) => \sum_reg_n_74_[18]\,
      C(38) => \sum_reg_n_74_[18]\,
      C(37) => \sum_reg_n_74_[18]\,
      C(36) => \sum_reg_n_74_[18]\,
      C(35) => \sum_reg_n_74_[18]\,
      C(34) => \sum_reg_n_74_[18]\,
      C(33) => \sum_reg_n_74_[18]\,
      C(32) => \sum_reg_n_74_[18]\,
      C(31) => \sum_reg_n_74_[18]\,
      C(30) => \sum_reg_n_75_[18]\,
      C(29) => \sum_reg_n_76_[18]\,
      C(28) => \sum_reg_n_77_[18]\,
      C(27) => \sum_reg_n_78_[18]\,
      C(26) => \sum_reg_n_79_[18]\,
      C(25) => \sum_reg_n_80_[18]\,
      C(24) => \sum_reg_n_81_[18]\,
      C(23) => \sum_reg_n_82_[18]\,
      C(22) => \sum_reg_n_83_[18]\,
      C(21) => \sum_reg_n_84_[18]\,
      C(20) => \sum_reg_n_85_[18]\,
      C(19) => \sum_reg_n_86_[18]\,
      C(18) => \sum_reg_n_87_[18]\,
      C(17) => \sum_reg_n_88_[18]\,
      C(16) => \sum_reg_n_89_[18]\,
      C(15) => \sum_reg_n_90_[18]\,
      C(14) => \sum_reg_n_91_[18]\,
      C(13) => \sum_reg_n_92_[18]\,
      C(12) => \sum_reg_n_93_[18]\,
      C(11) => \sum_reg_n_94_[18]\,
      C(10) => \sum_reg_n_95_[18]\,
      C(9) => \sum_reg_n_96_[18]\,
      C(8) => \sum_reg_n_97_[18]\,
      C(7) => \sum_reg_n_98_[18]\,
      C(6) => \sum_reg_n_99_[18]\,
      C(5) => \sum_reg_n_100_[18]\,
      C(4) => \sum_reg_n_101_[18]\,
      C(3) => \sum_reg_n_102_[18]\,
      C(2) => \sum_reg_n_103_[18]\,
      C(1) => \sum_reg_n_104_[18]\,
      C(0) => \sum_reg_n_105_[18]\,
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
      CEC => din_rdy_posedge,
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => din_rdy_posedge,
      CEP => din_rdy_posedge,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[16]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0110101",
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
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47 downto 0) => \NLW_sum_reg[16]_PCOUT_UNCONNECTED\(47 downto 0),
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
      UNDERFLOW => \NLW_sum_reg[16]_UNDERFLOW_UNCONNECTED\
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
      B(17 downto 0) => B"000000000001011100",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[18]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47 downto 0) => B"000000000000000000000000000000000000000000000000",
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
      CEC => din_rdy_posedge,
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => din_rdy_posedge,
      CEP => din_rdy_posedge,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[18]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0110101",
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
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47 downto 0) => \NLW_sum_reg[18]_PCOUT_UNCONNECTED\(47 downto 0),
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
      UNDERFLOW => \NLW_sum_reg[18]_UNDERFLOW_UNCONNECTED\
    );
\sum_reg[18]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => din_rdy,
      I1 => din_rdy_d,
      O => din_rdy_posedge
    );
\sum_reg[18]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => reset_n,
      O => \^rstm\
    );
\sum_reg[2]\: unisim.vcomponents.DSP48E1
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
      ACOUT(29 downto 0) => \NLW_sum_reg[2]_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"111111111011101001",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[2]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47) => \sum_reg_n_74_[4]\,
      C(46) => \sum_reg_n_74_[4]\,
      C(45) => \sum_reg_n_74_[4]\,
      C(44) => \sum_reg_n_74_[4]\,
      C(43) => \sum_reg_n_74_[4]\,
      C(42) => \sum_reg_n_74_[4]\,
      C(41) => \sum_reg_n_74_[4]\,
      C(40) => \sum_reg_n_74_[4]\,
      C(39) => \sum_reg_n_74_[4]\,
      C(38) => \sum_reg_n_74_[4]\,
      C(37) => \sum_reg_n_74_[4]\,
      C(36) => \sum_reg_n_74_[4]\,
      C(35) => \sum_reg_n_74_[4]\,
      C(34) => \sum_reg_n_74_[4]\,
      C(33) => \sum_reg_n_74_[4]\,
      C(32) => \sum_reg_n_74_[4]\,
      C(31) => \sum_reg_n_74_[4]\,
      C(30) => \sum_reg_n_75_[4]\,
      C(29) => \sum_reg_n_76_[4]\,
      C(28) => \sum_reg_n_77_[4]\,
      C(27) => \sum_reg_n_78_[4]\,
      C(26) => \sum_reg_n_79_[4]\,
      C(25) => \sum_reg_n_80_[4]\,
      C(24) => \sum_reg_n_81_[4]\,
      C(23) => \sum_reg_n_82_[4]\,
      C(22) => \sum_reg_n_83_[4]\,
      C(21) => \sum_reg_n_84_[4]\,
      C(20) => \sum_reg_n_85_[4]\,
      C(19) => \sum_reg_n_86_[4]\,
      C(18) => \sum_reg_n_87_[4]\,
      C(17) => \sum_reg_n_88_[4]\,
      C(16) => \sum_reg_n_89_[4]\,
      C(15) => \sum_reg_n_90_[4]\,
      C(14) => \sum_reg_n_91_[4]\,
      C(13) => \sum_reg_n_92_[4]\,
      C(12) => \sum_reg_n_93_[4]\,
      C(11) => \sum_reg_n_94_[4]\,
      C(10) => \sum_reg_n_95_[4]\,
      C(9) => \sum_reg_n_96_[4]\,
      C(8) => \sum_reg_n_97_[4]\,
      C(7) => \sum_reg_n_98_[4]\,
      C(6) => \sum_reg_n_99_[4]\,
      C(5) => \sum_reg_n_100_[4]\,
      C(4) => \sum_reg_n_101_[4]\,
      C(3) => \sum_reg_n_102_[4]\,
      C(2) => \sum_reg_n_103_[4]\,
      C(1) => \sum_reg_n_104_[4]\,
      C(0) => \sum_reg_n_105_[4]\,
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_sum_reg[2]_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_sum_reg[2]_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => din_rdy_posedge,
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => din_rdy_posedge,
      CEP => din_rdy_posedge,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[2]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0110101",
      OVERFLOW => \NLW_sum_reg[2]_OVERFLOW_UNCONNECTED\,
      P(47 downto 32) => \NLW_sum_reg[2]_P_UNCONNECTED\(47 downto 32),
      P(31) => \sum_reg_n_74_[2]\,
      P(30) => \sum_reg_n_75_[2]\,
      P(29) => \sum_reg_n_76_[2]\,
      P(28) => \sum_reg_n_77_[2]\,
      P(27) => \sum_reg_n_78_[2]\,
      P(26) => \sum_reg_n_79_[2]\,
      P(25) => \sum_reg_n_80_[2]\,
      P(24) => \sum_reg_n_81_[2]\,
      P(23) => \sum_reg_n_82_[2]\,
      P(22) => \sum_reg_n_83_[2]\,
      P(21) => \sum_reg_n_84_[2]\,
      P(20) => \sum_reg_n_85_[2]\,
      P(19) => \sum_reg_n_86_[2]\,
      P(18) => \sum_reg_n_87_[2]\,
      P(17) => \sum_reg_n_88_[2]\,
      P(16) => \sum_reg_n_89_[2]\,
      P(15) => \sum_reg_n_90_[2]\,
      P(14) => \sum_reg_n_91_[2]\,
      P(13) => \sum_reg_n_92_[2]\,
      P(12) => \sum_reg_n_93_[2]\,
      P(11) => \sum_reg_n_94_[2]\,
      P(10) => \sum_reg_n_95_[2]\,
      P(9) => \sum_reg_n_96_[2]\,
      P(8) => \sum_reg_n_97_[2]\,
      P(7) => \sum_reg_n_98_[2]\,
      P(6) => \sum_reg_n_99_[2]\,
      P(5) => \sum_reg_n_100_[2]\,
      P(4) => \sum_reg_n_101_[2]\,
      P(3) => \sum_reg_n_102_[2]\,
      P(2) => \sum_reg_n_103_[2]\,
      P(1) => \sum_reg_n_104_[2]\,
      P(0) => \sum_reg_n_105_[2]\,
      PATTERNBDETECT => \NLW_sum_reg[2]_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_sum_reg[2]_PATTERNDETECT_UNCONNECTED\,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47 downto 0) => \NLW_sum_reg[2]_PCOUT_UNCONNECTED\(47 downto 0),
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
      UNDERFLOW => \NLW_sum_reg[2]_UNDERFLOW_UNCONNECTED\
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
      B(17 downto 0) => B"000000001110111101",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[4]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47) => \sum_reg_n_74_[6]\,
      C(46) => \sum_reg_n_74_[6]\,
      C(45) => \sum_reg_n_74_[6]\,
      C(44) => \sum_reg_n_74_[6]\,
      C(43) => \sum_reg_n_74_[6]\,
      C(42) => \sum_reg_n_74_[6]\,
      C(41) => \sum_reg_n_74_[6]\,
      C(40) => \sum_reg_n_74_[6]\,
      C(39) => \sum_reg_n_74_[6]\,
      C(38) => \sum_reg_n_74_[6]\,
      C(37) => \sum_reg_n_74_[6]\,
      C(36) => \sum_reg_n_74_[6]\,
      C(35) => \sum_reg_n_74_[6]\,
      C(34) => \sum_reg_n_74_[6]\,
      C(33) => \sum_reg_n_74_[6]\,
      C(32) => \sum_reg_n_74_[6]\,
      C(31) => \sum_reg_n_74_[6]\,
      C(30) => \sum_reg_n_75_[6]\,
      C(29) => \sum_reg_n_76_[6]\,
      C(28) => \sum_reg_n_77_[6]\,
      C(27) => \sum_reg_n_78_[6]\,
      C(26) => \sum_reg_n_79_[6]\,
      C(25) => \sum_reg_n_80_[6]\,
      C(24) => \sum_reg_n_81_[6]\,
      C(23) => \sum_reg_n_82_[6]\,
      C(22) => \sum_reg_n_83_[6]\,
      C(21) => \sum_reg_n_84_[6]\,
      C(20) => \sum_reg_n_85_[6]\,
      C(19) => \sum_reg_n_86_[6]\,
      C(18) => \sum_reg_n_87_[6]\,
      C(17) => \sum_reg_n_88_[6]\,
      C(16) => \sum_reg_n_89_[6]\,
      C(15) => \sum_reg_n_90_[6]\,
      C(14) => \sum_reg_n_91_[6]\,
      C(13) => \sum_reg_n_92_[6]\,
      C(12) => \sum_reg_n_93_[6]\,
      C(11) => \sum_reg_n_94_[6]\,
      C(10) => \sum_reg_n_95_[6]\,
      C(9) => \sum_reg_n_96_[6]\,
      C(8) => \sum_reg_n_97_[6]\,
      C(7) => \sum_reg_n_98_[6]\,
      C(6) => \sum_reg_n_99_[6]\,
      C(5) => \sum_reg_n_100_[6]\,
      C(4) => \sum_reg_n_101_[6]\,
      C(3) => \sum_reg_n_102_[6]\,
      C(2) => \sum_reg_n_103_[6]\,
      C(1) => \sum_reg_n_104_[6]\,
      C(0) => \sum_reg_n_105_[6]\,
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
      CEC => din_rdy_posedge,
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => din_rdy_posedge,
      CEP => din_rdy_posedge,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[4]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0110101",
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
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47 downto 0) => \NLW_sum_reg[4]_PCOUT_UNCONNECTED\(47 downto 0),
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
      UNDERFLOW => \NLW_sum_reg[4]_UNDERFLOW_UNCONNECTED\
    );
\sum_reg[6]\: unisim.vcomponents.DSP48E1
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
      ACOUT(29 downto 0) => \NLW_sum_reg[6]_ACOUT_UNCONNECTED\(29 downto 0),
      ALUMODE(3 downto 0) => B"0000",
      B(17 downto 0) => B"111111010110010010",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[6]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47) => \sum_reg_n_74_[8]\,
      C(46) => \sum_reg_n_74_[8]\,
      C(45) => \sum_reg_n_74_[8]\,
      C(44) => \sum_reg_n_74_[8]\,
      C(43) => \sum_reg_n_74_[8]\,
      C(42) => \sum_reg_n_74_[8]\,
      C(41) => \sum_reg_n_74_[8]\,
      C(40) => \sum_reg_n_74_[8]\,
      C(39) => \sum_reg_n_74_[8]\,
      C(38) => \sum_reg_n_74_[8]\,
      C(37) => \sum_reg_n_74_[8]\,
      C(36) => \sum_reg_n_74_[8]\,
      C(35) => \sum_reg_n_74_[8]\,
      C(34) => \sum_reg_n_74_[8]\,
      C(33) => \sum_reg_n_74_[8]\,
      C(32) => \sum_reg_n_74_[8]\,
      C(31) => \sum_reg_n_74_[8]\,
      C(30) => \sum_reg_n_75_[8]\,
      C(29) => \sum_reg_n_76_[8]\,
      C(28) => \sum_reg_n_77_[8]\,
      C(27) => \sum_reg_n_78_[8]\,
      C(26) => \sum_reg_n_79_[8]\,
      C(25) => \sum_reg_n_80_[8]\,
      C(24) => \sum_reg_n_81_[8]\,
      C(23) => \sum_reg_n_82_[8]\,
      C(22) => \sum_reg_n_83_[8]\,
      C(21) => \sum_reg_n_84_[8]\,
      C(20) => \sum_reg_n_85_[8]\,
      C(19) => \sum_reg_n_86_[8]\,
      C(18) => \sum_reg_n_87_[8]\,
      C(17) => \sum_reg_n_88_[8]\,
      C(16) => \sum_reg_n_89_[8]\,
      C(15) => \sum_reg_n_90_[8]\,
      C(14) => \sum_reg_n_91_[8]\,
      C(13) => \sum_reg_n_92_[8]\,
      C(12) => \sum_reg_n_93_[8]\,
      C(11) => \sum_reg_n_94_[8]\,
      C(10) => \sum_reg_n_95_[8]\,
      C(9) => \sum_reg_n_96_[8]\,
      C(8) => \sum_reg_n_97_[8]\,
      C(7) => \sum_reg_n_98_[8]\,
      C(6) => \sum_reg_n_99_[8]\,
      C(5) => \sum_reg_n_100_[8]\,
      C(4) => \sum_reg_n_101_[8]\,
      C(3) => \sum_reg_n_102_[8]\,
      C(2) => \sum_reg_n_103_[8]\,
      C(1) => \sum_reg_n_104_[8]\,
      C(0) => \sum_reg_n_105_[8]\,
      CARRYCASCIN => '0',
      CARRYCASCOUT => \NLW_sum_reg[6]_CARRYCASCOUT_UNCONNECTED\,
      CARRYIN => '0',
      CARRYINSEL(2 downto 0) => B"000",
      CARRYOUT(3 downto 0) => \NLW_sum_reg[6]_CARRYOUT_UNCONNECTED\(3 downto 0),
      CEA1 => '0',
      CEA2 => '0',
      CEAD => '0',
      CEALUMODE => '0',
      CEB1 => '0',
      CEB2 => '0',
      CEC => din_rdy_posedge,
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => din_rdy_posedge,
      CEP => din_rdy_posedge,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[6]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0110101",
      OVERFLOW => \NLW_sum_reg[6]_OVERFLOW_UNCONNECTED\,
      P(47 downto 32) => \NLW_sum_reg[6]_P_UNCONNECTED\(47 downto 32),
      P(31) => \sum_reg_n_74_[6]\,
      P(30) => \sum_reg_n_75_[6]\,
      P(29) => \sum_reg_n_76_[6]\,
      P(28) => \sum_reg_n_77_[6]\,
      P(27) => \sum_reg_n_78_[6]\,
      P(26) => \sum_reg_n_79_[6]\,
      P(25) => \sum_reg_n_80_[6]\,
      P(24) => \sum_reg_n_81_[6]\,
      P(23) => \sum_reg_n_82_[6]\,
      P(22) => \sum_reg_n_83_[6]\,
      P(21) => \sum_reg_n_84_[6]\,
      P(20) => \sum_reg_n_85_[6]\,
      P(19) => \sum_reg_n_86_[6]\,
      P(18) => \sum_reg_n_87_[6]\,
      P(17) => \sum_reg_n_88_[6]\,
      P(16) => \sum_reg_n_89_[6]\,
      P(15) => \sum_reg_n_90_[6]\,
      P(14) => \sum_reg_n_91_[6]\,
      P(13) => \sum_reg_n_92_[6]\,
      P(12) => \sum_reg_n_93_[6]\,
      P(11) => \sum_reg_n_94_[6]\,
      P(10) => \sum_reg_n_95_[6]\,
      P(9) => \sum_reg_n_96_[6]\,
      P(8) => \sum_reg_n_97_[6]\,
      P(7) => \sum_reg_n_98_[6]\,
      P(6) => \sum_reg_n_99_[6]\,
      P(5) => \sum_reg_n_100_[6]\,
      P(4) => \sum_reg_n_101_[6]\,
      P(3) => \sum_reg_n_102_[6]\,
      P(2) => \sum_reg_n_103_[6]\,
      P(1) => \sum_reg_n_104_[6]\,
      P(0) => \sum_reg_n_105_[6]\,
      PATTERNBDETECT => \NLW_sum_reg[6]_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_sum_reg[6]_PATTERNDETECT_UNCONNECTED\,
      PCIN(47 downto 0) => B"000000000000000000000000000000000000000000000000",
      PCOUT(47 downto 0) => \NLW_sum_reg[6]_PCOUT_UNCONNECTED\(47 downto 0),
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
      UNDERFLOW => \NLW_sum_reg[6]_UNDERFLOW_UNCONNECTED\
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
      B(17 downto 0) => B"000010011110000001",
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
      CEM => din_rdy_posedge,
      CEP => din_rdy_posedge,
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
      B(17 downto 0) => B"000011111111010011",
      BCIN(17 downto 0) => B"000000000000000000",
      BCOUT(17 downto 0) => \NLW_sum_reg[9]_BCOUT_UNCONNECTED\(17 downto 0),
      C(47 downto 0) => B"111111111111111111111111111111111111111111111111",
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
      CEC => '0',
      CECARRYIN => '0',
      CECTRL => '0',
      CED => '0',
      CEINMODE => '0',
      CEM => din_rdy_posedge,
      CEP => din_rdy_posedge,
      CLK => clk,
      D(24 downto 0) => B"0000000000000000000000000",
      INMODE(4 downto 0) => B"00000",
      MULTSIGNIN => '0',
      MULTSIGNOUT => \NLW_sum_reg[9]_MULTSIGNOUT_UNCONNECTED\,
      OPMODE(6 downto 0) => B"0010101",
      OVERFLOW => \NLW_sum_reg[9]_OVERFLOW_UNCONNECTED\,
      P(47 downto 32) => \NLW_sum_reg[9]_P_UNCONNECTED\(47 downto 32),
      P(31) => \sum_reg_n_74_[9]\,
      P(30) => \sum_reg_n_75_[9]\,
      P(29) => \sum_reg_n_76_[9]\,
      P(28) => \sum_reg_n_77_[9]\,
      P(27) => \sum_reg_n_78_[9]\,
      P(26) => \sum_reg_n_79_[9]\,
      P(25) => \sum_reg_n_80_[9]\,
      P(24) => \sum_reg_n_81_[9]\,
      P(23) => \sum_reg_n_82_[9]\,
      P(22) => \sum_reg_n_83_[9]\,
      P(21) => \sum_reg_n_84_[9]\,
      P(20) => \sum_reg_n_85_[9]\,
      P(19) => \sum_reg_n_86_[9]\,
      P(18) => \sum_reg_n_87_[9]\,
      P(17) => \sum_reg_n_88_[9]\,
      P(16) => \sum_reg_n_89_[9]\,
      P(15) => \sum_reg_n_90_[9]\,
      P(14) => \sum_reg_n_91_[9]\,
      P(13) => \sum_reg_n_92_[9]\,
      P(12) => \sum_reg_n_93_[9]\,
      P(11) => \sum_reg_n_94_[9]\,
      P(10) => \sum_reg_n_95_[9]\,
      P(9) => \sum_reg_n_96_[9]\,
      P(8) => \sum_reg_n_97_[9]\,
      P(7) => \sum_reg_n_98_[9]\,
      P(6) => \sum_reg_n_99_[9]\,
      P(5) => \sum_reg_n_100_[9]\,
      P(4) => \sum_reg_n_101_[9]\,
      P(3) => \sum_reg_n_102_[9]\,
      P(2) => \sum_reg_n_103_[9]\,
      P(1) => \sum_reg_n_104_[9]\,
      P(0) => \sum_reg_n_105_[9]\,
      PATTERNBDETECT => \NLW_sum_reg[9]_PATTERNBDETECT_UNCONNECTED\,
      PATTERNDETECT => \NLW_sum_reg[9]_PATTERNDETECT_UNCONNECTED\,
      PCIN(47) => \sum_reg_n_106_[10]\,
      PCIN(46) => \sum_reg_n_107_[10]\,
      PCIN(45) => \sum_reg_n_108_[10]\,
      PCIN(44) => \sum_reg_n_109_[10]\,
      PCIN(43) => \sum_reg_n_110_[10]\,
      PCIN(42) => \sum_reg_n_111_[10]\,
      PCIN(41) => \sum_reg_n_112_[10]\,
      PCIN(40) => \sum_reg_n_113_[10]\,
      PCIN(39) => \sum_reg_n_114_[10]\,
      PCIN(38) => \sum_reg_n_115_[10]\,
      PCIN(37) => \sum_reg_n_116_[10]\,
      PCIN(36) => \sum_reg_n_117_[10]\,
      PCIN(35) => \sum_reg_n_118_[10]\,
      PCIN(34) => \sum_reg_n_119_[10]\,
      PCIN(33) => \sum_reg_n_120_[10]\,
      PCIN(32) => \sum_reg_n_121_[10]\,
      PCIN(31) => \sum_reg_n_122_[10]\,
      PCIN(30) => \sum_reg_n_123_[10]\,
      PCIN(29) => \sum_reg_n_124_[10]\,
      PCIN(28) => \sum_reg_n_125_[10]\,
      PCIN(27) => \sum_reg_n_126_[10]\,
      PCIN(26) => \sum_reg_n_127_[10]\,
      PCIN(25) => \sum_reg_n_128_[10]\,
      PCIN(24) => \sum_reg_n_129_[10]\,
      PCIN(23) => \sum_reg_n_130_[10]\,
      PCIN(22) => \sum_reg_n_131_[10]\,
      PCIN(21) => \sum_reg_n_132_[10]\,
      PCIN(20) => \sum_reg_n_133_[10]\,
      PCIN(19) => \sum_reg_n_134_[10]\,
      PCIN(18) => \sum_reg_n_135_[10]\,
      PCIN(17) => \sum_reg_n_136_[10]\,
      PCIN(16) => \sum_reg_n_137_[10]\,
      PCIN(15) => \sum_reg_n_138_[10]\,
      PCIN(14) => \sum_reg_n_139_[10]\,
      PCIN(13) => \sum_reg_n_140_[10]\,
      PCIN(12) => \sum_reg_n_141_[10]\,
      PCIN(11) => \sum_reg_n_142_[10]\,
      PCIN(10) => \sum_reg_n_143_[10]\,
      PCIN(9) => \sum_reg_n_144_[10]\,
      PCIN(8) => \sum_reg_n_145_[10]\,
      PCIN(7) => \sum_reg_n_146_[10]\,
      PCIN(6) => \sum_reg_n_147_[10]\,
      PCIN(5) => \sum_reg_n_148_[10]\,
      PCIN(4) => \sum_reg_n_149_[10]\,
      PCIN(3) => \sum_reg_n_150_[10]\,
      PCIN(2) => \sum_reg_n_151_[10]\,
      PCIN(1) => \sum_reg_n_152_[10]\,
      PCIN(0) => \sum_reg_n_153_[10]\,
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
      RSTC => '0',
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
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_Decim2 is
  port (
    dout_rdy : out STD_LOGIC;
    data_out : out STD_LOGIC_VECTOR ( 15 downto 0 );
    clk : in STD_LOGIC;
    data_in : in STD_LOGIC_VECTOR ( 15 downto 0 );
    din_rdy : in STD_LOGIC;
    en : in STD_LOGIC;
    reset_n : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_Decim2;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_Decim2 is
  signal RSTM : STD_LOGIC;
  signal din_rdy_d : STD_LOGIC;
  signal dout_rdy_flg_i_1_n_0 : STD_LOGIC;
  signal dout_rdy_flg_reg_n_0 : STD_LOGIC;
  signal sample_count : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \sample_count[0]_i_1_n_0\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of dout_rdy_flg_i_1 : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \sample_count[0]_i_1\ : label is "soft_lutpair8";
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
dout_rdy_flg_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EF002000"
    )
        port map (
      I0 => sample_count(0),
      I1 => din_rdy_d,
      I2 => din_rdy,
      I3 => en,
      I4 => dout_rdy_flg_reg_n_0,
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
      INIT => X"F708"
    )
        port map (
      I0 => en,
      I1 => din_rdy,
      I2 => din_rdy_d,
      I3 => sample_count(0),
      O => \sample_count[0]_i_1_n_0\
    );
\sample_count_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => RSTM,
      D => \sample_count[0]_i_1_n_0\,
      Q => sample_count(0)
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
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "adcv3_Decim2_0_0,Decim2,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "Decim2,Vivado 2024.1.2";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN adcv3_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of reset_n : signal is "xilinx.com:signal:reset:1.0 reset_n RST";
  attribute X_INTERFACE_PARAMETER of reset_n : signal is "XIL_INTERFACENAME reset_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
inst: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_Decim2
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
