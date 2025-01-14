-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2024.1.2 (win64) Build 5164865 Thu Sep  5 14:37:11 MDT 2024
-- Date        : Mon Jan 13 15:29:43 2025
-- Host        : DonGun running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ adcv3_Decim2_0_0_sim_netlist.vhdl
-- Design      : adcv3_Decim2_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fir_filter is
  port (
    p_0_in : out STD_LOGIC;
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
  signal din_rdy_posedge : STD_LOGIC;
  signal filtered_data : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \i___0_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \i___0_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \i___0_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \i___0_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \i___0_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \i___0_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \i___0_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \i___0_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \i___0_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \i___0_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \i___0_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \i___0_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \i___0_carry__2_i_5_n_0\ : STD_LOGIC;
  signal \i___0_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \i___0_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \i___0_carry__3_i_3_n_0\ : STD_LOGIC;
  signal \i___0_carry__3_i_4_n_0\ : STD_LOGIC;
  signal \i___0_carry_i_1_n_0\ : STD_LOGIC;
  signal \i___0_carry_i_2_n_0\ : STD_LOGIC;
  signal \i___0_carry_i_3_n_0\ : STD_LOGIC;
  signal \i___106_carry_i_1_n_0\ : STD_LOGIC;
  signal \i___106_carry_i_2_n_0\ : STD_LOGIC;
  signal \i___112_carry__0_i_10_n_0\ : STD_LOGIC;
  signal \i___112_carry__0_i_11_n_0\ : STD_LOGIC;
  signal \i___112_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \i___112_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \i___112_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \i___112_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \i___112_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \i___112_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \i___112_carry__0_i_7_n_0\ : STD_LOGIC;
  signal \i___112_carry__0_i_8_n_0\ : STD_LOGIC;
  signal \i___112_carry__0_i_9_n_0\ : STD_LOGIC;
  signal \i___112_carry__1_i_10_n_0\ : STD_LOGIC;
  signal \i___112_carry__1_i_11_n_0\ : STD_LOGIC;
  signal \i___112_carry__1_i_12_n_0\ : STD_LOGIC;
  signal \i___112_carry__1_i_13_n_0\ : STD_LOGIC;
  signal \i___112_carry__1_i_14_n_0\ : STD_LOGIC;
  signal \i___112_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \i___112_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \i___112_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \i___112_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \i___112_carry__1_i_5_n_0\ : STD_LOGIC;
  signal \i___112_carry__1_i_6_n_0\ : STD_LOGIC;
  signal \i___112_carry__1_i_7_n_0\ : STD_LOGIC;
  signal \i___112_carry__1_i_8_n_0\ : STD_LOGIC;
  signal \i___112_carry__1_i_9_n_0\ : STD_LOGIC;
  signal \i___112_carry__2_i_10_n_0\ : STD_LOGIC;
  signal \i___112_carry__2_i_11_n_0\ : STD_LOGIC;
  signal \i___112_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \i___112_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \i___112_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \i___112_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \i___112_carry__2_i_5_n_0\ : STD_LOGIC;
  signal \i___112_carry__2_i_6_n_0\ : STD_LOGIC;
  signal \i___112_carry__2_i_7_n_0\ : STD_LOGIC;
  signal \i___112_carry__2_i_8_n_0\ : STD_LOGIC;
  signal \i___112_carry__2_i_9_n_0\ : STD_LOGIC;
  signal \i___112_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \i___112_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \i___112_carry__3_i_3_n_0\ : STD_LOGIC;
  signal \i___112_carry__3_i_4_n_0\ : STD_LOGIC;
  signal \i___112_carry__3_i_5_n_0\ : STD_LOGIC;
  signal \i___112_carry__3_i_6_n_0\ : STD_LOGIC;
  signal \i___112_carry__3_i_7_n_0\ : STD_LOGIC;
  signal \i___112_carry__3_i_8_n_0\ : STD_LOGIC;
  signal \i___112_carry__4_i_1_n_0\ : STD_LOGIC;
  signal \i___112_carry__4_i_2_n_0\ : STD_LOGIC;
  signal \i___112_carry__4_i_3_n_0\ : STD_LOGIC;
  signal \i___112_carry__4_i_4_n_0\ : STD_LOGIC;
  signal \i___112_carry__4_i_5_n_0\ : STD_LOGIC;
  signal \i___112_carry__4_i_6_n_3\ : STD_LOGIC;
  signal \i___112_carry_i_1_n_0\ : STD_LOGIC;
  signal \i___112_carry_i_2_n_0\ : STD_LOGIC;
  signal \i___112_carry_i_3_n_0\ : STD_LOGIC;
  signal \i___112_carry_i_4_n_0\ : STD_LOGIC;
  signal \i___112_carry_i_5_n_0\ : STD_LOGIC;
  signal \i___112_carry_i_6_n_0\ : STD_LOGIC;
  signal \i___112_carry_i_7_n_0\ : STD_LOGIC;
  signal \i___112_carry_i_8_n_0\ : STD_LOGIC;
  signal \i___119_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \i___119_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \i___119_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \i___119_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \i___119_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \i___119_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \i___119_carry__0_i_7_n_0\ : STD_LOGIC;
  signal \i___119_carry__0_i_8_n_0\ : STD_LOGIC;
  signal \i___119_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \i___119_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \i___119_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \i___119_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \i___119_carry__1_i_5_n_0\ : STD_LOGIC;
  signal \i___119_carry__1_i_6_n_0\ : STD_LOGIC;
  signal \i___119_carry__1_i_7_n_0\ : STD_LOGIC;
  signal \i___119_carry__1_i_8_n_0\ : STD_LOGIC;
  signal \i___119_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \i___119_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \i___119_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \i___119_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \i___119_carry__2_i_5_n_0\ : STD_LOGIC;
  signal \i___119_carry__2_i_6_n_0\ : STD_LOGIC;
  signal \i___119_carry__2_i_7_n_0\ : STD_LOGIC;
  signal \i___119_carry__2_i_8_n_0\ : STD_LOGIC;
  signal \i___119_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \i___119_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \i___119_carry_i_1_n_0\ : STD_LOGIC;
  signal \i___119_carry_i_2_n_0\ : STD_LOGIC;
  signal \i___119_carry_i_3_n_0\ : STD_LOGIC;
  signal \i___119_carry_i_4_n_0\ : STD_LOGIC;
  signal \i___169_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \i___169_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \i___169_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \i___169_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \i___169_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \i___169_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \i___169_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \i___169_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \i___169_carry__1_i_5_n_0\ : STD_LOGIC;
  signal \i___169_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \i___169_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \i___169_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \i___169_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \i___169_carry__2_i_5_n_0\ : STD_LOGIC;
  signal \i___169_carry__2_i_6_n_0\ : STD_LOGIC;
  signal \i___169_carry__2_i_7_n_0\ : STD_LOGIC;
  signal \i___169_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \i___169_carry_i_1_n_0\ : STD_LOGIC;
  signal \i___169_carry_i_2_n_0\ : STD_LOGIC;
  signal \i___169_carry_i_3_n_0\ : STD_LOGIC;
  signal \i___169_carry_i_4_n_0\ : STD_LOGIC;
  signal \i___221_carry__0_i_10_n_0\ : STD_LOGIC;
  signal \i___221_carry__0_i_11_n_0\ : STD_LOGIC;
  signal \i___221_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \i___221_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \i___221_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \i___221_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \i___221_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \i___221_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \i___221_carry__0_i_7_n_0\ : STD_LOGIC;
  signal \i___221_carry__0_i_8_n_0\ : STD_LOGIC;
  signal \i___221_carry__0_i_9_n_0\ : STD_LOGIC;
  signal \i___221_carry__1_i_10_n_0\ : STD_LOGIC;
  signal \i___221_carry__1_i_11_n_0\ : STD_LOGIC;
  signal \i___221_carry__1_i_12_n_0\ : STD_LOGIC;
  signal \i___221_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \i___221_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \i___221_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \i___221_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \i___221_carry__1_i_5_n_0\ : STD_LOGIC;
  signal \i___221_carry__1_i_6_n_0\ : STD_LOGIC;
  signal \i___221_carry__1_i_7_n_0\ : STD_LOGIC;
  signal \i___221_carry__1_i_8_n_0\ : STD_LOGIC;
  signal \i___221_carry__1_i_9_n_0\ : STD_LOGIC;
  signal \i___221_carry__2_i_10_n_0\ : STD_LOGIC;
  signal \i___221_carry__2_i_11_n_0\ : STD_LOGIC;
  signal \i___221_carry__2_i_12_n_0\ : STD_LOGIC;
  signal \i___221_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \i___221_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \i___221_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \i___221_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \i___221_carry__2_i_5_n_0\ : STD_LOGIC;
  signal \i___221_carry__2_i_6_n_0\ : STD_LOGIC;
  signal \i___221_carry__2_i_7_n_0\ : STD_LOGIC;
  signal \i___221_carry__2_i_8_n_0\ : STD_LOGIC;
  signal \i___221_carry__2_i_9_n_0\ : STD_LOGIC;
  signal \i___221_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \i___221_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \i___221_carry__3_i_3_n_0\ : STD_LOGIC;
  signal \i___221_carry__3_i_4_n_0\ : STD_LOGIC;
  signal \i___221_carry__3_i_5_n_0\ : STD_LOGIC;
  signal \i___221_carry__3_i_6_n_0\ : STD_LOGIC;
  signal \i___221_carry__3_i_7_n_0\ : STD_LOGIC;
  signal \i___221_carry__3_i_8_n_0\ : STD_LOGIC;
  signal \i___221_carry__3_i_9_n_0\ : STD_LOGIC;
  signal \i___221_carry__4_i_1_n_0\ : STD_LOGIC;
  signal \i___221_carry__4_i_2_n_0\ : STD_LOGIC;
  signal \i___221_carry__4_i_3_n_0\ : STD_LOGIC;
  signal \i___221_carry__4_i_4_n_0\ : STD_LOGIC;
  signal \i___221_carry__4_i_5_n_0\ : STD_LOGIC;
  signal \i___221_carry__4_i_6_n_0\ : STD_LOGIC;
  signal \i___221_carry__4_i_7_n_0\ : STD_LOGIC;
  signal \i___221_carry_i_1_n_0\ : STD_LOGIC;
  signal \i___221_carry_i_2_n_0\ : STD_LOGIC;
  signal \i___221_carry_i_3_n_0\ : STD_LOGIC;
  signal \i___221_carry_i_4_n_0\ : STD_LOGIC;
  signal \i___221_carry_i_5_n_0\ : STD_LOGIC;
  signal \i___221_carry_i_6_n_0\ : STD_LOGIC;
  signal \i___221_carry_i_7_n_0\ : STD_LOGIC;
  signal \i___221_carry_i_8_n_0\ : STD_LOGIC;
  signal \i___36_carry_i_1_n_0\ : STD_LOGIC;
  signal \i___36_carry_i_2_n_0\ : STD_LOGIC;
  signal \i___38_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \i___38_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \i___38_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \i___38_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \i___38_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \i___38_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \i___38_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \i___38_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \i___38_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \i___38_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \i___38_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \i___38_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \i___38_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \i___38_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \i___38_carry_i_1_n_0\ : STD_LOGIC;
  signal \i___38_carry_i_2_n_0\ : STD_LOGIC;
  signal \i___38_carry_i_3_n_0\ : STD_LOGIC;
  signal \i___42_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \i___42_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \i___42_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \i___42_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \i___42_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \i___42_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \i___42_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \i___42_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \i___42_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \i___42_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \i___42_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \i___42_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \i___42_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \i___42_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \i___42_carry_i_1_n_0\ : STD_LOGIC;
  signal \i___42_carry_i_2_n_0\ : STD_LOGIC;
  signal \i___42_carry_i_3_n_0\ : STD_LOGIC;
  signal \i___74_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \i___74_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \i___74_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \i___74_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \i___74_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \i___74_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \i___74_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \i___74_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \i___74_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \i___74_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \i___74_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \i___74_carry_i_1_n_0\ : STD_LOGIC;
  signal \i___74_carry_i_2_n_0\ : STD_LOGIC;
  signal \i___74_carry_i_3_n_0\ : STD_LOGIC;
  signal \i___80_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \i___80_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \i___80_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \i___80_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \i___80_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \i___80_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \i___80_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \i___80_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \i___80_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \i___80_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \i___80_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \i___80_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \i___80_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \i___80_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \i___80_carry_i_1_n_0\ : STD_LOGIC;
  signal \i___80_carry_i_2_n_0\ : STD_LOGIC;
  signal \i___80_carry_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_1__0_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_1__1_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_1__2_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_1__3_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_1__4_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_1__5_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_1__6_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_1__7_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_2__0_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_2__1_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_2__2_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_2__3_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_2__4_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_2__5_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_2__6_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_2__7_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_3__0_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_3__1_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_3__2_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_3__3_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_3__4_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_3__5_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_3__6_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_3__7_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_4__0_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_4__1_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_4__2_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_4__3_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_4__4_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_4__5_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_4__6_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_4__7_n_0\ : STD_LOGIC;
  signal \i__carry__0_i_4_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_1__0_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_1__1_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_1__2_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_1__3_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_1__4_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_1__5_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_1__6_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_1__7_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_2__0_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_2__1_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_2__2_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_2__3_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_2__4_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_2__5_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_2__6_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_2__7_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_3__0_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_3__1_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_3__2_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_3__3_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_3__4_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_3__5_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_3__6_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_3__7_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_4__0_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_4__1_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_4__2_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_4__3_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_4__4_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_4__5_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_4__6_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_4__7_n_0\ : STD_LOGIC;
  signal \i__carry__1_i_4_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_1__0_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_1__1_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_1__2_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_1__3_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_1__4_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_1__5_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_1__6_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_1__7_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_2__0_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_2__1_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_2__2_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_2__3_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_2__4_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_2__5_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_2__6_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_2__7_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_3__0_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_3__1_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_3__2_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_3__3_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_3__4_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_3__5_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_3__6_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_3__7_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_4__0_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_4__1_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_4__2_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_4__3_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_4__4_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_4__5_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_4__6_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_4__7_n_0\ : STD_LOGIC;
  signal \i__carry__2_i_4_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_1__0_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_1__1_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_1__2_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_1__3_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_1__4_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_1__5_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_1__6_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_1__7_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_2__0_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_2__1_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_2__2_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_2__3_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_2__4_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_2__5_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_2__6_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_2__7_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_3__0_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_3__1_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_3__2_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_3__3_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_3__4_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_3__5_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_3__6_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_4__0_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_4__1_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_4__2_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_4__3_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_4__4_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_4__5_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_4__6_n_0\ : STD_LOGIC;
  signal \i__carry__3_i_4_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_1__0_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_1__1_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_1__2_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_1__3_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_1__4_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_1__5_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_1__6_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_2__0_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_2__1_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_2__2_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_2__3_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_2__4_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_2__5_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_2__6_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_3__0_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_3__1_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_3__2_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_3__3_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_3__4_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_3__5_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_3__6_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_4__0_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_4__1_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_4__2_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_4__3_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_4__4_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_4__5_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_4__6_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_4_n_0\ : STD_LOGIC;
  signal \i__carry__4_i_5_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_1__0_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_1__1_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_1__2_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_1__3_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_1__4_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_1__5_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_2__0_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_2__1_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_2__2_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_2__3_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_2__4_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_2__5_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_3__0_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_3__1_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_3__2_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_3__3_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_3__4_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_3__5_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_4__0_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_4__1_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_4__2_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_4__3_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_4__4_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_4__5_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_4_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_5__0_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_5__1_n_0\ : STD_LOGIC;
  signal \i__carry__5_i_5_n_0\ : STD_LOGIC;
  signal \i__carry__6_i_1__0_n_0\ : STD_LOGIC;
  signal \i__carry__6_i_1__1_n_0\ : STD_LOGIC;
  signal \i__carry__6_i_1__2_n_0\ : STD_LOGIC;
  signal \i__carry__6_i_1__3_n_0\ : STD_LOGIC;
  signal \i__carry__6_i_1__4_n_0\ : STD_LOGIC;
  signal \i__carry__6_i_1_n_0\ : STD_LOGIC;
  signal \i__carry__6_i_2__0_n_0\ : STD_LOGIC;
  signal \i__carry__6_i_2__1_n_0\ : STD_LOGIC;
  signal \i__carry__6_i_2__2_n_0\ : STD_LOGIC;
  signal \i__carry__6_i_2__3_n_0\ : STD_LOGIC;
  signal \i__carry__6_i_2__4_n_0\ : STD_LOGIC;
  signal \i__carry__6_i_2_n_0\ : STD_LOGIC;
  signal \i__carry__6_i_3__0_n_0\ : STD_LOGIC;
  signal \i__carry__6_i_3__1_n_0\ : STD_LOGIC;
  signal \i__carry__6_i_3__2_n_0\ : STD_LOGIC;
  signal \i__carry__6_i_3__3_n_0\ : STD_LOGIC;
  signal \i__carry__6_i_3_n_0\ : STD_LOGIC;
  signal \i__carry__6_i_4__0_n_0\ : STD_LOGIC;
  signal \i__carry__6_i_4__1_n_0\ : STD_LOGIC;
  signal \i__carry__6_i_4__2_n_0\ : STD_LOGIC;
  signal \i__carry__6_i_4__3_n_0\ : STD_LOGIC;
  signal \i__carry__6_i_4_n_0\ : STD_LOGIC;
  signal \i__carry_i_1__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_1__1_n_0\ : STD_LOGIC;
  signal \i__carry_i_1__2_n_0\ : STD_LOGIC;
  signal \i__carry_i_1__3_n_0\ : STD_LOGIC;
  signal \i__carry_i_1__4_n_0\ : STD_LOGIC;
  signal \i__carry_i_1__5_n_0\ : STD_LOGIC;
  signal \i__carry_i_1__6_n_0\ : STD_LOGIC;
  signal \i__carry_i_1__7_n_0\ : STD_LOGIC;
  signal \i__carry_i_1_n_0\ : STD_LOGIC;
  signal \i__carry_i_2__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_2__1_n_0\ : STD_LOGIC;
  signal \i__carry_i_2__2_n_0\ : STD_LOGIC;
  signal \i__carry_i_2__3_n_0\ : STD_LOGIC;
  signal \i__carry_i_2__4_n_0\ : STD_LOGIC;
  signal \i__carry_i_2__5_n_0\ : STD_LOGIC;
  signal \i__carry_i_2__6_n_0\ : STD_LOGIC;
  signal \i__carry_i_2__7_n_0\ : STD_LOGIC;
  signal \i__carry_i_2_n_0\ : STD_LOGIC;
  signal \i__carry_i_3__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_3__1_n_0\ : STD_LOGIC;
  signal \i__carry_i_3__2_n_0\ : STD_LOGIC;
  signal \i__carry_i_3__3_n_0\ : STD_LOGIC;
  signal \i__carry_i_3__4_n_0\ : STD_LOGIC;
  signal \i__carry_i_3__5_n_0\ : STD_LOGIC;
  signal \i__carry_i_3__6_n_0\ : STD_LOGIC;
  signal \i__carry_i_3__7_n_0\ : STD_LOGIC;
  signal \i__carry_i_3_n_0\ : STD_LOGIC;
  signal \i__carry_i_4__0_n_0\ : STD_LOGIC;
  signal \i__carry_i_4__1_n_0\ : STD_LOGIC;
  signal \i__carry_i_4__2_n_0\ : STD_LOGIC;
  signal \i__carry_i_4__3_n_0\ : STD_LOGIC;
  signal \i__carry_i_4__4_n_0\ : STD_LOGIC;
  signal \i__carry_i_4__5_n_0\ : STD_LOGIC;
  signal \i__carry_i_4__6_n_0\ : STD_LOGIC;
  signal \i__carry_i_4_n_0\ : STD_LOGIC;
  signal \^p_0_in\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry__0_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry__0_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry__0_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry__0_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry__0_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry__0_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry__0_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry__0_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry__1_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry__1_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry__1_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry__1_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry__1_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry__1_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry__1_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry__1_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry__2_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry__2_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry__2_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry__2_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry__2_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry__2_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry__2_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry__2_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry__3_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry__3_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry__3_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry__3_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry__3_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry__3_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___0_carry_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___106_carry_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___106_carry_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___106_carry_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___106_carry_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___106_carry_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___112_carry__0_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___112_carry__0_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___112_carry__0_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___112_carry__0_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___112_carry__1_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___112_carry__1_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___112_carry__1_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___112_carry__1_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___112_carry__2_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___112_carry__2_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___112_carry__2_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___112_carry__2_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___112_carry__3_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___112_carry__3_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___112_carry__3_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___112_carry__3_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___112_carry__4_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___112_carry__4_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___112_carry_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___112_carry_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___112_carry_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___112_carry_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry__0_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry__0_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry__0_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry__0_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry__0_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry__0_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry__0_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry__0_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry__1_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry__1_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry__1_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry__1_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry__1_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry__1_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry__1_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry__1_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry__2_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry__2_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry__2_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry__2_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry__2_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry__2_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry__2_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry__2_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry__3_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry__3_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry__3_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry__3_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___38_carry_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___74_carry__0_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___74_carry__0_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___74_carry__0_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___74_carry__0_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___74_carry__0_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___74_carry__0_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___74_carry__0_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___74_carry__0_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___74_carry__1_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___74_carry__1_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___74_carry__1_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___74_carry__1_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___74_carry__1_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___74_carry__1_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___74_carry__1_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___74_carry__1_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___74_carry__2_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___74_carry__2_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___74_carry__2_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___74_carry__2_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___74_carry__2_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___74_carry__2_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___74_carry__2_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___74_carry__2_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___74_carry_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___74_carry_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___74_carry_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___74_carry_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___74_carry_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___74_carry_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__0/i___74_carry_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry__0_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry__0_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry__0_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry__0_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry__0_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry__0_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry__0_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry__0_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry__1_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry__1_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry__1_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry__1_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry__1_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry__1_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry__1_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry__1_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry__2_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry__2_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry__2_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry__2_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry__2_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry__2_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry__2_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry__2_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry__3_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry__3_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry__3_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry__3_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___119_carry_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry__0_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry__0_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry__0_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry__0_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry__0_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry__0_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry__0_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry__0_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry__1_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry__1_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry__1_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry__1_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry__1_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry__1_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry__1_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry__1_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry__2_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry__2_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry__2_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry__2_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry__2_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry__2_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry__2_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry__2_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry__3_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry__3_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry__3_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry__3_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___169_carry_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__0_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__0_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__0_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__0_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__0_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__0_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__0_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__0_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__1_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__1_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__1_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__1_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__1_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__1_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__1_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__1_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__2_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__2_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__2_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__2_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__2_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__2_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__2_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__2_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__3_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__3_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__3_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__3_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__3_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__3_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__3_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__3_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__4_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__4_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__4_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__4_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__4_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__4_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry__4_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___221_carry_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___36_carry_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___36_carry_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___36_carry_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___36_carry_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___36_carry_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry__0_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry__0_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry__0_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry__0_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry__0_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry__0_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry__0_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry__0_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry__1_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry__1_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry__1_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry__1_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry__1_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry__1_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry__1_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry__1_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry__2_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry__2_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry__2_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry__2_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry__2_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry__2_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry__2_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry__2_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry__3_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry__3_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry__3_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry__3_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry__3_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry__3_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___42_carry_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry__0_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry__0_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry__0_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry__0_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry__0_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry__0_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry__0_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry__0_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry__1_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry__1_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry__1_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry__1_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry__1_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry__1_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry__1_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry__1_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry__2_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry__2_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry__2_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry__2_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry__2_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry__2_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry__2_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry__2_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry__3_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry__3_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry__3_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry__3_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry__3_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry__3_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i___80_carry_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry__0_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry__0_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry__0_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry__0_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry__0_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry__0_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry__0_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry__0_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry__1_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry__1_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry__1_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry__1_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry__1_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry__1_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry__1_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry__1_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry__2_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry__2_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry__2_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry__2_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry__2_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry__2_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry__2_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry__2_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry__3_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry__3_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry__3_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry__3_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__1/i__carry_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__0_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__0_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__0_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__0_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__0_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__0_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__0_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__0_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__1_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__1_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__1_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__1_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__1_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__1_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__1_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__1_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__2_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__2_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__2_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__2_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__2_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__2_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__2_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__2_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__3_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__3_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__3_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__3_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__3_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__3_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__3_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__3_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__4_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__4_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__4_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__4_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__4_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__4_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__4_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__4_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry__5_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__34/i__carry_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__0_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__0_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__0_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__0_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__0_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__0_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__0_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__0_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__1_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__1_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__1_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__1_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__1_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__1_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__1_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__1_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__2_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__2_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__2_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__2_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__2_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__2_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__2_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__2_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__3_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__3_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__3_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__3_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__3_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__3_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__3_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__3_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__4_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__4_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__4_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__4_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__4_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__4_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__4_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__4_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__5_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__5_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__5_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__5_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__5_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__5_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__5_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__5_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry__6_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__36/i__carry_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__0_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__0_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__0_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__0_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__0_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__0_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__0_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__0_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__1_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__1_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__1_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__1_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__1_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__1_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__1_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__1_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__2_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__2_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__2_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__2_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__2_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__2_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__2_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__2_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__3_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__3_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__3_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__3_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__3_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__3_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__3_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__3_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__4_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__4_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__4_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__4_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__4_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__4_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__4_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__4_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__5_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__5_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__5_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__5_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__5_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__5_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__5_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__5_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__6_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__6_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry__6_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__38/i__carry_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__0_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__0_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__0_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__0_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__0_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__0_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__0_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__0_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__1_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__1_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__1_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__1_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__1_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__1_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__1_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__1_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__2_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__2_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__2_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__2_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__2_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__2_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__2_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__2_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__3_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__3_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__3_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__3_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__3_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__3_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__3_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__3_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__4_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__4_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__4_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__4_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__4_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__4_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__4_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__4_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__5_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__5_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__5_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__5_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__5_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__5_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__5_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__5_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__6_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__6_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__6_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__6_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__6_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__6_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry__6_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__40/i__carry_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__0_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__0_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__0_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__0_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__0_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__0_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__0_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__0_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__1_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__1_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__1_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__1_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__1_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__1_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__1_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__1_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__2_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__2_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__2_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__2_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__2_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__2_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__2_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__2_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__3_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__3_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__3_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__3_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__3_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__3_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__3_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__3_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__4_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__4_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__4_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__4_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__4_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__4_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__4_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__4_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__5_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__5_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__5_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__5_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__5_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__5_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__5_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__5_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__6_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__6_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__6_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__6_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__6_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__6_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry__6_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__42/i__carry_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__0_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__0_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__0_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__0_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__0_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__0_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__0_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__0_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__1_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__1_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__1_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__1_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__1_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__1_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__1_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__1_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__2_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__2_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__2_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__2_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__2_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__2_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__2_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__2_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__3_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__3_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__3_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__3_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__3_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__3_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__3_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__3_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__4_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__4_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__4_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__4_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__4_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__4_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__4_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__4_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__5_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__5_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__5_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__5_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__5_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__5_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__5_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__5_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__6_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__6_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__6_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__6_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry__6_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__44/i__carry_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__0_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__0_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__0_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__0_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__0_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__0_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__0_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__0_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__1_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__1_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__1_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__1_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__1_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__1_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__1_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__1_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__2_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__2_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__2_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__2_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__2_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__2_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__2_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__2_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__3_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__3_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__3_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__3_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__3_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__3_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__3_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__3_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__4_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__4_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__4_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__4_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__4_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__4_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__4_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__4_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__5_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__5_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__5_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__5_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__5_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__5_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__5_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__5_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__6_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__6_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__6_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__6_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__6_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__6_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry__6_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__46/i__carry_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__0_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__0_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__0_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__0_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__0_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__0_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__0_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__0_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__1_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__1_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__1_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__1_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__1_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__1_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__1_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__1_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__2_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__2_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__2_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__2_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__2_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__2_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__2_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__2_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__3_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__3_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__3_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__3_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__3_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__3_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__3_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__3_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__4_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__4_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__4_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__4_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__4_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__4_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__4_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__4_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__5_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__5_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__5_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__5_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__5_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__5_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__5_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__5_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__6_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__6_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__6_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__6_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__6_n_5\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__6_n_6\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry__6_n_7\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry_n_0\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry_n_1\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry_n_2\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry_n_3\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry_n_4\ : STD_LOGIC;
  signal \p_0_out_inferred__48/i__carry_n_5\ : STD_LOGIC;
  signal p_179_out : STD_LOGIC_VECTOR ( 28 downto 5 );
  signal \p_179_out__12_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \p_179_out__12_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \p_179_out__12_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \p_179_out__12_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \p_179_out__12_carry__0_n_0\ : STD_LOGIC;
  signal \p_179_out__12_carry__0_n_1\ : STD_LOGIC;
  signal \p_179_out__12_carry__0_n_2\ : STD_LOGIC;
  signal \p_179_out__12_carry__0_n_3\ : STD_LOGIC;
  signal \p_179_out__12_carry__0_n_4\ : STD_LOGIC;
  signal \p_179_out__12_carry__0_n_5\ : STD_LOGIC;
  signal \p_179_out__12_carry__0_n_6\ : STD_LOGIC;
  signal \p_179_out__12_carry__0_n_7\ : STD_LOGIC;
  signal \p_179_out__12_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \p_179_out__12_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \p_179_out__12_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \p_179_out__12_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \p_179_out__12_carry__1_n_0\ : STD_LOGIC;
  signal \p_179_out__12_carry__1_n_1\ : STD_LOGIC;
  signal \p_179_out__12_carry__1_n_2\ : STD_LOGIC;
  signal \p_179_out__12_carry__1_n_3\ : STD_LOGIC;
  signal \p_179_out__12_carry__1_n_4\ : STD_LOGIC;
  signal \p_179_out__12_carry__1_n_5\ : STD_LOGIC;
  signal \p_179_out__12_carry__1_n_6\ : STD_LOGIC;
  signal \p_179_out__12_carry__1_n_7\ : STD_LOGIC;
  signal \p_179_out__12_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \p_179_out__12_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \p_179_out__12_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \p_179_out__12_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \p_179_out__12_carry__2_i_5_n_0\ : STD_LOGIC;
  signal \p_179_out__12_carry__2_n_0\ : STD_LOGIC;
  signal \p_179_out__12_carry__2_n_1\ : STD_LOGIC;
  signal \p_179_out__12_carry__2_n_2\ : STD_LOGIC;
  signal \p_179_out__12_carry__2_n_3\ : STD_LOGIC;
  signal \p_179_out__12_carry__2_n_4\ : STD_LOGIC;
  signal \p_179_out__12_carry__2_n_5\ : STD_LOGIC;
  signal \p_179_out__12_carry__2_n_6\ : STD_LOGIC;
  signal \p_179_out__12_carry__2_n_7\ : STD_LOGIC;
  signal \p_179_out__12_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \p_179_out__12_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \p_179_out__12_carry__3_i_3_n_0\ : STD_LOGIC;
  signal \p_179_out__12_carry__3_i_4_n_0\ : STD_LOGIC;
  signal \p_179_out__12_carry__3_n_0\ : STD_LOGIC;
  signal \p_179_out__12_carry__3_n_2\ : STD_LOGIC;
  signal \p_179_out__12_carry__3_n_3\ : STD_LOGIC;
  signal \p_179_out__12_carry__3_n_5\ : STD_LOGIC;
  signal \p_179_out__12_carry__3_n_6\ : STD_LOGIC;
  signal \p_179_out__12_carry__3_n_7\ : STD_LOGIC;
  signal \p_179_out__12_carry_i_1_n_0\ : STD_LOGIC;
  signal \p_179_out__12_carry_i_2_n_0\ : STD_LOGIC;
  signal \p_179_out__12_carry_i_3_n_0\ : STD_LOGIC;
  signal \p_179_out__12_carry_n_0\ : STD_LOGIC;
  signal \p_179_out__12_carry_n_1\ : STD_LOGIC;
  signal \p_179_out__12_carry_n_2\ : STD_LOGIC;
  signal \p_179_out__12_carry_n_3\ : STD_LOGIC;
  signal \p_179_out__12_carry_n_4\ : STD_LOGIC;
  signal \p_179_out__12_carry_n_5\ : STD_LOGIC;
  signal \p_179_out__12_carry_n_6\ : STD_LOGIC;
  signal \p_179_out__51_carry_i_1_n_0\ : STD_LOGIC;
  signal \p_179_out__51_carry_i_2_n_0\ : STD_LOGIC;
  signal \p_179_out__51_carry_n_0\ : STD_LOGIC;
  signal \p_179_out__51_carry_n_2\ : STD_LOGIC;
  signal \p_179_out__51_carry_n_3\ : STD_LOGIC;
  signal \p_179_out__51_carry_n_5\ : STD_LOGIC;
  signal \p_179_out__51_carry_n_6\ : STD_LOGIC;
  signal \p_179_out__60_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \p_179_out__60_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \p_179_out__60_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \p_179_out__60_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \p_179_out__60_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \p_179_out__60_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \p_179_out__60_carry__0_i_7_n_0\ : STD_LOGIC;
  signal \p_179_out__60_carry__0_i_8_n_0\ : STD_LOGIC;
  signal \p_179_out__60_carry__0_n_0\ : STD_LOGIC;
  signal \p_179_out__60_carry__0_n_1\ : STD_LOGIC;
  signal \p_179_out__60_carry__0_n_2\ : STD_LOGIC;
  signal \p_179_out__60_carry__0_n_3\ : STD_LOGIC;
  signal \p_179_out__60_carry__0_n_4\ : STD_LOGIC;
  signal \p_179_out__60_carry__0_n_5\ : STD_LOGIC;
  signal \p_179_out__60_carry__0_n_6\ : STD_LOGIC;
  signal \p_179_out__60_carry__0_n_7\ : STD_LOGIC;
  signal \p_179_out__60_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \p_179_out__60_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \p_179_out__60_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \p_179_out__60_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \p_179_out__60_carry__1_n_0\ : STD_LOGIC;
  signal \p_179_out__60_carry__1_n_1\ : STD_LOGIC;
  signal \p_179_out__60_carry__1_n_2\ : STD_LOGIC;
  signal \p_179_out__60_carry__1_n_3\ : STD_LOGIC;
  signal \p_179_out__60_carry__1_n_4\ : STD_LOGIC;
  signal \p_179_out__60_carry__1_n_5\ : STD_LOGIC;
  signal \p_179_out__60_carry__1_n_6\ : STD_LOGIC;
  signal \p_179_out__60_carry__1_n_7\ : STD_LOGIC;
  signal \p_179_out__60_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \p_179_out__60_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \p_179_out__60_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \p_179_out__60_carry__2_n_0\ : STD_LOGIC;
  signal \p_179_out__60_carry__2_n_1\ : STD_LOGIC;
  signal \p_179_out__60_carry__2_n_2\ : STD_LOGIC;
  signal \p_179_out__60_carry__2_n_3\ : STD_LOGIC;
  signal \p_179_out__60_carry__2_n_4\ : STD_LOGIC;
  signal \p_179_out__60_carry__2_n_5\ : STD_LOGIC;
  signal \p_179_out__60_carry__2_n_6\ : STD_LOGIC;
  signal \p_179_out__60_carry__2_n_7\ : STD_LOGIC;
  signal \p_179_out__60_carry_i_1_n_0\ : STD_LOGIC;
  signal \p_179_out__60_carry_i_2_n_0\ : STD_LOGIC;
  signal \p_179_out__60_carry_i_3_n_0\ : STD_LOGIC;
  signal \p_179_out__60_carry_i_4_n_0\ : STD_LOGIC;
  signal \p_179_out__60_carry_i_5_n_0\ : STD_LOGIC;
  signal \p_179_out__60_carry_i_6_n_0\ : STD_LOGIC;
  signal \p_179_out__60_carry_i_7_n_0\ : STD_LOGIC;
  signal \p_179_out__60_carry_n_0\ : STD_LOGIC;
  signal \p_179_out__60_carry_n_1\ : STD_LOGIC;
  signal \p_179_out__60_carry_n_2\ : STD_LOGIC;
  signal \p_179_out__60_carry_n_3\ : STD_LOGIC;
  signal \p_179_out__60_carry_n_4\ : STD_LOGIC;
  signal \p_179_out__60_carry_n_5\ : STD_LOGIC;
  signal \p_179_out__60_carry_n_6\ : STD_LOGIC;
  signal \p_179_out__60_carry_n_7\ : STD_LOGIC;
  signal \p_179_out__6_carry_i_1_n_0\ : STD_LOGIC;
  signal \p_179_out__6_carry_i_2_n_0\ : STD_LOGIC;
  signal \p_179_out__6_carry_n_0\ : STD_LOGIC;
  signal \p_179_out__6_carry_n_2\ : STD_LOGIC;
  signal \p_179_out__6_carry_n_3\ : STD_LOGIC;
  signal \p_179_out__6_carry_n_5\ : STD_LOGIC;
  signal \p_179_out__6_carry_n_6\ : STD_LOGIC;
  signal \p_179_out__99_carry__0_i_10_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__0_i_11_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__0_i_7_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__0_i_8_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__0_i_9_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__0_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__0_n_1\ : STD_LOGIC;
  signal \p_179_out__99_carry__0_n_2\ : STD_LOGIC;
  signal \p_179_out__99_carry__0_n_3\ : STD_LOGIC;
  signal \p_179_out__99_carry__1_i_10_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__1_i_11_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__1_i_12_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__1_i_5_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__1_i_6_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__1_i_7_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__1_i_8_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__1_i_9_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__1_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__1_n_1\ : STD_LOGIC;
  signal \p_179_out__99_carry__1_n_2\ : STD_LOGIC;
  signal \p_179_out__99_carry__1_n_3\ : STD_LOGIC;
  signal \p_179_out__99_carry__2_i_10_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__2_i_11_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__2_i_12_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__2_i_5_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__2_i_6_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__2_i_7_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__2_i_8_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__2_i_9_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__2_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__2_n_1\ : STD_LOGIC;
  signal \p_179_out__99_carry__2_n_2\ : STD_LOGIC;
  signal \p_179_out__99_carry__2_n_3\ : STD_LOGIC;
  signal \p_179_out__99_carry__3_i_10_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__3_i_11_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__3_i_12_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__3_i_3_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__3_i_4_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__3_i_5_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__3_i_6_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__3_i_7_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__3_i_8_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__3_i_9_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__3_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__3_n_1\ : STD_LOGIC;
  signal \p_179_out__99_carry__3_n_2\ : STD_LOGIC;
  signal \p_179_out__99_carry__3_n_3\ : STD_LOGIC;
  signal \p_179_out__99_carry__4_i_10_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__4_i_1_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__4_i_2_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__4_i_3_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__4_i_4_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__4_i_5_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__4_i_6_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__4_i_7_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__4_i_8_n_3\ : STD_LOGIC;
  signal \p_179_out__99_carry__4_i_9_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry__4_n_1\ : STD_LOGIC;
  signal \p_179_out__99_carry__4_n_2\ : STD_LOGIC;
  signal \p_179_out__99_carry__4_n_3\ : STD_LOGIC;
  signal \p_179_out__99_carry_i_1_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry_i_2_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry_i_3_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry_i_4_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry_i_5_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry_i_6_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry_i_7_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry_i_8_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry_n_0\ : STD_LOGIC;
  signal \p_179_out__99_carry_n_1\ : STD_LOGIC;
  signal \p_179_out__99_carry_n_2\ : STD_LOGIC;
  signal \p_179_out__99_carry_n_3\ : STD_LOGIC;
  signal p_179_out_carry_i_1_n_0 : STD_LOGIC;
  signal p_179_out_carry_i_2_n_0 : STD_LOGIC;
  signal p_179_out_carry_n_0 : STD_LOGIC;
  signal p_179_out_carry_n_2 : STD_LOGIC;
  signal p_179_out_carry_n_3 : STD_LOGIC;
  signal p_179_out_carry_n_5 : STD_LOGIC;
  signal p_179_out_carry_n_6 : STD_LOGIC;
  signal p_179_out_carry_n_7 : STD_LOGIC;
  signal p_180_out : STD_LOGIC_VECTOR ( 26 downto 2 );
  signal \p_180_out__0_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \p_180_out__0_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \p_180_out__0_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \p_180_out__0_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \p_180_out__0_carry__0_n_0\ : STD_LOGIC;
  signal \p_180_out__0_carry__0_n_1\ : STD_LOGIC;
  signal \p_180_out__0_carry__0_n_2\ : STD_LOGIC;
  signal \p_180_out__0_carry__0_n_3\ : STD_LOGIC;
  signal \p_180_out__0_carry__0_n_4\ : STD_LOGIC;
  signal \p_180_out__0_carry__0_n_5\ : STD_LOGIC;
  signal \p_180_out__0_carry__0_n_6\ : STD_LOGIC;
  signal \p_180_out__0_carry__0_n_7\ : STD_LOGIC;
  signal \p_180_out__0_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \p_180_out__0_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \p_180_out__0_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \p_180_out__0_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \p_180_out__0_carry__1_n_0\ : STD_LOGIC;
  signal \p_180_out__0_carry__1_n_1\ : STD_LOGIC;
  signal \p_180_out__0_carry__1_n_2\ : STD_LOGIC;
  signal \p_180_out__0_carry__1_n_3\ : STD_LOGIC;
  signal \p_180_out__0_carry__1_n_4\ : STD_LOGIC;
  signal \p_180_out__0_carry__1_n_5\ : STD_LOGIC;
  signal \p_180_out__0_carry__1_n_6\ : STD_LOGIC;
  signal \p_180_out__0_carry__1_n_7\ : STD_LOGIC;
  signal \p_180_out__0_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \p_180_out__0_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \p_180_out__0_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \p_180_out__0_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \p_180_out__0_carry__2_n_0\ : STD_LOGIC;
  signal \p_180_out__0_carry__2_n_1\ : STD_LOGIC;
  signal \p_180_out__0_carry__2_n_2\ : STD_LOGIC;
  signal \p_180_out__0_carry__2_n_3\ : STD_LOGIC;
  signal \p_180_out__0_carry__2_n_4\ : STD_LOGIC;
  signal \p_180_out__0_carry__2_n_5\ : STD_LOGIC;
  signal \p_180_out__0_carry__2_n_6\ : STD_LOGIC;
  signal \p_180_out__0_carry__2_n_7\ : STD_LOGIC;
  signal \p_180_out__0_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \p_180_out__0_carry__3_n_2\ : STD_LOGIC;
  signal \p_180_out__0_carry__3_n_7\ : STD_LOGIC;
  signal \p_180_out__0_carry_i_1_n_0\ : STD_LOGIC;
  signal \p_180_out__0_carry_i_2_n_0\ : STD_LOGIC;
  signal \p_180_out__0_carry_i_3_n_0\ : STD_LOGIC;
  signal \p_180_out__0_carry_n_0\ : STD_LOGIC;
  signal \p_180_out__0_carry_n_1\ : STD_LOGIC;
  signal \p_180_out__0_carry_n_2\ : STD_LOGIC;
  signal \p_180_out__0_carry_n_3\ : STD_LOGIC;
  signal \p_180_out__0_carry_n_4\ : STD_LOGIC;
  signal \p_180_out__0_carry_n_5\ : STD_LOGIC;
  signal \p_180_out__112_carry__0_n_0\ : STD_LOGIC;
  signal \p_180_out__112_carry__0_n_1\ : STD_LOGIC;
  signal \p_180_out__112_carry__0_n_2\ : STD_LOGIC;
  signal \p_180_out__112_carry__0_n_3\ : STD_LOGIC;
  signal \p_180_out__112_carry__0_n_4\ : STD_LOGIC;
  signal \p_180_out__112_carry__0_n_5\ : STD_LOGIC;
  signal \p_180_out__112_carry__0_n_6\ : STD_LOGIC;
  signal \p_180_out__112_carry__0_n_7\ : STD_LOGIC;
  signal \p_180_out__112_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \p_180_out__112_carry__1_n_0\ : STD_LOGIC;
  signal \p_180_out__112_carry__1_n_2\ : STD_LOGIC;
  signal \p_180_out__112_carry__1_n_3\ : STD_LOGIC;
  signal \p_180_out__112_carry__1_n_5\ : STD_LOGIC;
  signal \p_180_out__112_carry__1_n_6\ : STD_LOGIC;
  signal \p_180_out__112_carry__1_n_7\ : STD_LOGIC;
  signal \p_180_out__112_carry_i_1_n_0\ : STD_LOGIC;
  signal \p_180_out__112_carry_n_0\ : STD_LOGIC;
  signal \p_180_out__112_carry_n_1\ : STD_LOGIC;
  signal \p_180_out__112_carry_n_2\ : STD_LOGIC;
  signal \p_180_out__112_carry_n_3\ : STD_LOGIC;
  signal \p_180_out__112_carry_n_4\ : STD_LOGIC;
  signal \p_180_out__112_carry_n_5\ : STD_LOGIC;
  signal \p_180_out__112_carry_n_6\ : STD_LOGIC;
  signal \p_180_out__112_carry_n_7\ : STD_LOGIC;
  signal \p_180_out__134_carry__0_i_10_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__0_i_11_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__0_i_7_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__0_i_8_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__0_i_9_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__0_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__0_n_1\ : STD_LOGIC;
  signal \p_180_out__134_carry__0_n_2\ : STD_LOGIC;
  signal \p_180_out__134_carry__0_n_3\ : STD_LOGIC;
  signal \p_180_out__134_carry__1_i_10_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__1_i_11_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__1_i_12_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__1_i_13_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__1_i_14_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__1_i_5_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__1_i_6_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__1_i_7_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__1_i_8_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__1_i_9_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__1_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__1_n_1\ : STD_LOGIC;
  signal \p_180_out__134_carry__1_n_2\ : STD_LOGIC;
  signal \p_180_out__134_carry__1_n_3\ : STD_LOGIC;
  signal \p_180_out__134_carry__2_i_10_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__2_i_11_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__2_i_12_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__2_i_5_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__2_i_6_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__2_i_7_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__2_i_8_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__2_i_9_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__2_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__2_n_1\ : STD_LOGIC;
  signal \p_180_out__134_carry__2_n_2\ : STD_LOGIC;
  signal \p_180_out__134_carry__2_n_3\ : STD_LOGIC;
  signal \p_180_out__134_carry__3_i_10_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__3_i_11_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__3_i_3_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__3_i_4_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__3_i_5_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__3_i_6_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__3_i_7_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__3_i_8_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__3_i_9_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__3_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__3_n_1\ : STD_LOGIC;
  signal \p_180_out__134_carry__3_n_2\ : STD_LOGIC;
  signal \p_180_out__134_carry__3_n_3\ : STD_LOGIC;
  signal \p_180_out__134_carry__4_i_1_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__4_i_2_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__4_i_3_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__4_i_4_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__4_i_5_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry__4_n_2\ : STD_LOGIC;
  signal \p_180_out__134_carry__4_n_3\ : STD_LOGIC;
  signal \p_180_out__134_carry_i_1_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry_i_2_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry_i_3_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry_i_4_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry_i_5_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry_i_6_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry_i_7_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry_i_8_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry_n_0\ : STD_LOGIC;
  signal \p_180_out__134_carry_n_1\ : STD_LOGIC;
  signal \p_180_out__134_carry_n_2\ : STD_LOGIC;
  signal \p_180_out__134_carry_n_3\ : STD_LOGIC;
  signal \p_180_out__34_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \p_180_out__34_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \p_180_out__34_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \p_180_out__34_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \p_180_out__34_carry__0_n_0\ : STD_LOGIC;
  signal \p_180_out__34_carry__0_n_1\ : STD_LOGIC;
  signal \p_180_out__34_carry__0_n_2\ : STD_LOGIC;
  signal \p_180_out__34_carry__0_n_3\ : STD_LOGIC;
  signal \p_180_out__34_carry__0_n_4\ : STD_LOGIC;
  signal \p_180_out__34_carry__0_n_5\ : STD_LOGIC;
  signal \p_180_out__34_carry__0_n_6\ : STD_LOGIC;
  signal \p_180_out__34_carry__0_n_7\ : STD_LOGIC;
  signal \p_180_out__34_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \p_180_out__34_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \p_180_out__34_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \p_180_out__34_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \p_180_out__34_carry__1_n_0\ : STD_LOGIC;
  signal \p_180_out__34_carry__1_n_1\ : STD_LOGIC;
  signal \p_180_out__34_carry__1_n_2\ : STD_LOGIC;
  signal \p_180_out__34_carry__1_n_3\ : STD_LOGIC;
  signal \p_180_out__34_carry__1_n_4\ : STD_LOGIC;
  signal \p_180_out__34_carry__1_n_5\ : STD_LOGIC;
  signal \p_180_out__34_carry__1_n_6\ : STD_LOGIC;
  signal \p_180_out__34_carry__1_n_7\ : STD_LOGIC;
  signal \p_180_out__34_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \p_180_out__34_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \p_180_out__34_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \p_180_out__34_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \p_180_out__34_carry__2_n_0\ : STD_LOGIC;
  signal \p_180_out__34_carry__2_n_1\ : STD_LOGIC;
  signal \p_180_out__34_carry__2_n_2\ : STD_LOGIC;
  signal \p_180_out__34_carry__2_n_3\ : STD_LOGIC;
  signal \p_180_out__34_carry__2_n_4\ : STD_LOGIC;
  signal \p_180_out__34_carry__2_n_5\ : STD_LOGIC;
  signal \p_180_out__34_carry__2_n_6\ : STD_LOGIC;
  signal \p_180_out__34_carry__2_n_7\ : STD_LOGIC;
  signal \p_180_out__34_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \p_180_out__34_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \p_180_out__34_carry__3_n_0\ : STD_LOGIC;
  signal \p_180_out__34_carry__3_n_2\ : STD_LOGIC;
  signal \p_180_out__34_carry__3_n_3\ : STD_LOGIC;
  signal \p_180_out__34_carry__3_n_5\ : STD_LOGIC;
  signal \p_180_out__34_carry__3_n_6\ : STD_LOGIC;
  signal \p_180_out__34_carry__3_n_7\ : STD_LOGIC;
  signal \p_180_out__34_carry_i_1_n_0\ : STD_LOGIC;
  signal \p_180_out__34_carry_i_2_n_0\ : STD_LOGIC;
  signal \p_180_out__34_carry_i_3_n_0\ : STD_LOGIC;
  signal \p_180_out__34_carry_n_0\ : STD_LOGIC;
  signal \p_180_out__34_carry_n_1\ : STD_LOGIC;
  signal \p_180_out__34_carry_n_2\ : STD_LOGIC;
  signal \p_180_out__34_carry_n_3\ : STD_LOGIC;
  signal \p_180_out__34_carry_n_4\ : STD_LOGIC;
  signal \p_180_out__34_carry_n_5\ : STD_LOGIC;
  signal \p_180_out__34_carry_n_6\ : STD_LOGIC;
  signal \p_180_out__72_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \p_180_out__72_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \p_180_out__72_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \p_180_out__72_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \p_180_out__72_carry__0_n_0\ : STD_LOGIC;
  signal \p_180_out__72_carry__0_n_1\ : STD_LOGIC;
  signal \p_180_out__72_carry__0_n_2\ : STD_LOGIC;
  signal \p_180_out__72_carry__0_n_3\ : STD_LOGIC;
  signal \p_180_out__72_carry__0_n_4\ : STD_LOGIC;
  signal \p_180_out__72_carry__0_n_5\ : STD_LOGIC;
  signal \p_180_out__72_carry__0_n_6\ : STD_LOGIC;
  signal \p_180_out__72_carry__0_n_7\ : STD_LOGIC;
  signal \p_180_out__72_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \p_180_out__72_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \p_180_out__72_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \p_180_out__72_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \p_180_out__72_carry__1_n_0\ : STD_LOGIC;
  signal \p_180_out__72_carry__1_n_1\ : STD_LOGIC;
  signal \p_180_out__72_carry__1_n_2\ : STD_LOGIC;
  signal \p_180_out__72_carry__1_n_3\ : STD_LOGIC;
  signal \p_180_out__72_carry__1_n_4\ : STD_LOGIC;
  signal \p_180_out__72_carry__1_n_5\ : STD_LOGIC;
  signal \p_180_out__72_carry__1_n_6\ : STD_LOGIC;
  signal \p_180_out__72_carry__1_n_7\ : STD_LOGIC;
  signal \p_180_out__72_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \p_180_out__72_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \p_180_out__72_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \p_180_out__72_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \p_180_out__72_carry__2_i_5_n_0\ : STD_LOGIC;
  signal \p_180_out__72_carry__2_n_0\ : STD_LOGIC;
  signal \p_180_out__72_carry__2_n_1\ : STD_LOGIC;
  signal \p_180_out__72_carry__2_n_2\ : STD_LOGIC;
  signal \p_180_out__72_carry__2_n_3\ : STD_LOGIC;
  signal \p_180_out__72_carry__2_n_4\ : STD_LOGIC;
  signal \p_180_out__72_carry__2_n_5\ : STD_LOGIC;
  signal \p_180_out__72_carry__2_n_6\ : STD_LOGIC;
  signal \p_180_out__72_carry__2_n_7\ : STD_LOGIC;
  signal \p_180_out__72_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \p_180_out__72_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \p_180_out__72_carry__3_i_3_n_0\ : STD_LOGIC;
  signal \p_180_out__72_carry__3_i_4_n_0\ : STD_LOGIC;
  signal \p_180_out__72_carry__3_n_0\ : STD_LOGIC;
  signal \p_180_out__72_carry__3_n_2\ : STD_LOGIC;
  signal \p_180_out__72_carry__3_n_3\ : STD_LOGIC;
  signal \p_180_out__72_carry__3_n_5\ : STD_LOGIC;
  signal \p_180_out__72_carry__3_n_6\ : STD_LOGIC;
  signal \p_180_out__72_carry__3_n_7\ : STD_LOGIC;
  signal \p_180_out__72_carry_i_1_n_0\ : STD_LOGIC;
  signal \p_180_out__72_carry_i_2_n_0\ : STD_LOGIC;
  signal \p_180_out__72_carry_i_3_n_0\ : STD_LOGIC;
  signal \p_180_out__72_carry_n_0\ : STD_LOGIC;
  signal \p_180_out__72_carry_n_1\ : STD_LOGIC;
  signal \p_180_out__72_carry_n_2\ : STD_LOGIC;
  signal \p_180_out__72_carry_n_3\ : STD_LOGIC;
  signal \p_180_out__72_carry_n_4\ : STD_LOGIC;
  signal \p_180_out__72_carry_n_5\ : STD_LOGIC;
  signal \p_180_out__72_carry_n_6\ : STD_LOGIC;
  signal p_181_out : STD_LOGIC_VECTOR ( 25 downto 0 );
  signal \p_181_out__0_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \p_181_out__0_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \p_181_out__0_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \p_181_out__0_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \p_181_out__0_carry__0_n_0\ : STD_LOGIC;
  signal \p_181_out__0_carry__0_n_1\ : STD_LOGIC;
  signal \p_181_out__0_carry__0_n_2\ : STD_LOGIC;
  signal \p_181_out__0_carry__0_n_3\ : STD_LOGIC;
  signal \p_181_out__0_carry__0_n_4\ : STD_LOGIC;
  signal \p_181_out__0_carry__0_n_5\ : STD_LOGIC;
  signal \p_181_out__0_carry__0_n_6\ : STD_LOGIC;
  signal \p_181_out__0_carry__0_n_7\ : STD_LOGIC;
  signal \p_181_out__0_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \p_181_out__0_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \p_181_out__0_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \p_181_out__0_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \p_181_out__0_carry__1_n_0\ : STD_LOGIC;
  signal \p_181_out__0_carry__1_n_1\ : STD_LOGIC;
  signal \p_181_out__0_carry__1_n_2\ : STD_LOGIC;
  signal \p_181_out__0_carry__1_n_3\ : STD_LOGIC;
  signal \p_181_out__0_carry__1_n_4\ : STD_LOGIC;
  signal \p_181_out__0_carry__1_n_5\ : STD_LOGIC;
  signal \p_181_out__0_carry__1_n_6\ : STD_LOGIC;
  signal \p_181_out__0_carry__1_n_7\ : STD_LOGIC;
  signal \p_181_out__0_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \p_181_out__0_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \p_181_out__0_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \p_181_out__0_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \p_181_out__0_carry__2_n_0\ : STD_LOGIC;
  signal \p_181_out__0_carry__2_n_1\ : STD_LOGIC;
  signal \p_181_out__0_carry__2_n_2\ : STD_LOGIC;
  signal \p_181_out__0_carry__2_n_3\ : STD_LOGIC;
  signal \p_181_out__0_carry__2_n_4\ : STD_LOGIC;
  signal \p_181_out__0_carry__2_n_5\ : STD_LOGIC;
  signal \p_181_out__0_carry__2_n_6\ : STD_LOGIC;
  signal \p_181_out__0_carry__2_n_7\ : STD_LOGIC;
  signal \p_181_out__0_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \p_181_out__0_carry__3_n_2\ : STD_LOGIC;
  signal \p_181_out__0_carry__3_n_7\ : STD_LOGIC;
  signal \p_181_out__0_carry_i_1_n_0\ : STD_LOGIC;
  signal \p_181_out__0_carry_i_2_n_0\ : STD_LOGIC;
  signal \p_181_out__0_carry_i_3_n_0\ : STD_LOGIC;
  signal \p_181_out__0_carry_n_0\ : STD_LOGIC;
  signal \p_181_out__0_carry_n_1\ : STD_LOGIC;
  signal \p_181_out__0_carry_n_2\ : STD_LOGIC;
  signal \p_181_out__0_carry_n_3\ : STD_LOGIC;
  signal \p_181_out__0_carry_n_4\ : STD_LOGIC;
  signal \p_181_out__0_carry_n_5\ : STD_LOGIC;
  signal \p_181_out__0_carry_n_6\ : STD_LOGIC;
  signal \p_181_out__115_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__0_i_7_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__0_i_8_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__0_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__0_n_1\ : STD_LOGIC;
  signal \p_181_out__115_carry__0_n_2\ : STD_LOGIC;
  signal \p_181_out__115_carry__0_n_3\ : STD_LOGIC;
  signal \p_181_out__115_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__1_i_5_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__1_i_6_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__1_i_7_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__1_i_8_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__1_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__1_n_1\ : STD_LOGIC;
  signal \p_181_out__115_carry__1_n_2\ : STD_LOGIC;
  signal \p_181_out__115_carry__1_n_3\ : STD_LOGIC;
  signal \p_181_out__115_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__2_i_5_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__2_i_6_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__2_i_7_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__2_i_8_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__2_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__2_n_1\ : STD_LOGIC;
  signal \p_181_out__115_carry__2_n_2\ : STD_LOGIC;
  signal \p_181_out__115_carry__2_n_3\ : STD_LOGIC;
  signal \p_181_out__115_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__3_i_3_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__3_i_4_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__3_i_5_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__3_i_6_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__3_i_7_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__3_i_8_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__3_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__3_n_1\ : STD_LOGIC;
  signal \p_181_out__115_carry__3_n_2\ : STD_LOGIC;
  signal \p_181_out__115_carry__3_n_3\ : STD_LOGIC;
  signal \p_181_out__115_carry__4_i_1_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__4_i_2_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__4_i_3_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry__4_i_4_n_3\ : STD_LOGIC;
  signal \p_181_out__115_carry__4_n_3\ : STD_LOGIC;
  signal \p_181_out__115_carry_i_1_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry_i_2_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry_i_3_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry_i_4_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry_i_5_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry_i_6_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry_i_7_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry_i_8_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry_n_0\ : STD_LOGIC;
  signal \p_181_out__115_carry_n_1\ : STD_LOGIC;
  signal \p_181_out__115_carry_n_2\ : STD_LOGIC;
  signal \p_181_out__115_carry_n_3\ : STD_LOGIC;
  signal \p_181_out__34_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \p_181_out__34_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \p_181_out__34_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \p_181_out__34_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \p_181_out__34_carry__0_n_0\ : STD_LOGIC;
  signal \p_181_out__34_carry__0_n_1\ : STD_LOGIC;
  signal \p_181_out__34_carry__0_n_2\ : STD_LOGIC;
  signal \p_181_out__34_carry__0_n_3\ : STD_LOGIC;
  signal \p_181_out__34_carry__0_n_4\ : STD_LOGIC;
  signal \p_181_out__34_carry__0_n_5\ : STD_LOGIC;
  signal \p_181_out__34_carry__0_n_6\ : STD_LOGIC;
  signal \p_181_out__34_carry__0_n_7\ : STD_LOGIC;
  signal \p_181_out__34_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \p_181_out__34_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \p_181_out__34_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \p_181_out__34_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \p_181_out__34_carry__1_n_0\ : STD_LOGIC;
  signal \p_181_out__34_carry__1_n_1\ : STD_LOGIC;
  signal \p_181_out__34_carry__1_n_2\ : STD_LOGIC;
  signal \p_181_out__34_carry__1_n_3\ : STD_LOGIC;
  signal \p_181_out__34_carry__1_n_4\ : STD_LOGIC;
  signal \p_181_out__34_carry__1_n_5\ : STD_LOGIC;
  signal \p_181_out__34_carry__1_n_6\ : STD_LOGIC;
  signal \p_181_out__34_carry__1_n_7\ : STD_LOGIC;
  signal \p_181_out__34_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \p_181_out__34_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \p_181_out__34_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \p_181_out__34_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \p_181_out__34_carry__2_n_0\ : STD_LOGIC;
  signal \p_181_out__34_carry__2_n_1\ : STD_LOGIC;
  signal \p_181_out__34_carry__2_n_2\ : STD_LOGIC;
  signal \p_181_out__34_carry__2_n_3\ : STD_LOGIC;
  signal \p_181_out__34_carry__2_n_4\ : STD_LOGIC;
  signal \p_181_out__34_carry__2_n_5\ : STD_LOGIC;
  signal \p_181_out__34_carry__2_n_6\ : STD_LOGIC;
  signal \p_181_out__34_carry__2_n_7\ : STD_LOGIC;
  signal \p_181_out__34_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \p_181_out__34_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \p_181_out__34_carry__3_n_1\ : STD_LOGIC;
  signal \p_181_out__34_carry__3_n_3\ : STD_LOGIC;
  signal \p_181_out__34_carry__3_n_6\ : STD_LOGIC;
  signal \p_181_out__34_carry__3_n_7\ : STD_LOGIC;
  signal \p_181_out__34_carry_i_1_n_0\ : STD_LOGIC;
  signal \p_181_out__34_carry_i_2_n_0\ : STD_LOGIC;
  signal \p_181_out__34_carry_i_3_n_0\ : STD_LOGIC;
  signal \p_181_out__34_carry_n_0\ : STD_LOGIC;
  signal \p_181_out__34_carry_n_1\ : STD_LOGIC;
  signal \p_181_out__34_carry_n_2\ : STD_LOGIC;
  signal \p_181_out__34_carry_n_3\ : STD_LOGIC;
  signal \p_181_out__34_carry_n_4\ : STD_LOGIC;
  signal \p_181_out__34_carry_n_5\ : STD_LOGIC;
  signal \p_181_out__34_carry_n_6\ : STD_LOGIC;
  signal \p_181_out__74_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \p_181_out__74_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \p_181_out__74_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \p_181_out__74_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \p_181_out__74_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \p_181_out__74_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \p_181_out__74_carry__0_i_7_n_0\ : STD_LOGIC;
  signal \p_181_out__74_carry__0_n_0\ : STD_LOGIC;
  signal \p_181_out__74_carry__0_n_1\ : STD_LOGIC;
  signal \p_181_out__74_carry__0_n_2\ : STD_LOGIC;
  signal \p_181_out__74_carry__0_n_3\ : STD_LOGIC;
  signal \p_181_out__74_carry__0_n_4\ : STD_LOGIC;
  signal \p_181_out__74_carry__0_n_5\ : STD_LOGIC;
  signal \p_181_out__74_carry__0_n_6\ : STD_LOGIC;
  signal \p_181_out__74_carry__0_n_7\ : STD_LOGIC;
  signal \p_181_out__74_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \p_181_out__74_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \p_181_out__74_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \p_181_out__74_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \p_181_out__74_carry__1_i_5_n_0\ : STD_LOGIC;
  signal \p_181_out__74_carry__1_i_6_n_0\ : STD_LOGIC;
  signal \p_181_out__74_carry__1_n_0\ : STD_LOGIC;
  signal \p_181_out__74_carry__1_n_1\ : STD_LOGIC;
  signal \p_181_out__74_carry__1_n_2\ : STD_LOGIC;
  signal \p_181_out__74_carry__1_n_3\ : STD_LOGIC;
  signal \p_181_out__74_carry__1_n_4\ : STD_LOGIC;
  signal \p_181_out__74_carry__1_n_5\ : STD_LOGIC;
  signal \p_181_out__74_carry__1_n_6\ : STD_LOGIC;
  signal \p_181_out__74_carry__1_n_7\ : STD_LOGIC;
  signal \p_181_out__74_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \p_181_out__74_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \p_181_out__74_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \p_181_out__74_carry__2_n_0\ : STD_LOGIC;
  signal \p_181_out__74_carry__2_n_1\ : STD_LOGIC;
  signal \p_181_out__74_carry__2_n_2\ : STD_LOGIC;
  signal \p_181_out__74_carry__2_n_3\ : STD_LOGIC;
  signal \p_181_out__74_carry__2_n_4\ : STD_LOGIC;
  signal \p_181_out__74_carry__2_n_5\ : STD_LOGIC;
  signal \p_181_out__74_carry__2_n_6\ : STD_LOGIC;
  signal \p_181_out__74_carry__2_n_7\ : STD_LOGIC;
  signal \p_181_out__74_carry_i_1_n_0\ : STD_LOGIC;
  signal \p_181_out__74_carry_i_2_n_0\ : STD_LOGIC;
  signal \p_181_out__74_carry_i_3_n_0\ : STD_LOGIC;
  signal \p_181_out__74_carry_i_4_n_0\ : STD_LOGIC;
  signal \p_181_out__74_carry_i_5_n_0\ : STD_LOGIC;
  signal \p_181_out__74_carry_i_6_n_0\ : STD_LOGIC;
  signal \p_181_out__74_carry_i_7_n_0\ : STD_LOGIC;
  signal \p_181_out__74_carry_n_0\ : STD_LOGIC;
  signal \p_181_out__74_carry_n_1\ : STD_LOGIC;
  signal \p_181_out__74_carry_n_2\ : STD_LOGIC;
  signal \p_181_out__74_carry_n_3\ : STD_LOGIC;
  signal \p_181_out__74_carry_n_4\ : STD_LOGIC;
  signal \p_181_out__74_carry_n_5\ : STD_LOGIC;
  signal \p_181_out__74_carry_n_6\ : STD_LOGIC;
  signal \p_181_out__74_carry_n_7\ : STD_LOGIC;
  signal p_182_out : STD_LOGIC_VECTOR ( 23 downto 3 );
  signal \p_182_out__11_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \p_182_out__11_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \p_182_out__11_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \p_182_out__11_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \p_182_out__11_carry__0_n_0\ : STD_LOGIC;
  signal \p_182_out__11_carry__0_n_1\ : STD_LOGIC;
  signal \p_182_out__11_carry__0_n_2\ : STD_LOGIC;
  signal \p_182_out__11_carry__0_n_3\ : STD_LOGIC;
  signal \p_182_out__11_carry__0_n_4\ : STD_LOGIC;
  signal \p_182_out__11_carry__0_n_5\ : STD_LOGIC;
  signal \p_182_out__11_carry__0_n_6\ : STD_LOGIC;
  signal \p_182_out__11_carry__0_n_7\ : STD_LOGIC;
  signal \p_182_out__11_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \p_182_out__11_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \p_182_out__11_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \p_182_out__11_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \p_182_out__11_carry__1_n_0\ : STD_LOGIC;
  signal \p_182_out__11_carry__1_n_1\ : STD_LOGIC;
  signal \p_182_out__11_carry__1_n_2\ : STD_LOGIC;
  signal \p_182_out__11_carry__1_n_3\ : STD_LOGIC;
  signal \p_182_out__11_carry__1_n_4\ : STD_LOGIC;
  signal \p_182_out__11_carry__1_n_5\ : STD_LOGIC;
  signal \p_182_out__11_carry__1_n_6\ : STD_LOGIC;
  signal \p_182_out__11_carry__1_n_7\ : STD_LOGIC;
  signal \p_182_out__11_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \p_182_out__11_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \p_182_out__11_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \p_182_out__11_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \p_182_out__11_carry__2_n_0\ : STD_LOGIC;
  signal \p_182_out__11_carry__2_n_1\ : STD_LOGIC;
  signal \p_182_out__11_carry__2_n_2\ : STD_LOGIC;
  signal \p_182_out__11_carry__2_n_3\ : STD_LOGIC;
  signal \p_182_out__11_carry__2_n_4\ : STD_LOGIC;
  signal \p_182_out__11_carry__2_n_5\ : STD_LOGIC;
  signal \p_182_out__11_carry__2_n_6\ : STD_LOGIC;
  signal \p_182_out__11_carry__2_n_7\ : STD_LOGIC;
  signal \p_182_out__11_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \p_182_out__11_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \p_182_out__11_carry__3_n_1\ : STD_LOGIC;
  signal \p_182_out__11_carry__3_n_3\ : STD_LOGIC;
  signal \p_182_out__11_carry__3_n_6\ : STD_LOGIC;
  signal \p_182_out__11_carry__3_n_7\ : STD_LOGIC;
  signal \p_182_out__11_carry_i_1_n_0\ : STD_LOGIC;
  signal \p_182_out__11_carry_i_2_n_0\ : STD_LOGIC;
  signal \p_182_out__11_carry_i_3_n_0\ : STD_LOGIC;
  signal \p_182_out__11_carry_n_0\ : STD_LOGIC;
  signal \p_182_out__11_carry_n_1\ : STD_LOGIC;
  signal \p_182_out__11_carry_n_2\ : STD_LOGIC;
  signal \p_182_out__11_carry_n_3\ : STD_LOGIC;
  signal \p_182_out__11_carry_n_4\ : STD_LOGIC;
  signal \p_182_out__11_carry_n_5\ : STD_LOGIC;
  signal \p_182_out__11_carry_n_6\ : STD_LOGIC;
  signal \p_182_out__3_carry_i_1_n_0\ : STD_LOGIC;
  signal \p_182_out__3_carry_i_2_n_0\ : STD_LOGIC;
  signal \p_182_out__3_carry_i_3_n_0\ : STD_LOGIC;
  signal \p_182_out__3_carry_n_0\ : STD_LOGIC;
  signal \p_182_out__3_carry_n_1\ : STD_LOGIC;
  signal \p_182_out__3_carry_n_2\ : STD_LOGIC;
  signal \p_182_out__3_carry_n_3\ : STD_LOGIC;
  signal \p_182_out__3_carry_n_4\ : STD_LOGIC;
  signal \p_182_out__3_carry_n_5\ : STD_LOGIC;
  signal \p_182_out__3_carry_n_6\ : STD_LOGIC;
  signal \p_182_out__3_carry_n_7\ : STD_LOGIC;
  signal \p_182_out__48_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \p_182_out__48_carry__0_n_0\ : STD_LOGIC;
  signal \p_182_out__48_carry__0_n_1\ : STD_LOGIC;
  signal \p_182_out__48_carry__0_n_2\ : STD_LOGIC;
  signal \p_182_out__48_carry__0_n_3\ : STD_LOGIC;
  signal \p_182_out__48_carry__0_n_4\ : STD_LOGIC;
  signal \p_182_out__48_carry__0_n_5\ : STD_LOGIC;
  signal \p_182_out__48_carry__0_n_6\ : STD_LOGIC;
  signal \p_182_out__48_carry__0_n_7\ : STD_LOGIC;
  signal \p_182_out__48_carry__1_n_7\ : STD_LOGIC;
  signal \p_182_out__48_carry_i_1_n_0\ : STD_LOGIC;
  signal \p_182_out__48_carry_n_0\ : STD_LOGIC;
  signal \p_182_out__48_carry_n_1\ : STD_LOGIC;
  signal \p_182_out__48_carry_n_2\ : STD_LOGIC;
  signal \p_182_out__48_carry_n_3\ : STD_LOGIC;
  signal \p_182_out__48_carry_n_4\ : STD_LOGIC;
  signal \p_182_out__48_carry_n_5\ : STD_LOGIC;
  signal \p_182_out__48_carry_n_6\ : STD_LOGIC;
  signal \p_182_out__48_carry_n_7\ : STD_LOGIC;
  signal \p_182_out__64_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry__0_i_7_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry__0_i_8_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry__0_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry__0_n_1\ : STD_LOGIC;
  signal \p_182_out__64_carry__0_n_2\ : STD_LOGIC;
  signal \p_182_out__64_carry__0_n_3\ : STD_LOGIC;
  signal \p_182_out__64_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry__1_i_5_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry__1_i_6_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry__1_i_7_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry__1_i_8_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry__1_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry__1_n_1\ : STD_LOGIC;
  signal \p_182_out__64_carry__1_n_2\ : STD_LOGIC;
  signal \p_182_out__64_carry__1_n_3\ : STD_LOGIC;
  signal \p_182_out__64_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry__2_i_5_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry__2_i_6_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry__2_i_7_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry__2_i_8_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry__2_i_9_n_3\ : STD_LOGIC;
  signal \p_182_out__64_carry__2_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry__2_n_1\ : STD_LOGIC;
  signal \p_182_out__64_carry__2_n_2\ : STD_LOGIC;
  signal \p_182_out__64_carry__2_n_3\ : STD_LOGIC;
  signal \p_182_out__64_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry__3_i_3_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry__3_i_4_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry__3_i_5_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry__3_i_6_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry__3_n_1\ : STD_LOGIC;
  signal \p_182_out__64_carry__3_n_2\ : STD_LOGIC;
  signal \p_182_out__64_carry__3_n_3\ : STD_LOGIC;
  signal \p_182_out__64_carry_i_1_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry_i_2_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry_i_3_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry_i_4_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry_i_5_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry_i_6_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry_i_7_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry_i_8_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry_n_0\ : STD_LOGIC;
  signal \p_182_out__64_carry_n_1\ : STD_LOGIC;
  signal \p_182_out__64_carry_n_2\ : STD_LOGIC;
  signal \p_182_out__64_carry_n_3\ : STD_LOGIC;
  signal p_1_in : STD_LOGIC_VECTOR ( 30 downto 7 );
  signal \samples[9][6]_i_1_n_0\ : STD_LOGIC;
  signal \samples_reg[0]_6\ : STD_LOGIC_VECTOR ( 23 downto 2 );
  signal \samples_reg[2]_9\ : STD_LOGIC_VECTOR ( 25 downto 0 );
  signal \samples_reg[4]_2\ : STD_LOGIC_VECTOR ( 26 downto 1 );
  signal \samples_reg[6]_3\ : STD_LOGIC_VECTOR ( 28 downto 5 );
  signal \samples_reg[8]_4\ : STD_LOGIC_VECTOR ( 30 downto 3 );
  signal \samples_reg[9]_5\ : STD_LOGIC_VECTOR ( 30 downto 1 );
  signal \sum[0][17]_i_10_n_0\ : STD_LOGIC;
  signal \sum[0][17]_i_11_n_0\ : STD_LOGIC;
  signal \sum[0][17]_i_13_n_0\ : STD_LOGIC;
  signal \sum[0][17]_i_14_n_0\ : STD_LOGIC;
  signal \sum[0][17]_i_15_n_0\ : STD_LOGIC;
  signal \sum[0][17]_i_16_n_0\ : STD_LOGIC;
  signal \sum[0][17]_i_17_n_0\ : STD_LOGIC;
  signal \sum[0][17]_i_18_n_0\ : STD_LOGIC;
  signal \sum[0][17]_i_19_n_0\ : STD_LOGIC;
  signal \sum[0][17]_i_20_n_0\ : STD_LOGIC;
  signal \sum[0][17]_i_3_n_0\ : STD_LOGIC;
  signal \sum[0][17]_i_4_n_0\ : STD_LOGIC;
  signal \sum[0][17]_i_5_n_0\ : STD_LOGIC;
  signal \sum[0][17]_i_6_n_0\ : STD_LOGIC;
  signal \sum[0][17]_i_8_n_0\ : STD_LOGIC;
  signal \sum[0][17]_i_9_n_0\ : STD_LOGIC;
  signal \sum[0][21]_i_2_n_0\ : STD_LOGIC;
  signal \sum[0][21]_i_3_n_0\ : STD_LOGIC;
  signal \sum[0][21]_i_4_n_0\ : STD_LOGIC;
  signal \sum[0][21]_i_5_n_0\ : STD_LOGIC;
  signal \sum[0][25]_i_2_n_0\ : STD_LOGIC;
  signal \sum[0][25]_i_3_n_0\ : STD_LOGIC;
  signal \sum[0][25]_i_4_n_0\ : STD_LOGIC;
  signal \sum[0][25]_i_5_n_0\ : STD_LOGIC;
  signal \sum[0][25]_i_6_n_0\ : STD_LOGIC;
  signal \sum[0][29]_i_2_n_0\ : STD_LOGIC;
  signal \sum[0][29]_i_3_n_0\ : STD_LOGIC;
  signal \sum[0][29]_i_4_n_0\ : STD_LOGIC;
  signal \sum[0][29]_i_5_n_0\ : STD_LOGIC;
  signal \sum[0][31]_i_2_n_0\ : STD_LOGIC;
  signal \sum[0][31]_i_3_n_0\ : STD_LOGIC;
  signal \sum[9][11]_i_2_n_0\ : STD_LOGIC;
  signal \sum[9][11]_i_3_n_0\ : STD_LOGIC;
  signal \sum[9][11]_i_4_n_0\ : STD_LOGIC;
  signal \sum[9][11]_i_5_n_0\ : STD_LOGIC;
  signal \sum[9][15]_i_2_n_0\ : STD_LOGIC;
  signal \sum[9][15]_i_3_n_0\ : STD_LOGIC;
  signal \sum[9][15]_i_4_n_0\ : STD_LOGIC;
  signal \sum[9][15]_i_5_n_0\ : STD_LOGIC;
  signal \sum[9][19]_i_2_n_0\ : STD_LOGIC;
  signal \sum[9][19]_i_3_n_0\ : STD_LOGIC;
  signal \sum[9][19]_i_4_n_0\ : STD_LOGIC;
  signal \sum[9][19]_i_5_n_0\ : STD_LOGIC;
  signal \sum[9][23]_i_2_n_0\ : STD_LOGIC;
  signal \sum[9][23]_i_3_n_0\ : STD_LOGIC;
  signal \sum[9][23]_i_4_n_0\ : STD_LOGIC;
  signal \sum[9][23]_i_5_n_0\ : STD_LOGIC;
  signal \sum[9][27]_i_2_n_0\ : STD_LOGIC;
  signal \sum[9][27]_i_3_n_0\ : STD_LOGIC;
  signal \sum[9][27]_i_4_n_0\ : STD_LOGIC;
  signal \sum[9][27]_i_5_n_0\ : STD_LOGIC;
  signal \sum[9][31]_i_2_n_0\ : STD_LOGIC;
  signal \sum[9][31]_i_3_n_0\ : STD_LOGIC;
  signal \sum[9][31]_i_4_n_0\ : STD_LOGIC;
  signal \sum[9][31]_i_5_n_0\ : STD_LOGIC;
  signal \sum[9][3]_i_2_n_0\ : STD_LOGIC;
  signal \sum[9][3]_i_3_n_0\ : STD_LOGIC;
  signal \sum[9][3]_i_4_n_0\ : STD_LOGIC;
  signal \sum[9][3]_i_5_n_0\ : STD_LOGIC;
  signal \sum[9][7]_i_2_n_0\ : STD_LOGIC;
  signal \sum[9][7]_i_3_n_0\ : STD_LOGIC;
  signal \sum[9][7]_i_4_n_0\ : STD_LOGIC;
  signal \sum[9][7]_i_5_n_0\ : STD_LOGIC;
  signal \sum_reg[0][17]_i_12_n_0\ : STD_LOGIC;
  signal \sum_reg[0][17]_i_12_n_1\ : STD_LOGIC;
  signal \sum_reg[0][17]_i_12_n_2\ : STD_LOGIC;
  signal \sum_reg[0][17]_i_12_n_3\ : STD_LOGIC;
  signal \sum_reg[0][17]_i_1_n_0\ : STD_LOGIC;
  signal \sum_reg[0][17]_i_1_n_1\ : STD_LOGIC;
  signal \sum_reg[0][17]_i_1_n_2\ : STD_LOGIC;
  signal \sum_reg[0][17]_i_1_n_3\ : STD_LOGIC;
  signal \sum_reg[0][17]_i_1_n_4\ : STD_LOGIC;
  signal \sum_reg[0][17]_i_1_n_5\ : STD_LOGIC;
  signal \sum_reg[0][17]_i_2_n_0\ : STD_LOGIC;
  signal \sum_reg[0][17]_i_2_n_1\ : STD_LOGIC;
  signal \sum_reg[0][17]_i_2_n_2\ : STD_LOGIC;
  signal \sum_reg[0][17]_i_2_n_3\ : STD_LOGIC;
  signal \sum_reg[0][17]_i_7_n_0\ : STD_LOGIC;
  signal \sum_reg[0][17]_i_7_n_1\ : STD_LOGIC;
  signal \sum_reg[0][17]_i_7_n_2\ : STD_LOGIC;
  signal \sum_reg[0][17]_i_7_n_3\ : STD_LOGIC;
  signal \sum_reg[0][21]_i_1_n_0\ : STD_LOGIC;
  signal \sum_reg[0][21]_i_1_n_1\ : STD_LOGIC;
  signal \sum_reg[0][21]_i_1_n_2\ : STD_LOGIC;
  signal \sum_reg[0][21]_i_1_n_3\ : STD_LOGIC;
  signal \sum_reg[0][21]_i_1_n_4\ : STD_LOGIC;
  signal \sum_reg[0][21]_i_1_n_5\ : STD_LOGIC;
  signal \sum_reg[0][21]_i_1_n_6\ : STD_LOGIC;
  signal \sum_reg[0][21]_i_1_n_7\ : STD_LOGIC;
  signal \sum_reg[0][25]_i_1_n_0\ : STD_LOGIC;
  signal \sum_reg[0][25]_i_1_n_1\ : STD_LOGIC;
  signal \sum_reg[0][25]_i_1_n_2\ : STD_LOGIC;
  signal \sum_reg[0][25]_i_1_n_3\ : STD_LOGIC;
  signal \sum_reg[0][25]_i_1_n_4\ : STD_LOGIC;
  signal \sum_reg[0][25]_i_1_n_5\ : STD_LOGIC;
  signal \sum_reg[0][25]_i_1_n_6\ : STD_LOGIC;
  signal \sum_reg[0][25]_i_1_n_7\ : STD_LOGIC;
  signal \sum_reg[0][29]_i_1_n_0\ : STD_LOGIC;
  signal \sum_reg[0][29]_i_1_n_1\ : STD_LOGIC;
  signal \sum_reg[0][29]_i_1_n_2\ : STD_LOGIC;
  signal \sum_reg[0][29]_i_1_n_3\ : STD_LOGIC;
  signal \sum_reg[0][29]_i_1_n_4\ : STD_LOGIC;
  signal \sum_reg[0][29]_i_1_n_5\ : STD_LOGIC;
  signal \sum_reg[0][29]_i_1_n_6\ : STD_LOGIC;
  signal \sum_reg[0][29]_i_1_n_7\ : STD_LOGIC;
  signal \sum_reg[0][31]_i_1_n_3\ : STD_LOGIC;
  signal \sum_reg[0][31]_i_1_n_6\ : STD_LOGIC;
  signal \sum_reg[0][31]_i_1_n_7\ : STD_LOGIC;
  signal \sum_reg[10]_15\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \sum_reg[11]_0\ : STD_LOGIC_VECTOR ( 30 downto 0 );
  signal \sum_reg[12][0]_inst_fir_filter_inst_sum_reg_r_1_n_0\ : STD_LOGIC;
  signal \sum_reg[12]_14\ : STD_LOGIC_VECTOR ( 30 downto 1 );
  signal \sum_reg[13][0]_srl2___inst_fir_filter_inst_sum_reg_r_0_n_0\ : STD_LOGIC;
  signal \sum_reg[13]_13\ : STD_LOGIC_VECTOR ( 28 downto 1 );
  signal \sum_reg[14]_12\ : STD_LOGIC_VECTOR ( 28 downto 1 );
  signal \sum_reg[15]_11\ : STD_LOGIC_VECTOR ( 26 downto 0 );
  signal \sum_reg[16]_10\ : STD_LOGIC_VECTOR ( 26 downto 0 );
  signal \sum_reg[17]_8\ : STD_LOGIC_VECTOR ( 23 downto 2 );
  signal \sum_reg[18]_7\ : STD_LOGIC_VECTOR ( 23 downto 2 );
  signal \sum_reg[1]_23\ : STD_LOGIC_VECTOR ( 31 downto 2 );
  signal \sum_reg[2]_22\ : STD_LOGIC_VECTOR ( 31 downto 2 );
  signal \sum_reg[3]_21\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \sum_reg[4]_20\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \sum_reg[5]_1\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \sum_reg[6][0]_inst_fir_filter_inst_sum_reg_r_1_n_0\ : STD_LOGIC;
  signal \sum_reg[6]_19\ : STD_LOGIC_VECTOR ( 31 downto 1 );
  signal \sum_reg[7][0]_srl2___inst_fir_filter_inst_sum_reg_r_0_n_0\ : STD_LOGIC;
  signal \sum_reg[7]_18\ : STD_LOGIC_VECTOR ( 31 downto 1 );
  signal \sum_reg[8]_17\ : STD_LOGIC_VECTOR ( 31 downto 1 );
  signal \sum_reg[9][11]_i_1_n_0\ : STD_LOGIC;
  signal \sum_reg[9][11]_i_1_n_1\ : STD_LOGIC;
  signal \sum_reg[9][11]_i_1_n_2\ : STD_LOGIC;
  signal \sum_reg[9][11]_i_1_n_3\ : STD_LOGIC;
  signal \sum_reg[9][11]_i_1_n_4\ : STD_LOGIC;
  signal \sum_reg[9][11]_i_1_n_5\ : STD_LOGIC;
  signal \sum_reg[9][11]_i_1_n_6\ : STD_LOGIC;
  signal \sum_reg[9][11]_i_1_n_7\ : STD_LOGIC;
  signal \sum_reg[9][15]_i_1_n_0\ : STD_LOGIC;
  signal \sum_reg[9][15]_i_1_n_1\ : STD_LOGIC;
  signal \sum_reg[9][15]_i_1_n_2\ : STD_LOGIC;
  signal \sum_reg[9][15]_i_1_n_3\ : STD_LOGIC;
  signal \sum_reg[9][15]_i_1_n_4\ : STD_LOGIC;
  signal \sum_reg[9][15]_i_1_n_5\ : STD_LOGIC;
  signal \sum_reg[9][15]_i_1_n_6\ : STD_LOGIC;
  signal \sum_reg[9][15]_i_1_n_7\ : STD_LOGIC;
  signal \sum_reg[9][19]_i_1_n_0\ : STD_LOGIC;
  signal \sum_reg[9][19]_i_1_n_1\ : STD_LOGIC;
  signal \sum_reg[9][19]_i_1_n_2\ : STD_LOGIC;
  signal \sum_reg[9][19]_i_1_n_3\ : STD_LOGIC;
  signal \sum_reg[9][19]_i_1_n_4\ : STD_LOGIC;
  signal \sum_reg[9][19]_i_1_n_5\ : STD_LOGIC;
  signal \sum_reg[9][19]_i_1_n_6\ : STD_LOGIC;
  signal \sum_reg[9][19]_i_1_n_7\ : STD_LOGIC;
  signal \sum_reg[9][23]_i_1_n_0\ : STD_LOGIC;
  signal \sum_reg[9][23]_i_1_n_1\ : STD_LOGIC;
  signal \sum_reg[9][23]_i_1_n_2\ : STD_LOGIC;
  signal \sum_reg[9][23]_i_1_n_3\ : STD_LOGIC;
  signal \sum_reg[9][23]_i_1_n_4\ : STD_LOGIC;
  signal \sum_reg[9][23]_i_1_n_5\ : STD_LOGIC;
  signal \sum_reg[9][23]_i_1_n_6\ : STD_LOGIC;
  signal \sum_reg[9][23]_i_1_n_7\ : STD_LOGIC;
  signal \sum_reg[9][27]_i_1_n_0\ : STD_LOGIC;
  signal \sum_reg[9][27]_i_1_n_1\ : STD_LOGIC;
  signal \sum_reg[9][27]_i_1_n_2\ : STD_LOGIC;
  signal \sum_reg[9][27]_i_1_n_3\ : STD_LOGIC;
  signal \sum_reg[9][27]_i_1_n_4\ : STD_LOGIC;
  signal \sum_reg[9][27]_i_1_n_5\ : STD_LOGIC;
  signal \sum_reg[9][27]_i_1_n_6\ : STD_LOGIC;
  signal \sum_reg[9][27]_i_1_n_7\ : STD_LOGIC;
  signal \sum_reg[9][31]_i_1_n_1\ : STD_LOGIC;
  signal \sum_reg[9][31]_i_1_n_2\ : STD_LOGIC;
  signal \sum_reg[9][31]_i_1_n_3\ : STD_LOGIC;
  signal \sum_reg[9][31]_i_1_n_4\ : STD_LOGIC;
  signal \sum_reg[9][31]_i_1_n_5\ : STD_LOGIC;
  signal \sum_reg[9][31]_i_1_n_6\ : STD_LOGIC;
  signal \sum_reg[9][31]_i_1_n_7\ : STD_LOGIC;
  signal \sum_reg[9][3]_i_1_n_0\ : STD_LOGIC;
  signal \sum_reg[9][3]_i_1_n_1\ : STD_LOGIC;
  signal \sum_reg[9][3]_i_1_n_2\ : STD_LOGIC;
  signal \sum_reg[9][3]_i_1_n_3\ : STD_LOGIC;
  signal \sum_reg[9][3]_i_1_n_4\ : STD_LOGIC;
  signal \sum_reg[9][3]_i_1_n_5\ : STD_LOGIC;
  signal \sum_reg[9][3]_i_1_n_6\ : STD_LOGIC;
  signal \sum_reg[9][3]_i_1_n_7\ : STD_LOGIC;
  signal \sum_reg[9][7]_i_1_n_0\ : STD_LOGIC;
  signal \sum_reg[9][7]_i_1_n_1\ : STD_LOGIC;
  signal \sum_reg[9][7]_i_1_n_2\ : STD_LOGIC;
  signal \sum_reg[9][7]_i_1_n_3\ : STD_LOGIC;
  signal \sum_reg[9][7]_i_1_n_4\ : STD_LOGIC;
  signal \sum_reg[9][7]_i_1_n_5\ : STD_LOGIC;
  signal \sum_reg[9][7]_i_1_n_6\ : STD_LOGIC;
  signal \sum_reg[9][7]_i_1_n_7\ : STD_LOGIC;
  signal \sum_reg[9]_16\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \sum_reg_gate__0_n_0\ : STD_LOGIC;
  signal sum_reg_gate_n_0 : STD_LOGIC;
  signal sum_reg_r_0_n_0 : STD_LOGIC;
  signal sum_reg_r_1_n_0 : STD_LOGIC;
  signal sum_reg_r_n_0 : STD_LOGIC;
  signal \NLW_i___112_carry__4_i_6_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_i___112_carry__4_i_6_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_p_0_out_inferred__0/i___0_carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \NLW_p_0_out_inferred__0/i___0_carry__3_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 2 to 2 );
  signal \NLW_p_0_out_inferred__0/i___0_carry__3_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_p_0_out_inferred__0/i___106_carry_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 2 to 2 );
  signal \NLW_p_0_out_inferred__0/i___106_carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_p_0_out_inferred__0/i___112_carry__4_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_p_0_out_inferred__0/i___112_carry__4_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_p_0_out_inferred__0/i___38_carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \NLW_p_0_out_inferred__0/i___38_carry__3_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_p_0_out_inferred__0/i___38_carry__3_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_p_0_out_inferred__0/i___74_carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \NLW_p_0_out_inferred__1/i___119_carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \NLW_p_0_out_inferred__1/i___119_carry__3_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_p_0_out_inferred__1/i___119_carry__3_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_p_0_out_inferred__1/i___169_carry__3_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_p_0_out_inferred__1/i___169_carry__3_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_p_0_out_inferred__1/i___221_carry__4_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_p_0_out_inferred__1/i___36_carry_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 2 to 2 );
  signal \NLW_p_0_out_inferred__1/i___36_carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_p_0_out_inferred__1/i___42_carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \NLW_p_0_out_inferred__1/i___42_carry__3_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 2 to 2 );
  signal \NLW_p_0_out_inferred__1/i___42_carry__3_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_p_0_out_inferred__1/i___80_carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \NLW_p_0_out_inferred__1/i___80_carry__3_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 2 to 2 );
  signal \NLW_p_0_out_inferred__1/i___80_carry__3_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_p_0_out_inferred__1/i__carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \NLW_p_0_out_inferred__1/i__carry__3_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_p_0_out_inferred__1/i__carry__3_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_p_0_out_inferred__34/i__carry__5_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_p_0_out_inferred__34/i__carry__5_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_p_0_out_inferred__36/i__carry__6_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_p_0_out_inferred__36/i__carry__6_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_p_0_out_inferred__38/i__carry__6_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_p_0_out_inferred__38/i__carry__6_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_p_0_out_inferred__40/i__carry__6_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_p_0_out_inferred__42/i__carry__6_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_p_0_out_inferred__44/i__carry__6_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_p_0_out_inferred__44/i__carry__6_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_p_0_out_inferred__46/i__carry__6_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_p_0_out_inferred__48/i__carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \NLW_p_0_out_inferred__48/i__carry__6_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_p_179_out__12_carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \NLW_p_179_out__12_carry__3_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 2 to 2 );
  signal \NLW_p_179_out__12_carry__3_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_p_179_out__51_carry_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 2 to 2 );
  signal \NLW_p_179_out__51_carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_p_179_out__6_carry_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 2 to 2 );
  signal \NLW_p_179_out__6_carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_p_179_out__99_carry__4_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_p_179_out__99_carry__4_i_8_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_p_179_out__99_carry__4_i_8_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_p_179_out_carry_CO_UNCONNECTED : STD_LOGIC_VECTOR ( 2 to 2 );
  signal NLW_p_179_out_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_p_180_out__0_carry__3_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_p_180_out__0_carry__3_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_p_180_out__112_carry__1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 2 to 2 );
  signal \NLW_p_180_out__112_carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_p_180_out__134_carry__4_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_p_180_out__134_carry__4_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_p_180_out__34_carry__3_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 2 to 2 );
  signal \NLW_p_180_out__34_carry__3_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_p_180_out__72_carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \NLW_p_180_out__72_carry__3_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 2 to 2 );
  signal \NLW_p_180_out__72_carry__3_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_p_181_out__0_carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \NLW_p_181_out__0_carry__3_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_p_181_out__0_carry__3_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_p_181_out__115_carry__4_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_p_181_out__115_carry__4_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_p_181_out__115_carry__4_i_4_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_p_181_out__115_carry__4_i_4_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_p_181_out__34_carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \NLW_p_181_out__34_carry__3_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_p_181_out__34_carry__3_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_p_182_out__11_carry_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \NLW_p_182_out__11_carry__3_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_p_182_out__11_carry__3_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_p_182_out__48_carry__1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_p_182_out__48_carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_p_182_out__64_carry__2_i_9_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_p_182_out__64_carry__2_i_9_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_p_182_out__64_carry__3_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_sum_reg[0][17]_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \NLW_sum_reg[0][17]_i_12_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_reg[0][17]_i_2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_reg[0][17]_i_7_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_sum_reg[0][31]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_sum_reg[0][31]_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_sum_reg[9][31]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \data_out[10]_INST_0\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \data_out[11]_INST_0\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \data_out[12]_INST_0\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \data_out[13]_INST_0\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \data_out[14]_INST_0\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \data_out[15]_INST_0\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \data_out[1]_INST_0\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \data_out[2]_INST_0\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \data_out[3]_INST_0\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \data_out[4]_INST_0\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \data_out[5]_INST_0\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \data_out[6]_INST_0\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \data_out[7]_INST_0\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \data_out[8]_INST_0\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \data_out[9]_INST_0\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \i___112_carry__0_i_11\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \i___112_carry__0_i_9\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \i___112_carry__1_i_10\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \i___112_carry__1_i_11\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \i___112_carry__1_i_12\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \i___112_carry__1_i_13\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \i___112_carry__1_i_14\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \i___112_carry__1_i_9\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \i___112_carry__2_i_11\ : label is "soft_lutpair21";
  attribute HLUTNM : string;
  attribute HLUTNM of \i___112_carry_i_2\ : label is "lutpair5";
  attribute HLUTNM of \i___112_carry_i_3\ : label is "lutpair4";
  attribute HLUTNM of \i___112_carry_i_7\ : label is "lutpair5";
  attribute HLUTNM of \i___112_carry_i_8\ : label is "lutpair4";
  attribute SOFT_HLUTNM of \i___221_carry__0_i_11\ : label is "soft_lutpair22";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__0/i___112_carry\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__0/i___112_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__0/i___112_carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__0/i___112_carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__0/i___112_carry__3\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__0/i___112_carry__4\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__1/i___221_carry\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__1/i___221_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__1/i___221_carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__1/i___221_carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__1/i___221_carry__3\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__1/i___221_carry__4\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__40/i__carry\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__40/i__carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__40/i__carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__40/i__carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__40/i__carry__3\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__40/i__carry__4\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__40/i__carry__5\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__40/i__carry__6\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__42/i__carry\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__42/i__carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__42/i__carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__42/i__carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__42/i__carry__3\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__42/i__carry__4\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__42/i__carry__5\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__42/i__carry__6\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__44/i__carry\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__44/i__carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__44/i__carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__44/i__carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__44/i__carry__3\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__44/i__carry__4\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__44/i__carry__5\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__44/i__carry__6\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__46/i__carry\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__46/i__carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__46/i__carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__46/i__carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__46/i__carry__3\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__46/i__carry__4\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__46/i__carry__5\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__46/i__carry__6\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__48/i__carry\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__48/i__carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__48/i__carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__48/i__carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__48/i__carry__3\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__48/i__carry__4\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__48/i__carry__5\ : label is 35;
  attribute ADDER_THRESHOLD of \p_0_out_inferred__48/i__carry__6\ : label is 35;
  attribute ADDER_THRESHOLD of \p_179_out__99_carry\ : label is 35;
  attribute ADDER_THRESHOLD of \p_179_out__99_carry__0\ : label is 35;
  attribute SOFT_HLUTNM of \p_179_out__99_carry__0_i_10\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \p_179_out__99_carry__0_i_11\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \p_179_out__99_carry__0_i_9\ : label is "soft_lutpair7";
  attribute ADDER_THRESHOLD of \p_179_out__99_carry__1\ : label is 35;
  attribute SOFT_HLUTNM of \p_179_out__99_carry__1_i_10\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \p_179_out__99_carry__1_i_11\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \p_179_out__99_carry__1_i_12\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \p_179_out__99_carry__1_i_9\ : label is "soft_lutpair9";
  attribute ADDER_THRESHOLD of \p_179_out__99_carry__2\ : label is 35;
  attribute SOFT_HLUTNM of \p_179_out__99_carry__2_i_10\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \p_179_out__99_carry__2_i_11\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \p_179_out__99_carry__2_i_12\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \p_179_out__99_carry__2_i_9\ : label is "soft_lutpair13";
  attribute ADDER_THRESHOLD of \p_179_out__99_carry__3\ : label is 35;
  attribute SOFT_HLUTNM of \p_179_out__99_carry__3_i_11\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \p_179_out__99_carry__3_i_12\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \p_179_out__99_carry__3_i_9\ : label is "soft_lutpair15";
  attribute ADDER_THRESHOLD of \p_179_out__99_carry__4\ : label is 35;
  attribute SOFT_HLUTNM of \p_179_out__99_carry__4_i_10\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \p_179_out__99_carry__4_i_9\ : label is "soft_lutpair18";
  attribute HLUTNM of \p_179_out__99_carry_i_1\ : label is "lutpair3";
  attribute HLUTNM of \p_179_out__99_carry_i_2\ : label is "lutpair2";
  attribute HLUTNM of \p_179_out__99_carry_i_6\ : label is "lutpair3";
  attribute HLUTNM of \p_179_out__99_carry_i_7\ : label is "lutpair2";
  attribute ADDER_THRESHOLD of \p_180_out__134_carry\ : label is 35;
  attribute ADDER_THRESHOLD of \p_180_out__134_carry__0\ : label is 35;
  attribute SOFT_HLUTNM of \p_180_out__134_carry__0_i_10\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \p_180_out__134_carry__0_i_11\ : label is "soft_lutpair2";
  attribute HLUTNM of \p_180_out__134_carry__0_i_4\ : label is "lutpair1";
  attribute SOFT_HLUTNM of \p_180_out__134_carry__0_i_9\ : label is "soft_lutpair3";
  attribute ADDER_THRESHOLD of \p_180_out__134_carry__1\ : label is 35;
  attribute SOFT_HLUTNM of \p_180_out__134_carry__1_i_10\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \p_180_out__134_carry__1_i_11\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \p_180_out__134_carry__1_i_13\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \p_180_out__134_carry__1_i_14\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \p_180_out__134_carry__1_i_9\ : label is "soft_lutpair0";
  attribute ADDER_THRESHOLD of \p_180_out__134_carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \p_180_out__134_carry__3\ : label is 35;
  attribute ADDER_THRESHOLD of \p_180_out__134_carry__4\ : label is 35;
  attribute HLUTNM of \p_180_out__134_carry_i_1\ : label is "lutpair0";
  attribute HLUTNM of \p_180_out__134_carry_i_5\ : label is "lutpair1";
  attribute HLUTNM of \p_180_out__134_carry_i_6\ : label is "lutpair0";
  attribute ADDER_THRESHOLD of \p_181_out__115_carry\ : label is 35;
  attribute ADDER_THRESHOLD of \p_181_out__115_carry__0\ : label is 35;
  attribute HLUTNM of \p_181_out__115_carry__0_i_1\ : label is "lutpair24";
  attribute HLUTNM of \p_181_out__115_carry__0_i_2\ : label is "lutpair23";
  attribute HLUTNM of \p_181_out__115_carry__0_i_3\ : label is "lutpair22";
  attribute HLUTNM of \p_181_out__115_carry__0_i_4\ : label is "lutpair21";
  attribute HLUTNM of \p_181_out__115_carry__0_i_5\ : label is "lutpair25";
  attribute HLUTNM of \p_181_out__115_carry__0_i_6\ : label is "lutpair24";
  attribute HLUTNM of \p_181_out__115_carry__0_i_7\ : label is "lutpair23";
  attribute HLUTNM of \p_181_out__115_carry__0_i_8\ : label is "lutpair22";
  attribute ADDER_THRESHOLD of \p_181_out__115_carry__1\ : label is 35;
  attribute HLUTNM of \p_181_out__115_carry__1_i_1\ : label is "lutpair28";
  attribute HLUTNM of \p_181_out__115_carry__1_i_2\ : label is "lutpair27";
  attribute HLUTNM of \p_181_out__115_carry__1_i_3\ : label is "lutpair26";
  attribute HLUTNM of \p_181_out__115_carry__1_i_4\ : label is "lutpair25";
  attribute HLUTNM of \p_181_out__115_carry__1_i_5\ : label is "lutpair29";
  attribute HLUTNM of \p_181_out__115_carry__1_i_6\ : label is "lutpair28";
  attribute HLUTNM of \p_181_out__115_carry__1_i_7\ : label is "lutpair27";
  attribute HLUTNM of \p_181_out__115_carry__1_i_8\ : label is "lutpair26";
  attribute ADDER_THRESHOLD of \p_181_out__115_carry__2\ : label is 35;
  attribute HLUTNM of \p_181_out__115_carry__2_i_1\ : label is "lutpair32";
  attribute HLUTNM of \p_181_out__115_carry__2_i_2\ : label is "lutpair31";
  attribute HLUTNM of \p_181_out__115_carry__2_i_3\ : label is "lutpair30";
  attribute HLUTNM of \p_181_out__115_carry__2_i_4\ : label is "lutpair29";
  attribute HLUTNM of \p_181_out__115_carry__2_i_5\ : label is "lutpair33";
  attribute HLUTNM of \p_181_out__115_carry__2_i_6\ : label is "lutpair32";
  attribute HLUTNM of \p_181_out__115_carry__2_i_7\ : label is "lutpair31";
  attribute HLUTNM of \p_181_out__115_carry__2_i_8\ : label is "lutpair30";
  attribute ADDER_THRESHOLD of \p_181_out__115_carry__3\ : label is 35;
  attribute HLUTNM of \p_181_out__115_carry__3_i_3\ : label is "lutpair34";
  attribute HLUTNM of \p_181_out__115_carry__3_i_4\ : label is "lutpair33";
  attribute HLUTNM of \p_181_out__115_carry__3_i_8\ : label is "lutpair34";
  attribute ADDER_THRESHOLD of \p_181_out__115_carry__4\ : label is 35;
  attribute HLUTNM of \p_181_out__115_carry_i_1\ : label is "lutpair20";
  attribute HLUTNM of \p_181_out__115_carry_i_2\ : label is "lutpair19";
  attribute HLUTNM of \p_181_out__115_carry_i_5\ : label is "lutpair21";
  attribute HLUTNM of \p_181_out__115_carry_i_6\ : label is "lutpair20";
  attribute HLUTNM of \p_181_out__115_carry_i_7\ : label is "lutpair19";
  attribute ADDER_THRESHOLD of \p_182_out__64_carry\ : label is 35;
  attribute ADDER_THRESHOLD of \p_182_out__64_carry__0\ : label is 35;
  attribute HLUTNM of \p_182_out__64_carry__0_i_1\ : label is "lutpair11";
  attribute HLUTNM of \p_182_out__64_carry__0_i_2\ : label is "lutpair10";
  attribute HLUTNM of \p_182_out__64_carry__0_i_3\ : label is "lutpair9";
  attribute HLUTNM of \p_182_out__64_carry__0_i_4\ : label is "lutpair8";
  attribute HLUTNM of \p_182_out__64_carry__0_i_5\ : label is "lutpair12";
  attribute HLUTNM of \p_182_out__64_carry__0_i_6\ : label is "lutpair11";
  attribute HLUTNM of \p_182_out__64_carry__0_i_7\ : label is "lutpair10";
  attribute HLUTNM of \p_182_out__64_carry__0_i_8\ : label is "lutpair9";
  attribute ADDER_THRESHOLD of \p_182_out__64_carry__1\ : label is 35;
  attribute HLUTNM of \p_182_out__64_carry__1_i_1\ : label is "lutpair15";
  attribute HLUTNM of \p_182_out__64_carry__1_i_2\ : label is "lutpair14";
  attribute HLUTNM of \p_182_out__64_carry__1_i_3\ : label is "lutpair13";
  attribute HLUTNM of \p_182_out__64_carry__1_i_4\ : label is "lutpair12";
  attribute HLUTNM of \p_182_out__64_carry__1_i_5\ : label is "lutpair16";
  attribute HLUTNM of \p_182_out__64_carry__1_i_6\ : label is "lutpair15";
  attribute HLUTNM of \p_182_out__64_carry__1_i_7\ : label is "lutpair14";
  attribute HLUTNM of \p_182_out__64_carry__1_i_8\ : label is "lutpair13";
  attribute ADDER_THRESHOLD of \p_182_out__64_carry__2\ : label is 35;
  attribute HLUTNM of \p_182_out__64_carry__2_i_2\ : label is "lutpair18";
  attribute HLUTNM of \p_182_out__64_carry__2_i_3\ : label is "lutpair17";
  attribute HLUTNM of \p_182_out__64_carry__2_i_4\ : label is "lutpair16";
  attribute HLUTNM of \p_182_out__64_carry__2_i_7\ : label is "lutpair18";
  attribute HLUTNM of \p_182_out__64_carry__2_i_8\ : label is "lutpair17";
  attribute ADDER_THRESHOLD of \p_182_out__64_carry__3\ : label is 35;
  attribute HLUTNM of \p_182_out__64_carry_i_1\ : label is "lutpair7";
  attribute HLUTNM of \p_182_out__64_carry_i_2\ : label is "lutpair6";
  attribute HLUTNM of \p_182_out__64_carry_i_5\ : label is "lutpair8";
  attribute HLUTNM of \p_182_out__64_carry_i_6\ : label is "lutpair7";
  attribute HLUTNM of \p_182_out__64_carry_i_7\ : label is "lutpair6";
  attribute SOFT_HLUTNM of \samples[0][3]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \samples[2][3]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \samples[4][3]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \samples[8][7]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \samples[9][6]_i_1\ : label is "soft_lutpair22";
  attribute USE_DSP : string;
  attribute USE_DSP of \samples_reg[0][10]\ : label is "no";
  attribute USE_DSP of \samples_reg[0][11]\ : label is "no";
  attribute USE_DSP of \samples_reg[0][12]\ : label is "no";
  attribute USE_DSP of \samples_reg[0][13]\ : label is "no";
  attribute USE_DSP of \samples_reg[0][14]\ : label is "no";
  attribute USE_DSP of \samples_reg[0][15]\ : label is "no";
  attribute USE_DSP of \samples_reg[0][16]\ : label is "no";
  attribute USE_DSP of \samples_reg[0][17]\ : label is "no";
  attribute USE_DSP of \samples_reg[0][18]\ : label is "no";
  attribute USE_DSP of \samples_reg[0][19]\ : label is "no";
  attribute USE_DSP of \samples_reg[0][20]\ : label is "no";
  attribute USE_DSP of \samples_reg[0][21]\ : label is "no";
  attribute USE_DSP of \samples_reg[0][22]\ : label is "no";
  attribute USE_DSP of \samples_reg[0][23]\ : label is "no";
  attribute USE_DSP of \samples_reg[0][2]\ : label is "no";
  attribute USE_DSP of \samples_reg[0][3]\ : label is "no";
  attribute USE_DSP of \samples_reg[0][4]\ : label is "no";
  attribute USE_DSP of \samples_reg[0][5]\ : label is "no";
  attribute USE_DSP of \samples_reg[0][6]\ : label is "no";
  attribute USE_DSP of \samples_reg[0][7]\ : label is "no";
  attribute USE_DSP of \samples_reg[0][8]\ : label is "no";
  attribute USE_DSP of \samples_reg[0][9]\ : label is "no";
  attribute USE_DSP of \samples_reg[2][0]\ : label is "no";
  attribute USE_DSP of \samples_reg[2][10]\ : label is "no";
  attribute USE_DSP of \samples_reg[2][11]\ : label is "no";
  attribute USE_DSP of \samples_reg[2][12]\ : label is "no";
  attribute USE_DSP of \samples_reg[2][13]\ : label is "no";
  attribute USE_DSP of \samples_reg[2][14]\ : label is "no";
  attribute USE_DSP of \samples_reg[2][15]\ : label is "no";
  attribute USE_DSP of \samples_reg[2][16]\ : label is "no";
  attribute USE_DSP of \samples_reg[2][17]\ : label is "no";
  attribute USE_DSP of \samples_reg[2][18]\ : label is "no";
  attribute USE_DSP of \samples_reg[2][19]\ : label is "no";
  attribute USE_DSP of \samples_reg[2][1]\ : label is "no";
  attribute USE_DSP of \samples_reg[2][20]\ : label is "no";
  attribute USE_DSP of \samples_reg[2][21]\ : label is "no";
  attribute USE_DSP of \samples_reg[2][22]\ : label is "no";
  attribute USE_DSP of \samples_reg[2][23]\ : label is "no";
  attribute USE_DSP of \samples_reg[2][24]\ : label is "no";
  attribute USE_DSP of \samples_reg[2][25]\ : label is "no";
  attribute USE_DSP of \samples_reg[2][2]\ : label is "no";
  attribute USE_DSP of \samples_reg[2][3]\ : label is "no";
  attribute USE_DSP of \samples_reg[2][4]\ : label is "no";
  attribute USE_DSP of \samples_reg[2][5]\ : label is "no";
  attribute USE_DSP of \samples_reg[2][6]\ : label is "no";
  attribute USE_DSP of \samples_reg[2][7]\ : label is "no";
  attribute USE_DSP of \samples_reg[2][8]\ : label is "no";
  attribute USE_DSP of \samples_reg[2][9]\ : label is "no";
  attribute USE_DSP of \samples_reg[4][10]\ : label is "no";
  attribute USE_DSP of \samples_reg[4][11]\ : label is "no";
  attribute USE_DSP of \samples_reg[4][12]\ : label is "no";
  attribute USE_DSP of \samples_reg[4][13]\ : label is "no";
  attribute USE_DSP of \samples_reg[4][14]\ : label is "no";
  attribute USE_DSP of \samples_reg[4][15]\ : label is "no";
  attribute USE_DSP of \samples_reg[4][16]\ : label is "no";
  attribute USE_DSP of \samples_reg[4][17]\ : label is "no";
  attribute USE_DSP of \samples_reg[4][18]\ : label is "no";
  attribute USE_DSP of \samples_reg[4][19]\ : label is "no";
  attribute USE_DSP of \samples_reg[4][1]\ : label is "no";
  attribute USE_DSP of \samples_reg[4][20]\ : label is "no";
  attribute USE_DSP of \samples_reg[4][21]\ : label is "no";
  attribute USE_DSP of \samples_reg[4][22]\ : label is "no";
  attribute USE_DSP of \samples_reg[4][23]\ : label is "no";
  attribute USE_DSP of \samples_reg[4][24]\ : label is "no";
  attribute USE_DSP of \samples_reg[4][25]\ : label is "no";
  attribute USE_DSP of \samples_reg[4][26]\ : label is "no";
  attribute USE_DSP of \samples_reg[4][2]\ : label is "no";
  attribute USE_DSP of \samples_reg[4][3]\ : label is "no";
  attribute USE_DSP of \samples_reg[4][4]\ : label is "no";
  attribute USE_DSP of \samples_reg[4][5]\ : label is "no";
  attribute USE_DSP of \samples_reg[4][6]\ : label is "no";
  attribute USE_DSP of \samples_reg[4][7]\ : label is "no";
  attribute USE_DSP of \samples_reg[4][8]\ : label is "no";
  attribute USE_DSP of \samples_reg[4][9]\ : label is "no";
  attribute USE_DSP of \samples_reg[6][10]\ : label is "no";
  attribute USE_DSP of \samples_reg[6][11]\ : label is "no";
  attribute USE_DSP of \samples_reg[6][12]\ : label is "no";
  attribute USE_DSP of \samples_reg[6][13]\ : label is "no";
  attribute USE_DSP of \samples_reg[6][14]\ : label is "no";
  attribute USE_DSP of \samples_reg[6][15]\ : label is "no";
  attribute USE_DSP of \samples_reg[6][16]\ : label is "no";
  attribute USE_DSP of \samples_reg[6][17]\ : label is "no";
  attribute USE_DSP of \samples_reg[6][18]\ : label is "no";
  attribute USE_DSP of \samples_reg[6][19]\ : label is "no";
  attribute USE_DSP of \samples_reg[6][20]\ : label is "no";
  attribute USE_DSP of \samples_reg[6][21]\ : label is "no";
  attribute USE_DSP of \samples_reg[6][22]\ : label is "no";
  attribute USE_DSP of \samples_reg[6][23]\ : label is "no";
  attribute USE_DSP of \samples_reg[6][24]\ : label is "no";
  attribute USE_DSP of \samples_reg[6][25]\ : label is "no";
  attribute USE_DSP of \samples_reg[6][26]\ : label is "no";
  attribute USE_DSP of \samples_reg[6][27]\ : label is "no";
  attribute USE_DSP of \samples_reg[6][28]\ : label is "no";
  attribute USE_DSP of \samples_reg[6][5]\ : label is "no";
  attribute USE_DSP of \samples_reg[6][6]\ : label is "no";
  attribute USE_DSP of \samples_reg[6][7]\ : label is "no";
  attribute USE_DSP of \samples_reg[6][8]\ : label is "no";
  attribute USE_DSP of \samples_reg[6][9]\ : label is "no";
  attribute USE_DSP of \samples_reg[8][10]\ : label is "no";
  attribute USE_DSP of \samples_reg[8][11]\ : label is "no";
  attribute USE_DSP of \samples_reg[8][12]\ : label is "no";
  attribute USE_DSP of \samples_reg[8][13]\ : label is "no";
  attribute USE_DSP of \samples_reg[8][14]\ : label is "no";
  attribute USE_DSP of \samples_reg[8][15]\ : label is "no";
  attribute USE_DSP of \samples_reg[8][16]\ : label is "no";
  attribute USE_DSP of \samples_reg[8][17]\ : label is "no";
  attribute USE_DSP of \samples_reg[8][18]\ : label is "no";
  attribute USE_DSP of \samples_reg[8][19]\ : label is "no";
  attribute USE_DSP of \samples_reg[8][20]\ : label is "no";
  attribute USE_DSP of \samples_reg[8][21]\ : label is "no";
  attribute USE_DSP of \samples_reg[8][22]\ : label is "no";
  attribute USE_DSP of \samples_reg[8][23]\ : label is "no";
  attribute USE_DSP of \samples_reg[8][24]\ : label is "no";
  attribute USE_DSP of \samples_reg[8][25]\ : label is "no";
  attribute USE_DSP of \samples_reg[8][26]\ : label is "no";
  attribute USE_DSP of \samples_reg[8][27]\ : label is "no";
  attribute USE_DSP of \samples_reg[8][28]\ : label is "no";
  attribute USE_DSP of \samples_reg[8][29]\ : label is "no";
  attribute USE_DSP of \samples_reg[8][30]\ : label is "no";
  attribute USE_DSP of \samples_reg[8][3]\ : label is "no";
  attribute USE_DSP of \samples_reg[8][4]\ : label is "no";
  attribute USE_DSP of \samples_reg[8][5]\ : label is "no";
  attribute USE_DSP of \samples_reg[8][6]\ : label is "no";
  attribute USE_DSP of \samples_reg[8][7]\ : label is "no";
  attribute USE_DSP of \samples_reg[8][8]\ : label is "no";
  attribute USE_DSP of \samples_reg[8][9]\ : label is "no";
  attribute USE_DSP of \samples_reg[9][10]\ : label is "no";
  attribute USE_DSP of \samples_reg[9][11]\ : label is "no";
  attribute USE_DSP of \samples_reg[9][12]\ : label is "no";
  attribute USE_DSP of \samples_reg[9][13]\ : label is "no";
  attribute USE_DSP of \samples_reg[9][14]\ : label is "no";
  attribute USE_DSP of \samples_reg[9][15]\ : label is "no";
  attribute USE_DSP of \samples_reg[9][16]\ : label is "no";
  attribute USE_DSP of \samples_reg[9][17]\ : label is "no";
  attribute USE_DSP of \samples_reg[9][18]\ : label is "no";
  attribute USE_DSP of \samples_reg[9][19]\ : label is "no";
  attribute USE_DSP of \samples_reg[9][1]\ : label is "no";
  attribute USE_DSP of \samples_reg[9][20]\ : label is "no";
  attribute USE_DSP of \samples_reg[9][21]\ : label is "no";
  attribute USE_DSP of \samples_reg[9][22]\ : label is "no";
  attribute USE_DSP of \samples_reg[9][23]\ : label is "no";
  attribute USE_DSP of \samples_reg[9][24]\ : label is "no";
  attribute USE_DSP of \samples_reg[9][25]\ : label is "no";
  attribute USE_DSP of \samples_reg[9][26]\ : label is "no";
  attribute USE_DSP of \samples_reg[9][27]\ : label is "no";
  attribute USE_DSP of \samples_reg[9][28]\ : label is "no";
  attribute USE_DSP of \samples_reg[9][29]\ : label is "no";
  attribute USE_DSP of \samples_reg[9][2]\ : label is "no";
  attribute USE_DSP of \samples_reg[9][30]\ : label is "no";
  attribute USE_DSP of \samples_reg[9][3]\ : label is "no";
  attribute USE_DSP of \samples_reg[9][4]\ : label is "no";
  attribute USE_DSP of \samples_reg[9][5]\ : label is "no";
  attribute USE_DSP of \samples_reg[9][6]\ : label is "no";
  attribute USE_DSP of \samples_reg[9][7]\ : label is "no";
  attribute USE_DSP of \samples_reg[9][8]\ : label is "no";
  attribute USE_DSP of \samples_reg[9][9]\ : label is "no";
  attribute USE_DSP of \sum_reg[0][16]\ : label is "no";
  attribute USE_DSP of \sum_reg[0][17]\ : label is "no";
  attribute ADDER_THRESHOLD of \sum_reg[0][17]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \sum_reg[0][17]_i_12\ : label is 35;
  attribute ADDER_THRESHOLD of \sum_reg[0][17]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \sum_reg[0][17]_i_7\ : label is 35;
  attribute USE_DSP of \sum_reg[0][18]\ : label is "no";
  attribute USE_DSP of \sum_reg[0][19]\ : label is "no";
  attribute USE_DSP of \sum_reg[0][20]\ : label is "no";
  attribute USE_DSP of \sum_reg[0][21]\ : label is "no";
  attribute ADDER_THRESHOLD of \sum_reg[0][21]_i_1\ : label is 35;
  attribute USE_DSP of \sum_reg[0][22]\ : label is "no";
  attribute USE_DSP of \sum_reg[0][23]\ : label is "no";
  attribute USE_DSP of \sum_reg[0][24]\ : label is "no";
  attribute USE_DSP of \sum_reg[0][25]\ : label is "no";
  attribute ADDER_THRESHOLD of \sum_reg[0][25]_i_1\ : label is 35;
  attribute USE_DSP of \sum_reg[0][26]\ : label is "no";
  attribute USE_DSP of \sum_reg[0][27]\ : label is "no";
  attribute USE_DSP of \sum_reg[0][28]\ : label is "no";
  attribute USE_DSP of \sum_reg[0][29]\ : label is "no";
  attribute ADDER_THRESHOLD of \sum_reg[0][29]_i_1\ : label is 35;
  attribute USE_DSP of \sum_reg[0][30]\ : label is "no";
  attribute USE_DSP of \sum_reg[0][31]\ : label is "no";
  attribute ADDER_THRESHOLD of \sum_reg[0][31]_i_1\ : label is 35;
  attribute USE_DSP of \sum_reg[10][0]\ : label is "no";
  attribute USE_DSP of \sum_reg[10][10]\ : label is "no";
  attribute USE_DSP of \sum_reg[10][11]\ : label is "no";
  attribute USE_DSP of \sum_reg[10][12]\ : label is "no";
  attribute USE_DSP of \sum_reg[10][13]\ : label is "no";
  attribute USE_DSP of \sum_reg[10][14]\ : label is "no";
  attribute USE_DSP of \sum_reg[10][15]\ : label is "no";
  attribute USE_DSP of \sum_reg[10][16]\ : label is "no";
  attribute USE_DSP of \sum_reg[10][17]\ : label is "no";
  attribute USE_DSP of \sum_reg[10][18]\ : label is "no";
  attribute USE_DSP of \sum_reg[10][19]\ : label is "no";
  attribute USE_DSP of \sum_reg[10][1]\ : label is "no";
  attribute USE_DSP of \sum_reg[10][20]\ : label is "no";
  attribute USE_DSP of \sum_reg[10][21]\ : label is "no";
  attribute USE_DSP of \sum_reg[10][22]\ : label is "no";
  attribute USE_DSP of \sum_reg[10][23]\ : label is "no";
  attribute USE_DSP of \sum_reg[10][24]\ : label is "no";
  attribute USE_DSP of \sum_reg[10][25]\ : label is "no";
  attribute USE_DSP of \sum_reg[10][26]\ : label is "no";
  attribute USE_DSP of \sum_reg[10][27]\ : label is "no";
  attribute USE_DSP of \sum_reg[10][28]\ : label is "no";
  attribute USE_DSP of \sum_reg[10][29]\ : label is "no";
  attribute USE_DSP of \sum_reg[10][2]\ : label is "no";
  attribute USE_DSP of \sum_reg[10][30]\ : label is "no";
  attribute USE_DSP of \sum_reg[10][31]\ : label is "no";
  attribute USE_DSP of \sum_reg[10][3]\ : label is "no";
  attribute USE_DSP of \sum_reg[10][4]\ : label is "no";
  attribute USE_DSP of \sum_reg[10][5]\ : label is "no";
  attribute USE_DSP of \sum_reg[10][6]\ : label is "no";
  attribute USE_DSP of \sum_reg[10][7]\ : label is "no";
  attribute USE_DSP of \sum_reg[10][8]\ : label is "no";
  attribute USE_DSP of \sum_reg[10][9]\ : label is "no";
  attribute USE_DSP of \sum_reg[11][10]\ : label is "no";
  attribute USE_DSP of \sum_reg[11][11]\ : label is "no";
  attribute USE_DSP of \sum_reg[11][12]\ : label is "no";
  attribute USE_DSP of \sum_reg[11][13]\ : label is "no";
  attribute USE_DSP of \sum_reg[11][14]\ : label is "no";
  attribute USE_DSP of \sum_reg[11][15]\ : label is "no";
  attribute USE_DSP of \sum_reg[11][16]\ : label is "no";
  attribute USE_DSP of \sum_reg[11][17]\ : label is "no";
  attribute USE_DSP of \sum_reg[11][18]\ : label is "no";
  attribute USE_DSP of \sum_reg[11][19]\ : label is "no";
  attribute USE_DSP of \sum_reg[11][1]\ : label is "no";
  attribute USE_DSP of \sum_reg[11][20]\ : label is "no";
  attribute USE_DSP of \sum_reg[11][21]\ : label is "no";
  attribute USE_DSP of \sum_reg[11][22]\ : label is "no";
  attribute USE_DSP of \sum_reg[11][23]\ : label is "no";
  attribute USE_DSP of \sum_reg[11][24]\ : label is "no";
  attribute USE_DSP of \sum_reg[11][25]\ : label is "no";
  attribute USE_DSP of \sum_reg[11][26]\ : label is "no";
  attribute USE_DSP of \sum_reg[11][27]\ : label is "no";
  attribute USE_DSP of \sum_reg[11][28]\ : label is "no";
  attribute USE_DSP of \sum_reg[11][29]\ : label is "no";
  attribute USE_DSP of \sum_reg[11][2]\ : label is "no";
  attribute USE_DSP of \sum_reg[11][30]\ : label is "no";
  attribute USE_DSP of \sum_reg[11][3]\ : label is "no";
  attribute USE_DSP of \sum_reg[11][4]\ : label is "no";
  attribute USE_DSP of \sum_reg[11][5]\ : label is "no";
  attribute USE_DSP of \sum_reg[11][6]\ : label is "no";
  attribute USE_DSP of \sum_reg[11][7]\ : label is "no";
  attribute USE_DSP of \sum_reg[11][8]\ : label is "no";
  attribute USE_DSP of \sum_reg[11][9]\ : label is "no";
  attribute USE_DSP of \sum_reg[12][10]\ : label is "no";
  attribute USE_DSP of \sum_reg[12][11]\ : label is "no";
  attribute USE_DSP of \sum_reg[12][12]\ : label is "no";
  attribute USE_DSP of \sum_reg[12][13]\ : label is "no";
  attribute USE_DSP of \sum_reg[12][14]\ : label is "no";
  attribute USE_DSP of \sum_reg[12][15]\ : label is "no";
  attribute USE_DSP of \sum_reg[12][16]\ : label is "no";
  attribute USE_DSP of \sum_reg[12][17]\ : label is "no";
  attribute USE_DSP of \sum_reg[12][18]\ : label is "no";
  attribute USE_DSP of \sum_reg[12][19]\ : label is "no";
  attribute USE_DSP of \sum_reg[12][1]\ : label is "no";
  attribute USE_DSP of \sum_reg[12][20]\ : label is "no";
  attribute USE_DSP of \sum_reg[12][21]\ : label is "no";
  attribute USE_DSP of \sum_reg[12][22]\ : label is "no";
  attribute USE_DSP of \sum_reg[12][23]\ : label is "no";
  attribute USE_DSP of \sum_reg[12][24]\ : label is "no";
  attribute USE_DSP of \sum_reg[12][25]\ : label is "no";
  attribute USE_DSP of \sum_reg[12][26]\ : label is "no";
  attribute USE_DSP of \sum_reg[12][27]\ : label is "no";
  attribute USE_DSP of \sum_reg[12][28]\ : label is "no";
  attribute USE_DSP of \sum_reg[12][29]\ : label is "no";
  attribute USE_DSP of \sum_reg[12][2]\ : label is "no";
  attribute USE_DSP of \sum_reg[12][30]\ : label is "no";
  attribute USE_DSP of \sum_reg[12][3]\ : label is "no";
  attribute USE_DSP of \sum_reg[12][4]\ : label is "no";
  attribute USE_DSP of \sum_reg[12][5]\ : label is "no";
  attribute USE_DSP of \sum_reg[12][6]\ : label is "no";
  attribute USE_DSP of \sum_reg[12][7]\ : label is "no";
  attribute USE_DSP of \sum_reg[12][8]\ : label is "no";
  attribute USE_DSP of \sum_reg[12][9]\ : label is "no";
  attribute srl_bus_name : string;
  attribute srl_bus_name of \sum_reg[13][0]_srl2___inst_fir_filter_inst_sum_reg_r_0\ : label is "\inst/fir_filter_inst/sum_reg[13] ";
  attribute srl_name : string;
  attribute srl_name of \sum_reg[13][0]_srl2___inst_fir_filter_inst_sum_reg_r_0\ : label is "\inst/fir_filter_inst/sum_reg[13][0]_srl2___inst_fir_filter_inst_sum_reg_r_0 ";
  attribute USE_DSP of \sum_reg[13][10]\ : label is "no";
  attribute USE_DSP of \sum_reg[13][11]\ : label is "no";
  attribute USE_DSP of \sum_reg[13][12]\ : label is "no";
  attribute USE_DSP of \sum_reg[13][13]\ : label is "no";
  attribute USE_DSP of \sum_reg[13][14]\ : label is "no";
  attribute USE_DSP of \sum_reg[13][15]\ : label is "no";
  attribute USE_DSP of \sum_reg[13][16]\ : label is "no";
  attribute USE_DSP of \sum_reg[13][17]\ : label is "no";
  attribute USE_DSP of \sum_reg[13][18]\ : label is "no";
  attribute USE_DSP of \sum_reg[13][19]\ : label is "no";
  attribute USE_DSP of \sum_reg[13][1]\ : label is "no";
  attribute USE_DSP of \sum_reg[13][20]\ : label is "no";
  attribute USE_DSP of \sum_reg[13][21]\ : label is "no";
  attribute USE_DSP of \sum_reg[13][22]\ : label is "no";
  attribute USE_DSP of \sum_reg[13][23]\ : label is "no";
  attribute USE_DSP of \sum_reg[13][24]\ : label is "no";
  attribute USE_DSP of \sum_reg[13][25]\ : label is "no";
  attribute USE_DSP of \sum_reg[13][26]\ : label is "no";
  attribute USE_DSP of \sum_reg[13][27]\ : label is "no";
  attribute USE_DSP of \sum_reg[13][28]\ : label is "no";
  attribute USE_DSP of \sum_reg[13][2]\ : label is "no";
  attribute USE_DSP of \sum_reg[13][3]\ : label is "no";
  attribute USE_DSP of \sum_reg[13][4]\ : label is "no";
  attribute USE_DSP of \sum_reg[13][5]\ : label is "no";
  attribute USE_DSP of \sum_reg[13][6]\ : label is "no";
  attribute USE_DSP of \sum_reg[13][7]\ : label is "no";
  attribute USE_DSP of \sum_reg[13][8]\ : label is "no";
  attribute USE_DSP of \sum_reg[13][9]\ : label is "no";
  attribute USE_DSP of \sum_reg[14][10]\ : label is "no";
  attribute USE_DSP of \sum_reg[14][11]\ : label is "no";
  attribute USE_DSP of \sum_reg[14][12]\ : label is "no";
  attribute USE_DSP of \sum_reg[14][13]\ : label is "no";
  attribute USE_DSP of \sum_reg[14][14]\ : label is "no";
  attribute USE_DSP of \sum_reg[14][15]\ : label is "no";
  attribute USE_DSP of \sum_reg[14][16]\ : label is "no";
  attribute USE_DSP of \sum_reg[14][17]\ : label is "no";
  attribute USE_DSP of \sum_reg[14][18]\ : label is "no";
  attribute USE_DSP of \sum_reg[14][19]\ : label is "no";
  attribute USE_DSP of \sum_reg[14][1]\ : label is "no";
  attribute USE_DSP of \sum_reg[14][20]\ : label is "no";
  attribute USE_DSP of \sum_reg[14][21]\ : label is "no";
  attribute USE_DSP of \sum_reg[14][22]\ : label is "no";
  attribute USE_DSP of \sum_reg[14][23]\ : label is "no";
  attribute USE_DSP of \sum_reg[14][24]\ : label is "no";
  attribute USE_DSP of \sum_reg[14][25]\ : label is "no";
  attribute USE_DSP of \sum_reg[14][26]\ : label is "no";
  attribute USE_DSP of \sum_reg[14][27]\ : label is "no";
  attribute USE_DSP of \sum_reg[14][28]\ : label is "no";
  attribute USE_DSP of \sum_reg[14][2]\ : label is "no";
  attribute USE_DSP of \sum_reg[14][3]\ : label is "no";
  attribute USE_DSP of \sum_reg[14][4]\ : label is "no";
  attribute USE_DSP of \sum_reg[14][5]\ : label is "no";
  attribute USE_DSP of \sum_reg[14][6]\ : label is "no";
  attribute USE_DSP of \sum_reg[14][7]\ : label is "no";
  attribute USE_DSP of \sum_reg[14][8]\ : label is "no";
  attribute USE_DSP of \sum_reg[14][9]\ : label is "no";
  attribute USE_DSP of \sum_reg[15][0]\ : label is "no";
  attribute USE_DSP of \sum_reg[15][10]\ : label is "no";
  attribute USE_DSP of \sum_reg[15][11]\ : label is "no";
  attribute USE_DSP of \sum_reg[15][12]\ : label is "no";
  attribute USE_DSP of \sum_reg[15][13]\ : label is "no";
  attribute USE_DSP of \sum_reg[15][14]\ : label is "no";
  attribute USE_DSP of \sum_reg[15][15]\ : label is "no";
  attribute USE_DSP of \sum_reg[15][16]\ : label is "no";
  attribute USE_DSP of \sum_reg[15][17]\ : label is "no";
  attribute USE_DSP of \sum_reg[15][18]\ : label is "no";
  attribute USE_DSP of \sum_reg[15][19]\ : label is "no";
  attribute USE_DSP of \sum_reg[15][1]\ : label is "no";
  attribute USE_DSP of \sum_reg[15][20]\ : label is "no";
  attribute USE_DSP of \sum_reg[15][21]\ : label is "no";
  attribute USE_DSP of \sum_reg[15][22]\ : label is "no";
  attribute USE_DSP of \sum_reg[15][23]\ : label is "no";
  attribute USE_DSP of \sum_reg[15][24]\ : label is "no";
  attribute USE_DSP of \sum_reg[15][25]\ : label is "no";
  attribute USE_DSP of \sum_reg[15][26]\ : label is "no";
  attribute USE_DSP of \sum_reg[15][2]\ : label is "no";
  attribute USE_DSP of \sum_reg[15][3]\ : label is "no";
  attribute USE_DSP of \sum_reg[15][4]\ : label is "no";
  attribute USE_DSP of \sum_reg[15][5]\ : label is "no";
  attribute USE_DSP of \sum_reg[15][6]\ : label is "no";
  attribute USE_DSP of \sum_reg[15][7]\ : label is "no";
  attribute USE_DSP of \sum_reg[15][8]\ : label is "no";
  attribute USE_DSP of \sum_reg[15][9]\ : label is "no";
  attribute USE_DSP of \sum_reg[16][0]\ : label is "no";
  attribute USE_DSP of \sum_reg[16][10]\ : label is "no";
  attribute USE_DSP of \sum_reg[16][11]\ : label is "no";
  attribute USE_DSP of \sum_reg[16][12]\ : label is "no";
  attribute USE_DSP of \sum_reg[16][13]\ : label is "no";
  attribute USE_DSP of \sum_reg[16][14]\ : label is "no";
  attribute USE_DSP of \sum_reg[16][15]\ : label is "no";
  attribute USE_DSP of \sum_reg[16][16]\ : label is "no";
  attribute USE_DSP of \sum_reg[16][17]\ : label is "no";
  attribute USE_DSP of \sum_reg[16][18]\ : label is "no";
  attribute USE_DSP of \sum_reg[16][19]\ : label is "no";
  attribute USE_DSP of \sum_reg[16][1]\ : label is "no";
  attribute USE_DSP of \sum_reg[16][20]\ : label is "no";
  attribute USE_DSP of \sum_reg[16][21]\ : label is "no";
  attribute USE_DSP of \sum_reg[16][22]\ : label is "no";
  attribute USE_DSP of \sum_reg[16][23]\ : label is "no";
  attribute USE_DSP of \sum_reg[16][24]\ : label is "no";
  attribute USE_DSP of \sum_reg[16][25]\ : label is "no";
  attribute USE_DSP of \sum_reg[16][26]\ : label is "no";
  attribute USE_DSP of \sum_reg[16][2]\ : label is "no";
  attribute USE_DSP of \sum_reg[16][3]\ : label is "no";
  attribute USE_DSP of \sum_reg[16][4]\ : label is "no";
  attribute USE_DSP of \sum_reg[16][5]\ : label is "no";
  attribute USE_DSP of \sum_reg[16][6]\ : label is "no";
  attribute USE_DSP of \sum_reg[16][7]\ : label is "no";
  attribute USE_DSP of \sum_reg[16][8]\ : label is "no";
  attribute USE_DSP of \sum_reg[16][9]\ : label is "no";
  attribute USE_DSP of \sum_reg[17][10]\ : label is "no";
  attribute USE_DSP of \sum_reg[17][11]\ : label is "no";
  attribute USE_DSP of \sum_reg[17][12]\ : label is "no";
  attribute USE_DSP of \sum_reg[17][13]\ : label is "no";
  attribute USE_DSP of \sum_reg[17][14]\ : label is "no";
  attribute USE_DSP of \sum_reg[17][15]\ : label is "no";
  attribute USE_DSP of \sum_reg[17][16]\ : label is "no";
  attribute USE_DSP of \sum_reg[17][17]\ : label is "no";
  attribute USE_DSP of \sum_reg[17][18]\ : label is "no";
  attribute USE_DSP of \sum_reg[17][19]\ : label is "no";
  attribute USE_DSP of \sum_reg[17][20]\ : label is "no";
  attribute USE_DSP of \sum_reg[17][21]\ : label is "no";
  attribute USE_DSP of \sum_reg[17][22]\ : label is "no";
  attribute USE_DSP of \sum_reg[17][23]\ : label is "no";
  attribute USE_DSP of \sum_reg[17][2]\ : label is "no";
  attribute USE_DSP of \sum_reg[17][3]\ : label is "no";
  attribute USE_DSP of \sum_reg[17][4]\ : label is "no";
  attribute USE_DSP of \sum_reg[17][5]\ : label is "no";
  attribute USE_DSP of \sum_reg[17][6]\ : label is "no";
  attribute USE_DSP of \sum_reg[17][7]\ : label is "no";
  attribute USE_DSP of \sum_reg[17][8]\ : label is "no";
  attribute USE_DSP of \sum_reg[17][9]\ : label is "no";
  attribute USE_DSP of \sum_reg[18][10]\ : label is "no";
  attribute USE_DSP of \sum_reg[18][11]\ : label is "no";
  attribute USE_DSP of \sum_reg[18][12]\ : label is "no";
  attribute USE_DSP of \sum_reg[18][13]\ : label is "no";
  attribute USE_DSP of \sum_reg[18][14]\ : label is "no";
  attribute USE_DSP of \sum_reg[18][15]\ : label is "no";
  attribute USE_DSP of \sum_reg[18][16]\ : label is "no";
  attribute USE_DSP of \sum_reg[18][17]\ : label is "no";
  attribute USE_DSP of \sum_reg[18][18]\ : label is "no";
  attribute USE_DSP of \sum_reg[18][19]\ : label is "no";
  attribute USE_DSP of \sum_reg[18][20]\ : label is "no";
  attribute USE_DSP of \sum_reg[18][21]\ : label is "no";
  attribute USE_DSP of \sum_reg[18][22]\ : label is "no";
  attribute USE_DSP of \sum_reg[18][23]\ : label is "no";
  attribute USE_DSP of \sum_reg[18][2]\ : label is "no";
  attribute USE_DSP of \sum_reg[18][3]\ : label is "no";
  attribute USE_DSP of \sum_reg[18][4]\ : label is "no";
  attribute USE_DSP of \sum_reg[18][5]\ : label is "no";
  attribute USE_DSP of \sum_reg[18][6]\ : label is "no";
  attribute USE_DSP of \sum_reg[18][7]\ : label is "no";
  attribute USE_DSP of \sum_reg[18][8]\ : label is "no";
  attribute USE_DSP of \sum_reg[18][9]\ : label is "no";
  attribute USE_DSP of \sum_reg[1][10]\ : label is "no";
  attribute USE_DSP of \sum_reg[1][11]\ : label is "no";
  attribute USE_DSP of \sum_reg[1][12]\ : label is "no";
  attribute USE_DSP of \sum_reg[1][13]\ : label is "no";
  attribute USE_DSP of \sum_reg[1][14]\ : label is "no";
  attribute USE_DSP of \sum_reg[1][15]\ : label is "no";
  attribute USE_DSP of \sum_reg[1][16]\ : label is "no";
  attribute USE_DSP of \sum_reg[1][17]\ : label is "no";
  attribute USE_DSP of \sum_reg[1][18]\ : label is "no";
  attribute USE_DSP of \sum_reg[1][19]\ : label is "no";
  attribute USE_DSP of \sum_reg[1][20]\ : label is "no";
  attribute USE_DSP of \sum_reg[1][21]\ : label is "no";
  attribute USE_DSP of \sum_reg[1][22]\ : label is "no";
  attribute USE_DSP of \sum_reg[1][23]\ : label is "no";
  attribute USE_DSP of \sum_reg[1][24]\ : label is "no";
  attribute USE_DSP of \sum_reg[1][25]\ : label is "no";
  attribute USE_DSP of \sum_reg[1][26]\ : label is "no";
  attribute USE_DSP of \sum_reg[1][27]\ : label is "no";
  attribute USE_DSP of \sum_reg[1][28]\ : label is "no";
  attribute USE_DSP of \sum_reg[1][29]\ : label is "no";
  attribute USE_DSP of \sum_reg[1][2]\ : label is "no";
  attribute USE_DSP of \sum_reg[1][30]\ : label is "no";
  attribute USE_DSP of \sum_reg[1][31]\ : label is "no";
  attribute USE_DSP of \sum_reg[1][3]\ : label is "no";
  attribute USE_DSP of \sum_reg[1][4]\ : label is "no";
  attribute USE_DSP of \sum_reg[1][5]\ : label is "no";
  attribute USE_DSP of \sum_reg[1][6]\ : label is "no";
  attribute USE_DSP of \sum_reg[1][7]\ : label is "no";
  attribute USE_DSP of \sum_reg[1][8]\ : label is "no";
  attribute USE_DSP of \sum_reg[1][9]\ : label is "no";
  attribute USE_DSP of \sum_reg[2][10]\ : label is "no";
  attribute USE_DSP of \sum_reg[2][11]\ : label is "no";
  attribute USE_DSP of \sum_reg[2][12]\ : label is "no";
  attribute USE_DSP of \sum_reg[2][13]\ : label is "no";
  attribute USE_DSP of \sum_reg[2][14]\ : label is "no";
  attribute USE_DSP of \sum_reg[2][15]\ : label is "no";
  attribute USE_DSP of \sum_reg[2][16]\ : label is "no";
  attribute USE_DSP of \sum_reg[2][17]\ : label is "no";
  attribute USE_DSP of \sum_reg[2][18]\ : label is "no";
  attribute USE_DSP of \sum_reg[2][19]\ : label is "no";
  attribute USE_DSP of \sum_reg[2][20]\ : label is "no";
  attribute USE_DSP of \sum_reg[2][21]\ : label is "no";
  attribute USE_DSP of \sum_reg[2][22]\ : label is "no";
  attribute USE_DSP of \sum_reg[2][23]\ : label is "no";
  attribute USE_DSP of \sum_reg[2][24]\ : label is "no";
  attribute USE_DSP of \sum_reg[2][25]\ : label is "no";
  attribute USE_DSP of \sum_reg[2][26]\ : label is "no";
  attribute USE_DSP of \sum_reg[2][27]\ : label is "no";
  attribute USE_DSP of \sum_reg[2][28]\ : label is "no";
  attribute USE_DSP of \sum_reg[2][29]\ : label is "no";
  attribute USE_DSP of \sum_reg[2][2]\ : label is "no";
  attribute USE_DSP of \sum_reg[2][30]\ : label is "no";
  attribute USE_DSP of \sum_reg[2][31]\ : label is "no";
  attribute USE_DSP of \sum_reg[2][3]\ : label is "no";
  attribute USE_DSP of \sum_reg[2][4]\ : label is "no";
  attribute USE_DSP of \sum_reg[2][5]\ : label is "no";
  attribute USE_DSP of \sum_reg[2][6]\ : label is "no";
  attribute USE_DSP of \sum_reg[2][7]\ : label is "no";
  attribute USE_DSP of \sum_reg[2][8]\ : label is "no";
  attribute USE_DSP of \sum_reg[2][9]\ : label is "no";
  attribute USE_DSP of \sum_reg[3][0]\ : label is "no";
  attribute USE_DSP of \sum_reg[3][10]\ : label is "no";
  attribute USE_DSP of \sum_reg[3][11]\ : label is "no";
  attribute USE_DSP of \sum_reg[3][12]\ : label is "no";
  attribute USE_DSP of \sum_reg[3][13]\ : label is "no";
  attribute USE_DSP of \sum_reg[3][14]\ : label is "no";
  attribute USE_DSP of \sum_reg[3][15]\ : label is "no";
  attribute USE_DSP of \sum_reg[3][16]\ : label is "no";
  attribute USE_DSP of \sum_reg[3][17]\ : label is "no";
  attribute USE_DSP of \sum_reg[3][18]\ : label is "no";
  attribute USE_DSP of \sum_reg[3][19]\ : label is "no";
  attribute USE_DSP of \sum_reg[3][1]\ : label is "no";
  attribute USE_DSP of \sum_reg[3][20]\ : label is "no";
  attribute USE_DSP of \sum_reg[3][21]\ : label is "no";
  attribute USE_DSP of \sum_reg[3][22]\ : label is "no";
  attribute USE_DSP of \sum_reg[3][23]\ : label is "no";
  attribute USE_DSP of \sum_reg[3][24]\ : label is "no";
  attribute USE_DSP of \sum_reg[3][25]\ : label is "no";
  attribute USE_DSP of \sum_reg[3][26]\ : label is "no";
  attribute USE_DSP of \sum_reg[3][27]\ : label is "no";
  attribute USE_DSP of \sum_reg[3][28]\ : label is "no";
  attribute USE_DSP of \sum_reg[3][29]\ : label is "no";
  attribute USE_DSP of \sum_reg[3][2]\ : label is "no";
  attribute USE_DSP of \sum_reg[3][30]\ : label is "no";
  attribute USE_DSP of \sum_reg[3][31]\ : label is "no";
  attribute USE_DSP of \sum_reg[3][3]\ : label is "no";
  attribute USE_DSP of \sum_reg[3][4]\ : label is "no";
  attribute USE_DSP of \sum_reg[3][5]\ : label is "no";
  attribute USE_DSP of \sum_reg[3][6]\ : label is "no";
  attribute USE_DSP of \sum_reg[3][7]\ : label is "no";
  attribute USE_DSP of \sum_reg[3][8]\ : label is "no";
  attribute USE_DSP of \sum_reg[3][9]\ : label is "no";
  attribute USE_DSP of \sum_reg[4][0]\ : label is "no";
  attribute USE_DSP of \sum_reg[4][10]\ : label is "no";
  attribute USE_DSP of \sum_reg[4][11]\ : label is "no";
  attribute USE_DSP of \sum_reg[4][12]\ : label is "no";
  attribute USE_DSP of \sum_reg[4][13]\ : label is "no";
  attribute USE_DSP of \sum_reg[4][14]\ : label is "no";
  attribute USE_DSP of \sum_reg[4][15]\ : label is "no";
  attribute USE_DSP of \sum_reg[4][16]\ : label is "no";
  attribute USE_DSP of \sum_reg[4][17]\ : label is "no";
  attribute USE_DSP of \sum_reg[4][18]\ : label is "no";
  attribute USE_DSP of \sum_reg[4][19]\ : label is "no";
  attribute USE_DSP of \sum_reg[4][1]\ : label is "no";
  attribute USE_DSP of \sum_reg[4][20]\ : label is "no";
  attribute USE_DSP of \sum_reg[4][21]\ : label is "no";
  attribute USE_DSP of \sum_reg[4][22]\ : label is "no";
  attribute USE_DSP of \sum_reg[4][23]\ : label is "no";
  attribute USE_DSP of \sum_reg[4][24]\ : label is "no";
  attribute USE_DSP of \sum_reg[4][25]\ : label is "no";
  attribute USE_DSP of \sum_reg[4][26]\ : label is "no";
  attribute USE_DSP of \sum_reg[4][27]\ : label is "no";
  attribute USE_DSP of \sum_reg[4][28]\ : label is "no";
  attribute USE_DSP of \sum_reg[4][29]\ : label is "no";
  attribute USE_DSP of \sum_reg[4][2]\ : label is "no";
  attribute USE_DSP of \sum_reg[4][30]\ : label is "no";
  attribute USE_DSP of \sum_reg[4][31]\ : label is "no";
  attribute USE_DSP of \sum_reg[4][3]\ : label is "no";
  attribute USE_DSP of \sum_reg[4][4]\ : label is "no";
  attribute USE_DSP of \sum_reg[4][5]\ : label is "no";
  attribute USE_DSP of \sum_reg[4][6]\ : label is "no";
  attribute USE_DSP of \sum_reg[4][7]\ : label is "no";
  attribute USE_DSP of \sum_reg[4][8]\ : label is "no";
  attribute USE_DSP of \sum_reg[4][9]\ : label is "no";
  attribute USE_DSP of \sum_reg[5][10]\ : label is "no";
  attribute USE_DSP of \sum_reg[5][11]\ : label is "no";
  attribute USE_DSP of \sum_reg[5][12]\ : label is "no";
  attribute USE_DSP of \sum_reg[5][13]\ : label is "no";
  attribute USE_DSP of \sum_reg[5][14]\ : label is "no";
  attribute USE_DSP of \sum_reg[5][15]\ : label is "no";
  attribute USE_DSP of \sum_reg[5][16]\ : label is "no";
  attribute USE_DSP of \sum_reg[5][17]\ : label is "no";
  attribute USE_DSP of \sum_reg[5][18]\ : label is "no";
  attribute USE_DSP of \sum_reg[5][19]\ : label is "no";
  attribute USE_DSP of \sum_reg[5][1]\ : label is "no";
  attribute USE_DSP of \sum_reg[5][20]\ : label is "no";
  attribute USE_DSP of \sum_reg[5][21]\ : label is "no";
  attribute USE_DSP of \sum_reg[5][22]\ : label is "no";
  attribute USE_DSP of \sum_reg[5][23]\ : label is "no";
  attribute USE_DSP of \sum_reg[5][24]\ : label is "no";
  attribute USE_DSP of \sum_reg[5][25]\ : label is "no";
  attribute USE_DSP of \sum_reg[5][26]\ : label is "no";
  attribute USE_DSP of \sum_reg[5][27]\ : label is "no";
  attribute USE_DSP of \sum_reg[5][28]\ : label is "no";
  attribute USE_DSP of \sum_reg[5][29]\ : label is "no";
  attribute USE_DSP of \sum_reg[5][2]\ : label is "no";
  attribute USE_DSP of \sum_reg[5][30]\ : label is "no";
  attribute USE_DSP of \sum_reg[5][31]\ : label is "no";
  attribute USE_DSP of \sum_reg[5][3]\ : label is "no";
  attribute USE_DSP of \sum_reg[5][4]\ : label is "no";
  attribute USE_DSP of \sum_reg[5][5]\ : label is "no";
  attribute USE_DSP of \sum_reg[5][6]\ : label is "no";
  attribute USE_DSP of \sum_reg[5][7]\ : label is "no";
  attribute USE_DSP of \sum_reg[5][8]\ : label is "no";
  attribute USE_DSP of \sum_reg[5][9]\ : label is "no";
  attribute USE_DSP of \sum_reg[6][10]\ : label is "no";
  attribute USE_DSP of \sum_reg[6][11]\ : label is "no";
  attribute USE_DSP of \sum_reg[6][12]\ : label is "no";
  attribute USE_DSP of \sum_reg[6][13]\ : label is "no";
  attribute USE_DSP of \sum_reg[6][14]\ : label is "no";
  attribute USE_DSP of \sum_reg[6][15]\ : label is "no";
  attribute USE_DSP of \sum_reg[6][16]\ : label is "no";
  attribute USE_DSP of \sum_reg[6][17]\ : label is "no";
  attribute USE_DSP of \sum_reg[6][18]\ : label is "no";
  attribute USE_DSP of \sum_reg[6][19]\ : label is "no";
  attribute USE_DSP of \sum_reg[6][1]\ : label is "no";
  attribute USE_DSP of \sum_reg[6][20]\ : label is "no";
  attribute USE_DSP of \sum_reg[6][21]\ : label is "no";
  attribute USE_DSP of \sum_reg[6][22]\ : label is "no";
  attribute USE_DSP of \sum_reg[6][23]\ : label is "no";
  attribute USE_DSP of \sum_reg[6][24]\ : label is "no";
  attribute USE_DSP of \sum_reg[6][25]\ : label is "no";
  attribute USE_DSP of \sum_reg[6][26]\ : label is "no";
  attribute USE_DSP of \sum_reg[6][27]\ : label is "no";
  attribute USE_DSP of \sum_reg[6][28]\ : label is "no";
  attribute USE_DSP of \sum_reg[6][29]\ : label is "no";
  attribute USE_DSP of \sum_reg[6][2]\ : label is "no";
  attribute USE_DSP of \sum_reg[6][30]\ : label is "no";
  attribute USE_DSP of \sum_reg[6][31]\ : label is "no";
  attribute USE_DSP of \sum_reg[6][3]\ : label is "no";
  attribute USE_DSP of \sum_reg[6][4]\ : label is "no";
  attribute USE_DSP of \sum_reg[6][5]\ : label is "no";
  attribute USE_DSP of \sum_reg[6][6]\ : label is "no";
  attribute USE_DSP of \sum_reg[6][7]\ : label is "no";
  attribute USE_DSP of \sum_reg[6][8]\ : label is "no";
  attribute USE_DSP of \sum_reg[6][9]\ : label is "no";
  attribute srl_bus_name of \sum_reg[7][0]_srl2___inst_fir_filter_inst_sum_reg_r_0\ : label is "\inst/fir_filter_inst/sum_reg[7] ";
  attribute srl_name of \sum_reg[7][0]_srl2___inst_fir_filter_inst_sum_reg_r_0\ : label is "\inst/fir_filter_inst/sum_reg[7][0]_srl2___inst_fir_filter_inst_sum_reg_r_0 ";
  attribute USE_DSP of \sum_reg[7][10]\ : label is "no";
  attribute USE_DSP of \sum_reg[7][11]\ : label is "no";
  attribute USE_DSP of \sum_reg[7][12]\ : label is "no";
  attribute USE_DSP of \sum_reg[7][13]\ : label is "no";
  attribute USE_DSP of \sum_reg[7][14]\ : label is "no";
  attribute USE_DSP of \sum_reg[7][15]\ : label is "no";
  attribute USE_DSP of \sum_reg[7][16]\ : label is "no";
  attribute USE_DSP of \sum_reg[7][17]\ : label is "no";
  attribute USE_DSP of \sum_reg[7][18]\ : label is "no";
  attribute USE_DSP of \sum_reg[7][19]\ : label is "no";
  attribute USE_DSP of \sum_reg[7][1]\ : label is "no";
  attribute USE_DSP of \sum_reg[7][20]\ : label is "no";
  attribute USE_DSP of \sum_reg[7][21]\ : label is "no";
  attribute USE_DSP of \sum_reg[7][22]\ : label is "no";
  attribute USE_DSP of \sum_reg[7][23]\ : label is "no";
  attribute USE_DSP of \sum_reg[7][24]\ : label is "no";
  attribute USE_DSP of \sum_reg[7][25]\ : label is "no";
  attribute USE_DSP of \sum_reg[7][26]\ : label is "no";
  attribute USE_DSP of \sum_reg[7][27]\ : label is "no";
  attribute USE_DSP of \sum_reg[7][28]\ : label is "no";
  attribute USE_DSP of \sum_reg[7][29]\ : label is "no";
  attribute USE_DSP of \sum_reg[7][2]\ : label is "no";
  attribute USE_DSP of \sum_reg[7][30]\ : label is "no";
  attribute USE_DSP of \sum_reg[7][31]\ : label is "no";
  attribute USE_DSP of \sum_reg[7][3]\ : label is "no";
  attribute USE_DSP of \sum_reg[7][4]\ : label is "no";
  attribute USE_DSP of \sum_reg[7][5]\ : label is "no";
  attribute USE_DSP of \sum_reg[7][6]\ : label is "no";
  attribute USE_DSP of \sum_reg[7][7]\ : label is "no";
  attribute USE_DSP of \sum_reg[7][8]\ : label is "no";
  attribute USE_DSP of \sum_reg[7][9]\ : label is "no";
  attribute USE_DSP of \sum_reg[8][10]\ : label is "no";
  attribute USE_DSP of \sum_reg[8][11]\ : label is "no";
  attribute USE_DSP of \sum_reg[8][12]\ : label is "no";
  attribute USE_DSP of \sum_reg[8][13]\ : label is "no";
  attribute USE_DSP of \sum_reg[8][14]\ : label is "no";
  attribute USE_DSP of \sum_reg[8][15]\ : label is "no";
  attribute USE_DSP of \sum_reg[8][16]\ : label is "no";
  attribute USE_DSP of \sum_reg[8][17]\ : label is "no";
  attribute USE_DSP of \sum_reg[8][18]\ : label is "no";
  attribute USE_DSP of \sum_reg[8][19]\ : label is "no";
  attribute USE_DSP of \sum_reg[8][1]\ : label is "no";
  attribute USE_DSP of \sum_reg[8][20]\ : label is "no";
  attribute USE_DSP of \sum_reg[8][21]\ : label is "no";
  attribute USE_DSP of \sum_reg[8][22]\ : label is "no";
  attribute USE_DSP of \sum_reg[8][23]\ : label is "no";
  attribute USE_DSP of \sum_reg[8][24]\ : label is "no";
  attribute USE_DSP of \sum_reg[8][25]\ : label is "no";
  attribute USE_DSP of \sum_reg[8][26]\ : label is "no";
  attribute USE_DSP of \sum_reg[8][27]\ : label is "no";
  attribute USE_DSP of \sum_reg[8][28]\ : label is "no";
  attribute USE_DSP of \sum_reg[8][29]\ : label is "no";
  attribute USE_DSP of \sum_reg[8][2]\ : label is "no";
  attribute USE_DSP of \sum_reg[8][30]\ : label is "no";
  attribute USE_DSP of \sum_reg[8][31]\ : label is "no";
  attribute USE_DSP of \sum_reg[8][3]\ : label is "no";
  attribute USE_DSP of \sum_reg[8][4]\ : label is "no";
  attribute USE_DSP of \sum_reg[8][5]\ : label is "no";
  attribute USE_DSP of \sum_reg[8][6]\ : label is "no";
  attribute USE_DSP of \sum_reg[8][7]\ : label is "no";
  attribute USE_DSP of \sum_reg[8][8]\ : label is "no";
  attribute USE_DSP of \sum_reg[8][9]\ : label is "no";
  attribute USE_DSP of \sum_reg[9][0]\ : label is "no";
  attribute USE_DSP of \sum_reg[9][10]\ : label is "no";
  attribute USE_DSP of \sum_reg[9][11]\ : label is "no";
  attribute ADDER_THRESHOLD of \sum_reg[9][11]_i_1\ : label is 35;
  attribute USE_DSP of \sum_reg[9][12]\ : label is "no";
  attribute USE_DSP of \sum_reg[9][13]\ : label is "no";
  attribute USE_DSP of \sum_reg[9][14]\ : label is "no";
  attribute USE_DSP of \sum_reg[9][15]\ : label is "no";
  attribute ADDER_THRESHOLD of \sum_reg[9][15]_i_1\ : label is 35;
  attribute USE_DSP of \sum_reg[9][16]\ : label is "no";
  attribute USE_DSP of \sum_reg[9][17]\ : label is "no";
  attribute USE_DSP of \sum_reg[9][18]\ : label is "no";
  attribute USE_DSP of \sum_reg[9][19]\ : label is "no";
  attribute ADDER_THRESHOLD of \sum_reg[9][19]_i_1\ : label is 35;
  attribute USE_DSP of \sum_reg[9][1]\ : label is "no";
  attribute USE_DSP of \sum_reg[9][20]\ : label is "no";
  attribute USE_DSP of \sum_reg[9][21]\ : label is "no";
  attribute USE_DSP of \sum_reg[9][22]\ : label is "no";
  attribute USE_DSP of \sum_reg[9][23]\ : label is "no";
  attribute ADDER_THRESHOLD of \sum_reg[9][23]_i_1\ : label is 35;
  attribute USE_DSP of \sum_reg[9][24]\ : label is "no";
  attribute USE_DSP of \sum_reg[9][25]\ : label is "no";
  attribute USE_DSP of \sum_reg[9][26]\ : label is "no";
  attribute USE_DSP of \sum_reg[9][27]\ : label is "no";
  attribute ADDER_THRESHOLD of \sum_reg[9][27]_i_1\ : label is 35;
  attribute USE_DSP of \sum_reg[9][28]\ : label is "no";
  attribute USE_DSP of \sum_reg[9][29]\ : label is "no";
  attribute USE_DSP of \sum_reg[9][2]\ : label is "no";
  attribute USE_DSP of \sum_reg[9][30]\ : label is "no";
  attribute USE_DSP of \sum_reg[9][31]\ : label is "no";
  attribute ADDER_THRESHOLD of \sum_reg[9][31]_i_1\ : label is 35;
  attribute USE_DSP of \sum_reg[9][3]\ : label is "no";
  attribute ADDER_THRESHOLD of \sum_reg[9][3]_i_1\ : label is 35;
  attribute USE_DSP of \sum_reg[9][4]\ : label is "no";
  attribute USE_DSP of \sum_reg[9][5]\ : label is "no";
  attribute USE_DSP of \sum_reg[9][6]\ : label is "no";
  attribute USE_DSP of \sum_reg[9][7]\ : label is "no";
  attribute ADDER_THRESHOLD of \sum_reg[9][7]_i_1\ : label is 35;
  attribute USE_DSP of \sum_reg[9][8]\ : label is "no";
  attribute USE_DSP of \sum_reg[9][9]\ : label is "no";
  attribute SOFT_HLUTNM of sum_reg_gate : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \sum_reg_gate__0\ : label is "soft_lutpair27";
begin
  p_0_in <= \^p_0_in\;
\data_out[0]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => filtered_data(0),
      I1 => en,
      I2 => data_in(0),
      O => data_out(0)
    );
\data_out[10]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => filtered_data(10),
      I1 => en,
      I2 => data_in(10),
      O => data_out(10)
    );
\data_out[11]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => filtered_data(11),
      I1 => en,
      I2 => data_in(11),
      O => data_out(11)
    );
\data_out[12]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => filtered_data(12),
      I1 => en,
      I2 => data_in(12),
      O => data_out(12)
    );
\data_out[13]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => filtered_data(13),
      I1 => en,
      I2 => data_in(13),
      O => data_out(13)
    );
\data_out[14]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => filtered_data(14),
      I1 => en,
      I2 => data_in(14),
      O => data_out(14)
    );
\data_out[15]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => filtered_data(15),
      I1 => en,
      I2 => data_in(15),
      O => data_out(15)
    );
\data_out[1]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => filtered_data(1),
      I1 => en,
      I2 => data_in(1),
      O => data_out(1)
    );
\data_out[2]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => filtered_data(2),
      I1 => en,
      I2 => data_in(2),
      O => data_out(2)
    );
\data_out[3]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => filtered_data(3),
      I1 => en,
      I2 => data_in(3),
      O => data_out(3)
    );
\data_out[4]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => filtered_data(4),
      I1 => en,
      I2 => data_in(4),
      O => data_out(4)
    );
\data_out[5]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => filtered_data(5),
      I1 => en,
      I2 => data_in(5),
      O => data_out(5)
    );
\data_out[6]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => filtered_data(6),
      I1 => en,
      I2 => data_in(6),
      O => data_out(6)
    );
\data_out[7]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => filtered_data(7),
      I1 => en,
      I2 => data_in(7),
      O => data_out(7)
    );
\data_out[8]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => filtered_data(8),
      I1 => en,
      I2 => data_in(8),
      O => data_out(8)
    );
\data_out[9]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => filtered_data(9),
      I1 => en,
      I2 => data_in(9),
      O => data_out(9)
    );
\i___0_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(5),
      I1 => data_in(7),
      O => \i___0_carry__0_i_1_n_0\
    );
\i___0_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(4),
      I1 => data_in(6),
      O => \i___0_carry__0_i_2_n_0\
    );
\i___0_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(3),
      I1 => data_in(5),
      O => \i___0_carry__0_i_3_n_0\
    );
\i___0_carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(2),
      I1 => data_in(4),
      O => \i___0_carry__0_i_4_n_0\
    );
\i___0_carry__1_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(9),
      I1 => data_in(11),
      O => \i___0_carry__1_i_1_n_0\
    );
\i___0_carry__1_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(8),
      I1 => data_in(10),
      O => \i___0_carry__1_i_2_n_0\
    );
\i___0_carry__1_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(7),
      I1 => data_in(9),
      O => \i___0_carry__1_i_3_n_0\
    );
\i___0_carry__1_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(6),
      I1 => data_in(8),
      O => \i___0_carry__1_i_4_n_0\
    );
\i___0_carry__2_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(14),
      O => \i___0_carry__2_i_1_n_0\
    );
\i___0_carry__2_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"69"
    )
        port map (
      I0 => data_in(14),
      I1 => data_in(15),
      I2 => data_in(13),
      O => \i___0_carry__2_i_2_n_0\
    );
\i___0_carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(14),
      I1 => data_in(12),
      O => \i___0_carry__2_i_3_n_0\
    );
\i___0_carry__2_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(11),
      I1 => data_in(13),
      O => \i___0_carry__2_i_4_n_0\
    );
\i___0_carry__2_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(10),
      I1 => data_in(12),
      O => \i___0_carry__2_i_5_n_0\
    );
\i___0_carry__3_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(15),
      O => \i___0_carry__3_i_1_n_0\
    );
\i___0_carry__3_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => data_in(13),
      I1 => data_in(15),
      O => \i___0_carry__3_i_2_n_0\
    );
\i___0_carry__3_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(14),
      I1 => data_in(15),
      O => \i___0_carry__3_i_3_n_0\
    );
\i___0_carry__3_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"87"
    )
        port map (
      I0 => data_in(15),
      I1 => data_in(13),
      I2 => data_in(14),
      O => \i___0_carry__3_i_4_n_0\
    );
\i___0_carry_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(1),
      I1 => data_in(3),
      O => \i___0_carry_i_1_n_0\
    );
\i___0_carry_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(0),
      I1 => data_in(2),
      O => \i___0_carry_i_2_n_0\
    );
\i___0_carry_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(1),
      O => \i___0_carry_i_3_n_0\
    );
\i___106_carry_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(15),
      O => \i___106_carry_i_1_n_0\
    );
\i___106_carry_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(14),
      O => \i___106_carry_i_2_n_0\
    );
\i___112_carry__0_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE8E800"
    )
        port map (
      I0 => data_in(0),
      I1 => \p_0_out_inferred__0/i___38_carry__0_n_7\,
      I2 => data_in(13),
      I3 => \p_0_out_inferred__0/i___0_carry__0_n_4\,
      I4 => \i___112_carry__0_i_9_n_0\,
      O => \i___112_carry__0_i_1_n_0\
    );
\i___112_carry__0_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_0_out_inferred__0/i___74_carry_n_5\,
      I1 => \p_0_out_inferred__0/i___38_carry__0_n_5\,
      I2 => \p_0_out_inferred__0/i___106_carry_n_5\,
      O => \i___112_carry__0_i_10_n_0\
    );
\i___112_carry__0_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => data_in(0),
      I1 => \p_0_out_inferred__0/i___38_carry__0_n_7\,
      I2 => data_in(13),
      O => \i___112_carry__0_i_11_n_0\
    );
\i___112_carry__0_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EBBE822882288228"
    )
        port map (
      I0 => \p_0_out_inferred__0/i___0_carry__0_n_5\,
      I1 => data_in(13),
      I2 => \p_0_out_inferred__0/i___38_carry__0_n_7\,
      I3 => data_in(0),
      I4 => data_in(12),
      I5 => \p_0_out_inferred__0/i___38_carry_n_4\,
      O => \i___112_carry__0_i_2_n_0\
    );
\i___112_carry__0_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BE282828"
    )
        port map (
      I0 => \p_0_out_inferred__0/i___0_carry__0_n_6\,
      I1 => \p_0_out_inferred__0/i___38_carry_n_4\,
      I2 => data_in(12),
      I3 => data_in(11),
      I4 => \p_0_out_inferred__0/i___38_carry_n_5\,
      O => \i___112_carry__0_i_3_n_0\
    );
\i___112_carry__0_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BE282828"
    )
        port map (
      I0 => \p_0_out_inferred__0/i___0_carry__0_n_7\,
      I1 => \p_0_out_inferred__0/i___38_carry_n_5\,
      I2 => data_in(11),
      I3 => data_in(10),
      I4 => \p_0_out_inferred__0/i___38_carry_n_6\,
      O => \i___112_carry__0_i_4_n_0\
    );
\i___112_carry__0_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"566AA995A995566A"
    )
        port map (
      I0 => \i___112_carry__0_i_1_n_0\,
      I1 => \p_0_out_inferred__0/i___74_carry_n_6\,
      I2 => \p_0_out_inferred__0/i___38_carry__0_n_6\,
      I3 => \p_0_out_inferred__0/i___106_carry_n_6\,
      I4 => \p_0_out_inferred__0/i___0_carry__1_n_7\,
      I5 => \i___112_carry__0_i_10_n_0\,
      O => \i___112_carry__0_i_5_n_0\
    );
\i___112_carry__0_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"566AA995A995566A"
    )
        port map (
      I0 => \i___112_carry__0_i_2_n_0\,
      I1 => data_in(0),
      I2 => \p_0_out_inferred__0/i___38_carry__0_n_7\,
      I3 => data_in(13),
      I4 => \p_0_out_inferred__0/i___0_carry__0_n_4\,
      I5 => \i___112_carry__0_i_9_n_0\,
      O => \i___112_carry__0_i_6_n_0\
    );
\i___112_carry__0_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"69969696"
    )
        port map (
      I0 => \i___112_carry__0_i_3_n_0\,
      I1 => \p_0_out_inferred__0/i___0_carry__0_n_5\,
      I2 => \i___112_carry__0_i_11_n_0\,
      I3 => data_in(12),
      I4 => \p_0_out_inferred__0/i___38_carry_n_4\,
      O => \i___112_carry__0_i_7_n_0\
    );
\i___112_carry__0_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9669699669966996"
    )
        port map (
      I0 => \i___112_carry__0_i_4_n_0\,
      I1 => \p_0_out_inferred__0/i___0_carry__0_n_6\,
      I2 => \p_0_out_inferred__0/i___38_carry_n_4\,
      I3 => data_in(12),
      I4 => data_in(11),
      I5 => \p_0_out_inferred__0/i___38_carry_n_5\,
      O => \i___112_carry__0_i_8_n_0\
    );
\i___112_carry__0_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_0_out_inferred__0/i___74_carry_n_6\,
      I1 => \p_0_out_inferred__0/i___38_carry__0_n_6\,
      I2 => \p_0_out_inferred__0/i___106_carry_n_6\,
      O => \i___112_carry__0_i_9_n_0\
    );
\i___112_carry__1_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8FFEFE8F0E80800E"
    )
        port map (
      I0 => \p_0_out_inferred__0/i___74_carry__0_n_7\,
      I1 => \p_0_out_inferred__0/i___38_carry__1_n_7\,
      I2 => \p_0_out_inferred__0/i___106_carry_n_0\,
      I3 => \p_0_out_inferred__0/i___38_carry__1_n_6\,
      I4 => \p_0_out_inferred__0/i___74_carry__0_n_6\,
      I5 => \p_0_out_inferred__0/i___0_carry__1_n_4\,
      O => \i___112_carry__1_i_1_n_0\
    );
\i___112_carry__1_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_0_out_inferred__0/i___74_carry__0_n_5\,
      I1 => \p_0_out_inferred__0/i___106_carry_n_0\,
      I2 => \p_0_out_inferred__0/i___38_carry__1_n_5\,
      O => \i___112_carry__1_i_10_n_0\
    );
\i___112_carry__1_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8E"
    )
        port map (
      I0 => \p_0_out_inferred__0/i___74_carry__0_n_7\,
      I1 => \p_0_out_inferred__0/i___38_carry__1_n_7\,
      I2 => \p_0_out_inferred__0/i___106_carry_n_0\,
      O => \i___112_carry__1_i_11_n_0\
    );
\i___112_carry__1_i_12\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_0_out_inferred__0/i___74_carry__0_n_7\,
      I1 => \p_0_out_inferred__0/i___106_carry_n_0\,
      I2 => \p_0_out_inferred__0/i___38_carry__1_n_7\,
      O => \i___112_carry__1_i_12_n_0\
    );
\i___112_carry__1_i_13\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \p_0_out_inferred__0/i___74_carry_n_6\,
      I1 => \p_0_out_inferred__0/i___38_carry__0_n_6\,
      I2 => \p_0_out_inferred__0/i___106_carry_n_6\,
      O => \i___112_carry__1_i_13_n_0\
    );
\i___112_carry__1_i_14\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => \p_0_out_inferred__0/i___74_carry_n_4\,
      I1 => \p_0_out_inferred__0/i___106_carry_n_0\,
      I2 => \p_0_out_inferred__0/i___38_carry__0_n_4\,
      I3 => \p_0_out_inferred__0/i___0_carry__1_n_6\,
      O => \i___112_carry__1_i_14_n_0\
    );
\i___112_carry__1_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"D554FE80FE80D554"
    )
        port map (
      I0 => \p_0_out_inferred__0/i___106_carry_n_0\,
      I1 => \p_0_out_inferred__0/i___38_carry__0_n_4\,
      I2 => \p_0_out_inferred__0/i___74_carry_n_4\,
      I3 => \p_0_out_inferred__0/i___0_carry__1_n_5\,
      I4 => \p_0_out_inferred__0/i___38_carry__1_n_7\,
      I5 => \p_0_out_inferred__0/i___74_carry__0_n_7\,
      O => \i___112_carry__1_i_2_n_0\
    );
\i___112_carry__1_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"E8FF00E8"
    )
        port map (
      I0 => \p_0_out_inferred__0/i___74_carry_n_5\,
      I1 => \p_0_out_inferred__0/i___38_carry__0_n_5\,
      I2 => \p_0_out_inferred__0/i___106_carry_n_5\,
      I3 => \i___112_carry__1_i_9_n_0\,
      I4 => \p_0_out_inferred__0/i___0_carry__1_n_6\,
      O => \i___112_carry__1_i_3_n_0\
    );
\i___112_carry__1_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE8E800"
    )
        port map (
      I0 => \p_0_out_inferred__0/i___74_carry_n_6\,
      I1 => \p_0_out_inferred__0/i___38_carry__0_n_6\,
      I2 => \p_0_out_inferred__0/i___106_carry_n_6\,
      I3 => \p_0_out_inferred__0/i___0_carry__1_n_7\,
      I4 => \i___112_carry__0_i_10_n_0\,
      O => \i___112_carry__1_i_4_n_0\
    );
\i___112_carry__1_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A665599A599AA665"
    )
        port map (
      I0 => \i___112_carry__1_i_1_n_0\,
      I1 => \p_0_out_inferred__0/i___106_carry_n_0\,
      I2 => \p_0_out_inferred__0/i___38_carry__1_n_6\,
      I3 => \p_0_out_inferred__0/i___74_carry__0_n_6\,
      I4 => \p_0_out_inferred__0/i___0_carry__2_n_7\,
      I5 => \i___112_carry__1_i_10_n_0\,
      O => \i___112_carry__1_i_5_n_0\
    );
\i___112_carry__1_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9669699669969669"
    )
        port map (
      I0 => \i___112_carry__1_i_2_n_0\,
      I1 => \i___112_carry__1_i_11_n_0\,
      I2 => \p_0_out_inferred__0/i___74_carry__0_n_6\,
      I3 => \p_0_out_inferred__0/i___106_carry_n_0\,
      I4 => \p_0_out_inferred__0/i___38_carry__1_n_6\,
      I5 => \p_0_out_inferred__0/i___0_carry__1_n_4\,
      O => \i___112_carry__1_i_6_n_0\
    );
\i___112_carry__1_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A665599A599AA665"
    )
        port map (
      I0 => \i___112_carry__1_i_3_n_0\,
      I1 => \p_0_out_inferred__0/i___106_carry_n_0\,
      I2 => \p_0_out_inferred__0/i___38_carry__0_n_4\,
      I3 => \p_0_out_inferred__0/i___74_carry_n_4\,
      I4 => \p_0_out_inferred__0/i___0_carry__1_n_5\,
      I5 => \i___112_carry__1_i_12_n_0\,
      O => \i___112_carry__1_i_7_n_0\
    );
\i___112_carry__1_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E8818117177E7EE8"
    )
        port map (
      I0 => \p_0_out_inferred__0/i___0_carry__1_n_7\,
      I1 => \i___112_carry__1_i_13_n_0\,
      I2 => \p_0_out_inferred__0/i___74_carry_n_5\,
      I3 => \p_0_out_inferred__0/i___38_carry__0_n_5\,
      I4 => \p_0_out_inferred__0/i___106_carry_n_5\,
      I5 => \i___112_carry__1_i_14_n_0\,
      O => \i___112_carry__1_i_8_n_0\
    );
\i___112_carry__1_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_0_out_inferred__0/i___74_carry_n_4\,
      I1 => \p_0_out_inferred__0/i___106_carry_n_0\,
      I2 => \p_0_out_inferred__0/i___38_carry__0_n_4\,
      O => \i___112_carry__1_i_9_n_0\
    );
\i___112_carry__2_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E800FFE8FFE8E800"
    )
        port map (
      I0 => \p_0_out_inferred__0/i___74_carry__1_n_7\,
      I1 => \p_0_out_inferred__0/i___38_carry__2_n_7\,
      I2 => \p_0_out_inferred__0/i___106_carry_n_0\,
      I3 => \p_0_out_inferred__0/i___0_carry__2_n_4\,
      I4 => \p_0_out_inferred__0/i___38_carry__2_n_6\,
      I5 => \p_0_out_inferred__0/i___74_carry__1_n_6\,
      O => \i___112_carry__2_i_1_n_0\
    );
\i___112_carry__2_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_0_out_inferred__0/i___74_carry__1_n_7\,
      I1 => \p_0_out_inferred__0/i___38_carry__2_n_7\,
      I2 => \p_0_out_inferred__0/i___106_carry_n_0\,
      O => \i___112_carry__2_i_10_n_0\
    );
\i___112_carry__2_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_0_out_inferred__0/i___74_carry__0_n_4\,
      I1 => \p_0_out_inferred__0/i___106_carry_n_0\,
      I2 => \p_0_out_inferred__0/i___38_carry__1_n_4\,
      O => \i___112_carry__2_i_11_n_0\
    );
\i___112_carry__2_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FE808F0E8F0EFE80"
    )
        port map (
      I0 => \p_0_out_inferred__0/i___74_carry__0_n_4\,
      I1 => \p_0_out_inferred__0/i___38_carry__1_n_4\,
      I2 => \p_0_out_inferred__0/i___106_carry_n_0\,
      I3 => \p_0_out_inferred__0/i___0_carry__2_n_5\,
      I4 => \p_0_out_inferred__0/i___38_carry__2_n_7\,
      I5 => \p_0_out_inferred__0/i___74_carry__1_n_7\,
      O => \i___112_carry__2_i_2_n_0\
    );
\i___112_carry__2_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"D554FE80FE80D554"
    )
        port map (
      I0 => \p_0_out_inferred__0/i___106_carry_n_0\,
      I1 => \p_0_out_inferred__0/i___38_carry__1_n_5\,
      I2 => \p_0_out_inferred__0/i___74_carry__0_n_5\,
      I3 => \p_0_out_inferred__0/i___0_carry__2_n_6\,
      I4 => \p_0_out_inferred__0/i___38_carry__1_n_4\,
      I5 => \p_0_out_inferred__0/i___74_carry__0_n_4\,
      O => \i___112_carry__2_i_3_n_0\
    );
\i___112_carry__2_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"D554FE80FE80D554"
    )
        port map (
      I0 => \p_0_out_inferred__0/i___106_carry_n_0\,
      I1 => \p_0_out_inferred__0/i___38_carry__1_n_6\,
      I2 => \p_0_out_inferred__0/i___74_carry__0_n_6\,
      I3 => \p_0_out_inferred__0/i___0_carry__2_n_7\,
      I4 => \p_0_out_inferred__0/i___38_carry__1_n_5\,
      I5 => \p_0_out_inferred__0/i___74_carry__0_n_5\,
      O => \i___112_carry__2_i_4_n_0\
    );
\i___112_carry__2_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9669699669966996"
    )
        port map (
      I0 => \i___112_carry__2_i_1_n_0\,
      I1 => \p_0_out_inferred__0/i___0_carry__3_n_7\,
      I2 => \p_0_out_inferred__0/i___38_carry__2_n_5\,
      I3 => \p_0_out_inferred__0/i___74_carry__1_n_5\,
      I4 => \p_0_out_inferred__0/i___74_carry__1_n_6\,
      I5 => \p_0_out_inferred__0/i___38_carry__2_n_6\,
      O => \i___112_carry__2_i_5_n_0\
    );
\i___112_carry__2_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"566AA995A995566A"
    )
        port map (
      I0 => \i___112_carry__2_i_2_n_0\,
      I1 => \p_0_out_inferred__0/i___74_carry__1_n_7\,
      I2 => \p_0_out_inferred__0/i___38_carry__2_n_7\,
      I3 => \p_0_out_inferred__0/i___106_carry_n_0\,
      I4 => \p_0_out_inferred__0/i___0_carry__2_n_4\,
      I5 => \i___112_carry__2_i_9_n_0\,
      O => \i___112_carry__2_i_6_n_0\
    );
\i___112_carry__2_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6A5695A995A96A56"
    )
        port map (
      I0 => \i___112_carry__2_i_3_n_0\,
      I1 => \p_0_out_inferred__0/i___74_carry__0_n_4\,
      I2 => \p_0_out_inferred__0/i___38_carry__1_n_4\,
      I3 => \p_0_out_inferred__0/i___106_carry_n_0\,
      I4 => \p_0_out_inferred__0/i___0_carry__2_n_5\,
      I5 => \i___112_carry__2_i_10_n_0\,
      O => \i___112_carry__2_i_7_n_0\
    );
\i___112_carry__2_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A665599A599AA665"
    )
        port map (
      I0 => \i___112_carry__2_i_4_n_0\,
      I1 => \p_0_out_inferred__0/i___106_carry_n_0\,
      I2 => \p_0_out_inferred__0/i___38_carry__1_n_5\,
      I3 => \p_0_out_inferred__0/i___74_carry__0_n_5\,
      I4 => \p_0_out_inferred__0/i___0_carry__2_n_6\,
      I5 => \i___112_carry__2_i_11_n_0\,
      O => \i___112_carry__2_i_8_n_0\
    );
\i___112_carry__2_i_9\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \p_0_out_inferred__0/i___74_carry__1_n_6\,
      I1 => \p_0_out_inferred__0/i___38_carry__2_n_6\,
      O => \i___112_carry__2_i_9_n_0\
    );
\i___112_carry__3_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40D5D540"
    )
        port map (
      I0 => \p_0_out_inferred__0/i___0_carry__3_n_0\,
      I1 => \p_0_out_inferred__0/i___38_carry__3_n_7\,
      I2 => \p_0_out_inferred__0/i___74_carry__2_n_7\,
      I3 => \p_0_out_inferred__0/i___74_carry__2_n_6\,
      I4 => \p_0_out_inferred__0/i___38_carry__3_n_6\,
      O => \i___112_carry__3_i_1_n_0\
    );
\i___112_carry__3_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BE282828"
    )
        port map (
      I0 => \p_0_out_inferred__0/i___0_carry__3_n_5\,
      I1 => \p_0_out_inferred__0/i___38_carry__3_n_7\,
      I2 => \p_0_out_inferred__0/i___74_carry__2_n_7\,
      I3 => \p_0_out_inferred__0/i___74_carry__1_n_4\,
      I4 => \p_0_out_inferred__0/i___38_carry__2_n_4\,
      O => \i___112_carry__3_i_2_n_0\
    );
\i___112_carry__3_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BE282828"
    )
        port map (
      I0 => \p_0_out_inferred__0/i___0_carry__3_n_6\,
      I1 => \p_0_out_inferred__0/i___38_carry__2_n_4\,
      I2 => \p_0_out_inferred__0/i___74_carry__1_n_4\,
      I3 => \p_0_out_inferred__0/i___74_carry__1_n_5\,
      I4 => \p_0_out_inferred__0/i___38_carry__2_n_5\,
      O => \i___112_carry__3_i_3_n_0\
    );
\i___112_carry__3_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BE282828"
    )
        port map (
      I0 => \p_0_out_inferred__0/i___0_carry__3_n_7\,
      I1 => \p_0_out_inferred__0/i___38_carry__2_n_5\,
      I2 => \p_0_out_inferred__0/i___74_carry__1_n_5\,
      I3 => \p_0_out_inferred__0/i___74_carry__1_n_6\,
      I4 => \p_0_out_inferred__0/i___38_carry__2_n_6\,
      O => \i___112_carry__3_i_4_n_0\
    );
\i___112_carry__3_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6999966696666999"
    )
        port map (
      I0 => \i___112_carry__3_i_1_n_0\,
      I1 => \p_0_out_inferred__0/i___0_carry__3_n_0\,
      I2 => \p_0_out_inferred__0/i___38_carry__3_n_6\,
      I3 => \p_0_out_inferred__0/i___74_carry__2_n_6\,
      I4 => \p_0_out_inferred__0/i___74_carry__2_n_5\,
      I5 => \p_0_out_inferred__0/i___38_carry__3_n_1\,
      O => \i___112_carry__3_i_5_n_0\
    );
\i___112_carry__3_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6999966696666999"
    )
        port map (
      I0 => \i___112_carry__3_i_2_n_0\,
      I1 => \p_0_out_inferred__0/i___0_carry__3_n_0\,
      I2 => \p_0_out_inferred__0/i___38_carry__3_n_7\,
      I3 => \p_0_out_inferred__0/i___74_carry__2_n_7\,
      I4 => \p_0_out_inferred__0/i___74_carry__2_n_6\,
      I5 => \p_0_out_inferred__0/i___38_carry__3_n_6\,
      O => \i___112_carry__3_i_6_n_0\
    );
\i___112_carry__3_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9669699669966996"
    )
        port map (
      I0 => \i___112_carry__3_i_3_n_0\,
      I1 => \p_0_out_inferred__0/i___0_carry__3_n_5\,
      I2 => \p_0_out_inferred__0/i___38_carry__3_n_7\,
      I3 => \p_0_out_inferred__0/i___74_carry__2_n_7\,
      I4 => \p_0_out_inferred__0/i___74_carry__1_n_4\,
      I5 => \p_0_out_inferred__0/i___38_carry__2_n_4\,
      O => \i___112_carry__3_i_7_n_0\
    );
\i___112_carry__3_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9669699669966996"
    )
        port map (
      I0 => \i___112_carry__3_i_4_n_0\,
      I1 => \p_0_out_inferred__0/i___0_carry__3_n_6\,
      I2 => \p_0_out_inferred__0/i___38_carry__2_n_4\,
      I3 => \p_0_out_inferred__0/i___74_carry__1_n_4\,
      I4 => \p_0_out_inferred__0/i___74_carry__1_n_5\,
      I5 => \p_0_out_inferred__0/i___38_carry__2_n_5\,
      O => \i___112_carry__3_i_8_n_0\
    );
\i___112_carry__4_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D444"
    )
        port map (
      I0 => \p_0_out_inferred__0/i___0_carry__3_n_0\,
      I1 => \p_0_out_inferred__0/i___74_carry__2_n_4\,
      I2 => \p_0_out_inferred__0/i___74_carry__2_n_5\,
      I3 => \p_0_out_inferred__0/i___38_carry__3_n_1\,
      O => \i___112_carry__4_i_1_n_0\
    );
\i___112_carry__4_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40D5D540"
    )
        port map (
      I0 => \p_0_out_inferred__0/i___0_carry__3_n_0\,
      I1 => \p_0_out_inferred__0/i___38_carry__3_n_6\,
      I2 => \p_0_out_inferred__0/i___74_carry__2_n_6\,
      I3 => \p_0_out_inferred__0/i___74_carry__2_n_5\,
      I4 => \p_0_out_inferred__0/i___38_carry__3_n_1\,
      O => \i___112_carry__4_i_2_n_0\
    );
\i___112_carry__4_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \p_0_out_inferred__0/i___0_carry__3_n_0\,
      I1 => \i___112_carry__4_i_6_n_3\,
      O => \i___112_carry__4_i_3_n_0\
    );
\i___112_carry__4_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"807F07F8"
    )
        port map (
      I0 => \p_0_out_inferred__0/i___38_carry__3_n_1\,
      I1 => \p_0_out_inferred__0/i___74_carry__2_n_5\,
      I2 => \p_0_out_inferred__0/i___74_carry__2_n_4\,
      I3 => \i___112_carry__4_i_6_n_3\,
      I4 => \p_0_out_inferred__0/i___0_carry__3_n_0\,
      O => \i___112_carry__4_i_4_n_0\
    );
\i___112_carry__4_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"96696969"
    )
        port map (
      I0 => \i___112_carry__4_i_2_n_0\,
      I1 => \p_0_out_inferred__0/i___74_carry__2_n_4\,
      I2 => \p_0_out_inferred__0/i___0_carry__3_n_0\,
      I3 => \p_0_out_inferred__0/i___74_carry__2_n_5\,
      I4 => \p_0_out_inferred__0/i___38_carry__3_n_1\,
      O => \i___112_carry__4_i_5_n_0\
    );
\i___112_carry__4_i_6\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__0/i___74_carry__2_n_0\,
      CO(3 downto 1) => \NLW_i___112_carry__4_i_6_CO_UNCONNECTED\(3 downto 1),
      CO(0) => \i___112_carry__4_i_6_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_i___112_carry__4_i_6_O_UNCONNECTED\(3 downto 0),
      S(3 downto 0) => B"0001"
    );
\i___112_carry_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BE282828"
    )
        port map (
      I0 => \p_0_out_inferred__0/i___0_carry_n_4\,
      I1 => \p_0_out_inferred__0/i___38_carry_n_6\,
      I2 => data_in(10),
      I3 => data_in(9),
      I4 => data_in(0),
      O => \i___112_carry_i_1_n_0\
    );
\i___112_carry_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => \p_0_out_inferred__0/i___0_carry_n_5\,
      I1 => data_in(0),
      I2 => data_in(9),
      O => \i___112_carry_i_2_n_0\
    );
\i___112_carry_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => data_in(8),
      I1 => \p_0_out_inferred__0/i___0_carry_n_6\,
      O => \i___112_carry_i_3_n_0\
    );
\i___112_carry_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => data_in(7),
      I1 => data_in(0),
      O => \i___112_carry_i_4_n_0\
    );
\i___112_carry_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9669699669966996"
    )
        port map (
      I0 => \i___112_carry_i_1_n_0\,
      I1 => \p_0_out_inferred__0/i___0_carry__0_n_7\,
      I2 => \p_0_out_inferred__0/i___38_carry_n_5\,
      I3 => data_in(11),
      I4 => data_in(10),
      I5 => \p_0_out_inferred__0/i___38_carry_n_6\,
      O => \i___112_carry_i_5_n_0\
    );
\i___112_carry_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9669699669966996"
    )
        port map (
      I0 => \i___112_carry_i_2_n_0\,
      I1 => \p_0_out_inferred__0/i___0_carry_n_4\,
      I2 => \p_0_out_inferred__0/i___38_carry_n_6\,
      I3 => data_in(10),
      I4 => data_in(9),
      I5 => data_in(0),
      O => \i___112_carry_i_6_n_0\
    );
\i___112_carry_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \p_0_out_inferred__0/i___0_carry_n_5\,
      I1 => data_in(0),
      I2 => data_in(9),
      I3 => \i___112_carry_i_3_n_0\,
      O => \i___112_carry_i_7_n_0\
    );
\i___112_carry_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9666"
    )
        port map (
      I0 => data_in(8),
      I1 => \p_0_out_inferred__0/i___0_carry_n_6\,
      I2 => data_in(0),
      I3 => data_in(7),
      O => \i___112_carry_i_8_n_0\
    );
\i___119_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => data_in(4),
      I1 => data_in(6),
      O => \i___119_carry__0_i_1_n_0\
    );
\i___119_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => data_in(3),
      I1 => data_in(5),
      O => \i___119_carry__0_i_2_n_0\
    );
\i___119_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => data_in(2),
      I1 => data_in(4),
      O => \i___119_carry__0_i_3_n_0\
    );
\i___119_carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => data_in(1),
      I1 => data_in(3),
      O => \i___119_carry__0_i_4_n_0\
    );
\i___119_carry__0_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D22D"
    )
        port map (
      I0 => data_in(6),
      I1 => data_in(4),
      I2 => data_in(5),
      I3 => data_in(7),
      O => \i___119_carry__0_i_5_n_0\
    );
\i___119_carry__0_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D22D"
    )
        port map (
      I0 => data_in(5),
      I1 => data_in(3),
      I2 => data_in(4),
      I3 => data_in(6),
      O => \i___119_carry__0_i_6_n_0\
    );
\i___119_carry__0_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D22D"
    )
        port map (
      I0 => data_in(4),
      I1 => data_in(2),
      I2 => data_in(3),
      I3 => data_in(5),
      O => \i___119_carry__0_i_7_n_0\
    );
\i___119_carry__0_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D22D"
    )
        port map (
      I0 => data_in(3),
      I1 => data_in(1),
      I2 => data_in(2),
      I3 => data_in(4),
      O => \i___119_carry__0_i_8_n_0\
    );
\i___119_carry__1_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => data_in(8),
      I1 => data_in(10),
      O => \i___119_carry__1_i_1_n_0\
    );
\i___119_carry__1_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => data_in(7),
      I1 => data_in(9),
      O => \i___119_carry__1_i_2_n_0\
    );
\i___119_carry__1_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => data_in(6),
      I1 => data_in(8),
      O => \i___119_carry__1_i_3_n_0\
    );
\i___119_carry__1_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => data_in(5),
      I1 => data_in(7),
      O => \i___119_carry__1_i_4_n_0\
    );
\i___119_carry__1_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D22D"
    )
        port map (
      I0 => data_in(10),
      I1 => data_in(8),
      I2 => data_in(9),
      I3 => data_in(11),
      O => \i___119_carry__1_i_5_n_0\
    );
\i___119_carry__1_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D22D"
    )
        port map (
      I0 => data_in(9),
      I1 => data_in(7),
      I2 => data_in(8),
      I3 => data_in(10),
      O => \i___119_carry__1_i_6_n_0\
    );
\i___119_carry__1_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D22D"
    )
        port map (
      I0 => data_in(8),
      I1 => data_in(6),
      I2 => data_in(7),
      I3 => data_in(9),
      O => \i___119_carry__1_i_7_n_0\
    );
\i___119_carry__1_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D22D"
    )
        port map (
      I0 => data_in(7),
      I1 => data_in(5),
      I2 => data_in(6),
      I3 => data_in(8),
      O => \i___119_carry__1_i_8_n_0\
    );
\i___119_carry__2_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => data_in(12),
      I1 => data_in(14),
      O => \i___119_carry__2_i_1_n_0\
    );
\i___119_carry__2_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => data_in(11),
      I1 => data_in(13),
      O => \i___119_carry__2_i_2_n_0\
    );
\i___119_carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => data_in(10),
      I1 => data_in(12),
      O => \i___119_carry__2_i_3_n_0\
    );
\i___119_carry__2_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => data_in(9),
      I1 => data_in(11),
      O => \i___119_carry__2_i_4_n_0\
    );
\i___119_carry__2_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2DD2"
    )
        port map (
      I0 => data_in(14),
      I1 => data_in(12),
      I2 => data_in(15),
      I3 => data_in(13),
      O => \i___119_carry__2_i_5_n_0\
    );
\i___119_carry__2_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D22D"
    )
        port map (
      I0 => data_in(13),
      I1 => data_in(11),
      I2 => data_in(12),
      I3 => data_in(14),
      O => \i___119_carry__2_i_6_n_0\
    );
\i___119_carry__2_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D22D"
    )
        port map (
      I0 => data_in(12),
      I1 => data_in(10),
      I2 => data_in(11),
      I3 => data_in(13),
      O => \i___119_carry__2_i_7_n_0\
    );
\i___119_carry__2_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D22D"
    )
        port map (
      I0 => data_in(11),
      I1 => data_in(9),
      I2 => data_in(10),
      I3 => data_in(12),
      O => \i___119_carry__2_i_8_n_0\
    );
\i___119_carry__3_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(15),
      O => \i___119_carry__3_i_1_n_0\
    );
\i___119_carry__3_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"1E"
    )
        port map (
      I0 => data_in(15),
      I1 => data_in(13),
      I2 => data_in(14),
      O => \i___119_carry__3_i_2_n_0\
    );
\i___119_carry_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(2),
      O => \i___119_carry_i_1_n_0\
    );
\i___119_carry_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"69"
    )
        port map (
      I0 => data_in(1),
      I1 => data_in(3),
      I2 => data_in(2),
      O => \i___119_carry_i_2_n_0\
    );
\i___119_carry_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(2),
      I1 => data_in(0),
      O => \i___119_carry_i_3_n_0\
    );
\i___119_carry_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(1),
      O => \i___119_carry_i_4_n_0\
    );
\i___169_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \p_0_out_inferred__1/i__carry__1_n_4\,
      I1 => data_in(7),
      O => \i___169_carry__0_i_1_n_0\
    );
\i___169_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \p_0_out_inferred__1/i__carry__1_n_5\,
      I1 => data_in(6),
      O => \i___169_carry__0_i_2_n_0\
    );
\i___169_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \p_0_out_inferred__1/i__carry__1_n_6\,
      I1 => data_in(5),
      O => \i___169_carry__0_i_3_n_0\
    );
\i___169_carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \p_0_out_inferred__1/i__carry__1_n_7\,
      I1 => data_in(4),
      O => \i___169_carry__0_i_4_n_0\
    );
\i___169_carry__1_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(10),
      O => \i___169_carry__1_i_1_n_0\
    );
\i___169_carry__1_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"69"
    )
        port map (
      I0 => \p_0_out_inferred__1/i__carry__2_n_4\,
      I1 => data_in(11),
      I2 => data_in(10),
      O => \i___169_carry__1_i_2_n_0\
    );
\i___169_carry__1_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(10),
      I1 => \p_0_out_inferred__1/i__carry__2_n_5\,
      O => \i___169_carry__1_i_3_n_0\
    );
\i___169_carry__1_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \p_0_out_inferred__1/i__carry__2_n_6\,
      I1 => data_in(9),
      O => \i___169_carry__1_i_4_n_0\
    );
\i___169_carry__1_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \p_0_out_inferred__1/i__carry__2_n_7\,
      I1 => data_in(8),
      O => \i___169_carry__1_i_5_n_0\
    );
\i___169_carry__2_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_179_out_carry_n_7,
      I1 => \p_0_out_inferred__1/i__carry__3_n_6\,
      O => \i___169_carry__2_i_1_n_0\
    );
\i___169_carry__2_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => data_in(12),
      I1 => \p_0_out_inferred__1/i__carry__3_n_7\,
      O => \i___169_carry__2_i_2_n_0\
    );
\i___169_carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => data_in(11),
      I1 => \p_0_out_inferred__1/i__carry__2_n_4\,
      O => \i___169_carry__2_i_3_n_0\
    );
\i___169_carry__2_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => \p_0_out_inferred__1/i__carry__3_n_1\,
      I1 => \p_0_out_inferred__1/i___36_carry_n_6\,
      I2 => \p_0_out_inferred__1/i___36_carry_n_5\,
      O => \i___169_carry__2_i_4_n_0\
    );
\i___169_carry__2_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => \p_0_out_inferred__1/i__carry__3_n_6\,
      I1 => p_179_out_carry_n_7,
      I2 => \p_0_out_inferred__1/i__carry__3_n_1\,
      I3 => \p_0_out_inferred__1/i___36_carry_n_6\,
      O => \i___169_carry__2_i_5_n_0\
    );
\i___169_carry__2_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => \p_0_out_inferred__1/i__carry__3_n_7\,
      I1 => data_in(12),
      I2 => \p_0_out_inferred__1/i__carry__3_n_6\,
      I3 => p_179_out_carry_n_7,
      O => \i___169_carry__2_i_6_n_0\
    );
\i___169_carry__2_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E11E"
    )
        port map (
      I0 => \p_0_out_inferred__1/i__carry__2_n_4\,
      I1 => data_in(11),
      I2 => \p_0_out_inferred__1/i__carry__3_n_7\,
      I3 => data_in(12),
      O => \i___169_carry__2_i_7_n_0\
    );
\i___169_carry__3_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___36_carry_n_0\,
      O => \i___169_carry__3_i_1_n_0\
    );
\i___169_carry_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \p_0_out_inferred__1/i__carry__0_n_4\,
      I1 => data_in(3),
      O => \i___169_carry_i_1_n_0\
    );
\i___169_carry_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \p_0_out_inferred__1/i__carry__0_n_5\,
      I1 => data_in(2),
      O => \i___169_carry_i_2_n_0\
    );
\i___169_carry_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \p_0_out_inferred__1/i__carry__0_n_6\,
      I1 => data_in(1),
      O => \i___169_carry_i_3_n_0\
    );
\i___169_carry_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \p_0_out_inferred__1/i__carry__0_n_7\,
      I1 => data_in(0),
      O => \i___169_carry_i_4_n_0\
    );
\i___221_carry__0_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE8E800"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___169_carry__1_n_7\,
      I1 => \p_0_out_inferred__1/i___80_carry_n_4\,
      I2 => data_in(0),
      I3 => \i___221_carry__0_i_9_n_0\,
      I4 => \p_0_out_inferred__1/i___42_carry__0_n_4\,
      O => \i___221_carry__0_i_1_n_0\
    );
\i___221_carry__0_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___119_carry_n_5\,
      I1 => \p_0_out_inferred__1/i___80_carry__0_n_6\,
      I2 => \p_0_out_inferred__1/i___169_carry__1_n_5\,
      O => \i___221_carry__0_i_10_n_0\
    );
\i___221_carry__0_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => data_in(0),
      I1 => \p_0_out_inferred__1/i___80_carry_n_4\,
      I2 => \p_0_out_inferred__1/i___169_carry__1_n_7\,
      O => \i___221_carry__0_i_11_n_0\
    );
\i___221_carry__0_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EBBE822882288228"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___42_carry__0_n_5\,
      I1 => \p_0_out_inferred__1/i___169_carry__1_n_7\,
      I2 => \p_0_out_inferred__1/i___80_carry_n_4\,
      I3 => data_in(0),
      I4 => \p_0_out_inferred__1/i___169_carry__0_n_4\,
      I5 => \p_0_out_inferred__1/i___80_carry_n_5\,
      O => \i___221_carry__0_i_2_n_0\
    );
\i___221_carry__0_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BE282828"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___42_carry__0_n_6\,
      I1 => \p_0_out_inferred__1/i___80_carry_n_5\,
      I2 => \p_0_out_inferred__1/i___169_carry__0_n_4\,
      I3 => \p_0_out_inferred__1/i___169_carry__0_n_5\,
      I4 => \p_0_out_inferred__1/i___80_carry_n_6\,
      O => \i___221_carry__0_i_3_n_0\
    );
\i___221_carry__0_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BE282828"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___42_carry__0_n_7\,
      I1 => \p_0_out_inferred__1/i___80_carry_n_6\,
      I2 => \p_0_out_inferred__1/i___169_carry__0_n_5\,
      I3 => \p_0_out_inferred__1/i___169_carry__0_n_6\,
      I4 => data_in(0),
      O => \i___221_carry__0_i_4_n_0\
    );
\i___221_carry__0_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"566AA995A995566A"
    )
        port map (
      I0 => \i___221_carry__0_i_1_n_0\,
      I1 => \p_0_out_inferred__1/i___119_carry_n_6\,
      I2 => \p_0_out_inferred__1/i___80_carry__0_n_7\,
      I3 => \p_0_out_inferred__1/i___169_carry__1_n_6\,
      I4 => \p_0_out_inferred__1/i___42_carry__1_n_7\,
      I5 => \i___221_carry__0_i_10_n_0\,
      O => \i___221_carry__0_i_5_n_0\
    );
\i___221_carry__0_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \i___221_carry__0_i_2_n_0\,
      I1 => \p_0_out_inferred__1/i___42_carry__0_n_4\,
      I2 => \i___221_carry__0_i_9_n_0\,
      I3 => \p_0_out_inferred__1/i___169_carry__1_n_7\,
      I4 => \p_0_out_inferred__1/i___80_carry_n_4\,
      I5 => data_in(0),
      O => \i___221_carry__0_i_6_n_0\
    );
\i___221_carry__0_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"69969696"
    )
        port map (
      I0 => \i___221_carry__0_i_3_n_0\,
      I1 => \p_0_out_inferred__1/i___42_carry__0_n_5\,
      I2 => \i___221_carry__0_i_11_n_0\,
      I3 => \p_0_out_inferred__1/i___169_carry__0_n_4\,
      I4 => \p_0_out_inferred__1/i___80_carry_n_5\,
      O => \i___221_carry__0_i_7_n_0\
    );
\i___221_carry__0_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9669699669966996"
    )
        port map (
      I0 => \i___221_carry__0_i_4_n_0\,
      I1 => \p_0_out_inferred__1/i___42_carry__0_n_6\,
      I2 => \p_0_out_inferred__1/i___80_carry_n_5\,
      I3 => \p_0_out_inferred__1/i___169_carry__0_n_4\,
      I4 => \p_0_out_inferred__1/i___169_carry__0_n_5\,
      I5 => \p_0_out_inferred__1/i___80_carry_n_6\,
      O => \i___221_carry__0_i_8_n_0\
    );
\i___221_carry__0_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___119_carry_n_6\,
      I1 => \p_0_out_inferred__1/i___80_carry__0_n_7\,
      I2 => \p_0_out_inferred__1/i___169_carry__1_n_6\,
      O => \i___221_carry__0_i_9_n_0\
    );
\i___221_carry__1_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE8E800"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___119_carry__0_n_7\,
      I1 => \p_0_out_inferred__1/i___80_carry__0_n_4\,
      I2 => \p_0_out_inferred__1/i___169_carry__2_n_7\,
      I3 => \p_0_out_inferred__1/i___42_carry__1_n_4\,
      I4 => \i___221_carry__1_i_9_n_0\,
      O => \i___221_carry__1_i_1_n_0\
    );
\i___221_carry__1_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___119_carry__0_n_7\,
      I1 => \p_0_out_inferred__1/i___80_carry__0_n_4\,
      I2 => \p_0_out_inferred__1/i___169_carry__2_n_7\,
      O => \i___221_carry__1_i_10_n_0\
    );
\i___221_carry__1_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___119_carry_n_4\,
      I1 => \p_0_out_inferred__1/i___80_carry__0_n_5\,
      I2 => \p_0_out_inferred__1/i___169_carry__1_n_4\,
      O => \i___221_carry__1_i_11_n_0\
    );
\i___221_carry__1_i_12\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___119_carry__0_n_5\,
      I1 => \p_0_out_inferred__1/i___80_carry__1_n_6\,
      I2 => \p_0_out_inferred__1/i___169_carry__2_n_5\,
      O => \i___221_carry__1_i_12_n_0\
    );
\i___221_carry__1_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE8E800"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___119_carry_n_4\,
      I1 => \p_0_out_inferred__1/i___80_carry__0_n_5\,
      I2 => \p_0_out_inferred__1/i___169_carry__1_n_4\,
      I3 => \p_0_out_inferred__1/i___42_carry__1_n_5\,
      I4 => \i___221_carry__1_i_10_n_0\,
      O => \i___221_carry__1_i_2_n_0\
    );
\i___221_carry__1_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE8E800"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___169_carry__1_n_5\,
      I1 => \p_0_out_inferred__1/i___80_carry__0_n_6\,
      I2 => \p_0_out_inferred__1/i___119_carry_n_5\,
      I3 => \i___221_carry__1_i_11_n_0\,
      I4 => \p_0_out_inferred__1/i___42_carry__1_n_6\,
      O => \i___221_carry__1_i_3_n_0\
    );
\i___221_carry__1_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE8E800"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___119_carry_n_6\,
      I1 => \p_0_out_inferred__1/i___80_carry__0_n_7\,
      I2 => \p_0_out_inferred__1/i___169_carry__1_n_6\,
      I3 => \p_0_out_inferred__1/i___42_carry__1_n_7\,
      I4 => \i___221_carry__0_i_10_n_0\,
      O => \i___221_carry__1_i_4_n_0\
    );
\i___221_carry__1_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"566AA995A995566A"
    )
        port map (
      I0 => \i___221_carry__1_i_1_n_0\,
      I1 => \p_0_out_inferred__1/i___119_carry__0_n_6\,
      I2 => \p_0_out_inferred__1/i___80_carry__1_n_7\,
      I3 => \p_0_out_inferred__1/i___169_carry__2_n_6\,
      I4 => \p_0_out_inferred__1/i___42_carry__2_n_7\,
      I5 => \i___221_carry__1_i_12_n_0\,
      O => \i___221_carry__1_i_5_n_0\
    );
\i___221_carry__1_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"566AA995A995566A"
    )
        port map (
      I0 => \i___221_carry__1_i_2_n_0\,
      I1 => \p_0_out_inferred__1/i___119_carry__0_n_7\,
      I2 => \p_0_out_inferred__1/i___80_carry__0_n_4\,
      I3 => \p_0_out_inferred__1/i___169_carry__2_n_7\,
      I4 => \p_0_out_inferred__1/i___42_carry__1_n_4\,
      I5 => \i___221_carry__1_i_9_n_0\,
      O => \i___221_carry__1_i_6_n_0\
    );
\i___221_carry__1_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"566AA995A995566A"
    )
        port map (
      I0 => \i___221_carry__1_i_3_n_0\,
      I1 => \p_0_out_inferred__1/i___119_carry_n_4\,
      I2 => \p_0_out_inferred__1/i___80_carry__0_n_5\,
      I3 => \p_0_out_inferred__1/i___169_carry__1_n_4\,
      I4 => \p_0_out_inferred__1/i___42_carry__1_n_5\,
      I5 => \i___221_carry__1_i_10_n_0\,
      O => \i___221_carry__1_i_7_n_0\
    );
\i___221_carry__1_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \i___221_carry__1_i_4_n_0\,
      I1 => \p_0_out_inferred__1/i___42_carry__1_n_6\,
      I2 => \i___221_carry__1_i_11_n_0\,
      I3 => \p_0_out_inferred__1/i___169_carry__1_n_5\,
      I4 => \p_0_out_inferred__1/i___80_carry__0_n_6\,
      I5 => \p_0_out_inferred__1/i___119_carry_n_5\,
      O => \i___221_carry__1_i_8_n_0\
    );
\i___221_carry__1_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___119_carry__0_n_6\,
      I1 => \p_0_out_inferred__1/i___80_carry__1_n_7\,
      I2 => \p_0_out_inferred__1/i___169_carry__2_n_6\,
      O => \i___221_carry__1_i_9_n_0\
    );
\i___221_carry__2_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE8E800"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___169_carry__3_n_7\,
      I1 => \p_0_out_inferred__1/i___80_carry__1_n_4\,
      I2 => \p_0_out_inferred__1/i___119_carry__1_n_7\,
      I3 => \i___221_carry__2_i_9_n_0\,
      I4 => \p_0_out_inferred__1/i___42_carry__2_n_4\,
      O => \i___221_carry__2_i_1_n_0\
    );
\i___221_carry__2_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___119_carry__1_n_7\,
      I1 => \p_0_out_inferred__1/i___80_carry__1_n_4\,
      I2 => \p_0_out_inferred__1/i___169_carry__3_n_7\,
      O => \i___221_carry__2_i_10_n_0\
    );
\i___221_carry__2_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___119_carry__0_n_4\,
      I1 => \p_0_out_inferred__1/i___80_carry__1_n_5\,
      I2 => \p_0_out_inferred__1/i___169_carry__2_n_4\,
      O => \i___221_carry__2_i_11_n_0\
    );
\i___221_carry__2_i_12\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___119_carry__1_n_5\,
      I1 => \p_0_out_inferred__1/i___80_carry__2_n_6\,
      I2 => \p_0_out_inferred__1/i___169_carry__3_n_1\,
      O => \i___221_carry__2_i_12_n_0\
    );
\i___221_carry__2_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE8E800"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___119_carry__0_n_4\,
      I1 => \p_0_out_inferred__1/i___80_carry__1_n_5\,
      I2 => \p_0_out_inferred__1/i___169_carry__2_n_4\,
      I3 => \p_0_out_inferred__1/i___42_carry__2_n_5\,
      I4 => \i___221_carry__2_i_10_n_0\,
      O => \i___221_carry__2_i_2_n_0\
    );
\i___221_carry__2_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE8E800"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___119_carry__0_n_5\,
      I1 => \p_0_out_inferred__1/i___80_carry__1_n_6\,
      I2 => \p_0_out_inferred__1/i___169_carry__2_n_5\,
      I3 => \p_0_out_inferred__1/i___42_carry__2_n_6\,
      I4 => \i___221_carry__2_i_11_n_0\,
      O => \i___221_carry__2_i_3_n_0\
    );
\i___221_carry__2_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE8E800"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___119_carry__0_n_6\,
      I1 => \p_0_out_inferred__1/i___80_carry__1_n_7\,
      I2 => \p_0_out_inferred__1/i___169_carry__2_n_6\,
      I3 => \p_0_out_inferred__1/i___42_carry__2_n_7\,
      I4 => \i___221_carry__1_i_12_n_0\,
      O => \i___221_carry__2_i_4_n_0\
    );
\i___221_carry__2_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"566AA995A995566A"
    )
        port map (
      I0 => \i___221_carry__2_i_1_n_0\,
      I1 => \p_0_out_inferred__1/i___119_carry__1_n_6\,
      I2 => \p_0_out_inferred__1/i___80_carry__2_n_7\,
      I3 => \p_0_out_inferred__1/i___169_carry__3_n_6\,
      I4 => \p_0_out_inferred__1/i___42_carry__3_n_7\,
      I5 => \i___221_carry__2_i_12_n_0\,
      O => \i___221_carry__2_i_5_n_0\
    );
\i___221_carry__2_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \i___221_carry__2_i_2_n_0\,
      I1 => \p_0_out_inferred__1/i___42_carry__2_n_4\,
      I2 => \i___221_carry__2_i_9_n_0\,
      I3 => \p_0_out_inferred__1/i___169_carry__3_n_7\,
      I4 => \p_0_out_inferred__1/i___80_carry__1_n_4\,
      I5 => \p_0_out_inferred__1/i___119_carry__1_n_7\,
      O => \i___221_carry__2_i_6_n_0\
    );
\i___221_carry__2_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"566AA995A995566A"
    )
        port map (
      I0 => \i___221_carry__2_i_3_n_0\,
      I1 => \p_0_out_inferred__1/i___119_carry__0_n_4\,
      I2 => \p_0_out_inferred__1/i___80_carry__1_n_5\,
      I3 => \p_0_out_inferred__1/i___169_carry__2_n_4\,
      I4 => \p_0_out_inferred__1/i___42_carry__2_n_5\,
      I5 => \i___221_carry__2_i_10_n_0\,
      O => \i___221_carry__2_i_7_n_0\
    );
\i___221_carry__2_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"566AA995A995566A"
    )
        port map (
      I0 => \i___221_carry__2_i_4_n_0\,
      I1 => \p_0_out_inferred__1/i___119_carry__0_n_5\,
      I2 => \p_0_out_inferred__1/i___80_carry__1_n_6\,
      I3 => \p_0_out_inferred__1/i___169_carry__2_n_5\,
      I4 => \p_0_out_inferred__1/i___42_carry__2_n_6\,
      I5 => \i___221_carry__2_i_11_n_0\,
      O => \i___221_carry__2_i_8_n_0\
    );
\i___221_carry__2_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___119_carry__1_n_6\,
      I1 => \p_0_out_inferred__1/i___80_carry__2_n_7\,
      I2 => \p_0_out_inferred__1/i___169_carry__3_n_6\,
      O => \i___221_carry__2_i_9_n_0\
    );
\i___221_carry__3_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40D5D540"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___42_carry__3_n_0\,
      I1 => \p_0_out_inferred__1/i___80_carry__2_n_4\,
      I2 => \p_0_out_inferred__1/i___119_carry__2_n_7\,
      I3 => \p_0_out_inferred__1/i___119_carry__2_n_6\,
      I4 => \p_0_out_inferred__1/i___80_carry__3_n_7\,
      O => \i___221_carry__3_i_1_n_0\
    );
\i___221_carry__3_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BE282828"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___42_carry__3_n_5\,
      I1 => \p_0_out_inferred__1/i___80_carry__2_n_4\,
      I2 => \p_0_out_inferred__1/i___119_carry__2_n_7\,
      I3 => \p_0_out_inferred__1/i___119_carry__1_n_4\,
      I4 => \p_0_out_inferred__1/i___80_carry__2_n_5\,
      O => \i___221_carry__3_i_2_n_0\
    );
\i___221_carry__3_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E800FFE8FFE8E800"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___119_carry__1_n_5\,
      I1 => \p_0_out_inferred__1/i___80_carry__2_n_6\,
      I2 => \p_0_out_inferred__1/i___169_carry__3_n_1\,
      I3 => \p_0_out_inferred__1/i___42_carry__3_n_6\,
      I4 => \p_0_out_inferred__1/i___80_carry__2_n_5\,
      I5 => \p_0_out_inferred__1/i___119_carry__1_n_4\,
      O => \i___221_carry__3_i_3_n_0\
    );
\i___221_carry__3_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE8E800"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___119_carry__1_n_6\,
      I1 => \p_0_out_inferred__1/i___80_carry__2_n_7\,
      I2 => \p_0_out_inferred__1/i___169_carry__3_n_6\,
      I3 => \p_0_out_inferred__1/i___42_carry__3_n_7\,
      I4 => \i___221_carry__2_i_12_n_0\,
      O => \i___221_carry__3_i_4_n_0\
    );
\i___221_carry__3_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6999966696666999"
    )
        port map (
      I0 => \i___221_carry__3_i_1_n_0\,
      I1 => \p_0_out_inferred__1/i___42_carry__3_n_0\,
      I2 => \p_0_out_inferred__1/i___80_carry__3_n_7\,
      I3 => \p_0_out_inferred__1/i___119_carry__2_n_6\,
      I4 => \p_0_out_inferred__1/i___119_carry__2_n_5\,
      I5 => \p_0_out_inferred__1/i___80_carry__3_n_6\,
      O => \i___221_carry__3_i_5_n_0\
    );
\i___221_carry__3_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6999966696666999"
    )
        port map (
      I0 => \i___221_carry__3_i_2_n_0\,
      I1 => \p_0_out_inferred__1/i___42_carry__3_n_0\,
      I2 => \p_0_out_inferred__1/i___80_carry__2_n_4\,
      I3 => \p_0_out_inferred__1/i___119_carry__2_n_7\,
      I4 => \p_0_out_inferred__1/i___119_carry__2_n_6\,
      I5 => \p_0_out_inferred__1/i___80_carry__3_n_7\,
      O => \i___221_carry__3_i_6_n_0\
    );
\i___221_carry__3_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9669699669966996"
    )
        port map (
      I0 => \i___221_carry__3_i_3_n_0\,
      I1 => \p_0_out_inferred__1/i___42_carry__3_n_5\,
      I2 => \p_0_out_inferred__1/i___80_carry__2_n_4\,
      I3 => \p_0_out_inferred__1/i___119_carry__2_n_7\,
      I4 => \p_0_out_inferred__1/i___119_carry__1_n_4\,
      I5 => \p_0_out_inferred__1/i___80_carry__2_n_5\,
      O => \i___221_carry__3_i_7_n_0\
    );
\i___221_carry__3_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"566AA995A995566A"
    )
        port map (
      I0 => \i___221_carry__3_i_4_n_0\,
      I1 => \p_0_out_inferred__1/i___119_carry__1_n_5\,
      I2 => \p_0_out_inferred__1/i___80_carry__2_n_6\,
      I3 => \p_0_out_inferred__1/i___169_carry__3_n_1\,
      I4 => \p_0_out_inferred__1/i___42_carry__3_n_6\,
      I5 => \i___221_carry__3_i_9_n_0\,
      O => \i___221_carry__3_i_8_n_0\
    );
\i___221_carry__3_i_9\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___119_carry__1_n_4\,
      I1 => \p_0_out_inferred__1/i___80_carry__2_n_5\,
      O => \i___221_carry__3_i_9_n_0\
    );
\i___221_carry__4_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"9F090909"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___80_carry__3_n_0\,
      I1 => \p_0_out_inferred__1/i___119_carry__3_n_7\,
      I2 => \p_0_out_inferred__1/i___42_carry__3_n_0\,
      I3 => \p_0_out_inferred__1/i___80_carry__3_n_5\,
      I4 => \p_0_out_inferred__1/i___119_carry__2_n_4\,
      O => \i___221_carry__4_i_1_n_0\
    );
\i___221_carry__4_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40D5D540"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___42_carry__3_n_0\,
      I1 => \p_0_out_inferred__1/i___80_carry__3_n_6\,
      I2 => \p_0_out_inferred__1/i___119_carry__2_n_5\,
      I3 => \p_0_out_inferred__1/i___119_carry__2_n_4\,
      I4 => \p_0_out_inferred__1/i___80_carry__3_n_5\,
      O => \i___221_carry__4_i_2_n_0\
    );
\i___221_carry__4_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"40D5D540"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___42_carry__3_n_0\,
      I1 => \p_0_out_inferred__1/i___80_carry__3_n_7\,
      I2 => \p_0_out_inferred__1/i___119_carry__2_n_6\,
      I3 => \p_0_out_inferred__1/i___119_carry__2_n_5\,
      I4 => \p_0_out_inferred__1/i___80_carry__3_n_6\,
      O => \i___221_carry__4_i_3_n_0\
    );
\i___221_carry__4_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"5656566A"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___119_carry__3_n_1\,
      I1 => \p_0_out_inferred__1/i___119_carry__3_n_6\,
      I2 => \p_0_out_inferred__1/i___42_carry__3_n_0\,
      I3 => \p_0_out_inferred__1/i___119_carry__3_n_7\,
      I4 => \p_0_out_inferred__1/i___80_carry__3_n_0\,
      O => \i___221_carry__4_i_4_n_0\
    );
\i___221_carry__4_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66699996"
    )
        port map (
      I0 => \i___221_carry__4_i_1_n_0\,
      I1 => \p_0_out_inferred__1/i___42_carry__3_n_0\,
      I2 => \p_0_out_inferred__1/i___80_carry__3_n_0\,
      I3 => \p_0_out_inferred__1/i___119_carry__3_n_7\,
      I4 => \p_0_out_inferred__1/i___119_carry__3_n_6\,
      O => \i___221_carry__4_i_5_n_0\
    );
\i___221_carry__4_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9669699669966996"
    )
        port map (
      I0 => \i___221_carry__4_i_2_n_0\,
      I1 => \p_0_out_inferred__1/i___80_carry__3_n_0\,
      I2 => \p_0_out_inferred__1/i___119_carry__3_n_7\,
      I3 => \p_0_out_inferred__1/i___42_carry__3_n_0\,
      I4 => \p_0_out_inferred__1/i___80_carry__3_n_5\,
      I5 => \p_0_out_inferred__1/i___119_carry__2_n_4\,
      O => \i___221_carry__4_i_6_n_0\
    );
\i___221_carry__4_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6999966696666999"
    )
        port map (
      I0 => \i___221_carry__4_i_3_n_0\,
      I1 => \p_0_out_inferred__1/i___42_carry__3_n_0\,
      I2 => \p_0_out_inferred__1/i___80_carry__3_n_6\,
      I3 => \p_0_out_inferred__1/i___119_carry__2_n_5\,
      I4 => \p_0_out_inferred__1/i___119_carry__2_n_4\,
      I5 => \p_0_out_inferred__1/i___80_carry__3_n_5\,
      O => \i___221_carry__4_i_7_n_0\
    );
\i___221_carry_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___42_carry_n_4\,
      I1 => data_in(0),
      I2 => \p_0_out_inferred__1/i___169_carry__0_n_6\,
      O => \i___221_carry_i_1_n_0\
    );
\i___221_carry_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___42_carry_n_5\,
      I1 => \p_0_out_inferred__1/i___169_carry__0_n_7\,
      O => \i___221_carry_i_2_n_0\
    );
\i___221_carry_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___42_carry_n_6\,
      I1 => \p_0_out_inferred__1/i___169_carry_n_4\,
      O => \i___221_carry_i_3_n_0\
    );
\i___221_carry_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => data_in(0),
      I1 => \p_0_out_inferred__1/i___169_carry_n_5\,
      O => \i___221_carry_i_4_n_0\
    );
\i___221_carry_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9669699669966996"
    )
        port map (
      I0 => \i___221_carry_i_1_n_0\,
      I1 => \p_0_out_inferred__1/i___42_carry__0_n_7\,
      I2 => \p_0_out_inferred__1/i___80_carry_n_6\,
      I3 => \p_0_out_inferred__1/i___169_carry__0_n_5\,
      I4 => \p_0_out_inferred__1/i___169_carry__0_n_6\,
      I5 => data_in(0),
      O => \i___221_carry_i_5_n_0\
    );
\i___221_carry_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___42_carry_n_4\,
      I1 => data_in(0),
      I2 => \p_0_out_inferred__1/i___169_carry__0_n_6\,
      I3 => \i___221_carry_i_2_n_0\,
      O => \i___221_carry_i_6_n_0\
    );
\i___221_carry_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9666"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___42_carry_n_5\,
      I1 => \p_0_out_inferred__1/i___169_carry__0_n_7\,
      I2 => \p_0_out_inferred__1/i___169_carry_n_4\,
      I3 => \p_0_out_inferred__1/i___42_carry_n_6\,
      O => \i___221_carry_i_7_n_0\
    );
\i___221_carry_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => \p_0_out_inferred__1/i___169_carry_n_5\,
      I1 => data_in(0),
      I2 => \p_0_out_inferred__1/i___169_carry_n_4\,
      I3 => \p_0_out_inferred__1/i___42_carry_n_6\,
      O => \i___221_carry_i_8_n_0\
    );
\i___36_carry_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(15),
      O => \i___36_carry_i_1_n_0\
    );
\i___36_carry_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(14),
      O => \i___36_carry_i_2_n_0\
    );
\i___38_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(5),
      I1 => data_in(7),
      O => \i___38_carry__0_i_1_n_0\
    );
\i___38_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(4),
      I1 => data_in(6),
      O => \i___38_carry__0_i_2_n_0\
    );
\i___38_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(3),
      I1 => data_in(5),
      O => \i___38_carry__0_i_3_n_0\
    );
\i___38_carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(2),
      I1 => data_in(4),
      O => \i___38_carry__0_i_4_n_0\
    );
\i___38_carry__1_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(9),
      I1 => data_in(11),
      O => \i___38_carry__1_i_1_n_0\
    );
\i___38_carry__1_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(8),
      I1 => data_in(10),
      O => \i___38_carry__1_i_2_n_0\
    );
\i___38_carry__1_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(7),
      I1 => data_in(9),
      O => \i___38_carry__1_i_3_n_0\
    );
\i___38_carry__1_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(6),
      I1 => data_in(8),
      O => \i___38_carry__1_i_4_n_0\
    );
\i___38_carry__2_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(13),
      I1 => data_in(15),
      O => \i___38_carry__2_i_1_n_0\
    );
\i___38_carry__2_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(12),
      I1 => data_in(14),
      O => \i___38_carry__2_i_2_n_0\
    );
\i___38_carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(11),
      I1 => data_in(13),
      O => \i___38_carry__2_i_3_n_0\
    );
\i___38_carry__2_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(10),
      I1 => data_in(12),
      O => \i___38_carry__2_i_4_n_0\
    );
\i___38_carry__3_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(15),
      O => \i___38_carry__3_i_1_n_0\
    );
\i___38_carry__3_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(14),
      O => \i___38_carry__3_i_2_n_0\
    );
\i___38_carry_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(1),
      I1 => data_in(3),
      O => \i___38_carry_i_1_n_0\
    );
\i___38_carry_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(0),
      I1 => data_in(2),
      O => \i___38_carry_i_2_n_0\
    );
\i___38_carry_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(1),
      O => \i___38_carry_i_3_n_0\
    );
\i___42_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(4),
      I1 => data_in(7),
      O => \i___42_carry__0_i_1_n_0\
    );
\i___42_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(3),
      I1 => data_in(6),
      O => \i___42_carry__0_i_2_n_0\
    );
\i___42_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(2),
      I1 => data_in(5),
      O => \i___42_carry__0_i_3_n_0\
    );
\i___42_carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(1),
      I1 => data_in(4),
      O => \i___42_carry__0_i_4_n_0\
    );
\i___42_carry__1_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(8),
      I1 => data_in(11),
      O => \i___42_carry__1_i_1_n_0\
    );
\i___42_carry__1_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(7),
      I1 => data_in(10),
      O => \i___42_carry__1_i_2_n_0\
    );
\i___42_carry__1_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(6),
      I1 => data_in(9),
      O => \i___42_carry__1_i_3_n_0\
    );
\i___42_carry__1_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(5),
      I1 => data_in(8),
      O => \i___42_carry__1_i_4_n_0\
    );
\i___42_carry__2_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(15),
      I1 => data_in(12),
      O => \i___42_carry__2_i_1_n_0\
    );
\i___42_carry__2_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(11),
      I1 => data_in(14),
      O => \i___42_carry__2_i_2_n_0\
    );
\i___42_carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(10),
      I1 => data_in(13),
      O => \i___42_carry__2_i_3_n_0\
    );
\i___42_carry__2_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(9),
      I1 => data_in(12),
      O => \i___42_carry__2_i_4_n_0\
    );
\i___42_carry__3_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(14),
      O => \i___42_carry__3_i_1_n_0\
    );
\i___42_carry__3_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(13),
      O => \i___42_carry__3_i_2_n_0\
    );
\i___42_carry_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(0),
      I1 => data_in(3),
      O => \i___42_carry_i_1_n_0\
    );
\i___42_carry_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(2),
      O => \i___42_carry_i_2_n_0\
    );
\i___42_carry_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(1),
      O => \i___42_carry_i_3_n_0\
    );
\i___74_carry__0_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(7),
      O => \i___74_carry__0_i_1_n_0\
    );
\i___74_carry__0_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(6),
      O => \i___74_carry__0_i_2_n_0\
    );
\i___74_carry__0_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(5),
      O => \i___74_carry__0_i_3_n_0\
    );
\i___74_carry__0_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(4),
      O => \i___74_carry__0_i_4_n_0\
    );
\i___74_carry__1_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(11),
      O => \i___74_carry__1_i_1_n_0\
    );
\i___74_carry__1_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(10),
      O => \i___74_carry__1_i_2_n_0\
    );
\i___74_carry__1_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(9),
      O => \i___74_carry__1_i_3_n_0\
    );
\i___74_carry__1_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(8),
      O => \i___74_carry__1_i_4_n_0\
    );
\i___74_carry__2_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(15),
      O => \i___74_carry__2_i_1_n_0\
    );
\i___74_carry__2_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(13),
      O => \i___74_carry__2_i_2_n_0\
    );
\i___74_carry__2_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(12),
      O => \i___74_carry__2_i_3_n_0\
    );
\i___74_carry_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(3),
      O => \i___74_carry_i_1_n_0\
    );
\i___74_carry_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(2),
      O => \i___74_carry_i_2_n_0\
    );
\i___74_carry_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(1),
      O => \i___74_carry_i_3_n_0\
    );
\i___80_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(4),
      I1 => data_in(7),
      O => \i___80_carry__0_i_1_n_0\
    );
\i___80_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(3),
      I1 => data_in(6),
      O => \i___80_carry__0_i_2_n_0\
    );
\i___80_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(2),
      I1 => data_in(5),
      O => \i___80_carry__0_i_3_n_0\
    );
\i___80_carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(1),
      I1 => data_in(4),
      O => \i___80_carry__0_i_4_n_0\
    );
\i___80_carry__1_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(8),
      I1 => data_in(11),
      O => \i___80_carry__1_i_1_n_0\
    );
\i___80_carry__1_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(7),
      I1 => data_in(10),
      O => \i___80_carry__1_i_2_n_0\
    );
\i___80_carry__1_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(6),
      I1 => data_in(9),
      O => \i___80_carry__1_i_3_n_0\
    );
\i___80_carry__1_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(5),
      I1 => data_in(8),
      O => \i___80_carry__1_i_4_n_0\
    );
\i___80_carry__2_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(15),
      I1 => data_in(12),
      O => \i___80_carry__2_i_1_n_0\
    );
\i___80_carry__2_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(11),
      I1 => data_in(14),
      O => \i___80_carry__2_i_2_n_0\
    );
\i___80_carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(10),
      I1 => data_in(13),
      O => \i___80_carry__2_i_3_n_0\
    );
\i___80_carry__2_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(9),
      I1 => data_in(12),
      O => \i___80_carry__2_i_4_n_0\
    );
\i___80_carry__3_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(14),
      O => \i___80_carry__3_i_1_n_0\
    );
\i___80_carry__3_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(13),
      O => \i___80_carry__3_i_2_n_0\
    );
\i___80_carry_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(0),
      I1 => data_in(3),
      O => \i___80_carry_i_1_n_0\
    );
\i___80_carry_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(2),
      O => \i___80_carry_i_2_n_0\
    );
\i___80_carry_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(1),
      O => \i___80_carry_i_3_n_0\
    );
\i__carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(9),
      I1 => \sum_reg[17]_8\(9),
      O => \i__carry__0_i_1_n_0\
    );
\i__carry__0_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[13]_13\(8),
      I1 => \samples_reg[6]_3\(8),
      O => \i__carry__0_i_1__0_n_0\
    );
\i__carry__0_i_1__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[11]_0\(7),
      I1 => \samples_reg[8]_4\(7),
      O => \i__carry__0_i_1__1_n_0\
    );
\i__carry__0_i_1__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[9]_16\(7),
      I1 => \samples_reg[8]_4\(7),
      O => \i__carry__0_i_1__2_n_0\
    );
\i__carry__0_i_1__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[7]_18\(8),
      I1 => \samples_reg[6]_3\(8),
      O => \i__carry__0_i_1__3_n_0\
    );
\i__carry__0_i_1__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(7),
      I1 => \sum_reg[3]_21\(7),
      O => \i__carry__0_i_1__4_n_0\
    );
\i__carry__0_i_1__5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[15]_11\(7),
      I1 => \samples_reg[4]_2\(7),
      O => \i__carry__0_i_1__5_n_0\
    );
\i__carry__0_i_1__6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[5]_1\(7),
      I1 => \samples_reg[4]_2\(7),
      O => \i__carry__0_i_1__6_n_0\
    );
\i__carry__0_i_1__7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(5),
      I1 => data_in(7),
      O => \i__carry__0_i_1__7_n_0\
    );
\i__carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(8),
      I1 => \sum_reg[17]_8\(8),
      O => \i__carry__0_i_2_n_0\
    );
\i__carry__0_i_2__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[13]_13\(7),
      I1 => \samples_reg[6]_3\(7),
      O => \i__carry__0_i_2__0_n_0\
    );
\i__carry__0_i_2__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[11]_0\(6),
      I1 => \samples_reg[8]_4\(6),
      O => \i__carry__0_i_2__1_n_0\
    );
\i__carry__0_i_2__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[9]_16\(6),
      I1 => \samples_reg[8]_4\(6),
      O => \i__carry__0_i_2__2_n_0\
    );
\i__carry__0_i_2__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[7]_18\(7),
      I1 => \samples_reg[6]_3\(7),
      O => \i__carry__0_i_2__3_n_0\
    );
\i__carry__0_i_2__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(6),
      I1 => \sum_reg[3]_21\(6),
      O => \i__carry__0_i_2__4_n_0\
    );
\i__carry__0_i_2__5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[15]_11\(6),
      I1 => \samples_reg[4]_2\(6),
      O => \i__carry__0_i_2__5_n_0\
    );
\i__carry__0_i_2__6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[5]_1\(6),
      I1 => \samples_reg[4]_2\(6),
      O => \i__carry__0_i_2__6_n_0\
    );
\i__carry__0_i_2__7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(4),
      I1 => data_in(6),
      O => \i__carry__0_i_2__7_n_0\
    );
\i__carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(7),
      I1 => \sum_reg[17]_8\(7),
      O => \i__carry__0_i_3_n_0\
    );
\i__carry__0_i_3__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[13]_13\(6),
      I1 => \samples_reg[6]_3\(6),
      O => \i__carry__0_i_3__0_n_0\
    );
\i__carry__0_i_3__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[11]_0\(5),
      I1 => \samples_reg[8]_4\(5),
      O => \i__carry__0_i_3__1_n_0\
    );
\i__carry__0_i_3__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[9]_16\(5),
      I1 => \samples_reg[8]_4\(5),
      O => \i__carry__0_i_3__2_n_0\
    );
\i__carry__0_i_3__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[7]_18\(6),
      I1 => \samples_reg[6]_3\(6),
      O => \i__carry__0_i_3__3_n_0\
    );
\i__carry__0_i_3__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(5),
      I1 => \sum_reg[3]_21\(5),
      O => \i__carry__0_i_3__4_n_0\
    );
\i__carry__0_i_3__5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[15]_11\(5),
      I1 => \samples_reg[4]_2\(5),
      O => \i__carry__0_i_3__5_n_0\
    );
\i__carry__0_i_3__6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[5]_1\(5),
      I1 => \samples_reg[4]_2\(5),
      O => \i__carry__0_i_3__6_n_0\
    );
\i__carry__0_i_3__7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(3),
      I1 => data_in(5),
      O => \i__carry__0_i_3__7_n_0\
    );
\i__carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(6),
      I1 => \sum_reg[17]_8\(6),
      O => \i__carry__0_i_4_n_0\
    );
\i__carry__0_i_4__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[13]_13\(5),
      I1 => \samples_reg[6]_3\(5),
      O => \i__carry__0_i_4__0_n_0\
    );
\i__carry__0_i_4__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[11]_0\(4),
      I1 => \samples_reg[8]_4\(4),
      O => \i__carry__0_i_4__1_n_0\
    );
\i__carry__0_i_4__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[9]_16\(4),
      I1 => \samples_reg[8]_4\(4),
      O => \i__carry__0_i_4__2_n_0\
    );
\i__carry__0_i_4__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[7]_18\(5),
      I1 => \samples_reg[6]_3\(5),
      O => \i__carry__0_i_4__3_n_0\
    );
\i__carry__0_i_4__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(4),
      I1 => \sum_reg[3]_21\(4),
      O => \i__carry__0_i_4__4_n_0\
    );
\i__carry__0_i_4__5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[15]_11\(4),
      I1 => \samples_reg[4]_2\(4),
      O => \i__carry__0_i_4__5_n_0\
    );
\i__carry__0_i_4__6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[5]_1\(4),
      I1 => \samples_reg[4]_2\(4),
      O => \i__carry__0_i_4__6_n_0\
    );
\i__carry__0_i_4__7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(2),
      I1 => data_in(4),
      O => \i__carry__0_i_4__7_n_0\
    );
\i__carry__1_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(13),
      I1 => \sum_reg[17]_8\(13),
      O => \i__carry__1_i_1_n_0\
    );
\i__carry__1_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[13]_13\(12),
      I1 => \samples_reg[6]_3\(12),
      O => \i__carry__1_i_1__0_n_0\
    );
\i__carry__1_i_1__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[11]_0\(11),
      I1 => \samples_reg[8]_4\(11),
      O => \i__carry__1_i_1__1_n_0\
    );
\i__carry__1_i_1__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[9]_16\(11),
      I1 => \samples_reg[8]_4\(11),
      O => \i__carry__1_i_1__2_n_0\
    );
\i__carry__1_i_1__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[7]_18\(12),
      I1 => \samples_reg[6]_3\(12),
      O => \i__carry__1_i_1__3_n_0\
    );
\i__carry__1_i_1__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(11),
      I1 => \sum_reg[3]_21\(11),
      O => \i__carry__1_i_1__4_n_0\
    );
\i__carry__1_i_1__5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[15]_11\(11),
      I1 => \samples_reg[4]_2\(11),
      O => \i__carry__1_i_1__5_n_0\
    );
\i__carry__1_i_1__6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[5]_1\(11),
      I1 => \samples_reg[4]_2\(11),
      O => \i__carry__1_i_1__6_n_0\
    );
\i__carry__1_i_1__7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(9),
      I1 => data_in(11),
      O => \i__carry__1_i_1__7_n_0\
    );
\i__carry__1_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(12),
      I1 => \sum_reg[17]_8\(12),
      O => \i__carry__1_i_2_n_0\
    );
\i__carry__1_i_2__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[13]_13\(11),
      I1 => \samples_reg[6]_3\(11),
      O => \i__carry__1_i_2__0_n_0\
    );
\i__carry__1_i_2__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[11]_0\(10),
      I1 => \samples_reg[8]_4\(10),
      O => \i__carry__1_i_2__1_n_0\
    );
\i__carry__1_i_2__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[9]_16\(10),
      I1 => \samples_reg[8]_4\(10),
      O => \i__carry__1_i_2__2_n_0\
    );
\i__carry__1_i_2__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[7]_18\(11),
      I1 => \samples_reg[6]_3\(11),
      O => \i__carry__1_i_2__3_n_0\
    );
\i__carry__1_i_2__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(10),
      I1 => \sum_reg[3]_21\(10),
      O => \i__carry__1_i_2__4_n_0\
    );
\i__carry__1_i_2__5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[15]_11\(10),
      I1 => \samples_reg[4]_2\(10),
      O => \i__carry__1_i_2__5_n_0\
    );
\i__carry__1_i_2__6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[5]_1\(10),
      I1 => \samples_reg[4]_2\(10),
      O => \i__carry__1_i_2__6_n_0\
    );
\i__carry__1_i_2__7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(8),
      I1 => data_in(10),
      O => \i__carry__1_i_2__7_n_0\
    );
\i__carry__1_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(11),
      I1 => \sum_reg[17]_8\(11),
      O => \i__carry__1_i_3_n_0\
    );
\i__carry__1_i_3__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[13]_13\(10),
      I1 => \samples_reg[6]_3\(10),
      O => \i__carry__1_i_3__0_n_0\
    );
\i__carry__1_i_3__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[11]_0\(9),
      I1 => \samples_reg[8]_4\(9),
      O => \i__carry__1_i_3__1_n_0\
    );
\i__carry__1_i_3__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[9]_16\(9),
      I1 => \samples_reg[8]_4\(9),
      O => \i__carry__1_i_3__2_n_0\
    );
\i__carry__1_i_3__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[7]_18\(10),
      I1 => \samples_reg[6]_3\(10),
      O => \i__carry__1_i_3__3_n_0\
    );
\i__carry__1_i_3__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(9),
      I1 => \sum_reg[3]_21\(9),
      O => \i__carry__1_i_3__4_n_0\
    );
\i__carry__1_i_3__5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[15]_11\(9),
      I1 => \samples_reg[4]_2\(9),
      O => \i__carry__1_i_3__5_n_0\
    );
\i__carry__1_i_3__6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[5]_1\(9),
      I1 => \samples_reg[4]_2\(9),
      O => \i__carry__1_i_3__6_n_0\
    );
\i__carry__1_i_3__7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(7),
      I1 => data_in(9),
      O => \i__carry__1_i_3__7_n_0\
    );
\i__carry__1_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(10),
      I1 => \sum_reg[17]_8\(10),
      O => \i__carry__1_i_4_n_0\
    );
\i__carry__1_i_4__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[13]_13\(9),
      I1 => \samples_reg[6]_3\(9),
      O => \i__carry__1_i_4__0_n_0\
    );
\i__carry__1_i_4__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[11]_0\(8),
      I1 => \samples_reg[8]_4\(8),
      O => \i__carry__1_i_4__1_n_0\
    );
\i__carry__1_i_4__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[9]_16\(8),
      I1 => \samples_reg[8]_4\(8),
      O => \i__carry__1_i_4__2_n_0\
    );
\i__carry__1_i_4__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[7]_18\(9),
      I1 => \samples_reg[6]_3\(9),
      O => \i__carry__1_i_4__3_n_0\
    );
\i__carry__1_i_4__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(8),
      I1 => \sum_reg[3]_21\(8),
      O => \i__carry__1_i_4__4_n_0\
    );
\i__carry__1_i_4__5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[15]_11\(8),
      I1 => \samples_reg[4]_2\(8),
      O => \i__carry__1_i_4__5_n_0\
    );
\i__carry__1_i_4__6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[5]_1\(8),
      I1 => \samples_reg[4]_2\(8),
      O => \i__carry__1_i_4__6_n_0\
    );
\i__carry__1_i_4__7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(6),
      I1 => data_in(8),
      O => \i__carry__1_i_4__7_n_0\
    );
\i__carry__2_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(13),
      I1 => data_in(15),
      O => \i__carry__2_i_1_n_0\
    );
\i__carry__2_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(17),
      I1 => \sum_reg[17]_8\(17),
      O => \i__carry__2_i_1__0_n_0\
    );
\i__carry__2_i_1__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[13]_13\(16),
      I1 => \samples_reg[6]_3\(16),
      O => \i__carry__2_i_1__1_n_0\
    );
\i__carry__2_i_1__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[11]_0\(15),
      I1 => \samples_reg[8]_4\(15),
      O => \i__carry__2_i_1__2_n_0\
    );
\i__carry__2_i_1__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[9]_16\(15),
      I1 => \samples_reg[8]_4\(15),
      O => \i__carry__2_i_1__3_n_0\
    );
\i__carry__2_i_1__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[7]_18\(16),
      I1 => \samples_reg[6]_3\(16),
      O => \i__carry__2_i_1__4_n_0\
    );
\i__carry__2_i_1__5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(15),
      I1 => \sum_reg[3]_21\(15),
      O => \i__carry__2_i_1__5_n_0\
    );
\i__carry__2_i_1__6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[15]_11\(15),
      I1 => \samples_reg[4]_2\(15),
      O => \i__carry__2_i_1__6_n_0\
    );
\i__carry__2_i_1__7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[5]_1\(15),
      I1 => \samples_reg[4]_2\(15),
      O => \i__carry__2_i_1__7_n_0\
    );
\i__carry__2_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(16),
      I1 => \sum_reg[17]_8\(16),
      O => \i__carry__2_i_2_n_0\
    );
\i__carry__2_i_2__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[13]_13\(15),
      I1 => \samples_reg[6]_3\(15),
      O => \i__carry__2_i_2__0_n_0\
    );
\i__carry__2_i_2__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[11]_0\(14),
      I1 => \samples_reg[8]_4\(14),
      O => \i__carry__2_i_2__1_n_0\
    );
\i__carry__2_i_2__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[9]_16\(14),
      I1 => \samples_reg[8]_4\(14),
      O => \i__carry__2_i_2__2_n_0\
    );
\i__carry__2_i_2__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[7]_18\(15),
      I1 => \samples_reg[6]_3\(15),
      O => \i__carry__2_i_2__3_n_0\
    );
\i__carry__2_i_2__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(14),
      I1 => \sum_reg[3]_21\(14),
      O => \i__carry__2_i_2__4_n_0\
    );
\i__carry__2_i_2__5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[15]_11\(14),
      I1 => \samples_reg[4]_2\(14),
      O => \i__carry__2_i_2__5_n_0\
    );
\i__carry__2_i_2__6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[5]_1\(14),
      I1 => \samples_reg[4]_2\(14),
      O => \i__carry__2_i_2__6_n_0\
    );
\i__carry__2_i_2__7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(12),
      I1 => data_in(14),
      O => \i__carry__2_i_2__7_n_0\
    );
\i__carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(15),
      I1 => \sum_reg[17]_8\(15),
      O => \i__carry__2_i_3_n_0\
    );
\i__carry__2_i_3__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[13]_13\(14),
      I1 => \samples_reg[6]_3\(14),
      O => \i__carry__2_i_3__0_n_0\
    );
\i__carry__2_i_3__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[11]_0\(13),
      I1 => \samples_reg[8]_4\(13),
      O => \i__carry__2_i_3__1_n_0\
    );
\i__carry__2_i_3__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[9]_16\(13),
      I1 => \samples_reg[8]_4\(13),
      O => \i__carry__2_i_3__2_n_0\
    );
\i__carry__2_i_3__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[7]_18\(14),
      I1 => \samples_reg[6]_3\(14),
      O => \i__carry__2_i_3__3_n_0\
    );
\i__carry__2_i_3__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(13),
      I1 => \sum_reg[3]_21\(13),
      O => \i__carry__2_i_3__4_n_0\
    );
\i__carry__2_i_3__5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[15]_11\(13),
      I1 => \samples_reg[4]_2\(13),
      O => \i__carry__2_i_3__5_n_0\
    );
\i__carry__2_i_3__6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[5]_1\(13),
      I1 => \samples_reg[4]_2\(13),
      O => \i__carry__2_i_3__6_n_0\
    );
\i__carry__2_i_3__7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(11),
      I1 => data_in(13),
      O => \i__carry__2_i_3__7_n_0\
    );
\i__carry__2_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(14),
      I1 => \sum_reg[17]_8\(14),
      O => \i__carry__2_i_4_n_0\
    );
\i__carry__2_i_4__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[13]_13\(13),
      I1 => \samples_reg[6]_3\(13),
      O => \i__carry__2_i_4__0_n_0\
    );
\i__carry__2_i_4__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[11]_0\(12),
      I1 => \samples_reg[8]_4\(12),
      O => \i__carry__2_i_4__1_n_0\
    );
\i__carry__2_i_4__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[9]_16\(12),
      I1 => \samples_reg[8]_4\(12),
      O => \i__carry__2_i_4__2_n_0\
    );
\i__carry__2_i_4__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[7]_18\(13),
      I1 => \samples_reg[6]_3\(13),
      O => \i__carry__2_i_4__3_n_0\
    );
\i__carry__2_i_4__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(12),
      I1 => \sum_reg[3]_21\(12),
      O => \i__carry__2_i_4__4_n_0\
    );
\i__carry__2_i_4__5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[15]_11\(12),
      I1 => \samples_reg[4]_2\(12),
      O => \i__carry__2_i_4__5_n_0\
    );
\i__carry__2_i_4__6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[5]_1\(12),
      I1 => \samples_reg[4]_2\(12),
      O => \i__carry__2_i_4__6_n_0\
    );
\i__carry__2_i_4__7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(10),
      I1 => data_in(12),
      O => \i__carry__2_i_4__7_n_0\
    );
\i__carry__3_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(15),
      O => \i__carry__3_i_1_n_0\
    );
\i__carry__3_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(21),
      I1 => \sum_reg[17]_8\(21),
      O => \i__carry__3_i_1__0_n_0\
    );
\i__carry__3_i_1__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[13]_13\(20),
      I1 => \samples_reg[6]_3\(20),
      O => \i__carry__3_i_1__1_n_0\
    );
\i__carry__3_i_1__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[11]_0\(19),
      I1 => \samples_reg[8]_4\(19),
      O => \i__carry__3_i_1__2_n_0\
    );
\i__carry__3_i_1__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[9]_16\(19),
      I1 => \samples_reg[8]_4\(19),
      O => \i__carry__3_i_1__3_n_0\
    );
\i__carry__3_i_1__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[7]_18\(20),
      I1 => \samples_reg[6]_3\(20),
      O => \i__carry__3_i_1__4_n_0\
    );
\i__carry__3_i_1__5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(19),
      I1 => \sum_reg[3]_21\(19),
      O => \i__carry__3_i_1__5_n_0\
    );
\i__carry__3_i_1__6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[15]_11\(19),
      I1 => \samples_reg[4]_2\(19),
      O => \i__carry__3_i_1__6_n_0\
    );
\i__carry__3_i_1__7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[5]_1\(19),
      I1 => \samples_reg[4]_2\(19),
      O => \i__carry__3_i_1__7_n_0\
    );
\i__carry__3_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(14),
      O => \i__carry__3_i_2_n_0\
    );
\i__carry__3_i_2__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(20),
      I1 => \sum_reg[17]_8\(20),
      O => \i__carry__3_i_2__0_n_0\
    );
\i__carry__3_i_2__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[13]_13\(19),
      I1 => \samples_reg[6]_3\(19),
      O => \i__carry__3_i_2__1_n_0\
    );
\i__carry__3_i_2__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[11]_0\(18),
      I1 => \samples_reg[8]_4\(18),
      O => \i__carry__3_i_2__2_n_0\
    );
\i__carry__3_i_2__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[9]_16\(18),
      I1 => \samples_reg[8]_4\(18),
      O => \i__carry__3_i_2__3_n_0\
    );
\i__carry__3_i_2__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[7]_18\(19),
      I1 => \samples_reg[6]_3\(19),
      O => \i__carry__3_i_2__4_n_0\
    );
\i__carry__3_i_2__5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(18),
      I1 => \sum_reg[3]_21\(18),
      O => \i__carry__3_i_2__5_n_0\
    );
\i__carry__3_i_2__6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[15]_11\(18),
      I1 => \samples_reg[4]_2\(18),
      O => \i__carry__3_i_2__6_n_0\
    );
\i__carry__3_i_2__7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[5]_1\(18),
      I1 => \samples_reg[4]_2\(18),
      O => \i__carry__3_i_2__7_n_0\
    );
\i__carry__3_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(19),
      I1 => \sum_reg[17]_8\(19),
      O => \i__carry__3_i_3_n_0\
    );
\i__carry__3_i_3__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[13]_13\(18),
      I1 => \samples_reg[6]_3\(18),
      O => \i__carry__3_i_3__0_n_0\
    );
\i__carry__3_i_3__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[11]_0\(17),
      I1 => \samples_reg[8]_4\(17),
      O => \i__carry__3_i_3__1_n_0\
    );
\i__carry__3_i_3__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[9]_16\(17),
      I1 => \samples_reg[8]_4\(17),
      O => \i__carry__3_i_3__2_n_0\
    );
\i__carry__3_i_3__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[7]_18\(18),
      I1 => \samples_reg[6]_3\(18),
      O => \i__carry__3_i_3__3_n_0\
    );
\i__carry__3_i_3__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(17),
      I1 => \sum_reg[3]_21\(17),
      O => \i__carry__3_i_3__4_n_0\
    );
\i__carry__3_i_3__5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[15]_11\(17),
      I1 => \samples_reg[4]_2\(17),
      O => \i__carry__3_i_3__5_n_0\
    );
\i__carry__3_i_3__6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[5]_1\(17),
      I1 => \samples_reg[4]_2\(17),
      O => \i__carry__3_i_3__6_n_0\
    );
\i__carry__3_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(18),
      I1 => \sum_reg[17]_8\(18),
      O => \i__carry__3_i_4_n_0\
    );
\i__carry__3_i_4__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[13]_13\(17),
      I1 => \samples_reg[6]_3\(17),
      O => \i__carry__3_i_4__0_n_0\
    );
\i__carry__3_i_4__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[11]_0\(16),
      I1 => \samples_reg[8]_4\(16),
      O => \i__carry__3_i_4__1_n_0\
    );
\i__carry__3_i_4__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[9]_16\(16),
      I1 => \samples_reg[8]_4\(16),
      O => \i__carry__3_i_4__2_n_0\
    );
\i__carry__3_i_4__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[7]_18\(17),
      I1 => \samples_reg[6]_3\(17),
      O => \i__carry__3_i_4__3_n_0\
    );
\i__carry__3_i_4__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(16),
      I1 => \sum_reg[3]_21\(16),
      O => \i__carry__3_i_4__4_n_0\
    );
\i__carry__3_i_4__5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[15]_11\(16),
      I1 => \samples_reg[4]_2\(16),
      O => \i__carry__3_i_4__5_n_0\
    );
\i__carry__3_i_4__6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[5]_1\(16),
      I1 => \samples_reg[4]_2\(16),
      O => \i__carry__3_i_4__6_n_0\
    );
\i__carry__4_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[13]_13\(24),
      I1 => \samples_reg[6]_3\(24),
      O => \i__carry__4_i_1_n_0\
    );
\i__carry__4_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[11]_0\(23),
      I1 => \samples_reg[8]_4\(23),
      O => \i__carry__4_i_1__0_n_0\
    );
\i__carry__4_i_1__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[9]_16\(23),
      I1 => \samples_reg[8]_4\(23),
      O => \i__carry__4_i_1__1_n_0\
    );
\i__carry__4_i_1__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[7]_18\(24),
      I1 => \samples_reg[6]_3\(24),
      O => \i__carry__4_i_1__2_n_0\
    );
\i__carry__4_i_1__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(23),
      I1 => \sum_reg[3]_21\(23),
      O => \i__carry__4_i_1__3_n_0\
    );
\i__carry__4_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \sum_reg[17]_8\(23),
      O => \i__carry__4_i_1__4_n_0\
    );
\i__carry__4_i_1__5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[15]_11\(23),
      I1 => \samples_reg[4]_2\(23),
      O => \i__carry__4_i_1__5_n_0\
    );
\i__carry__4_i_1__6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[5]_1\(23),
      I1 => \samples_reg[4]_2\(23),
      O => \i__carry__4_i_1__6_n_0\
    );
\i__carry__4_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[13]_13\(23),
      I1 => \samples_reg[6]_3\(23),
      O => \i__carry__4_i_2_n_0\
    );
\i__carry__4_i_2__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[11]_0\(22),
      I1 => \samples_reg[8]_4\(22),
      O => \i__carry__4_i_2__0_n_0\
    );
\i__carry__4_i_2__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[9]_16\(22),
      I1 => \samples_reg[8]_4\(22),
      O => \i__carry__4_i_2__1_n_0\
    );
\i__carry__4_i_2__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[7]_18\(23),
      I1 => \samples_reg[6]_3\(23),
      O => \i__carry__4_i_2__2_n_0\
    );
\i__carry__4_i_2__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(22),
      I1 => \sum_reg[3]_21\(22),
      O => \i__carry__4_i_2__3_n_0\
    );
\i__carry__4_i_2__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[15]_11\(22),
      I1 => \samples_reg[4]_2\(22),
      O => \i__carry__4_i_2__4_n_0\
    );
\i__carry__4_i_2__5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[5]_1\(22),
      I1 => \samples_reg[4]_2\(22),
      O => \i__carry__4_i_2__5_n_0\
    );
\i__carry__4_i_2__6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[17]_8\(23),
      I1 => \samples_reg[2]_9\(25),
      O => \i__carry__4_i_2__6_n_0\
    );
\i__carry__4_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(24),
      I1 => \sum_reg[17]_8\(23),
      O => \i__carry__4_i_3_n_0\
    );
\i__carry__4_i_3__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[13]_13\(22),
      I1 => \samples_reg[6]_3\(22),
      O => \i__carry__4_i_3__0_n_0\
    );
\i__carry__4_i_3__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[11]_0\(21),
      I1 => \samples_reg[8]_4\(21),
      O => \i__carry__4_i_3__1_n_0\
    );
\i__carry__4_i_3__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[9]_16\(21),
      I1 => \samples_reg[8]_4\(21),
      O => \i__carry__4_i_3__2_n_0\
    );
\i__carry__4_i_3__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[7]_18\(22),
      I1 => \samples_reg[6]_3\(22),
      O => \i__carry__4_i_3__3_n_0\
    );
\i__carry__4_i_3__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(21),
      I1 => \sum_reg[3]_21\(21),
      O => \i__carry__4_i_3__4_n_0\
    );
\i__carry__4_i_3__5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[15]_11\(21),
      I1 => \samples_reg[4]_2\(21),
      O => \i__carry__4_i_3__5_n_0\
    );
\i__carry__4_i_3__6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[5]_1\(21),
      I1 => \samples_reg[4]_2\(21),
      O => \i__carry__4_i_3__6_n_0\
    );
\i__carry__4_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(23),
      I1 => \sum_reg[17]_8\(23),
      O => \i__carry__4_i_4_n_0\
    );
\i__carry__4_i_4__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[13]_13\(21),
      I1 => \samples_reg[6]_3\(21),
      O => \i__carry__4_i_4__0_n_0\
    );
\i__carry__4_i_4__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[11]_0\(20),
      I1 => \samples_reg[8]_4\(20),
      O => \i__carry__4_i_4__1_n_0\
    );
\i__carry__4_i_4__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[9]_16\(20),
      I1 => \samples_reg[8]_4\(20),
      O => \i__carry__4_i_4__2_n_0\
    );
\i__carry__4_i_4__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[7]_18\(21),
      I1 => \samples_reg[6]_3\(21),
      O => \i__carry__4_i_4__3_n_0\
    );
\i__carry__4_i_4__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(20),
      I1 => \sum_reg[3]_21\(20),
      O => \i__carry__4_i_4__4_n_0\
    );
\i__carry__4_i_4__5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[15]_11\(20),
      I1 => \samples_reg[4]_2\(20),
      O => \i__carry__4_i_4__5_n_0\
    );
\i__carry__4_i_4__6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[5]_1\(20),
      I1 => \samples_reg[4]_2\(20),
      O => \i__carry__4_i_4__6_n_0\
    );
\i__carry__4_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(22),
      I1 => \sum_reg[17]_8\(22),
      O => \i__carry__4_i_5_n_0\
    );
\i__carry__5_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[11]_0\(27),
      I1 => \samples_reg[8]_4\(27),
      O => \i__carry__5_i_1_n_0\
    );
\i__carry__5_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[9]_16\(27),
      I1 => \samples_reg[8]_4\(27),
      O => \i__carry__5_i_1__0_n_0\
    );
\i__carry__5_i_1__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[6]_3\(28),
      I1 => \sum_reg[7]_18\(28),
      O => \i__carry__5_i_1__1_n_0\
    );
\i__carry__5_i_1__2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \sum_reg[3]_21\(25),
      O => \i__carry__5_i_1__2_n_0\
    );
\i__carry__5_i_1__3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \samples_reg[4]_2\(26),
      O => \i__carry__5_i_1__3_n_0\
    );
\i__carry__5_i_1__4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \samples_reg[4]_2\(26),
      O => \i__carry__5_i_1__4_n_0\
    );
\i__carry__5_i_1__5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[6]_3\(28),
      I1 => \sum_reg[13]_13\(28),
      O => \i__carry__5_i_1__5_n_0\
    );
\i__carry__5_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[13]_13\(27),
      I1 => \samples_reg[6]_3\(27),
      O => \i__carry__5_i_2_n_0\
    );
\i__carry__5_i_2__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[11]_0\(26),
      I1 => \samples_reg[8]_4\(26),
      O => \i__carry__5_i_2__0_n_0\
    );
\i__carry__5_i_2__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[9]_16\(26),
      I1 => \samples_reg[8]_4\(26),
      O => \i__carry__5_i_2__1_n_0\
    );
\i__carry__5_i_2__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[7]_18\(27),
      I1 => \samples_reg[6]_3\(27),
      O => \i__carry__5_i_2__2_n_0\
    );
\i__carry__5_i_2__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \sum_reg[3]_21\(26),
      I1 => \sum_reg[3]_21\(27),
      O => \i__carry__5_i_2__3_n_0\
    );
\i__carry__5_i_2__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[4]_2\(26),
      I1 => \sum_reg[5]_1\(27),
      O => \i__carry__5_i_2__4_n_0\
    );
\i__carry__5_i_2__5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[4]_2\(26),
      I1 => \sum_reg[15]_11\(26),
      O => \i__carry__5_i_2__5_n_0\
    );
\i__carry__5_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[13]_13\(26),
      I1 => \samples_reg[6]_3\(26),
      O => \i__carry__5_i_3_n_0\
    );
\i__carry__5_i_3__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[11]_0\(25),
      I1 => \samples_reg[8]_4\(25),
      O => \i__carry__5_i_3__0_n_0\
    );
\i__carry__5_i_3__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[9]_16\(25),
      I1 => \samples_reg[8]_4\(25),
      O => \i__carry__5_i_3__1_n_0\
    );
\i__carry__5_i_3__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[7]_18\(26),
      I1 => \samples_reg[6]_3\(26),
      O => \i__carry__5_i_3__2_n_0\
    );
\i__carry__5_i_3__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[4]_2\(26),
      I1 => \sum_reg[5]_1\(26),
      O => \i__carry__5_i_3__3_n_0\
    );
\i__carry__5_i_3__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \sum_reg[3]_21\(25),
      I1 => \sum_reg[3]_21\(26),
      O => \i__carry__5_i_3__4_n_0\
    );
\i__carry__5_i_3__5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[4]_2\(26),
      I1 => \sum_reg[15]_11\(26),
      O => \i__carry__5_i_3__5_n_0\
    );
\i__carry__5_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[13]_13\(25),
      I1 => \samples_reg[6]_3\(25),
      O => \i__carry__5_i_4_n_0\
    );
\i__carry__5_i_4__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[11]_0\(24),
      I1 => \samples_reg[8]_4\(24),
      O => \i__carry__5_i_4__0_n_0\
    );
\i__carry__5_i_4__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[9]_16\(24),
      I1 => \samples_reg[8]_4\(24),
      O => \i__carry__5_i_4__1_n_0\
    );
\i__carry__5_i_4__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[7]_18\(25),
      I1 => \samples_reg[6]_3\(25),
      O => \i__carry__5_i_4__2_n_0\
    );
\i__carry__5_i_4__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[15]_11\(25),
      I1 => \samples_reg[4]_2\(25),
      O => \i__carry__5_i_4__3_n_0\
    );
\i__carry__5_i_4__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[5]_1\(25),
      I1 => \samples_reg[4]_2\(25),
      O => \i__carry__5_i_4__4_n_0\
    );
\i__carry__5_i_4__5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[3]_21\(25),
      I1 => \samples_reg[2]_9\(25),
      O => \i__carry__5_i_4__5_n_0\
    );
\i__carry__5_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(24),
      I1 => \sum_reg[3]_21\(24),
      O => \i__carry__5_i_5_n_0\
    );
\i__carry__5_i_5__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[15]_11\(24),
      I1 => \samples_reg[4]_2\(24),
      O => \i__carry__5_i_5__0_n_0\
    );
\i__carry__5_i_5__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[5]_1\(24),
      I1 => \samples_reg[4]_2\(24),
      O => \i__carry__5_i_5__1_n_0\
    );
\i__carry__6_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \samples_reg[6]_3\(28),
      O => \i__carry__6_i_1_n_0\
    );
\i__carry__6_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \samples_reg[6]_3\(28),
      O => \i__carry__6_i_1__0_n_0\
    );
\i__carry__6_i_1__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \sum_reg[3]_21\(30),
      I1 => \sum_reg[3]_21\(31),
      O => \i__carry__6_i_1__1_n_0\
    );
\i__carry__6_i_1__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[8]_4\(30),
      I1 => \sum_reg[9]_16\(31),
      O => \i__carry__6_i_1__2_n_0\
    );
\i__carry__6_i_1__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[8]_4\(30),
      I1 => \sum_reg[11]_0\(30),
      O => \i__carry__6_i_1__3_n_0\
    );
\i__carry__6_i_1__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \sum_reg[5]_1\(30),
      I1 => \sum_reg[5]_1\(31),
      O => \i__carry__6_i_1__4_n_0\
    );
\i__carry__6_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[8]_4\(30),
      I1 => \sum_reg[9]_16\(30),
      O => \i__carry__6_i_2_n_0\
    );
\i__carry__6_i_2__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \sum_reg[7]_18\(30),
      I1 => \sum_reg[7]_18\(31),
      O => \i__carry__6_i_2__0_n_0\
    );
\i__carry__6_i_2__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \sum_reg[3]_21\(29),
      I1 => \sum_reg[3]_21\(30),
      O => \i__carry__6_i_2__1_n_0\
    );
\i__carry__6_i_2__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[6]_3\(28),
      I1 => \sum_reg[13]_13\(28),
      O => \i__carry__6_i_2__2_n_0\
    );
\i__carry__6_i_2__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \sum_reg[5]_1\(29),
      I1 => \sum_reg[5]_1\(30),
      O => \i__carry__6_i_2__3_n_0\
    );
\i__carry__6_i_2__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[8]_4\(30),
      I1 => \sum_reg[11]_0\(30),
      O => \i__carry__6_i_2__4_n_0\
    );
\i__carry__6_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[11]_0\(29),
      I1 => \samples_reg[8]_4\(29),
      O => \i__carry__6_i_3_n_0\
    );
\i__carry__6_i_3__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[9]_16\(29),
      I1 => \samples_reg[8]_4\(29),
      O => \i__carry__6_i_3__0_n_0\
    );
\i__carry__6_i_3__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \sum_reg[7]_18\(29),
      I1 => \sum_reg[7]_18\(30),
      O => \i__carry__6_i_3__1_n_0\
    );
\i__carry__6_i_3__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \sum_reg[3]_21\(28),
      I1 => \sum_reg[3]_21\(29),
      O => \i__carry__6_i_3__2_n_0\
    );
\i__carry__6_i_3__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \sum_reg[5]_1\(28),
      I1 => \sum_reg[5]_1\(29),
      O => \i__carry__6_i_3__3_n_0\
    );
\i__carry__6_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[11]_0\(28),
      I1 => \samples_reg[8]_4\(28),
      O => \i__carry__6_i_4_n_0\
    );
\i__carry__6_i_4__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[9]_16\(28),
      I1 => \samples_reg[8]_4\(28),
      O => \i__carry__6_i_4__0_n_0\
    );
\i__carry__6_i_4__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \sum_reg[3]_21\(27),
      I1 => \sum_reg[3]_21\(28),
      O => \i__carry__6_i_4__1_n_0\
    );
\i__carry__6_i_4__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[6]_3\(28),
      I1 => \sum_reg[7]_18\(29),
      O => \i__carry__6_i_4__2_n_0\
    );
\i__carry__6_i_4__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \sum_reg[5]_1\(27),
      I1 => \sum_reg[5]_1\(28),
      O => \i__carry__6_i_4__3_n_0\
    );
\i__carry_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(5),
      I1 => \sum_reg[17]_8\(5),
      O => \i__carry_i_1_n_0\
    );
\i__carry_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[13]_13\(4),
      I1 => \samples_reg[2]_9\(3),
      O => \i__carry_i_1__0_n_0\
    );
\i__carry_i_1__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[11]_0\(3),
      I1 => \samples_reg[8]_4\(3),
      O => \i__carry_i_1__1_n_0\
    );
\i__carry_i_1__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[9]_16\(3),
      I1 => \samples_reg[8]_4\(3),
      O => \i__carry_i_1__2_n_0\
    );
\i__carry_i_1__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[7]_18\(4),
      I1 => \samples_reg[2]_9\(3),
      O => \i__carry_i_1__3_n_0\
    );
\i__carry_i_1__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(3),
      I1 => \sum_reg[3]_21\(3),
      O => \i__carry_i_1__4_n_0\
    );
\i__carry_i_1__5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[15]_11\(3),
      I1 => \samples_reg[4]_2\(3),
      O => \i__carry_i_1__5_n_0\
    );
\i__carry_i_1__6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[5]_1\(3),
      I1 => \samples_reg[4]_2\(3),
      O => \i__carry_i_1__6_n_0\
    );
\i__carry_i_1__7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(1),
      I1 => data_in(3),
      O => \i__carry_i_1__7_n_0\
    );
\i__carry_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(4),
      I1 => \sum_reg[17]_8\(4),
      O => \i__carry_i_2_n_0\
    );
\i__carry_i_2__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[13]_13\(3),
      I1 => \samples_reg[2]_9\(2),
      O => \i__carry_i_2__0_n_0\
    );
\i__carry_i_2__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[11]_0\(2),
      I1 => \samples_reg[2]_9\(2),
      O => \i__carry_i_2__1_n_0\
    );
\i__carry_i_2__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[9]_16\(2),
      I1 => \samples_reg[2]_9\(2),
      O => \i__carry_i_2__2_n_0\
    );
\i__carry_i_2__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[7]_18\(3),
      I1 => \samples_reg[2]_9\(2),
      O => \i__carry_i_2__3_n_0\
    );
\i__carry_i_2__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(2),
      I1 => \sum_reg[3]_21\(2),
      O => \i__carry_i_2__4_n_0\
    );
\i__carry_i_2__5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[15]_11\(2),
      I1 => \samples_reg[4]_2\(2),
      O => \i__carry_i_2__5_n_0\
    );
\i__carry_i_2__6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[5]_1\(2),
      I1 => \samples_reg[4]_2\(2),
      O => \i__carry_i_2__6_n_0\
    );
\i__carry_i_2__7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(0),
      I1 => data_in(2),
      O => \i__carry_i_2__7_n_0\
    );
\i__carry_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(1),
      O => \i__carry_i_3_n_0\
    );
\i__carry_i_3__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(3),
      I1 => \sum_reg[17]_8\(3),
      O => \i__carry_i_3__0_n_0\
    );
\i__carry_i_3__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[13]_13\(2),
      I1 => \samples_reg[4]_2\(1),
      O => \i__carry_i_3__1_n_0\
    );
\i__carry_i_3__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[11]_0\(1),
      I1 => \samples_reg[4]_2\(1),
      O => \i__carry_i_3__2_n_0\
    );
\i__carry_i_3__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[9]_16\(1),
      I1 => \samples_reg[4]_2\(1),
      O => \i__carry_i_3__3_n_0\
    );
\i__carry_i_3__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[7]_18\(2),
      I1 => \samples_reg[4]_2\(1),
      O => \i__carry_i_3__4_n_0\
    );
\i__carry_i_3__5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(1),
      I1 => \sum_reg[3]_21\(1),
      O => \i__carry_i_3__5_n_0\
    );
\i__carry_i_3__6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[15]_11\(1),
      I1 => \samples_reg[4]_2\(1),
      O => \i__carry_i_3__6_n_0\
    );
\i__carry_i_3__7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[5]_1\(1),
      I1 => \samples_reg[4]_2\(1),
      O => \i__carry_i_3__7_n_0\
    );
\i__carry_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(2),
      I1 => \sum_reg[17]_8\(2),
      O => \i__carry_i_4_n_0\
    );
\i__carry_i_4__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[13]_13\(1),
      I1 => \samples_reg[0]_6\(2),
      O => \i__carry_i_4__0_n_0\
    );
\i__carry_i_4__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[11]_0\(0),
      I1 => \samples_reg[0]_6\(2),
      O => \i__carry_i_4__1_n_0\
    );
\i__carry_i_4__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[9]_16\(0),
      I1 => \samples_reg[0]_6\(2),
      O => \i__carry_i_4__2_n_0\
    );
\i__carry_i_4__3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[7]_18\(1),
      I1 => \samples_reg[0]_6\(2),
      O => \i__carry_i_4__3_n_0\
    );
\i__carry_i_4__4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[2]_9\(0),
      I1 => \sum_reg[3]_21\(0),
      O => \i__carry_i_4__4_n_0\
    );
\i__carry_i_4__5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[15]_11\(0),
      I1 => \samples_reg[0]_6\(2),
      O => \i__carry_i_4__5_n_0\
    );
\i__carry_i_4__6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[5]_1\(0),
      I1 => \samples_reg[0]_6\(2),
      O => \i__carry_i_4__6_n_0\
    );
\p_0_out_inferred__0/i___0_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_0_out_inferred__0/i___0_carry_n_0\,
      CO(2) => \p_0_out_inferred__0/i___0_carry_n_1\,
      CO(1) => \p_0_out_inferred__0/i___0_carry_n_2\,
      CO(0) => \p_0_out_inferred__0/i___0_carry_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => data_in(1 downto 0),
      DI(1 downto 0) => B"01",
      O(3) => \p_0_out_inferred__0/i___0_carry_n_4\,
      O(2) => \p_0_out_inferred__0/i___0_carry_n_5\,
      O(1) => \p_0_out_inferred__0/i___0_carry_n_6\,
      O(0) => \NLW_p_0_out_inferred__0/i___0_carry_O_UNCONNECTED\(0),
      S(3) => \i___0_carry_i_1_n_0\,
      S(2) => \i___0_carry_i_2_n_0\,
      S(1) => \i___0_carry_i_3_n_0\,
      S(0) => data_in(0)
    );
\p_0_out_inferred__0/i___0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__0/i___0_carry_n_0\,
      CO(3) => \p_0_out_inferred__0/i___0_carry__0_n_0\,
      CO(2) => \p_0_out_inferred__0/i___0_carry__0_n_1\,
      CO(1) => \p_0_out_inferred__0/i___0_carry__0_n_2\,
      CO(0) => \p_0_out_inferred__0/i___0_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data_in(5 downto 2),
      O(3) => \p_0_out_inferred__0/i___0_carry__0_n_4\,
      O(2) => \p_0_out_inferred__0/i___0_carry__0_n_5\,
      O(1) => \p_0_out_inferred__0/i___0_carry__0_n_6\,
      O(0) => \p_0_out_inferred__0/i___0_carry__0_n_7\,
      S(3) => \i___0_carry__0_i_1_n_0\,
      S(2) => \i___0_carry__0_i_2_n_0\,
      S(1) => \i___0_carry__0_i_3_n_0\,
      S(0) => \i___0_carry__0_i_4_n_0\
    );
\p_0_out_inferred__0/i___0_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__0/i___0_carry__0_n_0\,
      CO(3) => \p_0_out_inferred__0/i___0_carry__1_n_0\,
      CO(2) => \p_0_out_inferred__0/i___0_carry__1_n_1\,
      CO(1) => \p_0_out_inferred__0/i___0_carry__1_n_2\,
      CO(0) => \p_0_out_inferred__0/i___0_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data_in(9 downto 6),
      O(3) => \p_0_out_inferred__0/i___0_carry__1_n_4\,
      O(2) => \p_0_out_inferred__0/i___0_carry__1_n_5\,
      O(1) => \p_0_out_inferred__0/i___0_carry__1_n_6\,
      O(0) => \p_0_out_inferred__0/i___0_carry__1_n_7\,
      S(3) => \i___0_carry__1_i_1_n_0\,
      S(2) => \i___0_carry__1_i_2_n_0\,
      S(1) => \i___0_carry__1_i_3_n_0\,
      S(0) => \i___0_carry__1_i_4_n_0\
    );
\p_0_out_inferred__0/i___0_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__0/i___0_carry__1_n_0\,
      CO(3) => \p_0_out_inferred__0/i___0_carry__2_n_0\,
      CO(2) => \p_0_out_inferred__0/i___0_carry__2_n_1\,
      CO(1) => \p_0_out_inferred__0/i___0_carry__2_n_2\,
      CO(0) => \p_0_out_inferred__0/i___0_carry__2_n_3\,
      CYINIT => '0',
      DI(3) => \i___0_carry__2_i_1_n_0\,
      DI(2) => data_in(14),
      DI(1 downto 0) => data_in(11 downto 10),
      O(3) => \p_0_out_inferred__0/i___0_carry__2_n_4\,
      O(2) => \p_0_out_inferred__0/i___0_carry__2_n_5\,
      O(1) => \p_0_out_inferred__0/i___0_carry__2_n_6\,
      O(0) => \p_0_out_inferred__0/i___0_carry__2_n_7\,
      S(3) => \i___0_carry__2_i_2_n_0\,
      S(2) => \i___0_carry__2_i_3_n_0\,
      S(1) => \i___0_carry__2_i_4_n_0\,
      S(0) => \i___0_carry__2_i_5_n_0\
    );
\p_0_out_inferred__0/i___0_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__0/i___0_carry__2_n_0\,
      CO(3) => \p_0_out_inferred__0/i___0_carry__3_n_0\,
      CO(2) => \NLW_p_0_out_inferred__0/i___0_carry__3_CO_UNCONNECTED\(2),
      CO(1) => \p_0_out_inferred__0/i___0_carry__3_n_2\,
      CO(0) => \p_0_out_inferred__0/i___0_carry__3_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => \i___0_carry__3_i_1_n_0\,
      DI(1) => data_in(14),
      DI(0) => \i___0_carry__3_i_2_n_0\,
      O(3) => \NLW_p_0_out_inferred__0/i___0_carry__3_O_UNCONNECTED\(3),
      O(2) => \p_0_out_inferred__0/i___0_carry__3_n_5\,
      O(1) => \p_0_out_inferred__0/i___0_carry__3_n_6\,
      O(0) => \p_0_out_inferred__0/i___0_carry__3_n_7\,
      S(3) => '1',
      S(2) => data_in(15),
      S(1) => \i___0_carry__3_i_3_n_0\,
      S(0) => \i___0_carry__3_i_4_n_0\
    );
\p_0_out_inferred__0/i___106_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_0_out_inferred__0/i___106_carry_n_0\,
      CO(2) => \NLW_p_0_out_inferred__0/i___106_carry_CO_UNCONNECTED\(2),
      CO(1) => \p_0_out_inferred__0/i___106_carry_n_2\,
      CO(0) => \p_0_out_inferred__0/i___106_carry_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => \i___106_carry_i_1_n_0\,
      DI(1) => data_in(14),
      DI(0) => '0',
      O(3) => \NLW_p_0_out_inferred__0/i___106_carry_O_UNCONNECTED\(3),
      O(2) => \p_0_out_inferred__0/i___106_carry_n_5\,
      O(1) => \p_0_out_inferred__0/i___106_carry_n_6\,
      O(0) => \NLW_p_0_out_inferred__0/i___106_carry_O_UNCONNECTED\(0),
      S(3) => '1',
      S(2) => data_in(15),
      S(1) => \i___106_carry_i_2_n_0\,
      S(0) => data_in(13)
    );
\p_0_out_inferred__0/i___112_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_0_out_inferred__0/i___112_carry_n_0\,
      CO(2) => \p_0_out_inferred__0/i___112_carry_n_1\,
      CO(1) => \p_0_out_inferred__0/i___112_carry_n_2\,
      CO(0) => \p_0_out_inferred__0/i___112_carry_n_3\,
      CYINIT => '0',
      DI(3) => \i___112_carry_i_1_n_0\,
      DI(2) => \i___112_carry_i_2_n_0\,
      DI(1) => \i___112_carry_i_3_n_0\,
      DI(0) => \i___112_carry_i_4_n_0\,
      O(3 downto 0) => p_1_in(11 downto 8),
      S(3) => \i___112_carry_i_5_n_0\,
      S(2) => \i___112_carry_i_6_n_0\,
      S(1) => \i___112_carry_i_7_n_0\,
      S(0) => \i___112_carry_i_8_n_0\
    );
\p_0_out_inferred__0/i___112_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__0/i___112_carry_n_0\,
      CO(3) => \p_0_out_inferred__0/i___112_carry__0_n_0\,
      CO(2) => \p_0_out_inferred__0/i___112_carry__0_n_1\,
      CO(1) => \p_0_out_inferred__0/i___112_carry__0_n_2\,
      CO(0) => \p_0_out_inferred__0/i___112_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \i___112_carry__0_i_1_n_0\,
      DI(2) => \i___112_carry__0_i_2_n_0\,
      DI(1) => \i___112_carry__0_i_3_n_0\,
      DI(0) => \i___112_carry__0_i_4_n_0\,
      O(3 downto 0) => p_1_in(15 downto 12),
      S(3) => \i___112_carry__0_i_5_n_0\,
      S(2) => \i___112_carry__0_i_6_n_0\,
      S(1) => \i___112_carry__0_i_7_n_0\,
      S(0) => \i___112_carry__0_i_8_n_0\
    );
\p_0_out_inferred__0/i___112_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__0/i___112_carry__0_n_0\,
      CO(3) => \p_0_out_inferred__0/i___112_carry__1_n_0\,
      CO(2) => \p_0_out_inferred__0/i___112_carry__1_n_1\,
      CO(1) => \p_0_out_inferred__0/i___112_carry__1_n_2\,
      CO(0) => \p_0_out_inferred__0/i___112_carry__1_n_3\,
      CYINIT => '0',
      DI(3) => \i___112_carry__1_i_1_n_0\,
      DI(2) => \i___112_carry__1_i_2_n_0\,
      DI(1) => \i___112_carry__1_i_3_n_0\,
      DI(0) => \i___112_carry__1_i_4_n_0\,
      O(3 downto 0) => p_1_in(19 downto 16),
      S(3) => \i___112_carry__1_i_5_n_0\,
      S(2) => \i___112_carry__1_i_6_n_0\,
      S(1) => \i___112_carry__1_i_7_n_0\,
      S(0) => \i___112_carry__1_i_8_n_0\
    );
\p_0_out_inferred__0/i___112_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__0/i___112_carry__1_n_0\,
      CO(3) => \p_0_out_inferred__0/i___112_carry__2_n_0\,
      CO(2) => \p_0_out_inferred__0/i___112_carry__2_n_1\,
      CO(1) => \p_0_out_inferred__0/i___112_carry__2_n_2\,
      CO(0) => \p_0_out_inferred__0/i___112_carry__2_n_3\,
      CYINIT => '0',
      DI(3) => \i___112_carry__2_i_1_n_0\,
      DI(2) => \i___112_carry__2_i_2_n_0\,
      DI(1) => \i___112_carry__2_i_3_n_0\,
      DI(0) => \i___112_carry__2_i_4_n_0\,
      O(3 downto 0) => p_1_in(23 downto 20),
      S(3) => \i___112_carry__2_i_5_n_0\,
      S(2) => \i___112_carry__2_i_6_n_0\,
      S(1) => \i___112_carry__2_i_7_n_0\,
      S(0) => \i___112_carry__2_i_8_n_0\
    );
\p_0_out_inferred__0/i___112_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__0/i___112_carry__2_n_0\,
      CO(3) => \p_0_out_inferred__0/i___112_carry__3_n_0\,
      CO(2) => \p_0_out_inferred__0/i___112_carry__3_n_1\,
      CO(1) => \p_0_out_inferred__0/i___112_carry__3_n_2\,
      CO(0) => \p_0_out_inferred__0/i___112_carry__3_n_3\,
      CYINIT => '0',
      DI(3) => \i___112_carry__3_i_1_n_0\,
      DI(2) => \i___112_carry__3_i_2_n_0\,
      DI(1) => \i___112_carry__3_i_3_n_0\,
      DI(0) => \i___112_carry__3_i_4_n_0\,
      O(3 downto 0) => p_1_in(27 downto 24),
      S(3) => \i___112_carry__3_i_5_n_0\,
      S(2) => \i___112_carry__3_i_6_n_0\,
      S(1) => \i___112_carry__3_i_7_n_0\,
      S(0) => \i___112_carry__3_i_8_n_0\
    );
\p_0_out_inferred__0/i___112_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__0/i___112_carry__3_n_0\,
      CO(3 downto 2) => \NLW_p_0_out_inferred__0/i___112_carry__4_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \p_0_out_inferred__0/i___112_carry__4_n_2\,
      CO(0) => \p_0_out_inferred__0/i___112_carry__4_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => \i___112_carry__4_i_1_n_0\,
      DI(0) => \i___112_carry__4_i_2_n_0\,
      O(3) => \NLW_p_0_out_inferred__0/i___112_carry__4_O_UNCONNECTED\(3),
      O(2 downto 0) => p_1_in(30 downto 28),
      S(3) => '0',
      S(2) => \i___112_carry__4_i_3_n_0\,
      S(1) => \i___112_carry__4_i_4_n_0\,
      S(0) => \i___112_carry__4_i_5_n_0\
    );
\p_0_out_inferred__0/i___38_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_0_out_inferred__0/i___38_carry_n_0\,
      CO(2) => \p_0_out_inferred__0/i___38_carry_n_1\,
      CO(1) => \p_0_out_inferred__0/i___38_carry_n_2\,
      CO(0) => \p_0_out_inferred__0/i___38_carry_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => data_in(1 downto 0),
      DI(1 downto 0) => B"01",
      O(3) => \p_0_out_inferred__0/i___38_carry_n_4\,
      O(2) => \p_0_out_inferred__0/i___38_carry_n_5\,
      O(1) => \p_0_out_inferred__0/i___38_carry_n_6\,
      O(0) => \NLW_p_0_out_inferred__0/i___38_carry_O_UNCONNECTED\(0),
      S(3) => \i___38_carry_i_1_n_0\,
      S(2) => \i___38_carry_i_2_n_0\,
      S(1) => \i___38_carry_i_3_n_0\,
      S(0) => data_in(0)
    );
\p_0_out_inferred__0/i___38_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__0/i___38_carry_n_0\,
      CO(3) => \p_0_out_inferred__0/i___38_carry__0_n_0\,
      CO(2) => \p_0_out_inferred__0/i___38_carry__0_n_1\,
      CO(1) => \p_0_out_inferred__0/i___38_carry__0_n_2\,
      CO(0) => \p_0_out_inferred__0/i___38_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data_in(5 downto 2),
      O(3) => \p_0_out_inferred__0/i___38_carry__0_n_4\,
      O(2) => \p_0_out_inferred__0/i___38_carry__0_n_5\,
      O(1) => \p_0_out_inferred__0/i___38_carry__0_n_6\,
      O(0) => \p_0_out_inferred__0/i___38_carry__0_n_7\,
      S(3) => \i___38_carry__0_i_1_n_0\,
      S(2) => \i___38_carry__0_i_2_n_0\,
      S(1) => \i___38_carry__0_i_3_n_0\,
      S(0) => \i___38_carry__0_i_4_n_0\
    );
\p_0_out_inferred__0/i___38_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__0/i___38_carry__0_n_0\,
      CO(3) => \p_0_out_inferred__0/i___38_carry__1_n_0\,
      CO(2) => \p_0_out_inferred__0/i___38_carry__1_n_1\,
      CO(1) => \p_0_out_inferred__0/i___38_carry__1_n_2\,
      CO(0) => \p_0_out_inferred__0/i___38_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data_in(9 downto 6),
      O(3) => \p_0_out_inferred__0/i___38_carry__1_n_4\,
      O(2) => \p_0_out_inferred__0/i___38_carry__1_n_5\,
      O(1) => \p_0_out_inferred__0/i___38_carry__1_n_6\,
      O(0) => \p_0_out_inferred__0/i___38_carry__1_n_7\,
      S(3) => \i___38_carry__1_i_1_n_0\,
      S(2) => \i___38_carry__1_i_2_n_0\,
      S(1) => \i___38_carry__1_i_3_n_0\,
      S(0) => \i___38_carry__1_i_4_n_0\
    );
\p_0_out_inferred__0/i___38_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__0/i___38_carry__1_n_0\,
      CO(3) => \p_0_out_inferred__0/i___38_carry__2_n_0\,
      CO(2) => \p_0_out_inferred__0/i___38_carry__2_n_1\,
      CO(1) => \p_0_out_inferred__0/i___38_carry__2_n_2\,
      CO(0) => \p_0_out_inferred__0/i___38_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data_in(13 downto 10),
      O(3) => \p_0_out_inferred__0/i___38_carry__2_n_4\,
      O(2) => \p_0_out_inferred__0/i___38_carry__2_n_5\,
      O(1) => \p_0_out_inferred__0/i___38_carry__2_n_6\,
      O(0) => \p_0_out_inferred__0/i___38_carry__2_n_7\,
      S(3) => \i___38_carry__2_i_1_n_0\,
      S(2) => \i___38_carry__2_i_2_n_0\,
      S(1) => \i___38_carry__2_i_3_n_0\,
      S(0) => \i___38_carry__2_i_4_n_0\
    );
\p_0_out_inferred__0/i___38_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__0/i___38_carry__2_n_0\,
      CO(3) => \NLW_p_0_out_inferred__0/i___38_carry__3_CO_UNCONNECTED\(3),
      CO(2) => \p_0_out_inferred__0/i___38_carry__3_n_1\,
      CO(1) => \NLW_p_0_out_inferred__0/i___38_carry__3_CO_UNCONNECTED\(1),
      CO(0) => \p_0_out_inferred__0/i___38_carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => data_in(14),
      O(3 downto 2) => \NLW_p_0_out_inferred__0/i___38_carry__3_O_UNCONNECTED\(3 downto 2),
      O(1) => \p_0_out_inferred__0/i___38_carry__3_n_6\,
      O(0) => \p_0_out_inferred__0/i___38_carry__3_n_7\,
      S(3 downto 2) => B"01",
      S(1) => \i___38_carry__3_i_1_n_0\,
      S(0) => \i___38_carry__3_i_2_n_0\
    );
\p_0_out_inferred__0/i___74_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_0_out_inferred__0/i___74_carry_n_0\,
      CO(2) => \p_0_out_inferred__0/i___74_carry_n_1\,
      CO(1) => \p_0_out_inferred__0/i___74_carry_n_2\,
      CO(0) => \p_0_out_inferred__0/i___74_carry_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => data_in(3 downto 1),
      DI(0) => '0',
      O(3) => \p_0_out_inferred__0/i___74_carry_n_4\,
      O(2) => \p_0_out_inferred__0/i___74_carry_n_5\,
      O(1) => \p_0_out_inferred__0/i___74_carry_n_6\,
      O(0) => \NLW_p_0_out_inferred__0/i___74_carry_O_UNCONNECTED\(0),
      S(3) => \i___74_carry_i_1_n_0\,
      S(2) => \i___74_carry_i_2_n_0\,
      S(1) => \i___74_carry_i_3_n_0\,
      S(0) => data_in(0)
    );
\p_0_out_inferred__0/i___74_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__0/i___74_carry_n_0\,
      CO(3) => \p_0_out_inferred__0/i___74_carry__0_n_0\,
      CO(2) => \p_0_out_inferred__0/i___74_carry__0_n_1\,
      CO(1) => \p_0_out_inferred__0/i___74_carry__0_n_2\,
      CO(0) => \p_0_out_inferred__0/i___74_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data_in(7 downto 4),
      O(3) => \p_0_out_inferred__0/i___74_carry__0_n_4\,
      O(2) => \p_0_out_inferred__0/i___74_carry__0_n_5\,
      O(1) => \p_0_out_inferred__0/i___74_carry__0_n_6\,
      O(0) => \p_0_out_inferred__0/i___74_carry__0_n_7\,
      S(3) => \i___74_carry__0_i_1_n_0\,
      S(2) => \i___74_carry__0_i_2_n_0\,
      S(1) => \i___74_carry__0_i_3_n_0\,
      S(0) => \i___74_carry__0_i_4_n_0\
    );
\p_0_out_inferred__0/i___74_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__0/i___74_carry__0_n_0\,
      CO(3) => \p_0_out_inferred__0/i___74_carry__1_n_0\,
      CO(2) => \p_0_out_inferred__0/i___74_carry__1_n_1\,
      CO(1) => \p_0_out_inferred__0/i___74_carry__1_n_2\,
      CO(0) => \p_0_out_inferred__0/i___74_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data_in(11 downto 8),
      O(3) => \p_0_out_inferred__0/i___74_carry__1_n_4\,
      O(2) => \p_0_out_inferred__0/i___74_carry__1_n_5\,
      O(1) => \p_0_out_inferred__0/i___74_carry__1_n_6\,
      O(0) => \p_0_out_inferred__0/i___74_carry__1_n_7\,
      S(3) => \i___74_carry__1_i_1_n_0\,
      S(2) => \i___74_carry__1_i_2_n_0\,
      S(1) => \i___74_carry__1_i_3_n_0\,
      S(0) => \i___74_carry__1_i_4_n_0\
    );
\p_0_out_inferred__0/i___74_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__0/i___74_carry__1_n_0\,
      CO(3) => \p_0_out_inferred__0/i___74_carry__2_n_0\,
      CO(2) => \p_0_out_inferred__0/i___74_carry__2_n_1\,
      CO(1) => \p_0_out_inferred__0/i___74_carry__2_n_2\,
      CO(0) => \p_0_out_inferred__0/i___74_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1 downto 0) => data_in(13 downto 12),
      O(3) => \p_0_out_inferred__0/i___74_carry__2_n_4\,
      O(2) => \p_0_out_inferred__0/i___74_carry__2_n_5\,
      O(1) => \p_0_out_inferred__0/i___74_carry__2_n_6\,
      O(0) => \p_0_out_inferred__0/i___74_carry__2_n_7\,
      S(3) => \i___74_carry__2_i_1_n_0\,
      S(2) => data_in(14),
      S(1) => \i___74_carry__2_i_2_n_0\,
      S(0) => \i___74_carry__2_i_3_n_0\
    );
\p_0_out_inferred__1/i___119_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_0_out_inferred__1/i___119_carry_n_0\,
      CO(2) => \p_0_out_inferred__1/i___119_carry_n_1\,
      CO(1) => \p_0_out_inferred__1/i___119_carry_n_2\,
      CO(0) => \p_0_out_inferred__1/i___119_carry_n_3\,
      CYINIT => '0',
      DI(3) => \i___119_carry_i_1_n_0\,
      DI(2) => data_in(2),
      DI(1 downto 0) => B"01",
      O(3) => \p_0_out_inferred__1/i___119_carry_n_4\,
      O(2) => \p_0_out_inferred__1/i___119_carry_n_5\,
      O(1) => \p_0_out_inferred__1/i___119_carry_n_6\,
      O(0) => \NLW_p_0_out_inferred__1/i___119_carry_O_UNCONNECTED\(0),
      S(3) => \i___119_carry_i_2_n_0\,
      S(2) => \i___119_carry_i_3_n_0\,
      S(1) => \i___119_carry_i_4_n_0\,
      S(0) => data_in(0)
    );
\p_0_out_inferred__1/i___119_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__1/i___119_carry_n_0\,
      CO(3) => \p_0_out_inferred__1/i___119_carry__0_n_0\,
      CO(2) => \p_0_out_inferred__1/i___119_carry__0_n_1\,
      CO(1) => \p_0_out_inferred__1/i___119_carry__0_n_2\,
      CO(0) => \p_0_out_inferred__1/i___119_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \i___119_carry__0_i_1_n_0\,
      DI(2) => \i___119_carry__0_i_2_n_0\,
      DI(1) => \i___119_carry__0_i_3_n_0\,
      DI(0) => \i___119_carry__0_i_4_n_0\,
      O(3) => \p_0_out_inferred__1/i___119_carry__0_n_4\,
      O(2) => \p_0_out_inferred__1/i___119_carry__0_n_5\,
      O(1) => \p_0_out_inferred__1/i___119_carry__0_n_6\,
      O(0) => \p_0_out_inferred__1/i___119_carry__0_n_7\,
      S(3) => \i___119_carry__0_i_5_n_0\,
      S(2) => \i___119_carry__0_i_6_n_0\,
      S(1) => \i___119_carry__0_i_7_n_0\,
      S(0) => \i___119_carry__0_i_8_n_0\
    );
\p_0_out_inferred__1/i___119_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__1/i___119_carry__0_n_0\,
      CO(3) => \p_0_out_inferred__1/i___119_carry__1_n_0\,
      CO(2) => \p_0_out_inferred__1/i___119_carry__1_n_1\,
      CO(1) => \p_0_out_inferred__1/i___119_carry__1_n_2\,
      CO(0) => \p_0_out_inferred__1/i___119_carry__1_n_3\,
      CYINIT => '0',
      DI(3) => \i___119_carry__1_i_1_n_0\,
      DI(2) => \i___119_carry__1_i_2_n_0\,
      DI(1) => \i___119_carry__1_i_3_n_0\,
      DI(0) => \i___119_carry__1_i_4_n_0\,
      O(3) => \p_0_out_inferred__1/i___119_carry__1_n_4\,
      O(2) => \p_0_out_inferred__1/i___119_carry__1_n_5\,
      O(1) => \p_0_out_inferred__1/i___119_carry__1_n_6\,
      O(0) => \p_0_out_inferred__1/i___119_carry__1_n_7\,
      S(3) => \i___119_carry__1_i_5_n_0\,
      S(2) => \i___119_carry__1_i_6_n_0\,
      S(1) => \i___119_carry__1_i_7_n_0\,
      S(0) => \i___119_carry__1_i_8_n_0\
    );
\p_0_out_inferred__1/i___119_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__1/i___119_carry__1_n_0\,
      CO(3) => \p_0_out_inferred__1/i___119_carry__2_n_0\,
      CO(2) => \p_0_out_inferred__1/i___119_carry__2_n_1\,
      CO(1) => \p_0_out_inferred__1/i___119_carry__2_n_2\,
      CO(0) => \p_0_out_inferred__1/i___119_carry__2_n_3\,
      CYINIT => '0',
      DI(3) => \i___119_carry__2_i_1_n_0\,
      DI(2) => \i___119_carry__2_i_2_n_0\,
      DI(1) => \i___119_carry__2_i_3_n_0\,
      DI(0) => \i___119_carry__2_i_4_n_0\,
      O(3) => \p_0_out_inferred__1/i___119_carry__2_n_4\,
      O(2) => \p_0_out_inferred__1/i___119_carry__2_n_5\,
      O(1) => \p_0_out_inferred__1/i___119_carry__2_n_6\,
      O(0) => \p_0_out_inferred__1/i___119_carry__2_n_7\,
      S(3) => \i___119_carry__2_i_5_n_0\,
      S(2) => \i___119_carry__2_i_6_n_0\,
      S(1) => \i___119_carry__2_i_7_n_0\,
      S(0) => \i___119_carry__2_i_8_n_0\
    );
\p_0_out_inferred__1/i___119_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__1/i___119_carry__2_n_0\,
      CO(3) => \NLW_p_0_out_inferred__1/i___119_carry__3_CO_UNCONNECTED\(3),
      CO(2) => \p_0_out_inferred__1/i___119_carry__3_n_1\,
      CO(1) => \NLW_p_0_out_inferred__1/i___119_carry__3_CO_UNCONNECTED\(1),
      CO(0) => \p_0_out_inferred__1/i___119_carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => data_in(14),
      O(3 downto 2) => \NLW_p_0_out_inferred__1/i___119_carry__3_O_UNCONNECTED\(3 downto 2),
      O(1) => \p_0_out_inferred__1/i___119_carry__3_n_6\,
      O(0) => \p_0_out_inferred__1/i___119_carry__3_n_7\,
      S(3 downto 2) => B"01",
      S(1) => \i___119_carry__3_i_1_n_0\,
      S(0) => \i___119_carry__3_i_2_n_0\
    );
\p_0_out_inferred__1/i___169_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_0_out_inferred__1/i___169_carry_n_0\,
      CO(2) => \p_0_out_inferred__1/i___169_carry_n_1\,
      CO(1) => \p_0_out_inferred__1/i___169_carry_n_2\,
      CO(0) => \p_0_out_inferred__1/i___169_carry_n_3\,
      CYINIT => '0',
      DI(3) => \p_0_out_inferred__1/i__carry__0_n_4\,
      DI(2) => \p_0_out_inferred__1/i__carry__0_n_5\,
      DI(1) => \p_0_out_inferred__1/i__carry__0_n_6\,
      DI(0) => \p_0_out_inferred__1/i__carry__0_n_7\,
      O(3) => \p_0_out_inferred__1/i___169_carry_n_4\,
      O(2) => \p_0_out_inferred__1/i___169_carry_n_5\,
      O(1) => \p_0_out_inferred__1/i___169_carry_n_6\,
      O(0) => \p_0_out_inferred__1/i___169_carry_n_7\,
      S(3) => \i___169_carry_i_1_n_0\,
      S(2) => \i___169_carry_i_2_n_0\,
      S(1) => \i___169_carry_i_3_n_0\,
      S(0) => \i___169_carry_i_4_n_0\
    );
\p_0_out_inferred__1/i___169_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__1/i___169_carry_n_0\,
      CO(3) => \p_0_out_inferred__1/i___169_carry__0_n_0\,
      CO(2) => \p_0_out_inferred__1/i___169_carry__0_n_1\,
      CO(1) => \p_0_out_inferred__1/i___169_carry__0_n_2\,
      CO(0) => \p_0_out_inferred__1/i___169_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \p_0_out_inferred__1/i__carry__1_n_4\,
      DI(2) => \p_0_out_inferred__1/i__carry__1_n_5\,
      DI(1) => \p_0_out_inferred__1/i__carry__1_n_6\,
      DI(0) => \p_0_out_inferred__1/i__carry__1_n_7\,
      O(3) => \p_0_out_inferred__1/i___169_carry__0_n_4\,
      O(2) => \p_0_out_inferred__1/i___169_carry__0_n_5\,
      O(1) => \p_0_out_inferred__1/i___169_carry__0_n_6\,
      O(0) => \p_0_out_inferred__1/i___169_carry__0_n_7\,
      S(3) => \i___169_carry__0_i_1_n_0\,
      S(2) => \i___169_carry__0_i_2_n_0\,
      S(1) => \i___169_carry__0_i_3_n_0\,
      S(0) => \i___169_carry__0_i_4_n_0\
    );
\p_0_out_inferred__1/i___169_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__1/i___169_carry__0_n_0\,
      CO(3) => \p_0_out_inferred__1/i___169_carry__1_n_0\,
      CO(2) => \p_0_out_inferred__1/i___169_carry__1_n_1\,
      CO(1) => \p_0_out_inferred__1/i___169_carry__1_n_2\,
      CO(0) => \p_0_out_inferred__1/i___169_carry__1_n_3\,
      CYINIT => '0',
      DI(3) => data_in(10),
      DI(2) => \i___169_carry__1_i_1_n_0\,
      DI(1) => \p_0_out_inferred__1/i__carry__2_n_6\,
      DI(0) => \p_0_out_inferred__1/i__carry__2_n_7\,
      O(3) => \p_0_out_inferred__1/i___169_carry__1_n_4\,
      O(2) => \p_0_out_inferred__1/i___169_carry__1_n_5\,
      O(1) => \p_0_out_inferred__1/i___169_carry__1_n_6\,
      O(0) => \p_0_out_inferred__1/i___169_carry__1_n_7\,
      S(3) => \i___169_carry__1_i_2_n_0\,
      S(2) => \i___169_carry__1_i_3_n_0\,
      S(1) => \i___169_carry__1_i_4_n_0\,
      S(0) => \i___169_carry__1_i_5_n_0\
    );
\p_0_out_inferred__1/i___169_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__1/i___169_carry__1_n_0\,
      CO(3) => \p_0_out_inferred__1/i___169_carry__2_n_0\,
      CO(2) => \p_0_out_inferred__1/i___169_carry__2_n_1\,
      CO(1) => \p_0_out_inferred__1/i___169_carry__2_n_2\,
      CO(0) => \p_0_out_inferred__1/i___169_carry__2_n_3\,
      CYINIT => '0',
      DI(3) => \p_0_out_inferred__1/i___36_carry_n_5\,
      DI(2) => \i___169_carry__2_i_1_n_0\,
      DI(1) => \i___169_carry__2_i_2_n_0\,
      DI(0) => \i___169_carry__2_i_3_n_0\,
      O(3) => \p_0_out_inferred__1/i___169_carry__2_n_4\,
      O(2) => \p_0_out_inferred__1/i___169_carry__2_n_5\,
      O(1) => \p_0_out_inferred__1/i___169_carry__2_n_6\,
      O(0) => \p_0_out_inferred__1/i___169_carry__2_n_7\,
      S(3) => \i___169_carry__2_i_4_n_0\,
      S(2) => \i___169_carry__2_i_5_n_0\,
      S(1) => \i___169_carry__2_i_6_n_0\,
      S(0) => \i___169_carry__2_i_7_n_0\
    );
\p_0_out_inferred__1/i___169_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__1/i___169_carry__2_n_0\,
      CO(3) => \NLW_p_0_out_inferred__1/i___169_carry__3_CO_UNCONNECTED\(3),
      CO(2) => \p_0_out_inferred__1/i___169_carry__3_n_1\,
      CO(1) => \NLW_p_0_out_inferred__1/i___169_carry__3_CO_UNCONNECTED\(1),
      CO(0) => \p_0_out_inferred__1/i___169_carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 2) => \NLW_p_0_out_inferred__1/i___169_carry__3_O_UNCONNECTED\(3 downto 2),
      O(1) => \p_0_out_inferred__1/i___169_carry__3_n_6\,
      O(0) => \p_0_out_inferred__1/i___169_carry__3_n_7\,
      S(3 downto 2) => B"01",
      S(1) => \p_0_out_inferred__1/i___36_carry_n_0\,
      S(0) => \i___169_carry__3_i_1_n_0\
    );
\p_0_out_inferred__1/i___221_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_0_out_inferred__1/i___221_carry_n_0\,
      CO(2) => \p_0_out_inferred__1/i___221_carry_n_1\,
      CO(1) => \p_0_out_inferred__1/i___221_carry_n_2\,
      CO(0) => \p_0_out_inferred__1/i___221_carry_n_3\,
      CYINIT => '0',
      DI(3) => \i___221_carry_i_1_n_0\,
      DI(2) => \i___221_carry_i_2_n_0\,
      DI(1) => \i___221_carry_i_3_n_0\,
      DI(0) => \i___221_carry_i_4_n_0\,
      O(3) => \p_0_out_inferred__1/i___221_carry_n_4\,
      O(2) => \p_0_out_inferred__1/i___221_carry_n_5\,
      O(1) => \p_0_out_inferred__1/i___221_carry_n_6\,
      O(0) => \p_0_out_inferred__1/i___221_carry_n_7\,
      S(3) => \i___221_carry_i_5_n_0\,
      S(2) => \i___221_carry_i_6_n_0\,
      S(1) => \i___221_carry_i_7_n_0\,
      S(0) => \i___221_carry_i_8_n_0\
    );
\p_0_out_inferred__1/i___221_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__1/i___221_carry_n_0\,
      CO(3) => \p_0_out_inferred__1/i___221_carry__0_n_0\,
      CO(2) => \p_0_out_inferred__1/i___221_carry__0_n_1\,
      CO(1) => \p_0_out_inferred__1/i___221_carry__0_n_2\,
      CO(0) => \p_0_out_inferred__1/i___221_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \i___221_carry__0_i_1_n_0\,
      DI(2) => \i___221_carry__0_i_2_n_0\,
      DI(1) => \i___221_carry__0_i_3_n_0\,
      DI(0) => \i___221_carry__0_i_4_n_0\,
      O(3) => \p_0_out_inferred__1/i___221_carry__0_n_4\,
      O(2) => \p_0_out_inferred__1/i___221_carry__0_n_5\,
      O(1) => \p_0_out_inferred__1/i___221_carry__0_n_6\,
      O(0) => \p_0_out_inferred__1/i___221_carry__0_n_7\,
      S(3) => \i___221_carry__0_i_5_n_0\,
      S(2) => \i___221_carry__0_i_6_n_0\,
      S(1) => \i___221_carry__0_i_7_n_0\,
      S(0) => \i___221_carry__0_i_8_n_0\
    );
\p_0_out_inferred__1/i___221_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__1/i___221_carry__0_n_0\,
      CO(3) => \p_0_out_inferred__1/i___221_carry__1_n_0\,
      CO(2) => \p_0_out_inferred__1/i___221_carry__1_n_1\,
      CO(1) => \p_0_out_inferred__1/i___221_carry__1_n_2\,
      CO(0) => \p_0_out_inferred__1/i___221_carry__1_n_3\,
      CYINIT => '0',
      DI(3) => \i___221_carry__1_i_1_n_0\,
      DI(2) => \i___221_carry__1_i_2_n_0\,
      DI(1) => \i___221_carry__1_i_3_n_0\,
      DI(0) => \i___221_carry__1_i_4_n_0\,
      O(3) => \p_0_out_inferred__1/i___221_carry__1_n_4\,
      O(2) => \p_0_out_inferred__1/i___221_carry__1_n_5\,
      O(1) => \p_0_out_inferred__1/i___221_carry__1_n_6\,
      O(0) => \p_0_out_inferred__1/i___221_carry__1_n_7\,
      S(3) => \i___221_carry__1_i_5_n_0\,
      S(2) => \i___221_carry__1_i_6_n_0\,
      S(1) => \i___221_carry__1_i_7_n_0\,
      S(0) => \i___221_carry__1_i_8_n_0\
    );
\p_0_out_inferred__1/i___221_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__1/i___221_carry__1_n_0\,
      CO(3) => \p_0_out_inferred__1/i___221_carry__2_n_0\,
      CO(2) => \p_0_out_inferred__1/i___221_carry__2_n_1\,
      CO(1) => \p_0_out_inferred__1/i___221_carry__2_n_2\,
      CO(0) => \p_0_out_inferred__1/i___221_carry__2_n_3\,
      CYINIT => '0',
      DI(3) => \i___221_carry__2_i_1_n_0\,
      DI(2) => \i___221_carry__2_i_2_n_0\,
      DI(1) => \i___221_carry__2_i_3_n_0\,
      DI(0) => \i___221_carry__2_i_4_n_0\,
      O(3) => \p_0_out_inferred__1/i___221_carry__2_n_4\,
      O(2) => \p_0_out_inferred__1/i___221_carry__2_n_5\,
      O(1) => \p_0_out_inferred__1/i___221_carry__2_n_6\,
      O(0) => \p_0_out_inferred__1/i___221_carry__2_n_7\,
      S(3) => \i___221_carry__2_i_5_n_0\,
      S(2) => \i___221_carry__2_i_6_n_0\,
      S(1) => \i___221_carry__2_i_7_n_0\,
      S(0) => \i___221_carry__2_i_8_n_0\
    );
\p_0_out_inferred__1/i___221_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__1/i___221_carry__2_n_0\,
      CO(3) => \p_0_out_inferred__1/i___221_carry__3_n_0\,
      CO(2) => \p_0_out_inferred__1/i___221_carry__3_n_1\,
      CO(1) => \p_0_out_inferred__1/i___221_carry__3_n_2\,
      CO(0) => \p_0_out_inferred__1/i___221_carry__3_n_3\,
      CYINIT => '0',
      DI(3) => \i___221_carry__3_i_1_n_0\,
      DI(2) => \i___221_carry__3_i_2_n_0\,
      DI(1) => \i___221_carry__3_i_3_n_0\,
      DI(0) => \i___221_carry__3_i_4_n_0\,
      O(3) => \p_0_out_inferred__1/i___221_carry__3_n_4\,
      O(2) => \p_0_out_inferred__1/i___221_carry__3_n_5\,
      O(1) => \p_0_out_inferred__1/i___221_carry__3_n_6\,
      O(0) => \p_0_out_inferred__1/i___221_carry__3_n_7\,
      S(3) => \i___221_carry__3_i_5_n_0\,
      S(2) => \i___221_carry__3_i_6_n_0\,
      S(1) => \i___221_carry__3_i_7_n_0\,
      S(0) => \i___221_carry__3_i_8_n_0\
    );
\p_0_out_inferred__1/i___221_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__1/i___221_carry__3_n_0\,
      CO(3) => \NLW_p_0_out_inferred__1/i___221_carry__4_CO_UNCONNECTED\(3),
      CO(2) => \p_0_out_inferred__1/i___221_carry__4_n_1\,
      CO(1) => \p_0_out_inferred__1/i___221_carry__4_n_2\,
      CO(0) => \p_0_out_inferred__1/i___221_carry__4_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => \i___221_carry__4_i_1_n_0\,
      DI(1) => \i___221_carry__4_i_2_n_0\,
      DI(0) => \i___221_carry__4_i_3_n_0\,
      O(3) => \p_0_out_inferred__1/i___221_carry__4_n_4\,
      O(2) => \p_0_out_inferred__1/i___221_carry__4_n_5\,
      O(1) => \p_0_out_inferred__1/i___221_carry__4_n_6\,
      O(0) => \p_0_out_inferred__1/i___221_carry__4_n_7\,
      S(3) => \i___221_carry__4_i_4_n_0\,
      S(2) => \i___221_carry__4_i_5_n_0\,
      S(1) => \i___221_carry__4_i_6_n_0\,
      S(0) => \i___221_carry__4_i_7_n_0\
    );
\p_0_out_inferred__1/i___36_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_0_out_inferred__1/i___36_carry_n_0\,
      CO(2) => \NLW_p_0_out_inferred__1/i___36_carry_CO_UNCONNECTED\(2),
      CO(1) => \p_0_out_inferred__1/i___36_carry_n_2\,
      CO(0) => \p_0_out_inferred__1/i___36_carry_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => data_in(14),
      DI(0) => '0',
      O(3) => \NLW_p_0_out_inferred__1/i___36_carry_O_UNCONNECTED\(3),
      O(2) => \p_0_out_inferred__1/i___36_carry_n_5\,
      O(1) => \p_0_out_inferred__1/i___36_carry_n_6\,
      O(0) => \NLW_p_0_out_inferred__1/i___36_carry_O_UNCONNECTED\(0),
      S(3) => '1',
      S(2) => \i___36_carry_i_1_n_0\,
      S(1) => \i___36_carry_i_2_n_0\,
      S(0) => data_in(13)
    );
\p_0_out_inferred__1/i___42_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_0_out_inferred__1/i___42_carry_n_0\,
      CO(2) => \p_0_out_inferred__1/i___42_carry_n_1\,
      CO(1) => \p_0_out_inferred__1/i___42_carry_n_2\,
      CO(0) => \p_0_out_inferred__1/i___42_carry_n_3\,
      CYINIT => '0',
      DI(3) => data_in(0),
      DI(2 downto 0) => B"001",
      O(3) => \p_0_out_inferred__1/i___42_carry_n_4\,
      O(2) => \p_0_out_inferred__1/i___42_carry_n_5\,
      O(1) => \p_0_out_inferred__1/i___42_carry_n_6\,
      O(0) => \NLW_p_0_out_inferred__1/i___42_carry_O_UNCONNECTED\(0),
      S(3) => \i___42_carry_i_1_n_0\,
      S(2) => \i___42_carry_i_2_n_0\,
      S(1) => \i___42_carry_i_3_n_0\,
      S(0) => data_in(0)
    );
\p_0_out_inferred__1/i___42_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__1/i___42_carry_n_0\,
      CO(3) => \p_0_out_inferred__1/i___42_carry__0_n_0\,
      CO(2) => \p_0_out_inferred__1/i___42_carry__0_n_1\,
      CO(1) => \p_0_out_inferred__1/i___42_carry__0_n_2\,
      CO(0) => \p_0_out_inferred__1/i___42_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data_in(4 downto 1),
      O(3) => \p_0_out_inferred__1/i___42_carry__0_n_4\,
      O(2) => \p_0_out_inferred__1/i___42_carry__0_n_5\,
      O(1) => \p_0_out_inferred__1/i___42_carry__0_n_6\,
      O(0) => \p_0_out_inferred__1/i___42_carry__0_n_7\,
      S(3) => \i___42_carry__0_i_1_n_0\,
      S(2) => \i___42_carry__0_i_2_n_0\,
      S(1) => \i___42_carry__0_i_3_n_0\,
      S(0) => \i___42_carry__0_i_4_n_0\
    );
\p_0_out_inferred__1/i___42_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__1/i___42_carry__0_n_0\,
      CO(3) => \p_0_out_inferred__1/i___42_carry__1_n_0\,
      CO(2) => \p_0_out_inferred__1/i___42_carry__1_n_1\,
      CO(1) => \p_0_out_inferred__1/i___42_carry__1_n_2\,
      CO(0) => \p_0_out_inferred__1/i___42_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data_in(8 downto 5),
      O(3) => \p_0_out_inferred__1/i___42_carry__1_n_4\,
      O(2) => \p_0_out_inferred__1/i___42_carry__1_n_5\,
      O(1) => \p_0_out_inferred__1/i___42_carry__1_n_6\,
      O(0) => \p_0_out_inferred__1/i___42_carry__1_n_7\,
      S(3) => \i___42_carry__1_i_1_n_0\,
      S(2) => \i___42_carry__1_i_2_n_0\,
      S(1) => \i___42_carry__1_i_3_n_0\,
      S(0) => \i___42_carry__1_i_4_n_0\
    );
\p_0_out_inferred__1/i___42_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__1/i___42_carry__1_n_0\,
      CO(3) => \p_0_out_inferred__1/i___42_carry__2_n_0\,
      CO(2) => \p_0_out_inferred__1/i___42_carry__2_n_1\,
      CO(1) => \p_0_out_inferred__1/i___42_carry__2_n_2\,
      CO(0) => \p_0_out_inferred__1/i___42_carry__2_n_3\,
      CYINIT => '0',
      DI(3) => data_in(15),
      DI(2 downto 0) => data_in(11 downto 9),
      O(3) => \p_0_out_inferred__1/i___42_carry__2_n_4\,
      O(2) => \p_0_out_inferred__1/i___42_carry__2_n_5\,
      O(1) => \p_0_out_inferred__1/i___42_carry__2_n_6\,
      O(0) => \p_0_out_inferred__1/i___42_carry__2_n_7\,
      S(3) => \i___42_carry__2_i_1_n_0\,
      S(2) => \i___42_carry__2_i_2_n_0\,
      S(1) => \i___42_carry__2_i_3_n_0\,
      S(0) => \i___42_carry__2_i_4_n_0\
    );
\p_0_out_inferred__1/i___42_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__1/i___42_carry__2_n_0\,
      CO(3) => \p_0_out_inferred__1/i___42_carry__3_n_0\,
      CO(2) => \NLW_p_0_out_inferred__1/i___42_carry__3_CO_UNCONNECTED\(2),
      CO(1) => \p_0_out_inferred__1/i___42_carry__3_n_2\,
      CO(0) => \p_0_out_inferred__1/i___42_carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"01",
      DI(1 downto 0) => data_in(14 downto 13),
      O(3) => \NLW_p_0_out_inferred__1/i___42_carry__3_O_UNCONNECTED\(3),
      O(2) => \p_0_out_inferred__1/i___42_carry__3_n_5\,
      O(1) => \p_0_out_inferred__1/i___42_carry__3_n_6\,
      O(0) => \p_0_out_inferred__1/i___42_carry__3_n_7\,
      S(3) => '1',
      S(2) => data_in(15),
      S(1) => \i___42_carry__3_i_1_n_0\,
      S(0) => \i___42_carry__3_i_2_n_0\
    );
\p_0_out_inferred__1/i___80_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_0_out_inferred__1/i___80_carry_n_0\,
      CO(2) => \p_0_out_inferred__1/i___80_carry_n_1\,
      CO(1) => \p_0_out_inferred__1/i___80_carry_n_2\,
      CO(0) => \p_0_out_inferred__1/i___80_carry_n_3\,
      CYINIT => '0',
      DI(3) => data_in(0),
      DI(2 downto 0) => B"001",
      O(3) => \p_0_out_inferred__1/i___80_carry_n_4\,
      O(2) => \p_0_out_inferred__1/i___80_carry_n_5\,
      O(1) => \p_0_out_inferred__1/i___80_carry_n_6\,
      O(0) => \NLW_p_0_out_inferred__1/i___80_carry_O_UNCONNECTED\(0),
      S(3) => \i___80_carry_i_1_n_0\,
      S(2) => \i___80_carry_i_2_n_0\,
      S(1) => \i___80_carry_i_3_n_0\,
      S(0) => data_in(0)
    );
\p_0_out_inferred__1/i___80_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__1/i___80_carry_n_0\,
      CO(3) => \p_0_out_inferred__1/i___80_carry__0_n_0\,
      CO(2) => \p_0_out_inferred__1/i___80_carry__0_n_1\,
      CO(1) => \p_0_out_inferred__1/i___80_carry__0_n_2\,
      CO(0) => \p_0_out_inferred__1/i___80_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data_in(4 downto 1),
      O(3) => \p_0_out_inferred__1/i___80_carry__0_n_4\,
      O(2) => \p_0_out_inferred__1/i___80_carry__0_n_5\,
      O(1) => \p_0_out_inferred__1/i___80_carry__0_n_6\,
      O(0) => \p_0_out_inferred__1/i___80_carry__0_n_7\,
      S(3) => \i___80_carry__0_i_1_n_0\,
      S(2) => \i___80_carry__0_i_2_n_0\,
      S(1) => \i___80_carry__0_i_3_n_0\,
      S(0) => \i___80_carry__0_i_4_n_0\
    );
\p_0_out_inferred__1/i___80_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__1/i___80_carry__0_n_0\,
      CO(3) => \p_0_out_inferred__1/i___80_carry__1_n_0\,
      CO(2) => \p_0_out_inferred__1/i___80_carry__1_n_1\,
      CO(1) => \p_0_out_inferred__1/i___80_carry__1_n_2\,
      CO(0) => \p_0_out_inferred__1/i___80_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data_in(8 downto 5),
      O(3) => \p_0_out_inferred__1/i___80_carry__1_n_4\,
      O(2) => \p_0_out_inferred__1/i___80_carry__1_n_5\,
      O(1) => \p_0_out_inferred__1/i___80_carry__1_n_6\,
      O(0) => \p_0_out_inferred__1/i___80_carry__1_n_7\,
      S(3) => \i___80_carry__1_i_1_n_0\,
      S(2) => \i___80_carry__1_i_2_n_0\,
      S(1) => \i___80_carry__1_i_3_n_0\,
      S(0) => \i___80_carry__1_i_4_n_0\
    );
\p_0_out_inferred__1/i___80_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__1/i___80_carry__1_n_0\,
      CO(3) => \p_0_out_inferred__1/i___80_carry__2_n_0\,
      CO(2) => \p_0_out_inferred__1/i___80_carry__2_n_1\,
      CO(1) => \p_0_out_inferred__1/i___80_carry__2_n_2\,
      CO(0) => \p_0_out_inferred__1/i___80_carry__2_n_3\,
      CYINIT => '0',
      DI(3) => data_in(15),
      DI(2 downto 0) => data_in(11 downto 9),
      O(3) => \p_0_out_inferred__1/i___80_carry__2_n_4\,
      O(2) => \p_0_out_inferred__1/i___80_carry__2_n_5\,
      O(1) => \p_0_out_inferred__1/i___80_carry__2_n_6\,
      O(0) => \p_0_out_inferred__1/i___80_carry__2_n_7\,
      S(3) => \i___80_carry__2_i_1_n_0\,
      S(2) => \i___80_carry__2_i_2_n_0\,
      S(1) => \i___80_carry__2_i_3_n_0\,
      S(0) => \i___80_carry__2_i_4_n_0\
    );
\p_0_out_inferred__1/i___80_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__1/i___80_carry__2_n_0\,
      CO(3) => \p_0_out_inferred__1/i___80_carry__3_n_0\,
      CO(2) => \NLW_p_0_out_inferred__1/i___80_carry__3_CO_UNCONNECTED\(2),
      CO(1) => \p_0_out_inferred__1/i___80_carry__3_n_2\,
      CO(0) => \p_0_out_inferred__1/i___80_carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"01",
      DI(1 downto 0) => data_in(14 downto 13),
      O(3) => \NLW_p_0_out_inferred__1/i___80_carry__3_O_UNCONNECTED\(3),
      O(2) => \p_0_out_inferred__1/i___80_carry__3_n_5\,
      O(1) => \p_0_out_inferred__1/i___80_carry__3_n_6\,
      O(0) => \p_0_out_inferred__1/i___80_carry__3_n_7\,
      S(3) => '1',
      S(2) => data_in(15),
      S(1) => \i___80_carry__3_i_1_n_0\,
      S(0) => \i___80_carry__3_i_2_n_0\
    );
\p_0_out_inferred__1/i__carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_0_out_inferred__1/i__carry_n_0\,
      CO(2) => \p_0_out_inferred__1/i__carry_n_1\,
      CO(1) => \p_0_out_inferred__1/i__carry_n_2\,
      CO(0) => \p_0_out_inferred__1/i__carry_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => data_in(1 downto 0),
      DI(1 downto 0) => B"01",
      O(3) => \p_0_out_inferred__1/i__carry_n_4\,
      O(2) => \p_0_out_inferred__1/i__carry_n_5\,
      O(1) => \p_0_out_inferred__1/i__carry_n_6\,
      O(0) => \NLW_p_0_out_inferred__1/i__carry_O_UNCONNECTED\(0),
      S(3) => \i__carry_i_1__7_n_0\,
      S(2) => \i__carry_i_2__7_n_0\,
      S(1) => \i__carry_i_3_n_0\,
      S(0) => data_in(0)
    );
\p_0_out_inferred__1/i__carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__1/i__carry_n_0\,
      CO(3) => \p_0_out_inferred__1/i__carry__0_n_0\,
      CO(2) => \p_0_out_inferred__1/i__carry__0_n_1\,
      CO(1) => \p_0_out_inferred__1/i__carry__0_n_2\,
      CO(0) => \p_0_out_inferred__1/i__carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data_in(5 downto 2),
      O(3) => \p_0_out_inferred__1/i__carry__0_n_4\,
      O(2) => \p_0_out_inferred__1/i__carry__0_n_5\,
      O(1) => \p_0_out_inferred__1/i__carry__0_n_6\,
      O(0) => \p_0_out_inferred__1/i__carry__0_n_7\,
      S(3) => \i__carry__0_i_1__7_n_0\,
      S(2) => \i__carry__0_i_2__7_n_0\,
      S(1) => \i__carry__0_i_3__7_n_0\,
      S(0) => \i__carry__0_i_4__7_n_0\
    );
\p_0_out_inferred__1/i__carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__1/i__carry__0_n_0\,
      CO(3) => \p_0_out_inferred__1/i__carry__1_n_0\,
      CO(2) => \p_0_out_inferred__1/i__carry__1_n_1\,
      CO(1) => \p_0_out_inferred__1/i__carry__1_n_2\,
      CO(0) => \p_0_out_inferred__1/i__carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data_in(9 downto 6),
      O(3) => \p_0_out_inferred__1/i__carry__1_n_4\,
      O(2) => \p_0_out_inferred__1/i__carry__1_n_5\,
      O(1) => \p_0_out_inferred__1/i__carry__1_n_6\,
      O(0) => \p_0_out_inferred__1/i__carry__1_n_7\,
      S(3) => \i__carry__1_i_1__7_n_0\,
      S(2) => \i__carry__1_i_2__7_n_0\,
      S(1) => \i__carry__1_i_3__7_n_0\,
      S(0) => \i__carry__1_i_4__7_n_0\
    );
\p_0_out_inferred__1/i__carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__1/i__carry__1_n_0\,
      CO(3) => \p_0_out_inferred__1/i__carry__2_n_0\,
      CO(2) => \p_0_out_inferred__1/i__carry__2_n_1\,
      CO(1) => \p_0_out_inferred__1/i__carry__2_n_2\,
      CO(0) => \p_0_out_inferred__1/i__carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data_in(13 downto 10),
      O(3) => \p_0_out_inferred__1/i__carry__2_n_4\,
      O(2) => \p_0_out_inferred__1/i__carry__2_n_5\,
      O(1) => \p_0_out_inferred__1/i__carry__2_n_6\,
      O(0) => \p_0_out_inferred__1/i__carry__2_n_7\,
      S(3) => \i__carry__2_i_1_n_0\,
      S(2) => \i__carry__2_i_2__7_n_0\,
      S(1) => \i__carry__2_i_3__7_n_0\,
      S(0) => \i__carry__2_i_4__7_n_0\
    );
\p_0_out_inferred__1/i__carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__1/i__carry__2_n_0\,
      CO(3) => \NLW_p_0_out_inferred__1/i__carry__3_CO_UNCONNECTED\(3),
      CO(2) => \p_0_out_inferred__1/i__carry__3_n_1\,
      CO(1) => \NLW_p_0_out_inferred__1/i__carry__3_CO_UNCONNECTED\(1),
      CO(0) => \p_0_out_inferred__1/i__carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => data_in(14),
      O(3 downto 2) => \NLW_p_0_out_inferred__1/i__carry__3_O_UNCONNECTED\(3 downto 2),
      O(1) => \p_0_out_inferred__1/i__carry__3_n_6\,
      O(0) => \p_0_out_inferred__1/i__carry__3_n_7\,
      S(3 downto 2) => B"01",
      S(1) => \i__carry__3_i_1_n_0\,
      S(0) => \i__carry__3_i_2_n_0\
    );
\p_0_out_inferred__34/i__carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_0_out_inferred__34/i__carry_n_0\,
      CO(2) => \p_0_out_inferred__34/i__carry_n_1\,
      CO(1) => \p_0_out_inferred__34/i__carry_n_2\,
      CO(0) => \p_0_out_inferred__34/i__carry_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \samples_reg[2]_9\(5 downto 2),
      O(3) => \p_0_out_inferred__34/i__carry_n_4\,
      O(2) => \p_0_out_inferred__34/i__carry_n_5\,
      O(1) => \p_0_out_inferred__34/i__carry_n_6\,
      O(0) => \p_0_out_inferred__34/i__carry_n_7\,
      S(3) => \i__carry_i_1_n_0\,
      S(2) => \i__carry_i_2_n_0\,
      S(1) => \i__carry_i_3__0_n_0\,
      S(0) => \i__carry_i_4_n_0\
    );
\p_0_out_inferred__34/i__carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__34/i__carry_n_0\,
      CO(3) => \p_0_out_inferred__34/i__carry__0_n_0\,
      CO(2) => \p_0_out_inferred__34/i__carry__0_n_1\,
      CO(1) => \p_0_out_inferred__34/i__carry__0_n_2\,
      CO(0) => \p_0_out_inferred__34/i__carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \samples_reg[2]_9\(9 downto 6),
      O(3) => \p_0_out_inferred__34/i__carry__0_n_4\,
      O(2) => \p_0_out_inferred__34/i__carry__0_n_5\,
      O(1) => \p_0_out_inferred__34/i__carry__0_n_6\,
      O(0) => \p_0_out_inferred__34/i__carry__0_n_7\,
      S(3) => \i__carry__0_i_1_n_0\,
      S(2) => \i__carry__0_i_2_n_0\,
      S(1) => \i__carry__0_i_3_n_0\,
      S(0) => \i__carry__0_i_4_n_0\
    );
\p_0_out_inferred__34/i__carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__34/i__carry__0_n_0\,
      CO(3) => \p_0_out_inferred__34/i__carry__1_n_0\,
      CO(2) => \p_0_out_inferred__34/i__carry__1_n_1\,
      CO(1) => \p_0_out_inferred__34/i__carry__1_n_2\,
      CO(0) => \p_0_out_inferred__34/i__carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \samples_reg[2]_9\(13 downto 10),
      O(3) => \p_0_out_inferred__34/i__carry__1_n_4\,
      O(2) => \p_0_out_inferred__34/i__carry__1_n_5\,
      O(1) => \p_0_out_inferred__34/i__carry__1_n_6\,
      O(0) => \p_0_out_inferred__34/i__carry__1_n_7\,
      S(3) => \i__carry__1_i_1_n_0\,
      S(2) => \i__carry__1_i_2_n_0\,
      S(1) => \i__carry__1_i_3_n_0\,
      S(0) => \i__carry__1_i_4_n_0\
    );
\p_0_out_inferred__34/i__carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__34/i__carry__1_n_0\,
      CO(3) => \p_0_out_inferred__34/i__carry__2_n_0\,
      CO(2) => \p_0_out_inferred__34/i__carry__2_n_1\,
      CO(1) => \p_0_out_inferred__34/i__carry__2_n_2\,
      CO(0) => \p_0_out_inferred__34/i__carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \samples_reg[2]_9\(17 downto 14),
      O(3) => \p_0_out_inferred__34/i__carry__2_n_4\,
      O(2) => \p_0_out_inferred__34/i__carry__2_n_5\,
      O(1) => \p_0_out_inferred__34/i__carry__2_n_6\,
      O(0) => \p_0_out_inferred__34/i__carry__2_n_7\,
      S(3) => \i__carry__2_i_1__0_n_0\,
      S(2) => \i__carry__2_i_2_n_0\,
      S(1) => \i__carry__2_i_3_n_0\,
      S(0) => \i__carry__2_i_4_n_0\
    );
\p_0_out_inferred__34/i__carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__34/i__carry__2_n_0\,
      CO(3) => \p_0_out_inferred__34/i__carry__3_n_0\,
      CO(2) => \p_0_out_inferred__34/i__carry__3_n_1\,
      CO(1) => \p_0_out_inferred__34/i__carry__3_n_2\,
      CO(0) => \p_0_out_inferred__34/i__carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \samples_reg[2]_9\(21 downto 18),
      O(3) => \p_0_out_inferred__34/i__carry__3_n_4\,
      O(2) => \p_0_out_inferred__34/i__carry__3_n_5\,
      O(1) => \p_0_out_inferred__34/i__carry__3_n_6\,
      O(0) => \p_0_out_inferred__34/i__carry__3_n_7\,
      S(3) => \i__carry__3_i_1__0_n_0\,
      S(2) => \i__carry__3_i_2__0_n_0\,
      S(1) => \i__carry__3_i_3_n_0\,
      S(0) => \i__carry__3_i_4_n_0\
    );
\p_0_out_inferred__34/i__carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__34/i__carry__3_n_0\,
      CO(3) => \p_0_out_inferred__34/i__carry__4_n_0\,
      CO(2) => \p_0_out_inferred__34/i__carry__4_n_1\,
      CO(1) => \p_0_out_inferred__34/i__carry__4_n_2\,
      CO(0) => \p_0_out_inferred__34/i__carry__4_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry__4_i_1__4_n_0\,
      DI(2 downto 0) => \samples_reg[2]_9\(24 downto 22),
      O(3) => \p_0_out_inferred__34/i__carry__4_n_4\,
      O(2) => \p_0_out_inferred__34/i__carry__4_n_5\,
      O(1) => \p_0_out_inferred__34/i__carry__4_n_6\,
      O(0) => \p_0_out_inferred__34/i__carry__4_n_7\,
      S(3) => \i__carry__4_i_2__6_n_0\,
      S(2) => \i__carry__4_i_3_n_0\,
      S(1) => \i__carry__4_i_4_n_0\,
      S(0) => \i__carry__4_i_5_n_0\
    );
\p_0_out_inferred__34/i__carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__34/i__carry__4_n_0\,
      CO(3 downto 0) => \NLW_p_0_out_inferred__34/i__carry__5_CO_UNCONNECTED\(3 downto 0),
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 1) => \NLW_p_0_out_inferred__34/i__carry__5_O_UNCONNECTED\(3 downto 1),
      O(0) => \p_0_out_inferred__34/i__carry__5_n_7\,
      S(3 downto 0) => B"0001"
    );
\p_0_out_inferred__36/i__carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_0_out_inferred__36/i__carry_n_0\,
      CO(2) => \p_0_out_inferred__36/i__carry_n_1\,
      CO(1) => \p_0_out_inferred__36/i__carry_n_2\,
      CO(0) => \p_0_out_inferred__36/i__carry_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[15]_11\(3 downto 0),
      O(3) => \p_0_out_inferred__36/i__carry_n_4\,
      O(2) => \p_0_out_inferred__36/i__carry_n_5\,
      O(1) => \p_0_out_inferred__36/i__carry_n_6\,
      O(0) => \p_0_out_inferred__36/i__carry_n_7\,
      S(3) => \i__carry_i_1__5_n_0\,
      S(2) => \i__carry_i_2__5_n_0\,
      S(1) => \i__carry_i_3__6_n_0\,
      S(0) => \i__carry_i_4__5_n_0\
    );
\p_0_out_inferred__36/i__carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__36/i__carry_n_0\,
      CO(3) => \p_0_out_inferred__36/i__carry__0_n_0\,
      CO(2) => \p_0_out_inferred__36/i__carry__0_n_1\,
      CO(1) => \p_0_out_inferred__36/i__carry__0_n_2\,
      CO(0) => \p_0_out_inferred__36/i__carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[15]_11\(7 downto 4),
      O(3) => \p_0_out_inferred__36/i__carry__0_n_4\,
      O(2) => \p_0_out_inferred__36/i__carry__0_n_5\,
      O(1) => \p_0_out_inferred__36/i__carry__0_n_6\,
      O(0) => \p_0_out_inferred__36/i__carry__0_n_7\,
      S(3) => \i__carry__0_i_1__5_n_0\,
      S(2) => \i__carry__0_i_2__5_n_0\,
      S(1) => \i__carry__0_i_3__5_n_0\,
      S(0) => \i__carry__0_i_4__5_n_0\
    );
\p_0_out_inferred__36/i__carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__36/i__carry__0_n_0\,
      CO(3) => \p_0_out_inferred__36/i__carry__1_n_0\,
      CO(2) => \p_0_out_inferred__36/i__carry__1_n_1\,
      CO(1) => \p_0_out_inferred__36/i__carry__1_n_2\,
      CO(0) => \p_0_out_inferred__36/i__carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[15]_11\(11 downto 8),
      O(3) => \p_0_out_inferred__36/i__carry__1_n_4\,
      O(2) => \p_0_out_inferred__36/i__carry__1_n_5\,
      O(1) => \p_0_out_inferred__36/i__carry__1_n_6\,
      O(0) => \p_0_out_inferred__36/i__carry__1_n_7\,
      S(3) => \i__carry__1_i_1__5_n_0\,
      S(2) => \i__carry__1_i_2__5_n_0\,
      S(1) => \i__carry__1_i_3__5_n_0\,
      S(0) => \i__carry__1_i_4__5_n_0\
    );
\p_0_out_inferred__36/i__carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__36/i__carry__1_n_0\,
      CO(3) => \p_0_out_inferred__36/i__carry__2_n_0\,
      CO(2) => \p_0_out_inferred__36/i__carry__2_n_1\,
      CO(1) => \p_0_out_inferred__36/i__carry__2_n_2\,
      CO(0) => \p_0_out_inferred__36/i__carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[15]_11\(15 downto 12),
      O(3) => \p_0_out_inferred__36/i__carry__2_n_4\,
      O(2) => \p_0_out_inferred__36/i__carry__2_n_5\,
      O(1) => \p_0_out_inferred__36/i__carry__2_n_6\,
      O(0) => \p_0_out_inferred__36/i__carry__2_n_7\,
      S(3) => \i__carry__2_i_1__6_n_0\,
      S(2) => \i__carry__2_i_2__5_n_0\,
      S(1) => \i__carry__2_i_3__5_n_0\,
      S(0) => \i__carry__2_i_4__5_n_0\
    );
\p_0_out_inferred__36/i__carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__36/i__carry__2_n_0\,
      CO(3) => \p_0_out_inferred__36/i__carry__3_n_0\,
      CO(2) => \p_0_out_inferred__36/i__carry__3_n_1\,
      CO(1) => \p_0_out_inferred__36/i__carry__3_n_2\,
      CO(0) => \p_0_out_inferred__36/i__carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[15]_11\(19 downto 16),
      O(3) => \p_0_out_inferred__36/i__carry__3_n_4\,
      O(2) => \p_0_out_inferred__36/i__carry__3_n_5\,
      O(1) => \p_0_out_inferred__36/i__carry__3_n_6\,
      O(0) => \p_0_out_inferred__36/i__carry__3_n_7\,
      S(3) => \i__carry__3_i_1__6_n_0\,
      S(2) => \i__carry__3_i_2__6_n_0\,
      S(1) => \i__carry__3_i_3__5_n_0\,
      S(0) => \i__carry__3_i_4__5_n_0\
    );
\p_0_out_inferred__36/i__carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__36/i__carry__3_n_0\,
      CO(3) => \p_0_out_inferred__36/i__carry__4_n_0\,
      CO(2) => \p_0_out_inferred__36/i__carry__4_n_1\,
      CO(1) => \p_0_out_inferred__36/i__carry__4_n_2\,
      CO(0) => \p_0_out_inferred__36/i__carry__4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[15]_11\(23 downto 20),
      O(3) => \p_0_out_inferred__36/i__carry__4_n_4\,
      O(2) => \p_0_out_inferred__36/i__carry__4_n_5\,
      O(1) => \p_0_out_inferred__36/i__carry__4_n_6\,
      O(0) => \p_0_out_inferred__36/i__carry__4_n_7\,
      S(3) => \i__carry__4_i_1__5_n_0\,
      S(2) => \i__carry__4_i_2__4_n_0\,
      S(1) => \i__carry__4_i_3__5_n_0\,
      S(0) => \i__carry__4_i_4__5_n_0\
    );
\p_0_out_inferred__36/i__carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__36/i__carry__4_n_0\,
      CO(3) => \p_0_out_inferred__36/i__carry__5_n_0\,
      CO(2) => \p_0_out_inferred__36/i__carry__5_n_1\,
      CO(1) => \p_0_out_inferred__36/i__carry__5_n_2\,
      CO(0) => \p_0_out_inferred__36/i__carry__5_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry__5_i_1__4_n_0\,
      DI(2) => \samples_reg[4]_2\(26),
      DI(1 downto 0) => \sum_reg[15]_11\(25 downto 24),
      O(3) => \p_0_out_inferred__36/i__carry__5_n_4\,
      O(2) => \p_0_out_inferred__36/i__carry__5_n_5\,
      O(1) => \p_0_out_inferred__36/i__carry__5_n_6\,
      O(0) => \p_0_out_inferred__36/i__carry__5_n_7\,
      S(3) => \i__carry__5_i_2__5_n_0\,
      S(2) => \i__carry__5_i_3__5_n_0\,
      S(1) => \i__carry__5_i_4__3_n_0\,
      S(0) => \i__carry__5_i_5__0_n_0\
    );
\p_0_out_inferred__36/i__carry__6\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__36/i__carry__5_n_0\,
      CO(3 downto 0) => \NLW_p_0_out_inferred__36/i__carry__6_CO_UNCONNECTED\(3 downto 0),
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 1) => \NLW_p_0_out_inferred__36/i__carry__6_O_UNCONNECTED\(3 downto 1),
      O(0) => \p_0_out_inferred__36/i__carry__6_n_7\,
      S(3 downto 0) => B"0001"
    );
\p_0_out_inferred__38/i__carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_0_out_inferred__38/i__carry_n_0\,
      CO(2) => \p_0_out_inferred__38/i__carry_n_1\,
      CO(1) => \p_0_out_inferred__38/i__carry_n_2\,
      CO(0) => \p_0_out_inferred__38/i__carry_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[13]_13\(4 downto 1),
      O(3) => \p_0_out_inferred__38/i__carry_n_4\,
      O(2) => \p_0_out_inferred__38/i__carry_n_5\,
      O(1) => \p_0_out_inferred__38/i__carry_n_6\,
      O(0) => \p_0_out_inferred__38/i__carry_n_7\,
      S(3) => \i__carry_i_1__0_n_0\,
      S(2) => \i__carry_i_2__0_n_0\,
      S(1) => \i__carry_i_3__1_n_0\,
      S(0) => \i__carry_i_4__0_n_0\
    );
\p_0_out_inferred__38/i__carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__38/i__carry_n_0\,
      CO(3) => \p_0_out_inferred__38/i__carry__0_n_0\,
      CO(2) => \p_0_out_inferred__38/i__carry__0_n_1\,
      CO(1) => \p_0_out_inferred__38/i__carry__0_n_2\,
      CO(0) => \p_0_out_inferred__38/i__carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[13]_13\(8 downto 5),
      O(3) => \p_0_out_inferred__38/i__carry__0_n_4\,
      O(2) => \p_0_out_inferred__38/i__carry__0_n_5\,
      O(1) => \p_0_out_inferred__38/i__carry__0_n_6\,
      O(0) => \p_0_out_inferred__38/i__carry__0_n_7\,
      S(3) => \i__carry__0_i_1__0_n_0\,
      S(2) => \i__carry__0_i_2__0_n_0\,
      S(1) => \i__carry__0_i_3__0_n_0\,
      S(0) => \i__carry__0_i_4__0_n_0\
    );
\p_0_out_inferred__38/i__carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__38/i__carry__0_n_0\,
      CO(3) => \p_0_out_inferred__38/i__carry__1_n_0\,
      CO(2) => \p_0_out_inferred__38/i__carry__1_n_1\,
      CO(1) => \p_0_out_inferred__38/i__carry__1_n_2\,
      CO(0) => \p_0_out_inferred__38/i__carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[13]_13\(12 downto 9),
      O(3) => \p_0_out_inferred__38/i__carry__1_n_4\,
      O(2) => \p_0_out_inferred__38/i__carry__1_n_5\,
      O(1) => \p_0_out_inferred__38/i__carry__1_n_6\,
      O(0) => \p_0_out_inferred__38/i__carry__1_n_7\,
      S(3) => \i__carry__1_i_1__0_n_0\,
      S(2) => \i__carry__1_i_2__0_n_0\,
      S(1) => \i__carry__1_i_3__0_n_0\,
      S(0) => \i__carry__1_i_4__0_n_0\
    );
\p_0_out_inferred__38/i__carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__38/i__carry__1_n_0\,
      CO(3) => \p_0_out_inferred__38/i__carry__2_n_0\,
      CO(2) => \p_0_out_inferred__38/i__carry__2_n_1\,
      CO(1) => \p_0_out_inferred__38/i__carry__2_n_2\,
      CO(0) => \p_0_out_inferred__38/i__carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[13]_13\(16 downto 13),
      O(3) => \p_0_out_inferred__38/i__carry__2_n_4\,
      O(2) => \p_0_out_inferred__38/i__carry__2_n_5\,
      O(1) => \p_0_out_inferred__38/i__carry__2_n_6\,
      O(0) => \p_0_out_inferred__38/i__carry__2_n_7\,
      S(3) => \i__carry__2_i_1__1_n_0\,
      S(2) => \i__carry__2_i_2__0_n_0\,
      S(1) => \i__carry__2_i_3__0_n_0\,
      S(0) => \i__carry__2_i_4__0_n_0\
    );
\p_0_out_inferred__38/i__carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__38/i__carry__2_n_0\,
      CO(3) => \p_0_out_inferred__38/i__carry__3_n_0\,
      CO(2) => \p_0_out_inferred__38/i__carry__3_n_1\,
      CO(1) => \p_0_out_inferred__38/i__carry__3_n_2\,
      CO(0) => \p_0_out_inferred__38/i__carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[13]_13\(20 downto 17),
      O(3) => \p_0_out_inferred__38/i__carry__3_n_4\,
      O(2) => \p_0_out_inferred__38/i__carry__3_n_5\,
      O(1) => \p_0_out_inferred__38/i__carry__3_n_6\,
      O(0) => \p_0_out_inferred__38/i__carry__3_n_7\,
      S(3) => \i__carry__3_i_1__1_n_0\,
      S(2) => \i__carry__3_i_2__1_n_0\,
      S(1) => \i__carry__3_i_3__0_n_0\,
      S(0) => \i__carry__3_i_4__0_n_0\
    );
\p_0_out_inferred__38/i__carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__38/i__carry__3_n_0\,
      CO(3) => \p_0_out_inferred__38/i__carry__4_n_0\,
      CO(2) => \p_0_out_inferred__38/i__carry__4_n_1\,
      CO(1) => \p_0_out_inferred__38/i__carry__4_n_2\,
      CO(0) => \p_0_out_inferred__38/i__carry__4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[13]_13\(24 downto 21),
      O(3) => \p_0_out_inferred__38/i__carry__4_n_4\,
      O(2) => \p_0_out_inferred__38/i__carry__4_n_5\,
      O(1) => \p_0_out_inferred__38/i__carry__4_n_6\,
      O(0) => \p_0_out_inferred__38/i__carry__4_n_7\,
      S(3) => \i__carry__4_i_1_n_0\,
      S(2) => \i__carry__4_i_2_n_0\,
      S(1) => \i__carry__4_i_3__0_n_0\,
      S(0) => \i__carry__4_i_4__0_n_0\
    );
\p_0_out_inferred__38/i__carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__38/i__carry__4_n_0\,
      CO(3) => \p_0_out_inferred__38/i__carry__5_n_0\,
      CO(2) => \p_0_out_inferred__38/i__carry__5_n_1\,
      CO(1) => \p_0_out_inferred__38/i__carry__5_n_2\,
      CO(0) => \p_0_out_inferred__38/i__carry__5_n_3\,
      CYINIT => '0',
      DI(3) => \samples_reg[6]_3\(28),
      DI(2 downto 0) => \sum_reg[13]_13\(27 downto 25),
      O(3) => \p_0_out_inferred__38/i__carry__5_n_4\,
      O(2) => \p_0_out_inferred__38/i__carry__5_n_5\,
      O(1) => \p_0_out_inferred__38/i__carry__5_n_6\,
      O(0) => \p_0_out_inferred__38/i__carry__5_n_7\,
      S(3) => \i__carry__5_i_1__5_n_0\,
      S(2) => \i__carry__5_i_2_n_0\,
      S(1) => \i__carry__5_i_3_n_0\,
      S(0) => \i__carry__5_i_4_n_0\
    );
\p_0_out_inferred__38/i__carry__6\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__38/i__carry__5_n_0\,
      CO(3 downto 1) => \NLW_p_0_out_inferred__38/i__carry__6_CO_UNCONNECTED\(3 downto 1),
      CO(0) => \p_0_out_inferred__38/i__carry__6_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => \i__carry__6_i_1__0_n_0\,
      O(3 downto 2) => \NLW_p_0_out_inferred__38/i__carry__6_O_UNCONNECTED\(3 downto 2),
      O(1) => \p_0_out_inferred__38/i__carry__6_n_6\,
      O(0) => \p_0_out_inferred__38/i__carry__6_n_7\,
      S(3 downto 1) => B"001",
      S(0) => \i__carry__6_i_2__2_n_0\
    );
\p_0_out_inferred__40/i__carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_0_out_inferred__40/i__carry_n_0\,
      CO(2) => \p_0_out_inferred__40/i__carry_n_1\,
      CO(1) => \p_0_out_inferred__40/i__carry_n_2\,
      CO(0) => \p_0_out_inferred__40/i__carry_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[11]_0\(3 downto 0),
      O(3) => \p_0_out_inferred__40/i__carry_n_4\,
      O(2) => \p_0_out_inferred__40/i__carry_n_5\,
      O(1) => \p_0_out_inferred__40/i__carry_n_6\,
      O(0) => \p_0_out_inferred__40/i__carry_n_7\,
      S(3) => \i__carry_i_1__1_n_0\,
      S(2) => \i__carry_i_2__1_n_0\,
      S(1) => \i__carry_i_3__2_n_0\,
      S(0) => \i__carry_i_4__1_n_0\
    );
\p_0_out_inferred__40/i__carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__40/i__carry_n_0\,
      CO(3) => \p_0_out_inferred__40/i__carry__0_n_0\,
      CO(2) => \p_0_out_inferred__40/i__carry__0_n_1\,
      CO(1) => \p_0_out_inferred__40/i__carry__0_n_2\,
      CO(0) => \p_0_out_inferred__40/i__carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[11]_0\(7 downto 4),
      O(3) => \p_0_out_inferred__40/i__carry__0_n_4\,
      O(2) => \p_0_out_inferred__40/i__carry__0_n_5\,
      O(1) => \p_0_out_inferred__40/i__carry__0_n_6\,
      O(0) => \p_0_out_inferred__40/i__carry__0_n_7\,
      S(3) => \i__carry__0_i_1__1_n_0\,
      S(2) => \i__carry__0_i_2__1_n_0\,
      S(1) => \i__carry__0_i_3__1_n_0\,
      S(0) => \i__carry__0_i_4__1_n_0\
    );
\p_0_out_inferred__40/i__carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__40/i__carry__0_n_0\,
      CO(3) => \p_0_out_inferred__40/i__carry__1_n_0\,
      CO(2) => \p_0_out_inferred__40/i__carry__1_n_1\,
      CO(1) => \p_0_out_inferred__40/i__carry__1_n_2\,
      CO(0) => \p_0_out_inferred__40/i__carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[11]_0\(11 downto 8),
      O(3) => \p_0_out_inferred__40/i__carry__1_n_4\,
      O(2) => \p_0_out_inferred__40/i__carry__1_n_5\,
      O(1) => \p_0_out_inferred__40/i__carry__1_n_6\,
      O(0) => \p_0_out_inferred__40/i__carry__1_n_7\,
      S(3) => \i__carry__1_i_1__1_n_0\,
      S(2) => \i__carry__1_i_2__1_n_0\,
      S(1) => \i__carry__1_i_3__1_n_0\,
      S(0) => \i__carry__1_i_4__1_n_0\
    );
\p_0_out_inferred__40/i__carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__40/i__carry__1_n_0\,
      CO(3) => \p_0_out_inferred__40/i__carry__2_n_0\,
      CO(2) => \p_0_out_inferred__40/i__carry__2_n_1\,
      CO(1) => \p_0_out_inferred__40/i__carry__2_n_2\,
      CO(0) => \p_0_out_inferred__40/i__carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[11]_0\(15 downto 12),
      O(3) => \p_0_out_inferred__40/i__carry__2_n_4\,
      O(2) => \p_0_out_inferred__40/i__carry__2_n_5\,
      O(1) => \p_0_out_inferred__40/i__carry__2_n_6\,
      O(0) => \p_0_out_inferred__40/i__carry__2_n_7\,
      S(3) => \i__carry__2_i_1__2_n_0\,
      S(2) => \i__carry__2_i_2__1_n_0\,
      S(1) => \i__carry__2_i_3__1_n_0\,
      S(0) => \i__carry__2_i_4__1_n_0\
    );
\p_0_out_inferred__40/i__carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__40/i__carry__2_n_0\,
      CO(3) => \p_0_out_inferred__40/i__carry__3_n_0\,
      CO(2) => \p_0_out_inferred__40/i__carry__3_n_1\,
      CO(1) => \p_0_out_inferred__40/i__carry__3_n_2\,
      CO(0) => \p_0_out_inferred__40/i__carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[11]_0\(19 downto 16),
      O(3) => \p_0_out_inferred__40/i__carry__3_n_4\,
      O(2) => \p_0_out_inferred__40/i__carry__3_n_5\,
      O(1) => \p_0_out_inferred__40/i__carry__3_n_6\,
      O(0) => \p_0_out_inferred__40/i__carry__3_n_7\,
      S(3) => \i__carry__3_i_1__2_n_0\,
      S(2) => \i__carry__3_i_2__2_n_0\,
      S(1) => \i__carry__3_i_3__1_n_0\,
      S(0) => \i__carry__3_i_4__1_n_0\
    );
\p_0_out_inferred__40/i__carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__40/i__carry__3_n_0\,
      CO(3) => \p_0_out_inferred__40/i__carry__4_n_0\,
      CO(2) => \p_0_out_inferred__40/i__carry__4_n_1\,
      CO(1) => \p_0_out_inferred__40/i__carry__4_n_2\,
      CO(0) => \p_0_out_inferred__40/i__carry__4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[11]_0\(23 downto 20),
      O(3) => \p_0_out_inferred__40/i__carry__4_n_4\,
      O(2) => \p_0_out_inferred__40/i__carry__4_n_5\,
      O(1) => \p_0_out_inferred__40/i__carry__4_n_6\,
      O(0) => \p_0_out_inferred__40/i__carry__4_n_7\,
      S(3) => \i__carry__4_i_1__0_n_0\,
      S(2) => \i__carry__4_i_2__0_n_0\,
      S(1) => \i__carry__4_i_3__1_n_0\,
      S(0) => \i__carry__4_i_4__1_n_0\
    );
\p_0_out_inferred__40/i__carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__40/i__carry__4_n_0\,
      CO(3) => \p_0_out_inferred__40/i__carry__5_n_0\,
      CO(2) => \p_0_out_inferred__40/i__carry__5_n_1\,
      CO(1) => \p_0_out_inferred__40/i__carry__5_n_2\,
      CO(0) => \p_0_out_inferred__40/i__carry__5_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[11]_0\(27 downto 24),
      O(3) => \p_0_out_inferred__40/i__carry__5_n_4\,
      O(2) => \p_0_out_inferred__40/i__carry__5_n_5\,
      O(1) => \p_0_out_inferred__40/i__carry__5_n_6\,
      O(0) => \p_0_out_inferred__40/i__carry__5_n_7\,
      S(3) => \i__carry__5_i_1_n_0\,
      S(2) => \i__carry__5_i_2__0_n_0\,
      S(1) => \i__carry__5_i_3__0_n_0\,
      S(0) => \i__carry__5_i_4__0_n_0\
    );
\p_0_out_inferred__40/i__carry__6\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__40/i__carry__5_n_0\,
      CO(3) => \NLW_p_0_out_inferred__40/i__carry__6_CO_UNCONNECTED\(3),
      CO(2) => \p_0_out_inferred__40/i__carry__6_n_1\,
      CO(1) => \p_0_out_inferred__40/i__carry__6_n_2\,
      CO(0) => \p_0_out_inferred__40/i__carry__6_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => \samples_reg[8]_4\(30),
      DI(1 downto 0) => \sum_reg[11]_0\(29 downto 28),
      O(3) => \p_0_out_inferred__40/i__carry__6_n_4\,
      O(2) => \p_0_out_inferred__40/i__carry__6_n_5\,
      O(1) => \p_0_out_inferred__40/i__carry__6_n_6\,
      O(0) => \p_0_out_inferred__40/i__carry__6_n_7\,
      S(3) => \i__carry__6_i_1__3_n_0\,
      S(2) => \i__carry__6_i_2__4_n_0\,
      S(1) => \i__carry__6_i_3_n_0\,
      S(0) => \i__carry__6_i_4_n_0\
    );
\p_0_out_inferred__42/i__carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_0_out_inferred__42/i__carry_n_0\,
      CO(2) => \p_0_out_inferred__42/i__carry_n_1\,
      CO(1) => \p_0_out_inferred__42/i__carry_n_2\,
      CO(0) => \p_0_out_inferred__42/i__carry_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[9]_16\(3 downto 0),
      O(3) => \p_0_out_inferred__42/i__carry_n_4\,
      O(2) => \p_0_out_inferred__42/i__carry_n_5\,
      O(1) => \p_0_out_inferred__42/i__carry_n_6\,
      O(0) => \p_0_out_inferred__42/i__carry_n_7\,
      S(3) => \i__carry_i_1__2_n_0\,
      S(2) => \i__carry_i_2__2_n_0\,
      S(1) => \i__carry_i_3__3_n_0\,
      S(0) => \i__carry_i_4__2_n_0\
    );
\p_0_out_inferred__42/i__carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__42/i__carry_n_0\,
      CO(3) => \p_0_out_inferred__42/i__carry__0_n_0\,
      CO(2) => \p_0_out_inferred__42/i__carry__0_n_1\,
      CO(1) => \p_0_out_inferred__42/i__carry__0_n_2\,
      CO(0) => \p_0_out_inferred__42/i__carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[9]_16\(7 downto 4),
      O(3) => \p_0_out_inferred__42/i__carry__0_n_4\,
      O(2) => \p_0_out_inferred__42/i__carry__0_n_5\,
      O(1) => \p_0_out_inferred__42/i__carry__0_n_6\,
      O(0) => \p_0_out_inferred__42/i__carry__0_n_7\,
      S(3) => \i__carry__0_i_1__2_n_0\,
      S(2) => \i__carry__0_i_2__2_n_0\,
      S(1) => \i__carry__0_i_3__2_n_0\,
      S(0) => \i__carry__0_i_4__2_n_0\
    );
\p_0_out_inferred__42/i__carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__42/i__carry__0_n_0\,
      CO(3) => \p_0_out_inferred__42/i__carry__1_n_0\,
      CO(2) => \p_0_out_inferred__42/i__carry__1_n_1\,
      CO(1) => \p_0_out_inferred__42/i__carry__1_n_2\,
      CO(0) => \p_0_out_inferred__42/i__carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[9]_16\(11 downto 8),
      O(3) => \p_0_out_inferred__42/i__carry__1_n_4\,
      O(2) => \p_0_out_inferred__42/i__carry__1_n_5\,
      O(1) => \p_0_out_inferred__42/i__carry__1_n_6\,
      O(0) => \p_0_out_inferred__42/i__carry__1_n_7\,
      S(3) => \i__carry__1_i_1__2_n_0\,
      S(2) => \i__carry__1_i_2__2_n_0\,
      S(1) => \i__carry__1_i_3__2_n_0\,
      S(0) => \i__carry__1_i_4__2_n_0\
    );
\p_0_out_inferred__42/i__carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__42/i__carry__1_n_0\,
      CO(3) => \p_0_out_inferred__42/i__carry__2_n_0\,
      CO(2) => \p_0_out_inferred__42/i__carry__2_n_1\,
      CO(1) => \p_0_out_inferred__42/i__carry__2_n_2\,
      CO(0) => \p_0_out_inferred__42/i__carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[9]_16\(15 downto 12),
      O(3) => \p_0_out_inferred__42/i__carry__2_n_4\,
      O(2) => \p_0_out_inferred__42/i__carry__2_n_5\,
      O(1) => \p_0_out_inferred__42/i__carry__2_n_6\,
      O(0) => \p_0_out_inferred__42/i__carry__2_n_7\,
      S(3) => \i__carry__2_i_1__3_n_0\,
      S(2) => \i__carry__2_i_2__2_n_0\,
      S(1) => \i__carry__2_i_3__2_n_0\,
      S(0) => \i__carry__2_i_4__2_n_0\
    );
\p_0_out_inferred__42/i__carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__42/i__carry__2_n_0\,
      CO(3) => \p_0_out_inferred__42/i__carry__3_n_0\,
      CO(2) => \p_0_out_inferred__42/i__carry__3_n_1\,
      CO(1) => \p_0_out_inferred__42/i__carry__3_n_2\,
      CO(0) => \p_0_out_inferred__42/i__carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[9]_16\(19 downto 16),
      O(3) => \p_0_out_inferred__42/i__carry__3_n_4\,
      O(2) => \p_0_out_inferred__42/i__carry__3_n_5\,
      O(1) => \p_0_out_inferred__42/i__carry__3_n_6\,
      O(0) => \p_0_out_inferred__42/i__carry__3_n_7\,
      S(3) => \i__carry__3_i_1__3_n_0\,
      S(2) => \i__carry__3_i_2__3_n_0\,
      S(1) => \i__carry__3_i_3__2_n_0\,
      S(0) => \i__carry__3_i_4__2_n_0\
    );
\p_0_out_inferred__42/i__carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__42/i__carry__3_n_0\,
      CO(3) => \p_0_out_inferred__42/i__carry__4_n_0\,
      CO(2) => \p_0_out_inferred__42/i__carry__4_n_1\,
      CO(1) => \p_0_out_inferred__42/i__carry__4_n_2\,
      CO(0) => \p_0_out_inferred__42/i__carry__4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[9]_16\(23 downto 20),
      O(3) => \p_0_out_inferred__42/i__carry__4_n_4\,
      O(2) => \p_0_out_inferred__42/i__carry__4_n_5\,
      O(1) => \p_0_out_inferred__42/i__carry__4_n_6\,
      O(0) => \p_0_out_inferred__42/i__carry__4_n_7\,
      S(3) => \i__carry__4_i_1__1_n_0\,
      S(2) => \i__carry__4_i_2__1_n_0\,
      S(1) => \i__carry__4_i_3__2_n_0\,
      S(0) => \i__carry__4_i_4__2_n_0\
    );
\p_0_out_inferred__42/i__carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__42/i__carry__4_n_0\,
      CO(3) => \p_0_out_inferred__42/i__carry__5_n_0\,
      CO(2) => \p_0_out_inferred__42/i__carry__5_n_1\,
      CO(1) => \p_0_out_inferred__42/i__carry__5_n_2\,
      CO(0) => \p_0_out_inferred__42/i__carry__5_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[9]_16\(27 downto 24),
      O(3) => \p_0_out_inferred__42/i__carry__5_n_4\,
      O(2) => \p_0_out_inferred__42/i__carry__5_n_5\,
      O(1) => \p_0_out_inferred__42/i__carry__5_n_6\,
      O(0) => \p_0_out_inferred__42/i__carry__5_n_7\,
      S(3) => \i__carry__5_i_1__0_n_0\,
      S(2) => \i__carry__5_i_2__1_n_0\,
      S(1) => \i__carry__5_i_3__1_n_0\,
      S(0) => \i__carry__5_i_4__1_n_0\
    );
\p_0_out_inferred__42/i__carry__6\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__42/i__carry__5_n_0\,
      CO(3) => \NLW_p_0_out_inferred__42/i__carry__6_CO_UNCONNECTED\(3),
      CO(2) => \p_0_out_inferred__42/i__carry__6_n_1\,
      CO(1) => \p_0_out_inferred__42/i__carry__6_n_2\,
      CO(0) => \p_0_out_inferred__42/i__carry__6_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => \samples_reg[8]_4\(30),
      DI(1 downto 0) => \sum_reg[9]_16\(29 downto 28),
      O(3) => \p_0_out_inferred__42/i__carry__6_n_4\,
      O(2) => \p_0_out_inferred__42/i__carry__6_n_5\,
      O(1) => \p_0_out_inferred__42/i__carry__6_n_6\,
      O(0) => \p_0_out_inferred__42/i__carry__6_n_7\,
      S(3) => \i__carry__6_i_1__2_n_0\,
      S(2) => \i__carry__6_i_2_n_0\,
      S(1) => \i__carry__6_i_3__0_n_0\,
      S(0) => \i__carry__6_i_4__0_n_0\
    );
\p_0_out_inferred__44/i__carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_0_out_inferred__44/i__carry_n_0\,
      CO(2) => \p_0_out_inferred__44/i__carry_n_1\,
      CO(1) => \p_0_out_inferred__44/i__carry_n_2\,
      CO(0) => \p_0_out_inferred__44/i__carry_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[7]_18\(4 downto 1),
      O(3) => \p_0_out_inferred__44/i__carry_n_4\,
      O(2) => \p_0_out_inferred__44/i__carry_n_5\,
      O(1) => \p_0_out_inferred__44/i__carry_n_6\,
      O(0) => \p_0_out_inferred__44/i__carry_n_7\,
      S(3) => \i__carry_i_1__3_n_0\,
      S(2) => \i__carry_i_2__3_n_0\,
      S(1) => \i__carry_i_3__4_n_0\,
      S(0) => \i__carry_i_4__3_n_0\
    );
\p_0_out_inferred__44/i__carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__44/i__carry_n_0\,
      CO(3) => \p_0_out_inferred__44/i__carry__0_n_0\,
      CO(2) => \p_0_out_inferred__44/i__carry__0_n_1\,
      CO(1) => \p_0_out_inferred__44/i__carry__0_n_2\,
      CO(0) => \p_0_out_inferred__44/i__carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[7]_18\(8 downto 5),
      O(3) => \p_0_out_inferred__44/i__carry__0_n_4\,
      O(2) => \p_0_out_inferred__44/i__carry__0_n_5\,
      O(1) => \p_0_out_inferred__44/i__carry__0_n_6\,
      O(0) => \p_0_out_inferred__44/i__carry__0_n_7\,
      S(3) => \i__carry__0_i_1__3_n_0\,
      S(2) => \i__carry__0_i_2__3_n_0\,
      S(1) => \i__carry__0_i_3__3_n_0\,
      S(0) => \i__carry__0_i_4__3_n_0\
    );
\p_0_out_inferred__44/i__carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__44/i__carry__0_n_0\,
      CO(3) => \p_0_out_inferred__44/i__carry__1_n_0\,
      CO(2) => \p_0_out_inferred__44/i__carry__1_n_1\,
      CO(1) => \p_0_out_inferred__44/i__carry__1_n_2\,
      CO(0) => \p_0_out_inferred__44/i__carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[7]_18\(12 downto 9),
      O(3) => \p_0_out_inferred__44/i__carry__1_n_4\,
      O(2) => \p_0_out_inferred__44/i__carry__1_n_5\,
      O(1) => \p_0_out_inferred__44/i__carry__1_n_6\,
      O(0) => \p_0_out_inferred__44/i__carry__1_n_7\,
      S(3) => \i__carry__1_i_1__3_n_0\,
      S(2) => \i__carry__1_i_2__3_n_0\,
      S(1) => \i__carry__1_i_3__3_n_0\,
      S(0) => \i__carry__1_i_4__3_n_0\
    );
\p_0_out_inferred__44/i__carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__44/i__carry__1_n_0\,
      CO(3) => \p_0_out_inferred__44/i__carry__2_n_0\,
      CO(2) => \p_0_out_inferred__44/i__carry__2_n_1\,
      CO(1) => \p_0_out_inferred__44/i__carry__2_n_2\,
      CO(0) => \p_0_out_inferred__44/i__carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[7]_18\(16 downto 13),
      O(3) => \p_0_out_inferred__44/i__carry__2_n_4\,
      O(2) => \p_0_out_inferred__44/i__carry__2_n_5\,
      O(1) => \p_0_out_inferred__44/i__carry__2_n_6\,
      O(0) => \p_0_out_inferred__44/i__carry__2_n_7\,
      S(3) => \i__carry__2_i_1__4_n_0\,
      S(2) => \i__carry__2_i_2__3_n_0\,
      S(1) => \i__carry__2_i_3__3_n_0\,
      S(0) => \i__carry__2_i_4__3_n_0\
    );
\p_0_out_inferred__44/i__carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__44/i__carry__2_n_0\,
      CO(3) => \p_0_out_inferred__44/i__carry__3_n_0\,
      CO(2) => \p_0_out_inferred__44/i__carry__3_n_1\,
      CO(1) => \p_0_out_inferred__44/i__carry__3_n_2\,
      CO(0) => \p_0_out_inferred__44/i__carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[7]_18\(20 downto 17),
      O(3) => \p_0_out_inferred__44/i__carry__3_n_4\,
      O(2) => \p_0_out_inferred__44/i__carry__3_n_5\,
      O(1) => \p_0_out_inferred__44/i__carry__3_n_6\,
      O(0) => \p_0_out_inferred__44/i__carry__3_n_7\,
      S(3) => \i__carry__3_i_1__4_n_0\,
      S(2) => \i__carry__3_i_2__4_n_0\,
      S(1) => \i__carry__3_i_3__3_n_0\,
      S(0) => \i__carry__3_i_4__3_n_0\
    );
\p_0_out_inferred__44/i__carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__44/i__carry__3_n_0\,
      CO(3) => \p_0_out_inferred__44/i__carry__4_n_0\,
      CO(2) => \p_0_out_inferred__44/i__carry__4_n_1\,
      CO(1) => \p_0_out_inferred__44/i__carry__4_n_2\,
      CO(0) => \p_0_out_inferred__44/i__carry__4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[7]_18\(24 downto 21),
      O(3) => \p_0_out_inferred__44/i__carry__4_n_4\,
      O(2) => \p_0_out_inferred__44/i__carry__4_n_5\,
      O(1) => \p_0_out_inferred__44/i__carry__4_n_6\,
      O(0) => \p_0_out_inferred__44/i__carry__4_n_7\,
      S(3) => \i__carry__4_i_1__2_n_0\,
      S(2) => \i__carry__4_i_2__2_n_0\,
      S(1) => \i__carry__4_i_3__3_n_0\,
      S(0) => \i__carry__4_i_4__3_n_0\
    );
\p_0_out_inferred__44/i__carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__44/i__carry__4_n_0\,
      CO(3) => \p_0_out_inferred__44/i__carry__5_n_0\,
      CO(2) => \p_0_out_inferred__44/i__carry__5_n_1\,
      CO(1) => \p_0_out_inferred__44/i__carry__5_n_2\,
      CO(0) => \p_0_out_inferred__44/i__carry__5_n_3\,
      CYINIT => '0',
      DI(3) => \samples_reg[6]_3\(28),
      DI(2 downto 0) => \sum_reg[7]_18\(27 downto 25),
      O(3) => \p_0_out_inferred__44/i__carry__5_n_4\,
      O(2) => \p_0_out_inferred__44/i__carry__5_n_5\,
      O(1) => \p_0_out_inferred__44/i__carry__5_n_6\,
      O(0) => \p_0_out_inferred__44/i__carry__5_n_7\,
      S(3) => \i__carry__5_i_1__1_n_0\,
      S(2) => \i__carry__5_i_2__2_n_0\,
      S(1) => \i__carry__5_i_3__2_n_0\,
      S(0) => \i__carry__5_i_4__2_n_0\
    );
\p_0_out_inferred__44/i__carry__6\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__44/i__carry__5_n_0\,
      CO(3 downto 2) => \NLW_p_0_out_inferred__44/i__carry__6_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \p_0_out_inferred__44/i__carry__6_n_2\,
      CO(0) => \p_0_out_inferred__44/i__carry__6_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => \sum_reg[7]_18\(29),
      DI(0) => \i__carry__6_i_1_n_0\,
      O(3) => \NLW_p_0_out_inferred__44/i__carry__6_O_UNCONNECTED\(3),
      O(2) => \p_0_out_inferred__44/i__carry__6_n_5\,
      O(1) => \p_0_out_inferred__44/i__carry__6_n_6\,
      O(0) => \p_0_out_inferred__44/i__carry__6_n_7\,
      S(3) => '0',
      S(2) => \i__carry__6_i_2__0_n_0\,
      S(1) => \i__carry__6_i_3__1_n_0\,
      S(0) => \i__carry__6_i_4__2_n_0\
    );
\p_0_out_inferred__46/i__carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_0_out_inferred__46/i__carry_n_0\,
      CO(2) => \p_0_out_inferred__46/i__carry_n_1\,
      CO(1) => \p_0_out_inferred__46/i__carry_n_2\,
      CO(0) => \p_0_out_inferred__46/i__carry_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[5]_1\(3 downto 0),
      O(3) => \p_0_out_inferred__46/i__carry_n_4\,
      O(2) => \p_0_out_inferred__46/i__carry_n_5\,
      O(1) => \p_0_out_inferred__46/i__carry_n_6\,
      O(0) => \p_0_out_inferred__46/i__carry_n_7\,
      S(3) => \i__carry_i_1__6_n_0\,
      S(2) => \i__carry_i_2__6_n_0\,
      S(1) => \i__carry_i_3__7_n_0\,
      S(0) => \i__carry_i_4__6_n_0\
    );
\p_0_out_inferred__46/i__carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__46/i__carry_n_0\,
      CO(3) => \p_0_out_inferred__46/i__carry__0_n_0\,
      CO(2) => \p_0_out_inferred__46/i__carry__0_n_1\,
      CO(1) => \p_0_out_inferred__46/i__carry__0_n_2\,
      CO(0) => \p_0_out_inferred__46/i__carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[5]_1\(7 downto 4),
      O(3) => \p_0_out_inferred__46/i__carry__0_n_4\,
      O(2) => \p_0_out_inferred__46/i__carry__0_n_5\,
      O(1) => \p_0_out_inferred__46/i__carry__0_n_6\,
      O(0) => \p_0_out_inferred__46/i__carry__0_n_7\,
      S(3) => \i__carry__0_i_1__6_n_0\,
      S(2) => \i__carry__0_i_2__6_n_0\,
      S(1) => \i__carry__0_i_3__6_n_0\,
      S(0) => \i__carry__0_i_4__6_n_0\
    );
\p_0_out_inferred__46/i__carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__46/i__carry__0_n_0\,
      CO(3) => \p_0_out_inferred__46/i__carry__1_n_0\,
      CO(2) => \p_0_out_inferred__46/i__carry__1_n_1\,
      CO(1) => \p_0_out_inferred__46/i__carry__1_n_2\,
      CO(0) => \p_0_out_inferred__46/i__carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[5]_1\(11 downto 8),
      O(3) => \p_0_out_inferred__46/i__carry__1_n_4\,
      O(2) => \p_0_out_inferred__46/i__carry__1_n_5\,
      O(1) => \p_0_out_inferred__46/i__carry__1_n_6\,
      O(0) => \p_0_out_inferred__46/i__carry__1_n_7\,
      S(3) => \i__carry__1_i_1__6_n_0\,
      S(2) => \i__carry__1_i_2__6_n_0\,
      S(1) => \i__carry__1_i_3__6_n_0\,
      S(0) => \i__carry__1_i_4__6_n_0\
    );
\p_0_out_inferred__46/i__carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__46/i__carry__1_n_0\,
      CO(3) => \p_0_out_inferred__46/i__carry__2_n_0\,
      CO(2) => \p_0_out_inferred__46/i__carry__2_n_1\,
      CO(1) => \p_0_out_inferred__46/i__carry__2_n_2\,
      CO(0) => \p_0_out_inferred__46/i__carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[5]_1\(15 downto 12),
      O(3) => \p_0_out_inferred__46/i__carry__2_n_4\,
      O(2) => \p_0_out_inferred__46/i__carry__2_n_5\,
      O(1) => \p_0_out_inferred__46/i__carry__2_n_6\,
      O(0) => \p_0_out_inferred__46/i__carry__2_n_7\,
      S(3) => \i__carry__2_i_1__7_n_0\,
      S(2) => \i__carry__2_i_2__6_n_0\,
      S(1) => \i__carry__2_i_3__6_n_0\,
      S(0) => \i__carry__2_i_4__6_n_0\
    );
\p_0_out_inferred__46/i__carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__46/i__carry__2_n_0\,
      CO(3) => \p_0_out_inferred__46/i__carry__3_n_0\,
      CO(2) => \p_0_out_inferred__46/i__carry__3_n_1\,
      CO(1) => \p_0_out_inferred__46/i__carry__3_n_2\,
      CO(0) => \p_0_out_inferred__46/i__carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[5]_1\(19 downto 16),
      O(3) => \p_0_out_inferred__46/i__carry__3_n_4\,
      O(2) => \p_0_out_inferred__46/i__carry__3_n_5\,
      O(1) => \p_0_out_inferred__46/i__carry__3_n_6\,
      O(0) => \p_0_out_inferred__46/i__carry__3_n_7\,
      S(3) => \i__carry__3_i_1__7_n_0\,
      S(2) => \i__carry__3_i_2__7_n_0\,
      S(1) => \i__carry__3_i_3__6_n_0\,
      S(0) => \i__carry__3_i_4__6_n_0\
    );
\p_0_out_inferred__46/i__carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__46/i__carry__3_n_0\,
      CO(3) => \p_0_out_inferred__46/i__carry__4_n_0\,
      CO(2) => \p_0_out_inferred__46/i__carry__4_n_1\,
      CO(1) => \p_0_out_inferred__46/i__carry__4_n_2\,
      CO(0) => \p_0_out_inferred__46/i__carry__4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[5]_1\(23 downto 20),
      O(3) => \p_0_out_inferred__46/i__carry__4_n_4\,
      O(2) => \p_0_out_inferred__46/i__carry__4_n_5\,
      O(1) => \p_0_out_inferred__46/i__carry__4_n_6\,
      O(0) => \p_0_out_inferred__46/i__carry__4_n_7\,
      S(3) => \i__carry__4_i_1__6_n_0\,
      S(2) => \i__carry__4_i_2__5_n_0\,
      S(1) => \i__carry__4_i_3__6_n_0\,
      S(0) => \i__carry__4_i_4__6_n_0\
    );
\p_0_out_inferred__46/i__carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__46/i__carry__4_n_0\,
      CO(3) => \p_0_out_inferred__46/i__carry__5_n_0\,
      CO(2) => \p_0_out_inferred__46/i__carry__5_n_1\,
      CO(1) => \p_0_out_inferred__46/i__carry__5_n_2\,
      CO(0) => \p_0_out_inferred__46/i__carry__5_n_3\,
      CYINIT => '0',
      DI(3) => \i__carry__5_i_1__3_n_0\,
      DI(2) => \samples_reg[4]_2\(26),
      DI(1 downto 0) => \sum_reg[5]_1\(25 downto 24),
      O(3) => \p_0_out_inferred__46/i__carry__5_n_4\,
      O(2) => \p_0_out_inferred__46/i__carry__5_n_5\,
      O(1) => \p_0_out_inferred__46/i__carry__5_n_6\,
      O(0) => \p_0_out_inferred__46/i__carry__5_n_7\,
      S(3) => \i__carry__5_i_2__4_n_0\,
      S(2) => \i__carry__5_i_3__3_n_0\,
      S(1) => \i__carry__5_i_4__4_n_0\,
      S(0) => \i__carry__5_i_5__1_n_0\
    );
\p_0_out_inferred__46/i__carry__6\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__46/i__carry__5_n_0\,
      CO(3) => \NLW_p_0_out_inferred__46/i__carry__6_CO_UNCONNECTED\(3),
      CO(2) => \p_0_out_inferred__46/i__carry__6_n_1\,
      CO(1) => \p_0_out_inferred__46/i__carry__6_n_2\,
      CO(0) => \p_0_out_inferred__46/i__carry__6_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2 downto 0) => \sum_reg[5]_1\(29 downto 27),
      O(3) => \p_0_out_inferred__46/i__carry__6_n_4\,
      O(2) => \p_0_out_inferred__46/i__carry__6_n_5\,
      O(1) => \p_0_out_inferred__46/i__carry__6_n_6\,
      O(0) => \p_0_out_inferred__46/i__carry__6_n_7\,
      S(3) => \i__carry__6_i_1__4_n_0\,
      S(2) => \i__carry__6_i_2__3_n_0\,
      S(1) => \i__carry__6_i_3__3_n_0\,
      S(0) => \i__carry__6_i_4__3_n_0\
    );
\p_0_out_inferred__48/i__carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_0_out_inferred__48/i__carry_n_0\,
      CO(2) => \p_0_out_inferred__48/i__carry_n_1\,
      CO(1) => \p_0_out_inferred__48/i__carry_n_2\,
      CO(0) => \p_0_out_inferred__48/i__carry_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \samples_reg[2]_9\(3 downto 0),
      O(3) => \p_0_out_inferred__48/i__carry_n_4\,
      O(2) => \p_0_out_inferred__48/i__carry_n_5\,
      O(1 downto 0) => \NLW_p_0_out_inferred__48/i__carry_O_UNCONNECTED\(1 downto 0),
      S(3) => \i__carry_i_1__4_n_0\,
      S(2) => \i__carry_i_2__4_n_0\,
      S(1) => \i__carry_i_3__5_n_0\,
      S(0) => \i__carry_i_4__4_n_0\
    );
\p_0_out_inferred__48/i__carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__48/i__carry_n_0\,
      CO(3) => \p_0_out_inferred__48/i__carry__0_n_0\,
      CO(2) => \p_0_out_inferred__48/i__carry__0_n_1\,
      CO(1) => \p_0_out_inferred__48/i__carry__0_n_2\,
      CO(0) => \p_0_out_inferred__48/i__carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \samples_reg[2]_9\(7 downto 4),
      O(3) => \p_0_out_inferred__48/i__carry__0_n_4\,
      O(2) => \p_0_out_inferred__48/i__carry__0_n_5\,
      O(1) => \p_0_out_inferred__48/i__carry__0_n_6\,
      O(0) => \p_0_out_inferred__48/i__carry__0_n_7\,
      S(3) => \i__carry__0_i_1__4_n_0\,
      S(2) => \i__carry__0_i_2__4_n_0\,
      S(1) => \i__carry__0_i_3__4_n_0\,
      S(0) => \i__carry__0_i_4__4_n_0\
    );
\p_0_out_inferred__48/i__carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__48/i__carry__0_n_0\,
      CO(3) => \p_0_out_inferred__48/i__carry__1_n_0\,
      CO(2) => \p_0_out_inferred__48/i__carry__1_n_1\,
      CO(1) => \p_0_out_inferred__48/i__carry__1_n_2\,
      CO(0) => \p_0_out_inferred__48/i__carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \samples_reg[2]_9\(11 downto 8),
      O(3) => \p_0_out_inferred__48/i__carry__1_n_4\,
      O(2) => \p_0_out_inferred__48/i__carry__1_n_5\,
      O(1) => \p_0_out_inferred__48/i__carry__1_n_6\,
      O(0) => \p_0_out_inferred__48/i__carry__1_n_7\,
      S(3) => \i__carry__1_i_1__4_n_0\,
      S(2) => \i__carry__1_i_2__4_n_0\,
      S(1) => \i__carry__1_i_3__4_n_0\,
      S(0) => \i__carry__1_i_4__4_n_0\
    );
\p_0_out_inferred__48/i__carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__48/i__carry__1_n_0\,
      CO(3) => \p_0_out_inferred__48/i__carry__2_n_0\,
      CO(2) => \p_0_out_inferred__48/i__carry__2_n_1\,
      CO(1) => \p_0_out_inferred__48/i__carry__2_n_2\,
      CO(0) => \p_0_out_inferred__48/i__carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \samples_reg[2]_9\(15 downto 12),
      O(3) => \p_0_out_inferred__48/i__carry__2_n_4\,
      O(2) => \p_0_out_inferred__48/i__carry__2_n_5\,
      O(1) => \p_0_out_inferred__48/i__carry__2_n_6\,
      O(0) => \p_0_out_inferred__48/i__carry__2_n_7\,
      S(3) => \i__carry__2_i_1__5_n_0\,
      S(2) => \i__carry__2_i_2__4_n_0\,
      S(1) => \i__carry__2_i_3__4_n_0\,
      S(0) => \i__carry__2_i_4__4_n_0\
    );
\p_0_out_inferred__48/i__carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__48/i__carry__2_n_0\,
      CO(3) => \p_0_out_inferred__48/i__carry__3_n_0\,
      CO(2) => \p_0_out_inferred__48/i__carry__3_n_1\,
      CO(1) => \p_0_out_inferred__48/i__carry__3_n_2\,
      CO(0) => \p_0_out_inferred__48/i__carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \samples_reg[2]_9\(19 downto 16),
      O(3) => \p_0_out_inferred__48/i__carry__3_n_4\,
      O(2) => \p_0_out_inferred__48/i__carry__3_n_5\,
      O(1) => \p_0_out_inferred__48/i__carry__3_n_6\,
      O(0) => \p_0_out_inferred__48/i__carry__3_n_7\,
      S(3) => \i__carry__3_i_1__5_n_0\,
      S(2) => \i__carry__3_i_2__5_n_0\,
      S(1) => \i__carry__3_i_3__4_n_0\,
      S(0) => \i__carry__3_i_4__4_n_0\
    );
\p_0_out_inferred__48/i__carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__48/i__carry__3_n_0\,
      CO(3) => \p_0_out_inferred__48/i__carry__4_n_0\,
      CO(2) => \p_0_out_inferred__48/i__carry__4_n_1\,
      CO(1) => \p_0_out_inferred__48/i__carry__4_n_2\,
      CO(0) => \p_0_out_inferred__48/i__carry__4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \samples_reg[2]_9\(23 downto 20),
      O(3) => \p_0_out_inferred__48/i__carry__4_n_4\,
      O(2) => \p_0_out_inferred__48/i__carry__4_n_5\,
      O(1) => \p_0_out_inferred__48/i__carry__4_n_6\,
      O(0) => \p_0_out_inferred__48/i__carry__4_n_7\,
      S(3) => \i__carry__4_i_1__3_n_0\,
      S(2) => \i__carry__4_i_2__3_n_0\,
      S(1) => \i__carry__4_i_3__4_n_0\,
      S(0) => \i__carry__4_i_4__4_n_0\
    );
\p_0_out_inferred__48/i__carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__48/i__carry__4_n_0\,
      CO(3) => \p_0_out_inferred__48/i__carry__5_n_0\,
      CO(2) => \p_0_out_inferred__48/i__carry__5_n_1\,
      CO(1) => \p_0_out_inferred__48/i__carry__5_n_2\,
      CO(0) => \p_0_out_inferred__48/i__carry__5_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => \sum_reg[3]_21\(26 downto 25),
      DI(1) => \i__carry__5_i_1__2_n_0\,
      DI(0) => \samples_reg[2]_9\(24),
      O(3) => \p_0_out_inferred__48/i__carry__5_n_4\,
      O(2) => \p_0_out_inferred__48/i__carry__5_n_5\,
      O(1) => \p_0_out_inferred__48/i__carry__5_n_6\,
      O(0) => \p_0_out_inferred__48/i__carry__5_n_7\,
      S(3) => \i__carry__5_i_2__3_n_0\,
      S(2) => \i__carry__5_i_3__4_n_0\,
      S(1) => \i__carry__5_i_4__5_n_0\,
      S(0) => \i__carry__5_i_5_n_0\
    );
\p_0_out_inferred__48/i__carry__6\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_0_out_inferred__48/i__carry__5_n_0\,
      CO(3) => \NLW_p_0_out_inferred__48/i__carry__6_CO_UNCONNECTED\(3),
      CO(2) => \p_0_out_inferred__48/i__carry__6_n_1\,
      CO(1) => \p_0_out_inferred__48/i__carry__6_n_2\,
      CO(0) => \p_0_out_inferred__48/i__carry__6_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2 downto 0) => \sum_reg[3]_21\(29 downto 27),
      O(3) => \p_0_out_inferred__48/i__carry__6_n_4\,
      O(2) => \p_0_out_inferred__48/i__carry__6_n_5\,
      O(1) => \p_0_out_inferred__48/i__carry__6_n_6\,
      O(0) => \p_0_out_inferred__48/i__carry__6_n_7\,
      S(3) => \i__carry__6_i_1__1_n_0\,
      S(2) => \i__carry__6_i_2__1_n_0\,
      S(1) => \i__carry__6_i_3__2_n_0\,
      S(0) => \i__carry__6_i_4__1_n_0\
    );
\p_179_out__12_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_179_out__12_carry_n_0\,
      CO(2) => \p_179_out__12_carry_n_1\,
      CO(1) => \p_179_out__12_carry_n_2\,
      CO(0) => \p_179_out__12_carry_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => data_in(1 downto 0),
      DI(1 downto 0) => B"01",
      O(3) => \p_179_out__12_carry_n_4\,
      O(2) => \p_179_out__12_carry_n_5\,
      O(1) => \p_179_out__12_carry_n_6\,
      O(0) => \NLW_p_179_out__12_carry_O_UNCONNECTED\(0),
      S(3) => \p_179_out__12_carry_i_1_n_0\,
      S(2) => \p_179_out__12_carry_i_2_n_0\,
      S(1) => \p_179_out__12_carry_i_3_n_0\,
      S(0) => data_in(0)
    );
\p_179_out__12_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_179_out__12_carry_n_0\,
      CO(3) => \p_179_out__12_carry__0_n_0\,
      CO(2) => \p_179_out__12_carry__0_n_1\,
      CO(1) => \p_179_out__12_carry__0_n_2\,
      CO(0) => \p_179_out__12_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data_in(5 downto 2),
      O(3) => \p_179_out__12_carry__0_n_4\,
      O(2) => \p_179_out__12_carry__0_n_5\,
      O(1) => \p_179_out__12_carry__0_n_6\,
      O(0) => \p_179_out__12_carry__0_n_7\,
      S(3) => \p_179_out__12_carry__0_i_1_n_0\,
      S(2) => \p_179_out__12_carry__0_i_2_n_0\,
      S(1) => \p_179_out__12_carry__0_i_3_n_0\,
      S(0) => \p_179_out__12_carry__0_i_4_n_0\
    );
\p_179_out__12_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(5),
      I1 => data_in(7),
      O => \p_179_out__12_carry__0_i_1_n_0\
    );
\p_179_out__12_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(4),
      I1 => data_in(6),
      O => \p_179_out__12_carry__0_i_2_n_0\
    );
\p_179_out__12_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(3),
      I1 => data_in(5),
      O => \p_179_out__12_carry__0_i_3_n_0\
    );
\p_179_out__12_carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(2),
      I1 => data_in(4),
      O => \p_179_out__12_carry__0_i_4_n_0\
    );
\p_179_out__12_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_179_out__12_carry__0_n_0\,
      CO(3) => \p_179_out__12_carry__1_n_0\,
      CO(2) => \p_179_out__12_carry__1_n_1\,
      CO(1) => \p_179_out__12_carry__1_n_2\,
      CO(0) => \p_179_out__12_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data_in(9 downto 6),
      O(3) => \p_179_out__12_carry__1_n_4\,
      O(2) => \p_179_out__12_carry__1_n_5\,
      O(1) => \p_179_out__12_carry__1_n_6\,
      O(0) => \p_179_out__12_carry__1_n_7\,
      S(3) => \p_179_out__12_carry__1_i_1_n_0\,
      S(2) => \p_179_out__12_carry__1_i_2_n_0\,
      S(1) => \p_179_out__12_carry__1_i_3_n_0\,
      S(0) => \p_179_out__12_carry__1_i_4_n_0\
    );
\p_179_out__12_carry__1_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(9),
      I1 => data_in(11),
      O => \p_179_out__12_carry__1_i_1_n_0\
    );
\p_179_out__12_carry__1_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(8),
      I1 => data_in(10),
      O => \p_179_out__12_carry__1_i_2_n_0\
    );
\p_179_out__12_carry__1_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(7),
      I1 => data_in(9),
      O => \p_179_out__12_carry__1_i_3_n_0\
    );
\p_179_out__12_carry__1_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(6),
      I1 => data_in(8),
      O => \p_179_out__12_carry__1_i_4_n_0\
    );
\p_179_out__12_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_179_out__12_carry__1_n_0\,
      CO(3) => \p_179_out__12_carry__2_n_0\,
      CO(2) => \p_179_out__12_carry__2_n_1\,
      CO(1) => \p_179_out__12_carry__2_n_2\,
      CO(0) => \p_179_out__12_carry__2_n_3\,
      CYINIT => '0',
      DI(3) => \p_179_out__12_carry__2_i_1_n_0\,
      DI(2) => data_in(14),
      DI(1 downto 0) => data_in(11 downto 10),
      O(3) => \p_179_out__12_carry__2_n_4\,
      O(2) => \p_179_out__12_carry__2_n_5\,
      O(1) => \p_179_out__12_carry__2_n_6\,
      O(0) => \p_179_out__12_carry__2_n_7\,
      S(3) => \p_179_out__12_carry__2_i_2_n_0\,
      S(2) => \p_179_out__12_carry__2_i_3_n_0\,
      S(1) => \p_179_out__12_carry__2_i_4_n_0\,
      S(0) => \p_179_out__12_carry__2_i_5_n_0\
    );
\p_179_out__12_carry__2_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(14),
      O => \p_179_out__12_carry__2_i_1_n_0\
    );
\p_179_out__12_carry__2_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"69"
    )
        port map (
      I0 => data_in(14),
      I1 => data_in(15),
      I2 => data_in(13),
      O => \p_179_out__12_carry__2_i_2_n_0\
    );
\p_179_out__12_carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(14),
      I1 => data_in(12),
      O => \p_179_out__12_carry__2_i_3_n_0\
    );
\p_179_out__12_carry__2_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(11),
      I1 => data_in(13),
      O => \p_179_out__12_carry__2_i_4_n_0\
    );
\p_179_out__12_carry__2_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(10),
      I1 => data_in(12),
      O => \p_179_out__12_carry__2_i_5_n_0\
    );
\p_179_out__12_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_179_out__12_carry__2_n_0\,
      CO(3) => \p_179_out__12_carry__3_n_0\,
      CO(2) => \NLW_p_179_out__12_carry__3_CO_UNCONNECTED\(2),
      CO(1) => \p_179_out__12_carry__3_n_2\,
      CO(0) => \p_179_out__12_carry__3_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => \p_179_out__12_carry__3_i_1_n_0\,
      DI(1) => data_in(14),
      DI(0) => \p_179_out__12_carry__3_i_2_n_0\,
      O(3) => \NLW_p_179_out__12_carry__3_O_UNCONNECTED\(3),
      O(2) => \p_179_out__12_carry__3_n_5\,
      O(1) => \p_179_out__12_carry__3_n_6\,
      O(0) => \p_179_out__12_carry__3_n_7\,
      S(3) => '1',
      S(2) => data_in(15),
      S(1) => \p_179_out__12_carry__3_i_3_n_0\,
      S(0) => \p_179_out__12_carry__3_i_4_n_0\
    );
\p_179_out__12_carry__3_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(15),
      O => \p_179_out__12_carry__3_i_1_n_0\
    );
\p_179_out__12_carry__3_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => data_in(13),
      I1 => data_in(15),
      O => \p_179_out__12_carry__3_i_2_n_0\
    );
\p_179_out__12_carry__3_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(14),
      I1 => data_in(15),
      O => \p_179_out__12_carry__3_i_3_n_0\
    );
\p_179_out__12_carry__3_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"87"
    )
        port map (
      I0 => data_in(15),
      I1 => data_in(13),
      I2 => data_in(14),
      O => \p_179_out__12_carry__3_i_4_n_0\
    );
\p_179_out__12_carry_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(1),
      I1 => data_in(3),
      O => \p_179_out__12_carry_i_1_n_0\
    );
\p_179_out__12_carry_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(0),
      I1 => data_in(2),
      O => \p_179_out__12_carry_i_2_n_0\
    );
\p_179_out__12_carry_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(1),
      O => \p_179_out__12_carry_i_3_n_0\
    );
\p_179_out__51_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_179_out__51_carry_n_0\,
      CO(2) => \NLW_p_179_out__51_carry_CO_UNCONNECTED\(2),
      CO(1) => \p_179_out__51_carry_n_2\,
      CO(0) => \p_179_out__51_carry_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => data_in(14),
      DI(0) => '0',
      O(3) => \NLW_p_179_out__51_carry_O_UNCONNECTED\(3),
      O(2) => \p_179_out__51_carry_n_5\,
      O(1) => \p_179_out__51_carry_n_6\,
      O(0) => \NLW_p_179_out__51_carry_O_UNCONNECTED\(0),
      S(3) => '1',
      S(2) => \p_179_out__51_carry_i_1_n_0\,
      S(1) => \p_179_out__51_carry_i_2_n_0\,
      S(0) => data_in(13)
    );
\p_179_out__51_carry_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(15),
      O => \p_179_out__51_carry_i_1_n_0\
    );
\p_179_out__51_carry_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(14),
      O => \p_179_out__51_carry_i_2_n_0\
    );
\p_179_out__60_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_179_out__60_carry_n_0\,
      CO(2) => \p_179_out__60_carry_n_1\,
      CO(1) => \p_179_out__60_carry_n_2\,
      CO(0) => \p_179_out__60_carry_n_3\,
      CYINIT => '0',
      DI(3) => \p_179_out__60_carry_i_1_n_0\,
      DI(2) => \p_179_out__60_carry_i_2_n_0\,
      DI(1) => \p_179_out__60_carry_i_3_n_0\,
      DI(0) => '0',
      O(3) => \p_179_out__60_carry_n_4\,
      O(2) => \p_179_out__60_carry_n_5\,
      O(1) => \p_179_out__60_carry_n_6\,
      O(0) => \p_179_out__60_carry_n_7\,
      S(3) => \p_179_out__60_carry_i_4_n_0\,
      S(2) => \p_179_out__60_carry_i_5_n_0\,
      S(1) => \p_179_out__60_carry_i_6_n_0\,
      S(0) => \p_179_out__60_carry_i_7_n_0\
    );
\p_179_out__60_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_179_out__60_carry_n_0\,
      CO(3) => \p_179_out__60_carry__0_n_0\,
      CO(2) => \p_179_out__60_carry__0_n_1\,
      CO(1) => \p_179_out__60_carry__0_n_2\,
      CO(0) => \p_179_out__60_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \p_179_out__60_carry__0_i_1_n_0\,
      DI(2) => \p_179_out__60_carry__0_i_2_n_0\,
      DI(1) => \p_179_out__60_carry__0_i_3_n_0\,
      DI(0) => \p_179_out__60_carry__0_i_4_n_0\,
      O(3) => \p_179_out__60_carry__0_n_4\,
      O(2) => \p_179_out__60_carry__0_n_5\,
      O(1) => \p_179_out__60_carry__0_n_6\,
      O(0) => \p_179_out__60_carry__0_n_7\,
      S(3) => \p_179_out__60_carry__0_i_5_n_0\,
      S(2) => \p_179_out__60_carry__0_i_6_n_0\,
      S(1) => \p_179_out__60_carry__0_i_7_n_0\,
      S(0) => \p_179_out__60_carry__0_i_8_n_0\
    );
\p_179_out__60_carry__0_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(7),
      O => \p_179_out__60_carry__0_i_1_n_0\
    );
\p_179_out__60_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(5),
      I1 => p_179_out_carry_n_0,
      O => \p_179_out__60_carry__0_i_2_n_0\
    );
\p_179_out__60_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => p_179_out_carry_n_5,
      I1 => data_in(4),
      O => \p_179_out__60_carry__0_i_3_n_0\
    );
\p_179_out__60_carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => p_179_out_carry_n_6,
      I1 => data_in(3),
      O => \p_179_out__60_carry__0_i_4_n_0\
    );
\p_179_out__60_carry__0_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"4B"
    )
        port map (
      I0 => data_in(6),
      I1 => p_179_out_carry_n_0,
      I2 => data_in(7),
      O => \p_179_out__60_carry__0_i_5_n_0\
    );
\p_179_out__60_carry__0_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"C6"
    )
        port map (
      I0 => data_in(5),
      I1 => data_in(6),
      I2 => p_179_out_carry_n_0,
      O => \p_179_out__60_carry__0_i_6_n_0\
    );
\p_179_out__60_carry__0_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4BB4"
    )
        port map (
      I0 => data_in(4),
      I1 => p_179_out_carry_n_5,
      I2 => p_179_out_carry_n_0,
      I3 => data_in(5),
      O => \p_179_out__60_carry__0_i_7_n_0\
    );
\p_179_out__60_carry__0_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2DD2"
    )
        port map (
      I0 => data_in(3),
      I1 => p_179_out_carry_n_6,
      I2 => p_179_out_carry_n_5,
      I3 => data_in(4),
      O => \p_179_out__60_carry__0_i_8_n_0\
    );
\p_179_out__60_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_179_out__60_carry__0_n_0\,
      CO(3) => \p_179_out__60_carry__1_n_0\,
      CO(2) => \p_179_out__60_carry__1_n_1\,
      CO(1) => \p_179_out__60_carry__1_n_2\,
      CO(0) => \p_179_out__60_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \p_179_out__60_carry__1_n_4\,
      O(2) => \p_179_out__60_carry__1_n_5\,
      O(1) => \p_179_out__60_carry__1_n_6\,
      O(0) => \p_179_out__60_carry__1_n_7\,
      S(3) => \p_179_out__60_carry__1_i_1_n_0\,
      S(2) => \p_179_out__60_carry__1_i_2_n_0\,
      S(1) => \p_179_out__60_carry__1_i_3_n_0\,
      S(0) => \p_179_out__60_carry__1_i_4_n_0\
    );
\p_179_out__60_carry__1_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(11),
      O => \p_179_out__60_carry__1_i_1_n_0\
    );
\p_179_out__60_carry__1_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(10),
      O => \p_179_out__60_carry__1_i_2_n_0\
    );
\p_179_out__60_carry__1_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(9),
      O => \p_179_out__60_carry__1_i_3_n_0\
    );
\p_179_out__60_carry__1_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(8),
      O => \p_179_out__60_carry__1_i_4_n_0\
    );
\p_179_out__60_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_179_out__60_carry__1_n_0\,
      CO(3) => \p_179_out__60_carry__2_n_0\,
      CO(2) => \p_179_out__60_carry__2_n_1\,
      CO(1) => \p_179_out__60_carry__2_n_2\,
      CO(0) => \p_179_out__60_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \p_179_out__60_carry__2_n_4\,
      O(2) => \p_179_out__60_carry__2_n_5\,
      O(1) => \p_179_out__60_carry__2_n_6\,
      O(0) => \p_179_out__60_carry__2_n_7\,
      S(3) => data_in(15),
      S(2) => \p_179_out__60_carry__2_i_1_n_0\,
      S(1) => \p_179_out__60_carry__2_i_2_n_0\,
      S(0) => \p_179_out__60_carry__2_i_3_n_0\
    );
\p_179_out__60_carry__2_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(14),
      O => \p_179_out__60_carry__2_i_1_n_0\
    );
\p_179_out__60_carry__2_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(13),
      O => \p_179_out__60_carry__2_i_2_n_0\
    );
\p_179_out__60_carry__2_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(12),
      O => \p_179_out__60_carry__2_i_3_n_0\
    );
\p_179_out__60_carry_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(3),
      I1 => p_179_out_carry_n_6,
      O => \p_179_out__60_carry_i_1_n_0\
    );
\p_179_out__60_carry_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => data_in(12),
      I1 => data_in(1),
      O => \p_179_out__60_carry_i_2_n_0\
    );
\p_179_out__60_carry_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => data_in(11),
      I1 => data_in(0),
      O => \p_179_out__60_carry_i_3_n_0\
    );
\p_179_out__60_carry_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6966"
    )
        port map (
      I0 => p_179_out_carry_n_6,
      I1 => data_in(3),
      I2 => data_in(2),
      I3 => data_in(13),
      O => \p_179_out__60_carry_i_4_n_0\
    );
\p_179_out__60_carry_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B44B"
    )
        port map (
      I0 => data_in(1),
      I1 => data_in(12),
      I2 => data_in(13),
      I3 => data_in(2),
      O => \p_179_out__60_carry_i_5_n_0\
    );
\p_179_out__60_carry_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2DD2"
    )
        port map (
      I0 => data_in(0),
      I1 => data_in(11),
      I2 => data_in(1),
      I3 => data_in(12),
      O => \p_179_out__60_carry_i_6_n_0\
    );
\p_179_out__60_carry_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(0),
      I1 => data_in(11),
      O => \p_179_out__60_carry_i_7_n_0\
    );
\p_179_out__6_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_179_out__6_carry_n_0\,
      CO(2) => \NLW_p_179_out__6_carry_CO_UNCONNECTED\(2),
      CO(1) => \p_179_out__6_carry_n_2\,
      CO(0) => \p_179_out__6_carry_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => data_in(14),
      DI(0) => '0',
      O(3) => \NLW_p_179_out__6_carry_O_UNCONNECTED\(3),
      O(2) => \p_179_out__6_carry_n_5\,
      O(1) => \p_179_out__6_carry_n_6\,
      O(0) => \NLW_p_179_out__6_carry_O_UNCONNECTED\(0),
      S(3) => '1',
      S(2) => \p_179_out__6_carry_i_1_n_0\,
      S(1) => \p_179_out__6_carry_i_2_n_0\,
      S(0) => data_in(13)
    );
\p_179_out__6_carry_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(15),
      O => \p_179_out__6_carry_i_1_n_0\
    );
\p_179_out__6_carry_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(14),
      O => \p_179_out__6_carry_i_2_n_0\
    );
\p_179_out__99_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_179_out__99_carry_n_0\,
      CO(2) => \p_179_out__99_carry_n_1\,
      CO(1) => \p_179_out__99_carry_n_2\,
      CO(0) => \p_179_out__99_carry_n_3\,
      CYINIT => '0',
      DI(3) => \p_179_out__99_carry_i_1_n_0\,
      DI(2) => \p_179_out__99_carry_i_2_n_0\,
      DI(1) => \p_179_out__99_carry_i_3_n_0\,
      DI(0) => \p_179_out__99_carry_i_4_n_0\,
      O(3 downto 0) => p_179_out(8 downto 5),
      S(3) => \p_179_out__99_carry_i_5_n_0\,
      S(2) => \p_179_out__99_carry_i_6_n_0\,
      S(1) => \p_179_out__99_carry_i_7_n_0\,
      S(0) => \p_179_out__99_carry_i_8_n_0\
    );
\p_179_out__99_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_179_out__99_carry_n_0\,
      CO(3) => \p_179_out__99_carry__0_n_0\,
      CO(2) => \p_179_out__99_carry__0_n_1\,
      CO(1) => \p_179_out__99_carry__0_n_2\,
      CO(0) => \p_179_out__99_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \p_179_out__99_carry__0_i_1_n_0\,
      DI(2) => \p_179_out__99_carry__0_i_2_n_0\,
      DI(1) => \p_179_out__99_carry__0_i_3_n_0\,
      DI(0) => \p_179_out__99_carry__0_i_4_n_0\,
      O(3 downto 0) => p_179_out(12 downto 9),
      S(3) => \p_179_out__99_carry__0_i_5_n_0\,
      S(2) => \p_179_out__99_carry__0_i_6_n_0\,
      S(1) => \p_179_out__99_carry__0_i_7_n_0\,
      S(0) => \p_179_out__99_carry__0_i_8_n_0\
    );
\p_179_out__99_carry__0_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"D44D4DD4"
    )
        port map (
      I0 => \p_179_out__99_carry__0_i_9_n_0\,
      I1 => data_in(7),
      I2 => \p_179_out__12_carry__0_n_7\,
      I3 => data_in(10),
      I4 => data_in(1),
      O => \p_179_out__99_carry__0_i_1_n_0\
    );
\p_179_out__99_carry__0_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_179_out__12_carry__0_n_6\,
      I1 => \p_179_out__60_carry_n_7\,
      I2 => data_in(2),
      O => \p_179_out__99_carry__0_i_10_n_0\
    );
\p_179_out__99_carry__0_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => data_in(0),
      I1 => \p_179_out__12_carry_n_4\,
      I2 => data_in(9),
      O => \p_179_out__99_carry__0_i_11_n_0\
    );
\p_179_out__99_carry__0_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EBBE822882288228"
    )
        port map (
      I0 => data_in(6),
      I1 => data_in(9),
      I2 => \p_179_out__12_carry_n_4\,
      I3 => data_in(0),
      I4 => data_in(8),
      I5 => \p_179_out__12_carry_n_5\,
      O => \p_179_out__99_carry__0_i_2_n_0\
    );
\p_179_out__99_carry__0_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BE282828"
    )
        port map (
      I0 => data_in(5),
      I1 => \p_179_out__12_carry_n_5\,
      I2 => data_in(8),
      I3 => data_in(7),
      I4 => \p_179_out__12_carry_n_6\,
      O => \p_179_out__99_carry__0_i_3_n_0\
    );
\p_179_out__99_carry__0_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BE282828"
    )
        port map (
      I0 => data_in(4),
      I1 => \p_179_out__12_carry_n_6\,
      I2 => data_in(7),
      I3 => data_in(6),
      I4 => data_in(0),
      O => \p_179_out__99_carry__0_i_4_n_0\
    );
\p_179_out__99_carry__0_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"566AA995A995566A"
    )
        port map (
      I0 => \p_179_out__99_carry__0_i_1_n_0\,
      I1 => \p_179_out__12_carry__0_n_7\,
      I2 => data_in(10),
      I3 => data_in(1),
      I4 => data_in(8),
      I5 => \p_179_out__99_carry__0_i_10_n_0\,
      O => \p_179_out__99_carry__0_i_5_n_0\
    );
\p_179_out__99_carry__0_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9669699669969669"
    )
        port map (
      I0 => \p_179_out__99_carry__0_i_2_n_0\,
      I1 => data_in(7),
      I2 => data_in(1),
      I3 => data_in(10),
      I4 => \p_179_out__12_carry__0_n_7\,
      I5 => \p_179_out__99_carry__0_i_9_n_0\,
      O => \p_179_out__99_carry__0_i_6_n_0\
    );
\p_179_out__99_carry__0_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"69969696"
    )
        port map (
      I0 => \p_179_out__99_carry__0_i_3_n_0\,
      I1 => data_in(6),
      I2 => \p_179_out__99_carry__0_i_11_n_0\,
      I3 => data_in(8),
      I4 => \p_179_out__12_carry_n_5\,
      O => \p_179_out__99_carry__0_i_7_n_0\
    );
\p_179_out__99_carry__0_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9669699669966996"
    )
        port map (
      I0 => \p_179_out__99_carry__0_i_4_n_0\,
      I1 => data_in(5),
      I2 => \p_179_out__12_carry_n_5\,
      I3 => data_in(8),
      I4 => data_in(7),
      I5 => \p_179_out__12_carry_n_6\,
      O => \p_179_out__99_carry__0_i_8_n_0\
    );
\p_179_out__99_carry__0_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"17"
    )
        port map (
      I0 => data_in(9),
      I1 => \p_179_out__12_carry_n_4\,
      I2 => data_in(0),
      O => \p_179_out__99_carry__0_i_9_n_0\
    );
\p_179_out__99_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_179_out__99_carry__0_n_0\,
      CO(3) => \p_179_out__99_carry__1_n_0\,
      CO(2) => \p_179_out__99_carry__1_n_1\,
      CO(1) => \p_179_out__99_carry__1_n_2\,
      CO(0) => \p_179_out__99_carry__1_n_3\,
      CYINIT => '0',
      DI(3) => \p_179_out__99_carry__1_i_1_n_0\,
      DI(2) => \p_179_out__99_carry__1_i_2_n_0\,
      DI(1) => \p_179_out__99_carry__1_i_3_n_0\,
      DI(0) => \p_179_out__99_carry__1_i_4_n_0\,
      O(3 downto 0) => p_179_out(16 downto 13),
      S(3) => \p_179_out__99_carry__1_i_5_n_0\,
      S(2) => \p_179_out__99_carry__1_i_6_n_0\,
      S(1) => \p_179_out__99_carry__1_i_7_n_0\,
      S(0) => \p_179_out__99_carry__1_i_8_n_0\
    );
\p_179_out__99_carry__1_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEE8E888"
    )
        port map (
      I0 => \p_179_out__99_carry__1_i_9_n_0\,
      I1 => data_in(11),
      I2 => \p_179_out__60_carry_n_5\,
      I3 => \p_179_out__12_carry__0_n_4\,
      I4 => data_in(4),
      O => \p_179_out__99_carry__1_i_1_n_0\
    );
\p_179_out__99_carry__1_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_179_out__12_carry__0_n_4\,
      I1 => \p_179_out__60_carry_n_5\,
      I2 => data_in(4),
      O => \p_179_out__99_carry__1_i_10_n_0\
    );
\p_179_out__99_carry__1_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_179_out__12_carry__0_n_5\,
      I1 => \p_179_out__60_carry_n_6\,
      I2 => data_in(3),
      O => \p_179_out__99_carry__1_i_11_n_0\
    );
\p_179_out__99_carry__1_i_12\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_179_out__12_carry__1_n_6\,
      I1 => \p_179_out__60_carry__0_n_7\,
      I2 => data_in(6),
      O => \p_179_out__99_carry__1_i_12_n_0\
    );
\p_179_out__99_carry__1_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEE8E888"
    )
        port map (
      I0 => \p_179_out__99_carry__1_i_10_n_0\,
      I1 => data_in(10),
      I2 => \p_179_out__60_carry_n_6\,
      I3 => \p_179_out__12_carry__0_n_5\,
      I4 => data_in(3),
      O => \p_179_out__99_carry__1_i_2_n_0\
    );
\p_179_out__99_carry__1_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEE8E888"
    )
        port map (
      I0 => \p_179_out__99_carry__1_i_11_n_0\,
      I1 => data_in(9),
      I2 => \p_179_out__60_carry_n_7\,
      I3 => \p_179_out__12_carry__0_n_6\,
      I4 => data_in(2),
      O => \p_179_out__99_carry__1_i_3_n_0\
    );
\p_179_out__99_carry__1_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE8E800"
    )
        port map (
      I0 => \p_179_out__12_carry__0_n_7\,
      I1 => data_in(10),
      I2 => data_in(1),
      I3 => data_in(8),
      I4 => \p_179_out__99_carry__0_i_10_n_0\,
      O => \p_179_out__99_carry__1_i_4_n_0\
    );
\p_179_out__99_carry__1_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \p_179_out__99_carry__1_i_1_n_0\,
      I1 => data_in(12),
      I2 => \p_179_out__99_carry__1_i_12_n_0\,
      I3 => \p_179_out__60_carry_n_4\,
      I4 => \p_179_out__12_carry__1_n_7\,
      I5 => data_in(5),
      O => \p_179_out__99_carry__1_i_5_n_0\
    );
\p_179_out__99_carry__1_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \p_179_out__99_carry__1_i_2_n_0\,
      I1 => data_in(11),
      I2 => \p_179_out__99_carry__1_i_9_n_0\,
      I3 => \p_179_out__60_carry_n_5\,
      I4 => \p_179_out__12_carry__0_n_4\,
      I5 => data_in(4),
      O => \p_179_out__99_carry__1_i_6_n_0\
    );
\p_179_out__99_carry__1_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \p_179_out__99_carry__1_i_3_n_0\,
      I1 => data_in(10),
      I2 => \p_179_out__99_carry__1_i_10_n_0\,
      I3 => \p_179_out__60_carry_n_6\,
      I4 => \p_179_out__12_carry__0_n_5\,
      I5 => data_in(3),
      O => \p_179_out__99_carry__1_i_7_n_0\
    );
\p_179_out__99_carry__1_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \p_179_out__99_carry__1_i_4_n_0\,
      I1 => data_in(9),
      I2 => \p_179_out__99_carry__1_i_11_n_0\,
      I3 => \p_179_out__60_carry_n_7\,
      I4 => \p_179_out__12_carry__0_n_6\,
      I5 => data_in(2),
      O => \p_179_out__99_carry__1_i_8_n_0\
    );
\p_179_out__99_carry__1_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_179_out__12_carry__1_n_7\,
      I1 => \p_179_out__60_carry_n_4\,
      I2 => data_in(5),
      O => \p_179_out__99_carry__1_i_9_n_0\
    );
\p_179_out__99_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_179_out__99_carry__1_n_0\,
      CO(3) => \p_179_out__99_carry__2_n_0\,
      CO(2) => \p_179_out__99_carry__2_n_1\,
      CO(1) => \p_179_out__99_carry__2_n_2\,
      CO(0) => \p_179_out__99_carry__2_n_3\,
      CYINIT => '0',
      DI(3) => \p_179_out__99_carry__2_i_1_n_0\,
      DI(2) => \p_179_out__99_carry__2_i_2_n_0\,
      DI(1) => \p_179_out__99_carry__2_i_3_n_0\,
      DI(0) => \p_179_out__99_carry__2_i_4_n_0\,
      O(3 downto 0) => p_179_out(20 downto 17),
      S(3) => \p_179_out__99_carry__2_i_5_n_0\,
      S(2) => \p_179_out__99_carry__2_i_6_n_0\,
      S(1) => \p_179_out__99_carry__2_i_7_n_0\,
      S(0) => \p_179_out__99_carry__2_i_8_n_0\
    );
\p_179_out__99_carry__2_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEE8E888"
    )
        port map (
      I0 => \p_179_out__6_carry_n_5\,
      I1 => \p_179_out__99_carry__2_i_9_n_0\,
      I2 => \p_179_out__60_carry__0_n_5\,
      I3 => data_in(8),
      I4 => \p_179_out__12_carry__1_n_4\,
      O => \p_179_out__99_carry__2_i_1_n_0\
    );
\p_179_out__99_carry__2_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_179_out__12_carry__1_n_4\,
      I1 => \p_179_out__60_carry__0_n_5\,
      I2 => data_in(8),
      O => \p_179_out__99_carry__2_i_10_n_0\
    );
\p_179_out__99_carry__2_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_179_out__12_carry__1_n_5\,
      I1 => \p_179_out__60_carry__0_n_6\,
      I2 => data_in(7),
      O => \p_179_out__99_carry__2_i_11_n_0\
    );
\p_179_out__99_carry__2_i_12\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_179_out__12_carry__2_n_6\,
      I1 => \p_179_out__60_carry__1_n_7\,
      I2 => data_in(10),
      O => \p_179_out__99_carry__2_i_12_n_0\
    );
\p_179_out__99_carry__2_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEE8E888"
    )
        port map (
      I0 => \p_179_out__6_carry_n_6\,
      I1 => \p_179_out__99_carry__2_i_10_n_0\,
      I2 => \p_179_out__60_carry__0_n_6\,
      I3 => data_in(7),
      I4 => \p_179_out__12_carry__1_n_5\,
      O => \p_179_out__99_carry__2_i_2_n_0\
    );
\p_179_out__99_carry__2_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEE8E888"
    )
        port map (
      I0 => data_in(13),
      I1 => \p_179_out__99_carry__2_i_11_n_0\,
      I2 => \p_179_out__60_carry__0_n_7\,
      I3 => data_in(6),
      I4 => \p_179_out__12_carry__1_n_6\,
      O => \p_179_out__99_carry__2_i_3_n_0\
    );
\p_179_out__99_carry__2_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEE8E888"
    )
        port map (
      I0 => \p_179_out__99_carry__1_i_12_n_0\,
      I1 => data_in(12),
      I2 => \p_179_out__60_carry_n_4\,
      I3 => \p_179_out__12_carry__1_n_7\,
      I4 => data_in(5),
      O => \p_179_out__99_carry__2_i_4_n_0\
    );
\p_179_out__99_carry__2_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9696966996696969"
    )
        port map (
      I0 => \p_179_out__99_carry__2_i_1_n_0\,
      I1 => \p_179_out__6_carry_n_0\,
      I2 => \p_179_out__99_carry__2_i_12_n_0\,
      I3 => \p_179_out__60_carry__0_n_4\,
      I4 => \p_179_out__12_carry__2_n_7\,
      I5 => data_in(9),
      O => \p_179_out__99_carry__2_i_5_n_0\
    );
\p_179_out__99_carry__2_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \p_179_out__99_carry__2_i_2_n_0\,
      I1 => \p_179_out__6_carry_n_5\,
      I2 => \p_179_out__99_carry__2_i_9_n_0\,
      I3 => \p_179_out__60_carry__0_n_5\,
      I4 => data_in(8),
      I5 => \p_179_out__12_carry__1_n_4\,
      O => \p_179_out__99_carry__2_i_6_n_0\
    );
\p_179_out__99_carry__2_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \p_179_out__99_carry__2_i_3_n_0\,
      I1 => \p_179_out__6_carry_n_6\,
      I2 => \p_179_out__99_carry__2_i_10_n_0\,
      I3 => \p_179_out__60_carry__0_n_6\,
      I4 => data_in(7),
      I5 => \p_179_out__12_carry__1_n_5\,
      O => \p_179_out__99_carry__2_i_7_n_0\
    );
\p_179_out__99_carry__2_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \p_179_out__99_carry__2_i_4_n_0\,
      I1 => data_in(13),
      I2 => \p_179_out__99_carry__2_i_11_n_0\,
      I3 => \p_179_out__60_carry__0_n_7\,
      I4 => data_in(6),
      I5 => \p_179_out__12_carry__1_n_6\,
      O => \p_179_out__99_carry__2_i_8_n_0\
    );
\p_179_out__99_carry__2_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_179_out__12_carry__2_n_7\,
      I1 => \p_179_out__60_carry__0_n_4\,
      I2 => data_in(9),
      O => \p_179_out__99_carry__2_i_9_n_0\
    );
\p_179_out__99_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_179_out__99_carry__2_n_0\,
      CO(3) => \p_179_out__99_carry__3_n_0\,
      CO(2) => \p_179_out__99_carry__3_n_1\,
      CO(1) => \p_179_out__99_carry__3_n_2\,
      CO(0) => \p_179_out__99_carry__3_n_3\,
      CYINIT => '0',
      DI(3) => \p_179_out__99_carry__3_i_1_n_0\,
      DI(2) => \p_179_out__99_carry__3_i_2_n_0\,
      DI(1) => \p_179_out__99_carry__3_i_3_n_0\,
      DI(0) => \p_179_out__99_carry__3_i_4_n_0\,
      O(3 downto 0) => p_179_out(24 downto 21),
      S(3) => \p_179_out__99_carry__3_i_5_n_0\,
      S(2) => \p_179_out__99_carry__3_i_6_n_0\,
      S(1) => \p_179_out__99_carry__3_i_7_n_0\,
      S(0) => \p_179_out__99_carry__3_i_8_n_0\
    );
\p_179_out__99_carry__3_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E80000E800E8E800"
    )
        port map (
      I0 => data_in(12),
      I1 => \p_179_out__12_carry__2_n_4\,
      I2 => \p_179_out__60_carry__1_n_5\,
      I3 => \p_179_out__12_carry__3_n_7\,
      I4 => \p_179_out__60_carry__1_n_4\,
      I5 => data_in(13),
      O => \p_179_out__99_carry__3_i_1_n_0\
    );
\p_179_out__99_carry__3_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"69"
    )
        port map (
      I0 => \p_179_out__51_carry_n_6\,
      I1 => \p_179_out__60_carry__2_n_7\,
      I2 => \p_179_out__12_carry__3_n_6\,
      O => \p_179_out__99_carry__3_i_10_n_0\
    );
\p_179_out__99_carry__3_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"69"
    )
        port map (
      I0 => data_in(13),
      I1 => \p_179_out__60_carry__1_n_4\,
      I2 => \p_179_out__12_carry__3_n_7\,
      O => \p_179_out__99_carry__3_i_11_n_0\
    );
\p_179_out__99_carry__3_i_12\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"69"
    )
        port map (
      I0 => \p_179_out__12_carry__2_n_4\,
      I1 => \p_179_out__60_carry__1_n_5\,
      I2 => data_in(12),
      O => \p_179_out__99_carry__3_i_12_n_0\
    );
\p_179_out__99_carry__3_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E80000E800E8E800"
    )
        port map (
      I0 => data_in(11),
      I1 => \p_179_out__12_carry__2_n_5\,
      I2 => \p_179_out__60_carry__1_n_6\,
      I3 => data_in(12),
      I4 => \p_179_out__60_carry__1_n_5\,
      I5 => \p_179_out__12_carry__2_n_4\,
      O => \p_179_out__99_carry__3_i_2_n_0\
    );
\p_179_out__99_carry__3_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEE8E888"
    )
        port map (
      I0 => \p_179_out__99_carry__3_i_9_n_0\,
      I1 => \p_179_out__6_carry_n_0\,
      I2 => \p_179_out__60_carry__1_n_7\,
      I3 => \p_179_out__12_carry__2_n_6\,
      I4 => data_in(10),
      O => \p_179_out__99_carry__3_i_3_n_0\
    );
\p_179_out__99_carry__3_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BBB2B222"
    )
        port map (
      I0 => \p_179_out__99_carry__2_i_12_n_0\,
      I1 => \p_179_out__6_carry_n_0\,
      I2 => \p_179_out__60_carry__0_n_4\,
      I3 => \p_179_out__12_carry__2_n_7\,
      I4 => data_in(9),
      O => \p_179_out__99_carry__3_i_4_n_0\
    );
\p_179_out__99_carry__3_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66696999"
    )
        port map (
      I0 => \p_179_out__99_carry__3_i_1_n_0\,
      I1 => \p_179_out__99_carry__3_i_10_n_0\,
      I2 => \p_179_out__60_carry__1_n_4\,
      I3 => \p_179_out__12_carry__3_n_7\,
      I4 => data_in(13),
      O => \p_179_out__99_carry__3_i_5_n_0\
    );
\p_179_out__99_carry__3_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66696999"
    )
        port map (
      I0 => \p_179_out__99_carry__3_i_2_n_0\,
      I1 => \p_179_out__99_carry__3_i_11_n_0\,
      I2 => \p_179_out__60_carry__1_n_5\,
      I3 => \p_179_out__12_carry__2_n_4\,
      I4 => data_in(12),
      O => \p_179_out__99_carry__3_i_6_n_0\
    );
\p_179_out__99_carry__3_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66696999"
    )
        port map (
      I0 => \p_179_out__99_carry__3_i_3_n_0\,
      I1 => \p_179_out__99_carry__3_i_12_n_0\,
      I2 => \p_179_out__60_carry__1_n_6\,
      I3 => \p_179_out__12_carry__2_n_5\,
      I4 => data_in(11),
      O => \p_179_out__99_carry__3_i_7_n_0\
    );
\p_179_out__99_carry__3_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6969699669969696"
    )
        port map (
      I0 => \p_179_out__99_carry__3_i_4_n_0\,
      I1 => \p_179_out__6_carry_n_0\,
      I2 => \p_179_out__99_carry__3_i_9_n_0\,
      I3 => \p_179_out__60_carry__1_n_7\,
      I4 => \p_179_out__12_carry__2_n_6\,
      I5 => data_in(10),
      O => \p_179_out__99_carry__3_i_8_n_0\
    );
\p_179_out__99_carry__3_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_179_out__12_carry__2_n_5\,
      I1 => \p_179_out__60_carry__1_n_6\,
      I2 => data_in(11),
      O => \p_179_out__99_carry__3_i_9_n_0\
    );
\p_179_out__99_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_179_out__99_carry__3_n_0\,
      CO(3) => \NLW_p_179_out__99_carry__4_CO_UNCONNECTED\(3),
      CO(2) => \p_179_out__99_carry__4_n_1\,
      CO(1) => \p_179_out__99_carry__4_n_2\,
      CO(0) => \p_179_out__99_carry__4_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => \p_179_out__99_carry__4_i_1_n_0\,
      DI(1) => \p_179_out__99_carry__4_i_2_n_0\,
      DI(0) => \p_179_out__99_carry__4_i_3_n_0\,
      O(3 downto 0) => p_179_out(28 downto 25),
      S(3) => \p_179_out__99_carry__4_i_4_n_0\,
      S(2) => \p_179_out__99_carry__4_i_5_n_0\,
      S(1) => \p_179_out__99_carry__4_i_6_n_0\,
      S(0) => \p_179_out__99_carry__4_i_7_n_0\
    );
\p_179_out__99_carry__4_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9696960096000000"
    )
        port map (
      I0 => \p_179_out__60_carry__2_n_5\,
      I1 => \p_179_out__12_carry__3_n_0\,
      I2 => \p_179_out__51_carry_n_0\,
      I3 => \p_179_out__51_carry_n_5\,
      I4 => \p_179_out__12_carry__3_n_5\,
      I5 => \p_179_out__60_carry__2_n_6\,
      O => \p_179_out__99_carry__4_i_1_n_0\
    );
\p_179_out__99_carry__4_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"69"
    )
        port map (
      I0 => \p_179_out__51_carry_n_5\,
      I1 => \p_179_out__60_carry__2_n_6\,
      I2 => \p_179_out__12_carry__3_n_5\,
      O => \p_179_out__99_carry__4_i_10_n_0\
    );
\p_179_out__99_carry__4_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E80000E800E8E800"
    )
        port map (
      I0 => \p_179_out__51_carry_n_6\,
      I1 => \p_179_out__12_carry__3_n_6\,
      I2 => \p_179_out__60_carry__2_n_7\,
      I3 => \p_179_out__12_carry__3_n_5\,
      I4 => \p_179_out__60_carry__2_n_6\,
      I5 => \p_179_out__51_carry_n_5\,
      O => \p_179_out__99_carry__4_i_2_n_0\
    );
\p_179_out__99_carry__4_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E80000E800E8E800"
    )
        port map (
      I0 => data_in(13),
      I1 => \p_179_out__12_carry__3_n_7\,
      I2 => \p_179_out__60_carry__1_n_4\,
      I3 => \p_179_out__12_carry__3_n_6\,
      I4 => \p_179_out__60_carry__2_n_7\,
      I5 => \p_179_out__51_carry_n_6\,
      O => \p_179_out__99_carry__4_i_3_n_0\
    );
\p_179_out__99_carry__4_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"C880377F"
    )
        port map (
      I0 => \p_179_out__60_carry__2_n_5\,
      I1 => \p_179_out__60_carry__2_n_4\,
      I2 => \p_179_out__51_carry_n_0\,
      I3 => \p_179_out__12_carry__3_n_0\,
      I4 => \p_179_out__99_carry__4_i_8_n_3\,
      O => \p_179_out__99_carry__4_i_4_n_0\
    );
\p_179_out__99_carry__4_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A995566A"
    )
        port map (
      I0 => \p_179_out__99_carry__4_i_1_n_0\,
      I1 => \p_179_out__51_carry_n_0\,
      I2 => \p_179_out__12_carry__3_n_0\,
      I3 => \p_179_out__60_carry__2_n_5\,
      I4 => \p_179_out__60_carry__2_n_4\,
      O => \p_179_out__99_carry__4_i_5_n_0\
    );
\p_179_out__99_carry__4_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"69969669"
    )
        port map (
      I0 => \p_179_out__99_carry__4_i_2_n_0\,
      I1 => \p_179_out__99_carry__4_i_9_n_0\,
      I2 => \p_179_out__51_carry_n_0\,
      I3 => \p_179_out__12_carry__3_n_0\,
      I4 => \p_179_out__60_carry__2_n_5\,
      O => \p_179_out__99_carry__4_i_6_n_0\
    );
\p_179_out__99_carry__4_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66696999"
    )
        port map (
      I0 => \p_179_out__99_carry__4_i_3_n_0\,
      I1 => \p_179_out__99_carry__4_i_10_n_0\,
      I2 => \p_179_out__60_carry__2_n_7\,
      I3 => \p_179_out__12_carry__3_n_6\,
      I4 => \p_179_out__51_carry_n_6\,
      O => \p_179_out__99_carry__4_i_7_n_0\
    );
\p_179_out__99_carry__4_i_8\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_179_out__60_carry__2_n_0\,
      CO(3 downto 1) => \NLW_p_179_out__99_carry__4_i_8_CO_UNCONNECTED\(3 downto 1),
      CO(0) => \p_179_out__99_carry__4_i_8_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_p_179_out__99_carry__4_i_8_O_UNCONNECTED\(3 downto 0),
      S(3 downto 0) => B"0001"
    );
\p_179_out__99_carry__4_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"17"
    )
        port map (
      I0 => \p_179_out__60_carry__2_n_6\,
      I1 => \p_179_out__12_carry__3_n_5\,
      I2 => \p_179_out__51_carry_n_5\,
      O => \p_179_out__99_carry__4_i_9_n_0\
    );
\p_179_out__99_carry_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"60"
    )
        port map (
      I0 => data_in(0),
      I1 => data_in(6),
      I2 => data_in(3),
      O => \p_179_out__99_carry_i_1_n_0\
    );
\p_179_out__99_carry_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => data_in(2),
      I1 => data_in(5),
      O => \p_179_out__99_carry_i_2_n_0\
    );
\p_179_out__99_carry_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => data_in(4),
      I1 => data_in(1),
      O => \p_179_out__99_carry_i_3_n_0\
    );
\p_179_out__99_carry_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => data_in(3),
      I1 => data_in(0),
      O => \p_179_out__99_carry_i_4_n_0\
    );
\p_179_out__99_carry_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9669699669966996"
    )
        port map (
      I0 => \p_179_out__99_carry_i_1_n_0\,
      I1 => data_in(4),
      I2 => \p_179_out__12_carry_n_6\,
      I3 => data_in(7),
      I4 => data_in(6),
      I5 => data_in(0),
      O => \p_179_out__99_carry_i_5_n_0\
    );
\p_179_out__99_carry_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => data_in(0),
      I1 => data_in(6),
      I2 => data_in(3),
      I3 => \p_179_out__99_carry_i_2_n_0\,
      O => \p_179_out__99_carry_i_6_n_0\
    );
\p_179_out__99_carry_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9666"
    )
        port map (
      I0 => data_in(2),
      I1 => data_in(5),
      I2 => data_in(1),
      I3 => data_in(4),
      O => \p_179_out__99_carry_i_7_n_0\
    );
\p_179_out__99_carry_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => data_in(0),
      I1 => data_in(3),
      I2 => data_in(1),
      I3 => data_in(4),
      O => \p_179_out__99_carry_i_8_n_0\
    );
p_179_out_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => p_179_out_carry_n_0,
      CO(2) => NLW_p_179_out_carry_CO_UNCONNECTED(2),
      CO(1) => p_179_out_carry_n_2,
      CO(0) => p_179_out_carry_n_3,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => data_in(14),
      DI(0) => '0',
      O(3) => NLW_p_179_out_carry_O_UNCONNECTED(3),
      O(2) => p_179_out_carry_n_5,
      O(1) => p_179_out_carry_n_6,
      O(0) => p_179_out_carry_n_7,
      S(3) => '1',
      S(2) => p_179_out_carry_i_1_n_0,
      S(1) => p_179_out_carry_i_2_n_0,
      S(0) => data_in(13)
    );
p_179_out_carry_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(15),
      O => p_179_out_carry_i_1_n_0
    );
p_179_out_carry_i_2: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(14),
      O => p_179_out_carry_i_2_n_0
    );
\p_180_out__0_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_180_out__0_carry_n_0\,
      CO(2) => \p_180_out__0_carry_n_1\,
      CO(1) => \p_180_out__0_carry_n_2\,
      CO(0) => \p_180_out__0_carry_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => data_in(4 downto 2),
      DI(0) => '0',
      O(3) => \p_180_out__0_carry_n_4\,
      O(2) => \p_180_out__0_carry_n_5\,
      O(1) => p_180_out(2),
      O(0) => p_181_out(1),
      S(3) => \p_180_out__0_carry_i_1_n_0\,
      S(2) => \p_180_out__0_carry_i_2_n_0\,
      S(1) => \p_180_out__0_carry_i_3_n_0\,
      S(0) => data_in(1)
    );
\p_180_out__0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_180_out__0_carry_n_0\,
      CO(3) => \p_180_out__0_carry__0_n_0\,
      CO(2) => \p_180_out__0_carry__0_n_1\,
      CO(1) => \p_180_out__0_carry__0_n_2\,
      CO(0) => \p_180_out__0_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data_in(8 downto 5),
      O(3) => \p_180_out__0_carry__0_n_4\,
      O(2) => \p_180_out__0_carry__0_n_5\,
      O(1) => \p_180_out__0_carry__0_n_6\,
      O(0) => \p_180_out__0_carry__0_n_7\,
      S(3) => \p_180_out__0_carry__0_i_1_n_0\,
      S(2) => \p_180_out__0_carry__0_i_2_n_0\,
      S(1) => \p_180_out__0_carry__0_i_3_n_0\,
      S(0) => \p_180_out__0_carry__0_i_4_n_0\
    );
\p_180_out__0_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(8),
      I1 => data_in(6),
      O => \p_180_out__0_carry__0_i_1_n_0\
    );
\p_180_out__0_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(7),
      I1 => data_in(5),
      O => \p_180_out__0_carry__0_i_2_n_0\
    );
\p_180_out__0_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(6),
      I1 => data_in(4),
      O => \p_180_out__0_carry__0_i_3_n_0\
    );
\p_180_out__0_carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(5),
      I1 => data_in(3),
      O => \p_180_out__0_carry__0_i_4_n_0\
    );
\p_180_out__0_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_180_out__0_carry__0_n_0\,
      CO(3) => \p_180_out__0_carry__1_n_0\,
      CO(2) => \p_180_out__0_carry__1_n_1\,
      CO(1) => \p_180_out__0_carry__1_n_2\,
      CO(0) => \p_180_out__0_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data_in(12 downto 9),
      O(3) => \p_180_out__0_carry__1_n_4\,
      O(2) => \p_180_out__0_carry__1_n_5\,
      O(1) => \p_180_out__0_carry__1_n_6\,
      O(0) => \p_180_out__0_carry__1_n_7\,
      S(3) => \p_180_out__0_carry__1_i_1_n_0\,
      S(2) => \p_180_out__0_carry__1_i_2_n_0\,
      S(1) => \p_180_out__0_carry__1_i_3_n_0\,
      S(0) => \p_180_out__0_carry__1_i_4_n_0\
    );
\p_180_out__0_carry__1_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(12),
      I1 => data_in(10),
      O => \p_180_out__0_carry__1_i_1_n_0\
    );
\p_180_out__0_carry__1_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(11),
      I1 => data_in(9),
      O => \p_180_out__0_carry__1_i_2_n_0\
    );
\p_180_out__0_carry__1_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(10),
      I1 => data_in(8),
      O => \p_180_out__0_carry__1_i_3_n_0\
    );
\p_180_out__0_carry__1_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(9),
      I1 => data_in(7),
      O => \p_180_out__0_carry__1_i_4_n_0\
    );
\p_180_out__0_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_180_out__0_carry__1_n_0\,
      CO(3) => \p_180_out__0_carry__2_n_0\,
      CO(2) => \p_180_out__0_carry__2_n_1\,
      CO(1) => \p_180_out__0_carry__2_n_2\,
      CO(0) => \p_180_out__0_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => data_in(14 downto 13),
      DI(1 downto 0) => data_in(14 downto 13),
      O(3) => \p_180_out__0_carry__2_n_4\,
      O(2) => \p_180_out__0_carry__2_n_5\,
      O(1) => \p_180_out__0_carry__2_n_6\,
      O(0) => \p_180_out__0_carry__2_n_7\,
      S(3) => \p_180_out__0_carry__2_i_1_n_0\,
      S(2) => \p_180_out__0_carry__2_i_2_n_0\,
      S(1) => \p_180_out__0_carry__2_i_3_n_0\,
      S(0) => \p_180_out__0_carry__2_i_4_n_0\
    );
\p_180_out__0_carry__2_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(14),
      O => \p_180_out__0_carry__2_i_1_n_0\
    );
\p_180_out__0_carry__2_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(15),
      I1 => data_in(13),
      O => \p_180_out__0_carry__2_i_2_n_0\
    );
\p_180_out__0_carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(14),
      I1 => data_in(12),
      O => \p_180_out__0_carry__2_i_3_n_0\
    );
\p_180_out__0_carry__2_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(13),
      I1 => data_in(11),
      O => \p_180_out__0_carry__2_i_4_n_0\
    );
\p_180_out__0_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_180_out__0_carry__2_n_0\,
      CO(3 downto 2) => \NLW_p_180_out__0_carry__3_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \p_180_out__0_carry__3_n_2\,
      CO(0) => \NLW_p_180_out__0_carry__3_CO_UNCONNECTED\(0),
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 1) => \NLW_p_180_out__0_carry__3_O_UNCONNECTED\(3 downto 1),
      O(0) => \p_180_out__0_carry__3_n_7\,
      S(3 downto 1) => B"001",
      S(0) => \p_180_out__0_carry__3_i_1_n_0\
    );
\p_180_out__0_carry__3_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(15),
      O => \p_180_out__0_carry__3_i_1_n_0\
    );
\p_180_out__0_carry_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(4),
      I1 => data_in(2),
      O => \p_180_out__0_carry_i_1_n_0\
    );
\p_180_out__0_carry_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(3),
      I1 => data_in(1),
      O => \p_180_out__0_carry_i_2_n_0\
    );
\p_180_out__0_carry_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(2),
      I1 => data_in(0),
      O => \p_180_out__0_carry_i_3_n_0\
    );
\p_180_out__112_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_180_out__112_carry_n_0\,
      CO(2) => \p_180_out__112_carry_n_1\,
      CO(1) => \p_180_out__112_carry_n_2\,
      CO(0) => \p_180_out__112_carry_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => data_in(6),
      DI(0) => '0',
      O(3) => \p_180_out__112_carry_n_4\,
      O(2) => \p_180_out__112_carry_n_5\,
      O(1) => \p_180_out__112_carry_n_6\,
      O(0) => \p_180_out__112_carry_n_7\,
      S(3 downto 2) => data_in(8 downto 7),
      S(1) => \p_180_out__112_carry_i_1_n_0\,
      S(0) => data_in(5)
    );
\p_180_out__112_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_180_out__112_carry_n_0\,
      CO(3) => \p_180_out__112_carry__0_n_0\,
      CO(2) => \p_180_out__112_carry__0_n_1\,
      CO(1) => \p_180_out__112_carry__0_n_2\,
      CO(0) => \p_180_out__112_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \p_180_out__112_carry__0_n_4\,
      O(2) => \p_180_out__112_carry__0_n_5\,
      O(1) => \p_180_out__112_carry__0_n_6\,
      O(0) => \p_180_out__112_carry__0_n_7\,
      S(3 downto 0) => data_in(12 downto 9)
    );
\p_180_out__112_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_180_out__112_carry__0_n_0\,
      CO(3) => \p_180_out__112_carry__1_n_0\,
      CO(2) => \NLW_p_180_out__112_carry__1_CO_UNCONNECTED\(2),
      CO(1) => \p_180_out__112_carry__1_n_2\,
      CO(0) => \p_180_out__112_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \NLW_p_180_out__112_carry__1_O_UNCONNECTED\(3),
      O(2) => \p_180_out__112_carry__1_n_5\,
      O(1) => \p_180_out__112_carry__1_n_6\,
      O(0) => \p_180_out__112_carry__1_n_7\,
      S(3) => '1',
      S(2) => \p_180_out__112_carry__1_i_1_n_0\,
      S(1 downto 0) => data_in(14 downto 13)
    );
\p_180_out__112_carry__1_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(15),
      O => \p_180_out__112_carry__1_i_1_n_0\
    );
\p_180_out__112_carry_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(6),
      O => \p_180_out__112_carry_i_1_n_0\
    );
\p_180_out__134_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_180_out__134_carry_n_0\,
      CO(2) => \p_180_out__134_carry_n_1\,
      CO(1) => \p_180_out__134_carry_n_2\,
      CO(0) => \p_180_out__134_carry_n_3\,
      CYINIT => '0',
      DI(3) => \p_180_out__134_carry_i_1_n_0\,
      DI(2) => \p_180_out__134_carry_i_2_n_0\,
      DI(1) => \p_180_out__134_carry_i_3_n_0\,
      DI(0) => \p_180_out__134_carry_i_4_n_0\,
      O(3 downto 0) => p_180_out(7 downto 4),
      S(3) => \p_180_out__134_carry_i_5_n_0\,
      S(2) => \p_180_out__134_carry_i_6_n_0\,
      S(1) => \p_180_out__134_carry_i_7_n_0\,
      S(0) => \p_180_out__134_carry_i_8_n_0\
    );
\p_180_out__134_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_180_out__134_carry_n_0\,
      CO(3) => \p_180_out__134_carry__0_n_0\,
      CO(2) => \p_180_out__134_carry__0_n_1\,
      CO(1) => \p_180_out__134_carry__0_n_2\,
      CO(0) => \p_180_out__134_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \p_180_out__134_carry__0_i_1_n_0\,
      DI(2) => \p_180_out__134_carry__0_i_2_n_0\,
      DI(1) => \p_180_out__134_carry__0_i_3_n_0\,
      DI(0) => \p_180_out__134_carry__0_i_4_n_0\,
      O(3 downto 0) => p_180_out(11 downto 8),
      S(3) => \p_180_out__134_carry__0_i_5_n_0\,
      S(2) => \p_180_out__134_carry__0_i_6_n_0\,
      S(1) => \p_180_out__134_carry__0_i_7_n_0\,
      S(0) => \p_180_out__134_carry__0_i_8_n_0\
    );
\p_180_out__134_carry__0_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE8E800"
    )
        port map (
      I0 => \p_180_out__72_carry_n_5\,
      I1 => \p_180_out__34_carry__0_n_5\,
      I2 => data_in(0),
      I3 => \p_180_out__0_carry__1_n_6\,
      I4 => \p_180_out__134_carry__0_i_9_n_0\,
      O => \p_180_out__134_carry__0_i_1_n_0\
    );
\p_180_out__134_carry__0_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_180_out__72_carry__0_n_7\,
      I1 => \p_180_out__34_carry__1_n_7\,
      I2 => data_in(2),
      O => \p_180_out__134_carry__0_i_10_n_0\
    );
\p_180_out__134_carry__0_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_180_out__72_carry_n_5\,
      I1 => \p_180_out__34_carry__0_n_5\,
      I2 => data_in(0),
      O => \p_180_out__134_carry__0_i_11_n_0\
    );
\p_180_out__134_carry__0_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EBBE822882288228"
    )
        port map (
      I0 => \p_180_out__0_carry__1_n_7\,
      I1 => data_in(0),
      I2 => \p_180_out__34_carry__0_n_5\,
      I3 => \p_180_out__72_carry_n_5\,
      I4 => \p_180_out__72_carry_n_6\,
      I5 => \p_180_out__34_carry__0_n_6\,
      O => \p_180_out__134_carry__0_i_2_n_0\
    );
\p_180_out__134_carry__0_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BE282828"
    )
        port map (
      I0 => \p_180_out__0_carry__0_n_4\,
      I1 => \p_180_out__34_carry__0_n_6\,
      I2 => \p_180_out__72_carry_n_6\,
      I3 => data_in(0),
      I4 => \p_180_out__34_carry__0_n_7\,
      O => \p_180_out__134_carry__0_i_3_n_0\
    );
\p_180_out__134_carry__0_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => \p_180_out__0_carry__0_n_5\,
      I1 => \p_180_out__34_carry__0_n_7\,
      I2 => data_in(0),
      O => \p_180_out__134_carry__0_i_4_n_0\
    );
\p_180_out__134_carry__0_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"566AA995A995566A"
    )
        port map (
      I0 => \p_180_out__134_carry__0_i_1_n_0\,
      I1 => \p_180_out__72_carry_n_4\,
      I2 => \p_180_out__34_carry__0_n_4\,
      I3 => data_in(1),
      I4 => \p_180_out__0_carry__1_n_5\,
      I5 => \p_180_out__134_carry__0_i_10_n_0\,
      O => \p_180_out__134_carry__0_i_5_n_0\
    );
\p_180_out__134_carry__0_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"566AA995A995566A"
    )
        port map (
      I0 => \p_180_out__134_carry__0_i_2_n_0\,
      I1 => \p_180_out__72_carry_n_5\,
      I2 => \p_180_out__34_carry__0_n_5\,
      I3 => data_in(0),
      I4 => \p_180_out__0_carry__1_n_6\,
      I5 => \p_180_out__134_carry__0_i_9_n_0\,
      O => \p_180_out__134_carry__0_i_6_n_0\
    );
\p_180_out__134_carry__0_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"69969696"
    )
        port map (
      I0 => \p_180_out__134_carry__0_i_3_n_0\,
      I1 => \p_180_out__0_carry__1_n_7\,
      I2 => \p_180_out__134_carry__0_i_11_n_0\,
      I3 => \p_180_out__72_carry_n_6\,
      I4 => \p_180_out__34_carry__0_n_6\,
      O => \p_180_out__134_carry__0_i_7_n_0\
    );
\p_180_out__134_carry__0_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9669699669966996"
    )
        port map (
      I0 => \p_180_out__134_carry__0_i_4_n_0\,
      I1 => \p_180_out__0_carry__0_n_4\,
      I2 => \p_180_out__34_carry__0_n_6\,
      I3 => \p_180_out__72_carry_n_6\,
      I4 => data_in(0),
      I5 => \p_180_out__34_carry__0_n_7\,
      O => \p_180_out__134_carry__0_i_8_n_0\
    );
\p_180_out__134_carry__0_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_180_out__72_carry_n_4\,
      I1 => \p_180_out__34_carry__0_n_4\,
      I2 => data_in(1),
      O => \p_180_out__134_carry__0_i_9_n_0\
    );
\p_180_out__134_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_180_out__134_carry__0_n_0\,
      CO(3) => \p_180_out__134_carry__1_n_0\,
      CO(2) => \p_180_out__134_carry__1_n_1\,
      CO(1) => \p_180_out__134_carry__1_n_2\,
      CO(0) => \p_180_out__134_carry__1_n_3\,
      CYINIT => '0',
      DI(3) => \p_180_out__134_carry__1_i_1_n_0\,
      DI(2) => \p_180_out__134_carry__1_i_2_n_0\,
      DI(1) => \p_180_out__134_carry__1_i_3_n_0\,
      DI(0) => \p_180_out__134_carry__1_i_4_n_0\,
      O(3 downto 0) => p_180_out(15 downto 12),
      S(3) => \p_180_out__134_carry__1_i_5_n_0\,
      S(2) => \p_180_out__134_carry__1_i_6_n_0\,
      S(1) => \p_180_out__134_carry__1_i_7_n_0\,
      S(0) => \p_180_out__134_carry__1_i_8_n_0\
    );
\p_180_out__134_carry__1_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE8E800"
    )
        port map (
      I0 => data_in(4),
      I1 => \p_180_out__34_carry__1_n_5\,
      I2 => \p_180_out__72_carry__0_n_5\,
      I3 => \p_180_out__0_carry__2_n_6\,
      I4 => \p_180_out__134_carry__1_i_9_n_0\,
      O => \p_180_out__134_carry__1_i_1_n_0\
    );
\p_180_out__134_carry__1_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_180_out__72_carry__0_n_5\,
      I1 => \p_180_out__34_carry__1_n_5\,
      I2 => data_in(4),
      O => \p_180_out__134_carry__1_i_10_n_0\
    );
\p_180_out__134_carry__1_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_180_out__72_carry__0_n_6\,
      I1 => \p_180_out__34_carry__1_n_6\,
      I2 => data_in(3),
      O => \p_180_out__134_carry__1_i_11_n_0\
    );
\p_180_out__134_carry__1_i_12\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_180_out__72_carry__1_n_7\,
      I1 => \p_180_out__34_carry__2_n_7\,
      I2 => \p_180_out__112_carry_n_6\,
      O => \p_180_out__134_carry__1_i_12_n_0\
    );
\p_180_out__134_carry__1_i_13\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \p_180_out__72_carry__0_n_6\,
      I1 => \p_180_out__34_carry__1_n_6\,
      I2 => data_in(3),
      O => \p_180_out__134_carry__1_i_13_n_0\
    );
\p_180_out__134_carry__1_i_14\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9669"
    )
        port map (
      I0 => \p_180_out__72_carry__0_n_4\,
      I1 => \p_180_out__34_carry__1_n_4\,
      I2 => \p_180_out__112_carry_n_7\,
      I3 => \p_180_out__0_carry__2_n_6\,
      O => \p_180_out__134_carry__1_i_14_n_0\
    );
\p_180_out__134_carry__1_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE8E800"
    )
        port map (
      I0 => \p_180_out__72_carry__0_n_6\,
      I1 => \p_180_out__34_carry__1_n_6\,
      I2 => data_in(3),
      I3 => \p_180_out__0_carry__2_n_7\,
      I4 => \p_180_out__134_carry__1_i_10_n_0\,
      O => \p_180_out__134_carry__1_i_2_n_0\
    );
\p_180_out__134_carry__1_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE8E800"
    )
        port map (
      I0 => \p_180_out__72_carry__0_n_7\,
      I1 => \p_180_out__34_carry__1_n_7\,
      I2 => data_in(2),
      I3 => \p_180_out__0_carry__1_n_4\,
      I4 => \p_180_out__134_carry__1_i_11_n_0\,
      O => \p_180_out__134_carry__1_i_3_n_0\
    );
\p_180_out__134_carry__1_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE8E800"
    )
        port map (
      I0 => \p_180_out__72_carry_n_4\,
      I1 => \p_180_out__34_carry__0_n_4\,
      I2 => data_in(1),
      I3 => \p_180_out__0_carry__1_n_5\,
      I4 => \p_180_out__134_carry__0_i_10_n_0\,
      O => \p_180_out__134_carry__1_i_4_n_0\
    );
\p_180_out__134_carry__1_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"566AA995A995566A"
    )
        port map (
      I0 => \p_180_out__134_carry__1_i_1_n_0\,
      I1 => \p_180_out__72_carry__0_n_4\,
      I2 => \p_180_out__34_carry__1_n_4\,
      I3 => \p_180_out__112_carry_n_7\,
      I4 => \p_180_out__0_carry__2_n_5\,
      I5 => \p_180_out__134_carry__1_i_12_n_0\,
      O => \p_180_out__134_carry__1_i_5_n_0\
    );
\p_180_out__134_carry__1_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"177E7EE8E8818117"
    )
        port map (
      I0 => \p_180_out__0_carry__2_n_7\,
      I1 => \p_180_out__134_carry__1_i_13_n_0\,
      I2 => data_in(4),
      I3 => \p_180_out__34_carry__1_n_5\,
      I4 => \p_180_out__72_carry__0_n_5\,
      I5 => \p_180_out__134_carry__1_i_14_n_0\,
      O => \p_180_out__134_carry__1_i_6_n_0\
    );
\p_180_out__134_carry__1_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"566AA995A995566A"
    )
        port map (
      I0 => \p_180_out__134_carry__1_i_3_n_0\,
      I1 => \p_180_out__72_carry__0_n_6\,
      I2 => \p_180_out__34_carry__1_n_6\,
      I3 => data_in(3),
      I4 => \p_180_out__0_carry__2_n_7\,
      I5 => \p_180_out__134_carry__1_i_10_n_0\,
      O => \p_180_out__134_carry__1_i_7_n_0\
    );
\p_180_out__134_carry__1_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"566AA995A995566A"
    )
        port map (
      I0 => \p_180_out__134_carry__1_i_4_n_0\,
      I1 => \p_180_out__72_carry__0_n_7\,
      I2 => \p_180_out__34_carry__1_n_7\,
      I3 => data_in(2),
      I4 => \p_180_out__0_carry__1_n_4\,
      I5 => \p_180_out__134_carry__1_i_11_n_0\,
      O => \p_180_out__134_carry__1_i_8_n_0\
    );
\p_180_out__134_carry__1_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_180_out__72_carry__0_n_4\,
      I1 => \p_180_out__34_carry__1_n_4\,
      I2 => \p_180_out__112_carry_n_7\,
      O => \p_180_out__134_carry__1_i_9_n_0\
    );
\p_180_out__134_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_180_out__134_carry__1_n_0\,
      CO(3) => \p_180_out__134_carry__2_n_0\,
      CO(2) => \p_180_out__134_carry__2_n_1\,
      CO(1) => \p_180_out__134_carry__2_n_2\,
      CO(0) => \p_180_out__134_carry__2_n_3\,
      CYINIT => '0',
      DI(3) => \p_180_out__134_carry__2_i_1_n_0\,
      DI(2) => \p_180_out__134_carry__2_i_2_n_0\,
      DI(1) => \p_180_out__134_carry__2_i_3_n_0\,
      DI(0) => \p_180_out__134_carry__2_i_4_n_0\,
      O(3 downto 0) => p_180_out(19 downto 16),
      S(3) => \p_180_out__134_carry__2_i_5_n_0\,
      S(2) => \p_180_out__134_carry__2_i_6_n_0\,
      S(1) => \p_180_out__134_carry__2_i_7_n_0\,
      S(0) => \p_180_out__134_carry__2_i_8_n_0\
    );
\p_180_out__134_carry__2_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE8E800"
    )
        port map (
      I0 => \p_180_out__72_carry__1_n_5\,
      I1 => \p_180_out__34_carry__2_n_5\,
      I2 => \p_180_out__112_carry_n_4\,
      I3 => \p_180_out__0_carry__3_n_2\,
      I4 => \p_180_out__134_carry__2_i_9_n_0\,
      O => \p_180_out__134_carry__2_i_1_n_0\
    );
\p_180_out__134_carry__2_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_180_out__72_carry__1_n_5\,
      I1 => \p_180_out__34_carry__2_n_5\,
      I2 => \p_180_out__112_carry_n_4\,
      O => \p_180_out__134_carry__2_i_10_n_0\
    );
\p_180_out__134_carry__2_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_180_out__72_carry__1_n_6\,
      I1 => \p_180_out__34_carry__2_n_6\,
      I2 => \p_180_out__112_carry_n_5\,
      O => \p_180_out__134_carry__2_i_11_n_0\
    );
\p_180_out__134_carry__2_i_12\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"69"
    )
        port map (
      I0 => \p_180_out__72_carry__2_n_7\,
      I1 => \p_180_out__112_carry__0_n_6\,
      I2 => \p_180_out__34_carry__3_n_7\,
      O => \p_180_out__134_carry__2_i_12_n_0\
    );
\p_180_out__134_carry__2_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE8E800"
    )
        port map (
      I0 => \p_180_out__72_carry__1_n_6\,
      I1 => \p_180_out__34_carry__2_n_6\,
      I2 => \p_180_out__112_carry_n_5\,
      I3 => \p_180_out__0_carry__3_n_7\,
      I4 => \p_180_out__134_carry__2_i_10_n_0\,
      O => \p_180_out__134_carry__2_i_2_n_0\
    );
\p_180_out__134_carry__2_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE8E800"
    )
        port map (
      I0 => \p_180_out__72_carry__1_n_7\,
      I1 => \p_180_out__34_carry__2_n_7\,
      I2 => \p_180_out__112_carry_n_6\,
      I3 => \p_180_out__0_carry__2_n_4\,
      I4 => \p_180_out__134_carry__2_i_11_n_0\,
      O => \p_180_out__134_carry__2_i_3_n_0\
    );
\p_180_out__134_carry__2_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFE8E800"
    )
        port map (
      I0 => \p_180_out__72_carry__0_n_4\,
      I1 => \p_180_out__34_carry__1_n_4\,
      I2 => \p_180_out__112_carry_n_7\,
      I3 => \p_180_out__0_carry__2_n_5\,
      I4 => \p_180_out__134_carry__1_i_12_n_0\,
      O => \p_180_out__134_carry__2_i_4_n_0\
    );
\p_180_out__134_carry__2_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66696999"
    )
        port map (
      I0 => \p_180_out__134_carry__2_i_1_n_0\,
      I1 => \p_180_out__134_carry__2_i_12_n_0\,
      I2 => \p_180_out__112_carry__0_n_7\,
      I3 => \p_180_out__34_carry__2_n_4\,
      I4 => \p_180_out__72_carry__1_n_4\,
      O => \p_180_out__134_carry__2_i_5_n_0\
    );
\p_180_out__134_carry__2_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"566AA995A995566A"
    )
        port map (
      I0 => \p_180_out__134_carry__2_i_2_n_0\,
      I1 => \p_180_out__72_carry__1_n_5\,
      I2 => \p_180_out__34_carry__2_n_5\,
      I3 => \p_180_out__112_carry_n_4\,
      I4 => \p_180_out__0_carry__3_n_2\,
      I5 => \p_180_out__134_carry__2_i_9_n_0\,
      O => \p_180_out__134_carry__2_i_6_n_0\
    );
\p_180_out__134_carry__2_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"566AA995A995566A"
    )
        port map (
      I0 => \p_180_out__134_carry__2_i_3_n_0\,
      I1 => \p_180_out__72_carry__1_n_6\,
      I2 => \p_180_out__34_carry__2_n_6\,
      I3 => \p_180_out__112_carry_n_5\,
      I4 => \p_180_out__0_carry__3_n_7\,
      I5 => \p_180_out__134_carry__2_i_10_n_0\,
      O => \p_180_out__134_carry__2_i_7_n_0\
    );
\p_180_out__134_carry__2_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"566AA995A995566A"
    )
        port map (
      I0 => \p_180_out__134_carry__2_i_4_n_0\,
      I1 => \p_180_out__72_carry__1_n_7\,
      I2 => \p_180_out__34_carry__2_n_7\,
      I3 => \p_180_out__112_carry_n_6\,
      I4 => \p_180_out__0_carry__2_n_4\,
      I5 => \p_180_out__134_carry__2_i_11_n_0\,
      O => \p_180_out__134_carry__2_i_8_n_0\
    );
\p_180_out__134_carry__2_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \p_180_out__72_carry__1_n_4\,
      I1 => \p_180_out__34_carry__2_n_4\,
      I2 => \p_180_out__112_carry__0_n_7\,
      O => \p_180_out__134_carry__2_i_9_n_0\
    );
\p_180_out__134_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_180_out__134_carry__2_n_0\,
      CO(3) => \p_180_out__134_carry__3_n_0\,
      CO(2) => \p_180_out__134_carry__3_n_1\,
      CO(1) => \p_180_out__134_carry__3_n_2\,
      CO(0) => \p_180_out__134_carry__3_n_3\,
      CYINIT => '0',
      DI(3) => \p_180_out__134_carry__3_i_1_n_0\,
      DI(2) => \p_180_out__134_carry__3_i_2_n_0\,
      DI(1) => \p_180_out__134_carry__3_i_3_n_0\,
      DI(0) => \p_180_out__134_carry__3_i_4_n_0\,
      O(3 downto 0) => p_180_out(23 downto 20),
      S(3) => \p_180_out__134_carry__3_i_5_n_0\,
      S(2) => \p_180_out__134_carry__3_i_6_n_0\,
      S(1) => \p_180_out__134_carry__3_i_7_n_0\,
      S(0) => \p_180_out__134_carry__3_i_8_n_0\
    );
\p_180_out__134_carry__3_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00E8E800E80000E8"
    )
        port map (
      I0 => \p_180_out__72_carry__2_n_5\,
      I1 => \p_180_out__34_carry__3_n_5\,
      I2 => \p_180_out__112_carry__0_n_4\,
      I3 => \p_180_out__72_carry__2_n_4\,
      I4 => \p_180_out__34_carry__3_n_0\,
      I5 => \p_180_out__112_carry__1_n_7\,
      O => \p_180_out__134_carry__3_i_1_n_0\
    );
\p_180_out__134_carry__3_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"69"
    )
        port map (
      I0 => \p_180_out__72_carry__2_n_5\,
      I1 => \p_180_out__112_carry__0_n_4\,
      I2 => \p_180_out__34_carry__3_n_5\,
      O => \p_180_out__134_carry__3_i_10_n_0\
    );
\p_180_out__134_carry__3_i_11\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"69"
    )
        port map (
      I0 => \p_180_out__72_carry__2_n_6\,
      I1 => \p_180_out__112_carry__0_n_5\,
      I2 => \p_180_out__34_carry__3_n_6\,
      O => \p_180_out__134_carry__3_i_11_n_0\
    );
\p_180_out__134_carry__3_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E80000E800E8E800"
    )
        port map (
      I0 => \p_180_out__72_carry__2_n_6\,
      I1 => \p_180_out__34_carry__3_n_6\,
      I2 => \p_180_out__112_carry__0_n_5\,
      I3 => \p_180_out__34_carry__3_n_5\,
      I4 => \p_180_out__112_carry__0_n_4\,
      I5 => \p_180_out__72_carry__2_n_5\,
      O => \p_180_out__134_carry__3_i_2_n_0\
    );
\p_180_out__134_carry__3_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E80000E800E8E800"
    )
        port map (
      I0 => \p_180_out__72_carry__2_n_7\,
      I1 => \p_180_out__34_carry__3_n_7\,
      I2 => \p_180_out__112_carry__0_n_6\,
      I3 => \p_180_out__34_carry__3_n_6\,
      I4 => \p_180_out__112_carry__0_n_5\,
      I5 => \p_180_out__72_carry__2_n_6\,
      O => \p_180_out__134_carry__3_i_3_n_0\
    );
\p_180_out__134_carry__3_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E80000E800E8E800"
    )
        port map (
      I0 => \p_180_out__72_carry__1_n_4\,
      I1 => \p_180_out__34_carry__2_n_4\,
      I2 => \p_180_out__112_carry__0_n_7\,
      I3 => \p_180_out__34_carry__3_n_7\,
      I4 => \p_180_out__112_carry__0_n_6\,
      I5 => \p_180_out__72_carry__2_n_7\,
      O => \p_180_out__134_carry__3_i_4_n_0\
    );
\p_180_out__134_carry__3_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6AA9955695566AA9"
    )
        port map (
      I0 => \p_180_out__134_carry__3_i_1_n_0\,
      I1 => \p_180_out__72_carry__2_n_4\,
      I2 => \p_180_out__34_carry__3_n_0\,
      I3 => \p_180_out__112_carry__1_n_7\,
      I4 => \p_180_out__112_carry__1_n_6\,
      I5 => \p_180_out__72_carry__3_n_7\,
      O => \p_180_out__134_carry__3_i_5_n_0\
    );
\p_180_out__134_carry__3_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"99969666"
    )
        port map (
      I0 => \p_180_out__134_carry__3_i_2_n_0\,
      I1 => \p_180_out__134_carry__3_i_9_n_0\,
      I2 => \p_180_out__112_carry__0_n_4\,
      I3 => \p_180_out__34_carry__3_n_5\,
      I4 => \p_180_out__72_carry__2_n_5\,
      O => \p_180_out__134_carry__3_i_6_n_0\
    );
\p_180_out__134_carry__3_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66696999"
    )
        port map (
      I0 => \p_180_out__134_carry__3_i_3_n_0\,
      I1 => \p_180_out__134_carry__3_i_10_n_0\,
      I2 => \p_180_out__112_carry__0_n_5\,
      I3 => \p_180_out__34_carry__3_n_6\,
      I4 => \p_180_out__72_carry__2_n_6\,
      O => \p_180_out__134_carry__3_i_7_n_0\
    );
\p_180_out__134_carry__3_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66696999"
    )
        port map (
      I0 => \p_180_out__134_carry__3_i_4_n_0\,
      I1 => \p_180_out__134_carry__3_i_11_n_0\,
      I2 => \p_180_out__112_carry__0_n_6\,
      I3 => \p_180_out__34_carry__3_n_7\,
      I4 => \p_180_out__72_carry__2_n_7\,
      O => \p_180_out__134_carry__3_i_8_n_0\
    );
\p_180_out__134_carry__3_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"69"
    )
        port map (
      I0 => \p_180_out__112_carry__1_n_7\,
      I1 => \p_180_out__34_carry__3_n_0\,
      I2 => \p_180_out__72_carry__2_n_4\,
      O => \p_180_out__134_carry__3_i_9_n_0\
    );
\p_180_out__134_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_180_out__134_carry__3_n_0\,
      CO(3 downto 2) => \NLW_p_180_out__134_carry__4_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \p_180_out__134_carry__4_n_2\,
      CO(0) => \p_180_out__134_carry__4_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => \p_180_out__134_carry__4_i_1_n_0\,
      DI(0) => \p_180_out__134_carry__4_i_2_n_0\,
      O(3) => \NLW_p_180_out__134_carry__4_O_UNCONNECTED\(3),
      O(2 downto 0) => p_180_out(26 downto 24),
      S(3) => '0',
      S(2) => \p_180_out__134_carry__4_i_3_n_0\,
      S(1) => \p_180_out__134_carry__4_i_4_n_0\,
      S(0) => \p_180_out__134_carry__4_i_5_n_0\
    );
\p_180_out__134_carry__4_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"60990090"
    )
        port map (
      I0 => \p_180_out__72_carry__3_n_6\,
      I1 => \p_180_out__112_carry__1_n_5\,
      I2 => \p_180_out__112_carry__1_n_6\,
      I3 => \p_180_out__34_carry__3_n_0\,
      I4 => \p_180_out__72_carry__3_n_7\,
      O => \p_180_out__134_carry__4_i_1_n_0\
    );
\p_180_out__134_carry__4_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"60990090"
    )
        port map (
      I0 => \p_180_out__72_carry__3_n_7\,
      I1 => \p_180_out__112_carry__1_n_6\,
      I2 => \p_180_out__112_carry__1_n_7\,
      I3 => \p_180_out__34_carry__3_n_0\,
      I4 => \p_180_out__72_carry__2_n_4\,
      O => \p_180_out__134_carry__4_i_2_n_0\
    );
\p_180_out__134_carry__4_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8007011F7FF8FEE0"
    )
        port map (
      I0 => \p_180_out__72_carry__3_n_6\,
      I1 => \p_180_out__112_carry__1_n_5\,
      I2 => \p_180_out__72_carry__3_n_5\,
      I3 => \p_180_out__112_carry__1_n_0\,
      I4 => \p_180_out__34_carry__3_n_0\,
      I5 => \p_180_out__72_carry__3_n_0\,
      O => \p_180_out__134_carry__4_i_3_n_0\
    );
\p_180_out__134_carry__4_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"95566AA96AA99556"
    )
        port map (
      I0 => \p_180_out__134_carry__4_i_1_n_0\,
      I1 => \p_180_out__72_carry__3_n_6\,
      I2 => \p_180_out__34_carry__3_n_0\,
      I3 => \p_180_out__112_carry__1_n_5\,
      I4 => \p_180_out__112_carry__1_n_0\,
      I5 => \p_180_out__72_carry__3_n_5\,
      O => \p_180_out__134_carry__4_i_4_n_0\
    );
\p_180_out__134_carry__4_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6AA9955695566AA9"
    )
        port map (
      I0 => \p_180_out__134_carry__4_i_2_n_0\,
      I1 => \p_180_out__72_carry__3_n_7\,
      I2 => \p_180_out__34_carry__3_n_0\,
      I3 => \p_180_out__112_carry__1_n_6\,
      I4 => \p_180_out__112_carry__1_n_5\,
      I5 => \p_180_out__72_carry__3_n_6\,
      O => \p_180_out__134_carry__4_i_5_n_0\
    );
\p_180_out__134_carry_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \p_180_out__0_carry__0_n_6\,
      I1 => \p_180_out__34_carry_n_4\,
      O => \p_180_out__134_carry_i_1_n_0\
    );
\p_180_out__134_carry_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \p_180_out__0_carry__0_n_7\,
      I1 => \p_180_out__34_carry_n_5\,
      O => \p_180_out__134_carry_i_2_n_0\
    );
\p_180_out__134_carry_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \p_180_out__0_carry_n_4\,
      I1 => \p_180_out__34_carry_n_6\,
      O => \p_180_out__134_carry_i_3_n_0\
    );
\p_180_out__134_carry_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \p_180_out__0_carry_n_5\,
      I1 => data_in(0),
      O => \p_180_out__134_carry_i_4_n_0\
    );
\p_180_out__134_carry_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \p_180_out__0_carry__0_n_5\,
      I1 => \p_180_out__34_carry__0_n_7\,
      I2 => data_in(0),
      I3 => \p_180_out__134_carry_i_1_n_0\,
      O => \p_180_out__134_carry_i_5_n_0\
    );
\p_180_out__134_carry_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9666"
    )
        port map (
      I0 => \p_180_out__0_carry__0_n_6\,
      I1 => \p_180_out__34_carry_n_4\,
      I2 => \p_180_out__34_carry_n_5\,
      I3 => \p_180_out__0_carry__0_n_7\,
      O => \p_180_out__134_carry_i_6_n_0\
    );
\p_180_out__134_carry_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => \p_180_out__34_carry_n_6\,
      I1 => \p_180_out__0_carry_n_4\,
      I2 => \p_180_out__34_carry_n_5\,
      I3 => \p_180_out__0_carry__0_n_7\,
      O => \p_180_out__134_carry_i_7_n_0\
    );
\p_180_out__134_carry_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => data_in(0),
      I1 => \p_180_out__0_carry_n_5\,
      I2 => \p_180_out__34_carry_n_6\,
      I3 => \p_180_out__0_carry_n_4\,
      O => \p_180_out__134_carry_i_8_n_0\
    );
\p_180_out__34_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_180_out__34_carry_n_0\,
      CO(2) => \p_180_out__34_carry_n_1\,
      CO(1) => \p_180_out__34_carry_n_2\,
      CO(0) => \p_180_out__34_carry_n_3\,
      CYINIT => '0',
      DI(3) => data_in(0),
      DI(2 downto 0) => B"001",
      O(3) => \p_180_out__34_carry_n_4\,
      O(2) => \p_180_out__34_carry_n_5\,
      O(1) => \p_180_out__34_carry_n_6\,
      O(0) => p_181_out(0),
      S(3) => \p_180_out__34_carry_i_1_n_0\,
      S(2) => \p_180_out__34_carry_i_2_n_0\,
      S(1) => \p_180_out__34_carry_i_3_n_0\,
      S(0) => data_in(0)
    );
\p_180_out__34_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_180_out__34_carry_n_0\,
      CO(3) => \p_180_out__34_carry__0_n_0\,
      CO(2) => \p_180_out__34_carry__0_n_1\,
      CO(1) => \p_180_out__34_carry__0_n_2\,
      CO(0) => \p_180_out__34_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data_in(4 downto 1),
      O(3) => \p_180_out__34_carry__0_n_4\,
      O(2) => \p_180_out__34_carry__0_n_5\,
      O(1) => \p_180_out__34_carry__0_n_6\,
      O(0) => \p_180_out__34_carry__0_n_7\,
      S(3) => \p_180_out__34_carry__0_i_1_n_0\,
      S(2) => \p_180_out__34_carry__0_i_2_n_0\,
      S(1) => \p_180_out__34_carry__0_i_3_n_0\,
      S(0) => \p_180_out__34_carry__0_i_4_n_0\
    );
\p_180_out__34_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(4),
      I1 => data_in(7),
      O => \p_180_out__34_carry__0_i_1_n_0\
    );
\p_180_out__34_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(3),
      I1 => data_in(6),
      O => \p_180_out__34_carry__0_i_2_n_0\
    );
\p_180_out__34_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(2),
      I1 => data_in(5),
      O => \p_180_out__34_carry__0_i_3_n_0\
    );
\p_180_out__34_carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(1),
      I1 => data_in(4),
      O => \p_180_out__34_carry__0_i_4_n_0\
    );
\p_180_out__34_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_180_out__34_carry__0_n_0\,
      CO(3) => \p_180_out__34_carry__1_n_0\,
      CO(2) => \p_180_out__34_carry__1_n_1\,
      CO(1) => \p_180_out__34_carry__1_n_2\,
      CO(0) => \p_180_out__34_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data_in(8 downto 5),
      O(3) => \p_180_out__34_carry__1_n_4\,
      O(2) => \p_180_out__34_carry__1_n_5\,
      O(1) => \p_180_out__34_carry__1_n_6\,
      O(0) => \p_180_out__34_carry__1_n_7\,
      S(3) => \p_180_out__34_carry__1_i_1_n_0\,
      S(2) => \p_180_out__34_carry__1_i_2_n_0\,
      S(1) => \p_180_out__34_carry__1_i_3_n_0\,
      S(0) => \p_180_out__34_carry__1_i_4_n_0\
    );
\p_180_out__34_carry__1_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(8),
      I1 => data_in(11),
      O => \p_180_out__34_carry__1_i_1_n_0\
    );
\p_180_out__34_carry__1_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(7),
      I1 => data_in(10),
      O => \p_180_out__34_carry__1_i_2_n_0\
    );
\p_180_out__34_carry__1_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(6),
      I1 => data_in(9),
      O => \p_180_out__34_carry__1_i_3_n_0\
    );
\p_180_out__34_carry__1_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(5),
      I1 => data_in(8),
      O => \p_180_out__34_carry__1_i_4_n_0\
    );
\p_180_out__34_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_180_out__34_carry__1_n_0\,
      CO(3) => \p_180_out__34_carry__2_n_0\,
      CO(2) => \p_180_out__34_carry__2_n_1\,
      CO(1) => \p_180_out__34_carry__2_n_2\,
      CO(0) => \p_180_out__34_carry__2_n_3\,
      CYINIT => '0',
      DI(3) => data_in(15),
      DI(2 downto 0) => data_in(11 downto 9),
      O(3) => \p_180_out__34_carry__2_n_4\,
      O(2) => \p_180_out__34_carry__2_n_5\,
      O(1) => \p_180_out__34_carry__2_n_6\,
      O(0) => \p_180_out__34_carry__2_n_7\,
      S(3) => \p_180_out__34_carry__2_i_1_n_0\,
      S(2) => \p_180_out__34_carry__2_i_2_n_0\,
      S(1) => \p_180_out__34_carry__2_i_3_n_0\,
      S(0) => \p_180_out__34_carry__2_i_4_n_0\
    );
\p_180_out__34_carry__2_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(15),
      I1 => data_in(12),
      O => \p_180_out__34_carry__2_i_1_n_0\
    );
\p_180_out__34_carry__2_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(11),
      I1 => data_in(14),
      O => \p_180_out__34_carry__2_i_2_n_0\
    );
\p_180_out__34_carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(10),
      I1 => data_in(13),
      O => \p_180_out__34_carry__2_i_3_n_0\
    );
\p_180_out__34_carry__2_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(9),
      I1 => data_in(12),
      O => \p_180_out__34_carry__2_i_4_n_0\
    );
\p_180_out__34_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_180_out__34_carry__2_n_0\,
      CO(3) => \p_180_out__34_carry__3_n_0\,
      CO(2) => \NLW_p_180_out__34_carry__3_CO_UNCONNECTED\(2),
      CO(1) => \p_180_out__34_carry__3_n_2\,
      CO(0) => \p_180_out__34_carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"01",
      DI(1 downto 0) => data_in(14 downto 13),
      O(3) => \NLW_p_180_out__34_carry__3_O_UNCONNECTED\(3),
      O(2) => \p_180_out__34_carry__3_n_5\,
      O(1) => \p_180_out__34_carry__3_n_6\,
      O(0) => \p_180_out__34_carry__3_n_7\,
      S(3) => '1',
      S(2) => data_in(15),
      S(1) => \p_180_out__34_carry__3_i_1_n_0\,
      S(0) => \p_180_out__34_carry__3_i_2_n_0\
    );
\p_180_out__34_carry__3_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(14),
      O => \p_180_out__34_carry__3_i_1_n_0\
    );
\p_180_out__34_carry__3_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(13),
      O => \p_180_out__34_carry__3_i_2_n_0\
    );
\p_180_out__34_carry_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(0),
      I1 => data_in(3),
      O => \p_180_out__34_carry_i_1_n_0\
    );
\p_180_out__34_carry_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(2),
      O => \p_180_out__34_carry_i_2_n_0\
    );
\p_180_out__34_carry_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(1),
      O => \p_180_out__34_carry_i_3_n_0\
    );
\p_180_out__72_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_180_out__72_carry_n_0\,
      CO(2) => \p_180_out__72_carry_n_1\,
      CO(1) => \p_180_out__72_carry_n_2\,
      CO(0) => \p_180_out__72_carry_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => data_in(1 downto 0),
      DI(1 downto 0) => B"01",
      O(3) => \p_180_out__72_carry_n_4\,
      O(2) => \p_180_out__72_carry_n_5\,
      O(1) => \p_180_out__72_carry_n_6\,
      O(0) => \NLW_p_180_out__72_carry_O_UNCONNECTED\(0),
      S(3) => \p_180_out__72_carry_i_1_n_0\,
      S(2) => \p_180_out__72_carry_i_2_n_0\,
      S(1) => \p_180_out__72_carry_i_3_n_0\,
      S(0) => data_in(0)
    );
\p_180_out__72_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_180_out__72_carry_n_0\,
      CO(3) => \p_180_out__72_carry__0_n_0\,
      CO(2) => \p_180_out__72_carry__0_n_1\,
      CO(1) => \p_180_out__72_carry__0_n_2\,
      CO(0) => \p_180_out__72_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data_in(5 downto 2),
      O(3) => \p_180_out__72_carry__0_n_4\,
      O(2) => \p_180_out__72_carry__0_n_5\,
      O(1) => \p_180_out__72_carry__0_n_6\,
      O(0) => \p_180_out__72_carry__0_n_7\,
      S(3) => \p_180_out__72_carry__0_i_1_n_0\,
      S(2) => \p_180_out__72_carry__0_i_2_n_0\,
      S(1) => \p_180_out__72_carry__0_i_3_n_0\,
      S(0) => \p_180_out__72_carry__0_i_4_n_0\
    );
\p_180_out__72_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(5),
      I1 => data_in(7),
      O => \p_180_out__72_carry__0_i_1_n_0\
    );
\p_180_out__72_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(4),
      I1 => data_in(6),
      O => \p_180_out__72_carry__0_i_2_n_0\
    );
\p_180_out__72_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(3),
      I1 => data_in(5),
      O => \p_180_out__72_carry__0_i_3_n_0\
    );
\p_180_out__72_carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(2),
      I1 => data_in(4),
      O => \p_180_out__72_carry__0_i_4_n_0\
    );
\p_180_out__72_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_180_out__72_carry__0_n_0\,
      CO(3) => \p_180_out__72_carry__1_n_0\,
      CO(2) => \p_180_out__72_carry__1_n_1\,
      CO(1) => \p_180_out__72_carry__1_n_2\,
      CO(0) => \p_180_out__72_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data_in(9 downto 6),
      O(3) => \p_180_out__72_carry__1_n_4\,
      O(2) => \p_180_out__72_carry__1_n_5\,
      O(1) => \p_180_out__72_carry__1_n_6\,
      O(0) => \p_180_out__72_carry__1_n_7\,
      S(3) => \p_180_out__72_carry__1_i_1_n_0\,
      S(2) => \p_180_out__72_carry__1_i_2_n_0\,
      S(1) => \p_180_out__72_carry__1_i_3_n_0\,
      S(0) => \p_180_out__72_carry__1_i_4_n_0\
    );
\p_180_out__72_carry__1_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(9),
      I1 => data_in(11),
      O => \p_180_out__72_carry__1_i_1_n_0\
    );
\p_180_out__72_carry__1_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(8),
      I1 => data_in(10),
      O => \p_180_out__72_carry__1_i_2_n_0\
    );
\p_180_out__72_carry__1_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(7),
      I1 => data_in(9),
      O => \p_180_out__72_carry__1_i_3_n_0\
    );
\p_180_out__72_carry__1_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(6),
      I1 => data_in(8),
      O => \p_180_out__72_carry__1_i_4_n_0\
    );
\p_180_out__72_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_180_out__72_carry__1_n_0\,
      CO(3) => \p_180_out__72_carry__2_n_0\,
      CO(2) => \p_180_out__72_carry__2_n_1\,
      CO(1) => \p_180_out__72_carry__2_n_2\,
      CO(0) => \p_180_out__72_carry__2_n_3\,
      CYINIT => '0',
      DI(3) => \p_180_out__72_carry__2_i_1_n_0\,
      DI(2) => data_in(14),
      DI(1 downto 0) => data_in(11 downto 10),
      O(3) => \p_180_out__72_carry__2_n_4\,
      O(2) => \p_180_out__72_carry__2_n_5\,
      O(1) => \p_180_out__72_carry__2_n_6\,
      O(0) => \p_180_out__72_carry__2_n_7\,
      S(3) => \p_180_out__72_carry__2_i_2_n_0\,
      S(2) => \p_180_out__72_carry__2_i_3_n_0\,
      S(1) => \p_180_out__72_carry__2_i_4_n_0\,
      S(0) => \p_180_out__72_carry__2_i_5_n_0\
    );
\p_180_out__72_carry__2_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(14),
      O => \p_180_out__72_carry__2_i_1_n_0\
    );
\p_180_out__72_carry__2_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"69"
    )
        port map (
      I0 => data_in(14),
      I1 => data_in(15),
      I2 => data_in(13),
      O => \p_180_out__72_carry__2_i_2_n_0\
    );
\p_180_out__72_carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(14),
      I1 => data_in(12),
      O => \p_180_out__72_carry__2_i_3_n_0\
    );
\p_180_out__72_carry__2_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(11),
      I1 => data_in(13),
      O => \p_180_out__72_carry__2_i_4_n_0\
    );
\p_180_out__72_carry__2_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(10),
      I1 => data_in(12),
      O => \p_180_out__72_carry__2_i_5_n_0\
    );
\p_180_out__72_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_180_out__72_carry__2_n_0\,
      CO(3) => \p_180_out__72_carry__3_n_0\,
      CO(2) => \NLW_p_180_out__72_carry__3_CO_UNCONNECTED\(2),
      CO(1) => \p_180_out__72_carry__3_n_2\,
      CO(0) => \p_180_out__72_carry__3_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => \p_180_out__72_carry__3_i_1_n_0\,
      DI(1) => data_in(14),
      DI(0) => \p_180_out__72_carry__3_i_2_n_0\,
      O(3) => \NLW_p_180_out__72_carry__3_O_UNCONNECTED\(3),
      O(2) => \p_180_out__72_carry__3_n_5\,
      O(1) => \p_180_out__72_carry__3_n_6\,
      O(0) => \p_180_out__72_carry__3_n_7\,
      S(3) => '1',
      S(2) => data_in(15),
      S(1) => \p_180_out__72_carry__3_i_3_n_0\,
      S(0) => \p_180_out__72_carry__3_i_4_n_0\
    );
\p_180_out__72_carry__3_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(15),
      O => \p_180_out__72_carry__3_i_1_n_0\
    );
\p_180_out__72_carry__3_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => data_in(13),
      I1 => data_in(15),
      O => \p_180_out__72_carry__3_i_2_n_0\
    );
\p_180_out__72_carry__3_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(14),
      I1 => data_in(15),
      O => \p_180_out__72_carry__3_i_3_n_0\
    );
\p_180_out__72_carry__3_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"87"
    )
        port map (
      I0 => data_in(15),
      I1 => data_in(13),
      I2 => data_in(14),
      O => \p_180_out__72_carry__3_i_4_n_0\
    );
\p_180_out__72_carry_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(1),
      I1 => data_in(3),
      O => \p_180_out__72_carry_i_1_n_0\
    );
\p_180_out__72_carry_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(0),
      I1 => data_in(2),
      O => \p_180_out__72_carry_i_2_n_0\
    );
\p_180_out__72_carry_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(1),
      O => \p_180_out__72_carry_i_3_n_0\
    );
\p_181_out__0_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_181_out__0_carry_n_0\,
      CO(2) => \p_181_out__0_carry_n_1\,
      CO(1) => \p_181_out__0_carry_n_2\,
      CO(0) => \p_181_out__0_carry_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => data_in(4 downto 2),
      DI(0) => '0',
      O(3) => \p_181_out__0_carry_n_4\,
      O(2) => \p_181_out__0_carry_n_5\,
      O(1) => \p_181_out__0_carry_n_6\,
      O(0) => \NLW_p_181_out__0_carry_O_UNCONNECTED\(0),
      S(3) => \p_181_out__0_carry_i_1_n_0\,
      S(2) => \p_181_out__0_carry_i_2_n_0\,
      S(1) => \p_181_out__0_carry_i_3_n_0\,
      S(0) => data_in(1)
    );
\p_181_out__0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_181_out__0_carry_n_0\,
      CO(3) => \p_181_out__0_carry__0_n_0\,
      CO(2) => \p_181_out__0_carry__0_n_1\,
      CO(1) => \p_181_out__0_carry__0_n_2\,
      CO(0) => \p_181_out__0_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data_in(8 downto 5),
      O(3) => \p_181_out__0_carry__0_n_4\,
      O(2) => \p_181_out__0_carry__0_n_5\,
      O(1) => \p_181_out__0_carry__0_n_6\,
      O(0) => \p_181_out__0_carry__0_n_7\,
      S(3) => \p_181_out__0_carry__0_i_1_n_0\,
      S(2) => \p_181_out__0_carry__0_i_2_n_0\,
      S(1) => \p_181_out__0_carry__0_i_3_n_0\,
      S(0) => \p_181_out__0_carry__0_i_4_n_0\
    );
\p_181_out__0_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(8),
      I1 => data_in(6),
      O => \p_181_out__0_carry__0_i_1_n_0\
    );
\p_181_out__0_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(7),
      I1 => data_in(5),
      O => \p_181_out__0_carry__0_i_2_n_0\
    );
\p_181_out__0_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(6),
      I1 => data_in(4),
      O => \p_181_out__0_carry__0_i_3_n_0\
    );
\p_181_out__0_carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(5),
      I1 => data_in(3),
      O => \p_181_out__0_carry__0_i_4_n_0\
    );
\p_181_out__0_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_181_out__0_carry__0_n_0\,
      CO(3) => \p_181_out__0_carry__1_n_0\,
      CO(2) => \p_181_out__0_carry__1_n_1\,
      CO(1) => \p_181_out__0_carry__1_n_2\,
      CO(0) => \p_181_out__0_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data_in(12 downto 9),
      O(3) => \p_181_out__0_carry__1_n_4\,
      O(2) => \p_181_out__0_carry__1_n_5\,
      O(1) => \p_181_out__0_carry__1_n_6\,
      O(0) => \p_181_out__0_carry__1_n_7\,
      S(3) => \p_181_out__0_carry__1_i_1_n_0\,
      S(2) => \p_181_out__0_carry__1_i_2_n_0\,
      S(1) => \p_181_out__0_carry__1_i_3_n_0\,
      S(0) => \p_181_out__0_carry__1_i_4_n_0\
    );
\p_181_out__0_carry__1_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(12),
      I1 => data_in(10),
      O => \p_181_out__0_carry__1_i_1_n_0\
    );
\p_181_out__0_carry__1_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(11),
      I1 => data_in(9),
      O => \p_181_out__0_carry__1_i_2_n_0\
    );
\p_181_out__0_carry__1_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(10),
      I1 => data_in(8),
      O => \p_181_out__0_carry__1_i_3_n_0\
    );
\p_181_out__0_carry__1_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(9),
      I1 => data_in(7),
      O => \p_181_out__0_carry__1_i_4_n_0\
    );
\p_181_out__0_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_181_out__0_carry__1_n_0\,
      CO(3) => \p_181_out__0_carry__2_n_0\,
      CO(2) => \p_181_out__0_carry__2_n_1\,
      CO(1) => \p_181_out__0_carry__2_n_2\,
      CO(0) => \p_181_out__0_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => data_in(14 downto 13),
      DI(1 downto 0) => data_in(14 downto 13),
      O(3) => \p_181_out__0_carry__2_n_4\,
      O(2) => \p_181_out__0_carry__2_n_5\,
      O(1) => \p_181_out__0_carry__2_n_6\,
      O(0) => \p_181_out__0_carry__2_n_7\,
      S(3) => \p_181_out__0_carry__2_i_1_n_0\,
      S(2) => \p_181_out__0_carry__2_i_2_n_0\,
      S(1) => \p_181_out__0_carry__2_i_3_n_0\,
      S(0) => \p_181_out__0_carry__2_i_4_n_0\
    );
\p_181_out__0_carry__2_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(14),
      O => \p_181_out__0_carry__2_i_1_n_0\
    );
\p_181_out__0_carry__2_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(15),
      I1 => data_in(13),
      O => \p_181_out__0_carry__2_i_2_n_0\
    );
\p_181_out__0_carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(14),
      I1 => data_in(12),
      O => \p_181_out__0_carry__2_i_3_n_0\
    );
\p_181_out__0_carry__2_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(13),
      I1 => data_in(11),
      O => \p_181_out__0_carry__2_i_4_n_0\
    );
\p_181_out__0_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_181_out__0_carry__2_n_0\,
      CO(3 downto 2) => \NLW_p_181_out__0_carry__3_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \p_181_out__0_carry__3_n_2\,
      CO(0) => \NLW_p_181_out__0_carry__3_CO_UNCONNECTED\(0),
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 1) => \NLW_p_181_out__0_carry__3_O_UNCONNECTED\(3 downto 1),
      O(0) => \p_181_out__0_carry__3_n_7\,
      S(3 downto 1) => B"001",
      S(0) => \p_181_out__0_carry__3_i_1_n_0\
    );
\p_181_out__0_carry__3_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(15),
      O => \p_181_out__0_carry__3_i_1_n_0\
    );
\p_181_out__0_carry_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(4),
      I1 => data_in(2),
      O => \p_181_out__0_carry_i_1_n_0\
    );
\p_181_out__0_carry_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(3),
      I1 => data_in(1),
      O => \p_181_out__0_carry_i_2_n_0\
    );
\p_181_out__0_carry_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(2),
      I1 => data_in(0),
      O => \p_181_out__0_carry_i_3_n_0\
    );
\p_181_out__115_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_181_out__115_carry_n_0\,
      CO(2) => \p_181_out__115_carry_n_1\,
      CO(1) => \p_181_out__115_carry_n_2\,
      CO(0) => \p_181_out__115_carry_n_3\,
      CYINIT => '0',
      DI(3) => \p_181_out__115_carry_i_1_n_0\,
      DI(2) => \p_181_out__115_carry_i_2_n_0\,
      DI(1) => \p_181_out__115_carry_i_3_n_0\,
      DI(0) => \p_181_out__115_carry_i_4_n_0\,
      O(3 downto 0) => p_181_out(7 downto 4),
      S(3) => \p_181_out__115_carry_i_5_n_0\,
      S(2) => \p_181_out__115_carry_i_6_n_0\,
      S(1) => \p_181_out__115_carry_i_7_n_0\,
      S(0) => \p_181_out__115_carry_i_8_n_0\
    );
\p_181_out__115_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_181_out__115_carry_n_0\,
      CO(3) => \p_181_out__115_carry__0_n_0\,
      CO(2) => \p_181_out__115_carry__0_n_1\,
      CO(1) => \p_181_out__115_carry__0_n_2\,
      CO(0) => \p_181_out__115_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \p_181_out__115_carry__0_i_1_n_0\,
      DI(2) => \p_181_out__115_carry__0_i_2_n_0\,
      DI(1) => \p_181_out__115_carry__0_i_3_n_0\,
      DI(0) => \p_181_out__115_carry__0_i_4_n_0\,
      O(3 downto 0) => p_181_out(11 downto 8),
      S(3) => \p_181_out__115_carry__0_i_5_n_0\,
      S(2) => \p_181_out__115_carry__0_i_6_n_0\,
      S(1) => \p_181_out__115_carry__0_i_7_n_0\,
      S(0) => \p_181_out__115_carry__0_i_8_n_0\
    );
\p_181_out__115_carry__0_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \p_181_out__74_carry_n_6\,
      I1 => \p_181_out__0_carry__0_n_5\,
      I2 => \p_181_out__34_carry__0_n_7\,
      O => \p_181_out__115_carry__0_i_1_n_0\
    );
\p_181_out__115_carry__0_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \p_181_out__74_carry_n_7\,
      I1 => \p_181_out__0_carry__0_n_6\,
      I2 => \p_181_out__34_carry_n_4\,
      O => \p_181_out__115_carry__0_i_2_n_0\
    );
\p_181_out__115_carry__0_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => data_in(8),
      I1 => \p_181_out__0_carry__0_n_7\,
      I2 => \p_181_out__34_carry_n_5\,
      O => \p_181_out__115_carry__0_i_3_n_0\
    );
\p_181_out__115_carry__0_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => data_in(7),
      I1 => \p_181_out__0_carry_n_4\,
      I2 => \p_181_out__34_carry_n_6\,
      O => \p_181_out__115_carry__0_i_4_n_0\
    );
\p_181_out__115_carry__0_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \p_181_out__74_carry_n_5\,
      I1 => \p_181_out__0_carry__0_n_4\,
      I2 => \p_181_out__34_carry__0_n_6\,
      I3 => \p_181_out__115_carry__0_i_1_n_0\,
      O => \p_181_out__115_carry__0_i_5_n_0\
    );
\p_181_out__115_carry__0_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \p_181_out__74_carry_n_6\,
      I1 => \p_181_out__0_carry__0_n_5\,
      I2 => \p_181_out__34_carry__0_n_7\,
      I3 => \p_181_out__115_carry__0_i_2_n_0\,
      O => \p_181_out__115_carry__0_i_6_n_0\
    );
\p_181_out__115_carry__0_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \p_181_out__74_carry_n_7\,
      I1 => \p_181_out__0_carry__0_n_6\,
      I2 => \p_181_out__34_carry_n_4\,
      I3 => \p_181_out__115_carry__0_i_3_n_0\,
      O => \p_181_out__115_carry__0_i_7_n_0\
    );
\p_181_out__115_carry__0_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => data_in(8),
      I1 => \p_181_out__0_carry__0_n_7\,
      I2 => \p_181_out__34_carry_n_5\,
      I3 => \p_181_out__115_carry__0_i_4_n_0\,
      O => \p_181_out__115_carry__0_i_8_n_0\
    );
\p_181_out__115_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_181_out__115_carry__0_n_0\,
      CO(3) => \p_181_out__115_carry__1_n_0\,
      CO(2) => \p_181_out__115_carry__1_n_1\,
      CO(1) => \p_181_out__115_carry__1_n_2\,
      CO(0) => \p_181_out__115_carry__1_n_3\,
      CYINIT => '0',
      DI(3) => \p_181_out__115_carry__1_i_1_n_0\,
      DI(2) => \p_181_out__115_carry__1_i_2_n_0\,
      DI(1) => \p_181_out__115_carry__1_i_3_n_0\,
      DI(0) => \p_181_out__115_carry__1_i_4_n_0\,
      O(3 downto 0) => p_181_out(15 downto 12),
      S(3) => \p_181_out__115_carry__1_i_5_n_0\,
      S(2) => \p_181_out__115_carry__1_i_6_n_0\,
      S(1) => \p_181_out__115_carry__1_i_7_n_0\,
      S(0) => \p_181_out__115_carry__1_i_8_n_0\
    );
\p_181_out__115_carry__1_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \p_181_out__74_carry__0_n_6\,
      I1 => \p_181_out__0_carry__1_n_5\,
      I2 => \p_181_out__34_carry__1_n_7\,
      O => \p_181_out__115_carry__1_i_1_n_0\
    );
\p_181_out__115_carry__1_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \p_181_out__74_carry__0_n_7\,
      I1 => \p_181_out__0_carry__1_n_6\,
      I2 => \p_181_out__34_carry__0_n_4\,
      O => \p_181_out__115_carry__1_i_2_n_0\
    );
\p_181_out__115_carry__1_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \p_181_out__74_carry_n_4\,
      I1 => \p_181_out__0_carry__1_n_7\,
      I2 => \p_181_out__34_carry__0_n_5\,
      O => \p_181_out__115_carry__1_i_3_n_0\
    );
\p_181_out__115_carry__1_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \p_181_out__74_carry_n_5\,
      I1 => \p_181_out__0_carry__0_n_4\,
      I2 => \p_181_out__34_carry__0_n_6\,
      O => \p_181_out__115_carry__1_i_4_n_0\
    );
\p_181_out__115_carry__1_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \p_181_out__74_carry__0_n_5\,
      I1 => \p_181_out__0_carry__1_n_4\,
      I2 => \p_181_out__34_carry__1_n_6\,
      I3 => \p_181_out__115_carry__1_i_1_n_0\,
      O => \p_181_out__115_carry__1_i_5_n_0\
    );
\p_181_out__115_carry__1_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \p_181_out__74_carry__0_n_6\,
      I1 => \p_181_out__0_carry__1_n_5\,
      I2 => \p_181_out__34_carry__1_n_7\,
      I3 => \p_181_out__115_carry__1_i_2_n_0\,
      O => \p_181_out__115_carry__1_i_6_n_0\
    );
\p_181_out__115_carry__1_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \p_181_out__74_carry__0_n_7\,
      I1 => \p_181_out__0_carry__1_n_6\,
      I2 => \p_181_out__34_carry__0_n_4\,
      I3 => \p_181_out__115_carry__1_i_3_n_0\,
      O => \p_181_out__115_carry__1_i_7_n_0\
    );
\p_181_out__115_carry__1_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \p_181_out__74_carry_n_4\,
      I1 => \p_181_out__0_carry__1_n_7\,
      I2 => \p_181_out__34_carry__0_n_5\,
      I3 => \p_181_out__115_carry__1_i_4_n_0\,
      O => \p_181_out__115_carry__1_i_8_n_0\
    );
\p_181_out__115_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_181_out__115_carry__1_n_0\,
      CO(3) => \p_181_out__115_carry__2_n_0\,
      CO(2) => \p_181_out__115_carry__2_n_1\,
      CO(1) => \p_181_out__115_carry__2_n_2\,
      CO(0) => \p_181_out__115_carry__2_n_3\,
      CYINIT => '0',
      DI(3) => \p_181_out__115_carry__2_i_1_n_0\,
      DI(2) => \p_181_out__115_carry__2_i_2_n_0\,
      DI(1) => \p_181_out__115_carry__2_i_3_n_0\,
      DI(0) => \p_181_out__115_carry__2_i_4_n_0\,
      O(3 downto 0) => p_181_out(19 downto 16),
      S(3) => \p_181_out__115_carry__2_i_5_n_0\,
      S(2) => \p_181_out__115_carry__2_i_6_n_0\,
      S(1) => \p_181_out__115_carry__2_i_7_n_0\,
      S(0) => \p_181_out__115_carry__2_i_8_n_0\
    );
\p_181_out__115_carry__2_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \p_181_out__74_carry__1_n_6\,
      I1 => \p_181_out__0_carry__2_n_5\,
      I2 => \p_181_out__34_carry__2_n_7\,
      O => \p_181_out__115_carry__2_i_1_n_0\
    );
\p_181_out__115_carry__2_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \p_181_out__74_carry__1_n_7\,
      I1 => \p_181_out__0_carry__2_n_6\,
      I2 => \p_181_out__34_carry__1_n_4\,
      O => \p_181_out__115_carry__2_i_2_n_0\
    );
\p_181_out__115_carry__2_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \p_181_out__74_carry__0_n_4\,
      I1 => \p_181_out__0_carry__2_n_7\,
      I2 => \p_181_out__34_carry__1_n_5\,
      O => \p_181_out__115_carry__2_i_3_n_0\
    );
\p_181_out__115_carry__2_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \p_181_out__74_carry__0_n_5\,
      I1 => \p_181_out__0_carry__1_n_4\,
      I2 => \p_181_out__34_carry__1_n_6\,
      O => \p_181_out__115_carry__2_i_4_n_0\
    );
\p_181_out__115_carry__2_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \p_181_out__74_carry__1_n_5\,
      I1 => \p_181_out__0_carry__2_n_4\,
      I2 => \p_181_out__34_carry__2_n_6\,
      I3 => \p_181_out__115_carry__2_i_1_n_0\,
      O => \p_181_out__115_carry__2_i_5_n_0\
    );
\p_181_out__115_carry__2_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \p_181_out__74_carry__1_n_6\,
      I1 => \p_181_out__0_carry__2_n_5\,
      I2 => \p_181_out__34_carry__2_n_7\,
      I3 => \p_181_out__115_carry__2_i_2_n_0\,
      O => \p_181_out__115_carry__2_i_6_n_0\
    );
\p_181_out__115_carry__2_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \p_181_out__74_carry__1_n_7\,
      I1 => \p_181_out__0_carry__2_n_6\,
      I2 => \p_181_out__34_carry__1_n_4\,
      I3 => \p_181_out__115_carry__2_i_3_n_0\,
      O => \p_181_out__115_carry__2_i_7_n_0\
    );
\p_181_out__115_carry__2_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \p_181_out__74_carry__0_n_4\,
      I1 => \p_181_out__0_carry__2_n_7\,
      I2 => \p_181_out__34_carry__1_n_5\,
      I3 => \p_181_out__115_carry__2_i_4_n_0\,
      O => \p_181_out__115_carry__2_i_8_n_0\
    );
\p_181_out__115_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_181_out__115_carry__2_n_0\,
      CO(3) => \p_181_out__115_carry__3_n_0\,
      CO(2) => \p_181_out__115_carry__3_n_1\,
      CO(1) => \p_181_out__115_carry__3_n_2\,
      CO(0) => \p_181_out__115_carry__3_n_3\,
      CYINIT => '0',
      DI(3) => \p_181_out__115_carry__3_i_1_n_0\,
      DI(2) => \p_181_out__115_carry__3_i_2_n_0\,
      DI(1) => \p_181_out__115_carry__3_i_3_n_0\,
      DI(0) => \p_181_out__115_carry__3_i_4_n_0\,
      O(3 downto 0) => p_181_out(23 downto 20),
      S(3) => \p_181_out__115_carry__3_i_5_n_0\,
      S(2) => \p_181_out__115_carry__3_i_6_n_0\,
      S(1) => \p_181_out__115_carry__3_i_7_n_0\,
      S(0) => \p_181_out__115_carry__3_i_8_n_0\
    );
\p_181_out__115_carry__3_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \p_181_out__74_carry__2_n_6\,
      I1 => \p_181_out__34_carry__3_n_7\,
      O => \p_181_out__115_carry__3_i_1_n_0\
    );
\p_181_out__115_carry__3_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \p_181_out__74_carry__2_n_7\,
      I1 => \p_181_out__0_carry__3_n_2\,
      I2 => \p_181_out__34_carry__2_n_4\,
      O => \p_181_out__115_carry__3_i_2_n_0\
    );
\p_181_out__115_carry__3_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \p_181_out__74_carry__1_n_4\,
      I1 => \p_181_out__0_carry__3_n_7\,
      I2 => \p_181_out__34_carry__2_n_5\,
      O => \p_181_out__115_carry__3_i_3_n_0\
    );
\p_181_out__115_carry__3_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \p_181_out__74_carry__1_n_5\,
      I1 => \p_181_out__0_carry__2_n_4\,
      I2 => \p_181_out__34_carry__2_n_6\,
      O => \p_181_out__115_carry__3_i_4_n_0\
    );
\p_181_out__115_carry__3_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => \p_181_out__34_carry__3_n_7\,
      I1 => \p_181_out__74_carry__2_n_6\,
      I2 => \p_181_out__34_carry__3_n_6\,
      I3 => \p_181_out__74_carry__2_n_5\,
      O => \p_181_out__115_carry__3_i_5_n_0\
    );
\p_181_out__115_carry__3_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"E81717E8"
    )
        port map (
      I0 => \p_181_out__34_carry__2_n_4\,
      I1 => \p_181_out__0_carry__3_n_2\,
      I2 => \p_181_out__74_carry__2_n_7\,
      I3 => \p_181_out__34_carry__3_n_7\,
      I4 => \p_181_out__74_carry__2_n_6\,
      O => \p_181_out__115_carry__3_i_6_n_0\
    );
\p_181_out__115_carry__3_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \p_181_out__115_carry__3_i_3_n_0\,
      I1 => \p_181_out__74_carry__2_n_7\,
      I2 => \p_181_out__0_carry__3_n_2\,
      I3 => \p_181_out__34_carry__2_n_4\,
      O => \p_181_out__115_carry__3_i_7_n_0\
    );
\p_181_out__115_carry__3_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \p_181_out__74_carry__1_n_4\,
      I1 => \p_181_out__0_carry__3_n_7\,
      I2 => \p_181_out__34_carry__2_n_5\,
      I3 => \p_181_out__115_carry__3_i_4_n_0\,
      O => \p_181_out__115_carry__3_i_8_n_0\
    );
\p_181_out__115_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_181_out__115_carry__3_n_0\,
      CO(3 downto 1) => \NLW_p_181_out__115_carry__4_CO_UNCONNECTED\(3 downto 1),
      CO(0) => \p_181_out__115_carry__4_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => \p_181_out__115_carry__4_i_1_n_0\,
      O(3 downto 2) => \NLW_p_181_out__115_carry__4_O_UNCONNECTED\(3 downto 2),
      O(1 downto 0) => p_181_out(25 downto 24),
      S(3 downto 2) => B"00",
      S(1) => \p_181_out__115_carry__4_i_2_n_0\,
      S(0) => \p_181_out__115_carry__4_i_3_n_0\
    );
\p_181_out__115_carry__4_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \p_181_out__74_carry__2_n_5\,
      I1 => \p_181_out__34_carry__3_n_6\,
      O => \p_181_out__115_carry__4_i_1_n_0\
    );
\p_181_out__115_carry__4_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"95"
    )
        port map (
      I0 => \p_181_out__115_carry__4_i_4_n_3\,
      I1 => \p_181_out__34_carry__3_n_1\,
      I2 => \p_181_out__74_carry__2_n_4\,
      O => \p_181_out__115_carry__4_i_2_n_0\
    );
\p_181_out__115_carry__4_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => \p_181_out__34_carry__3_n_6\,
      I1 => \p_181_out__74_carry__2_n_5\,
      I2 => \p_181_out__34_carry__3_n_1\,
      I3 => \p_181_out__74_carry__2_n_4\,
      O => \p_181_out__115_carry__4_i_3_n_0\
    );
\p_181_out__115_carry__4_i_4\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_181_out__74_carry__2_n_0\,
      CO(3 downto 1) => \NLW_p_181_out__115_carry__4_i_4_CO_UNCONNECTED\(3 downto 1),
      CO(0) => \p_181_out__115_carry__4_i_4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_p_181_out__115_carry__4_i_4_O_UNCONNECTED\(3 downto 0),
      S(3 downto 0) => B"0001"
    );
\p_181_out__115_carry_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => data_in(6),
      I1 => \p_181_out__0_carry_n_5\,
      I2 => data_in(0),
      O => \p_181_out__115_carry_i_1_n_0\
    );
\p_181_out__115_carry_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => data_in(5),
      I1 => \p_181_out__0_carry_n_6\,
      O => \p_181_out__115_carry_i_2_n_0\
    );
\p_181_out__115_carry_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => data_in(4),
      I1 => data_in(1),
      O => \p_181_out__115_carry_i_3_n_0\
    );
\p_181_out__115_carry_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => data_in(3),
      I1 => data_in(0),
      O => \p_181_out__115_carry_i_4_n_0\
    );
\p_181_out__115_carry_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => data_in(7),
      I1 => \p_181_out__0_carry_n_4\,
      I2 => \p_181_out__34_carry_n_6\,
      I3 => \p_181_out__115_carry_i_1_n_0\,
      O => \p_181_out__115_carry_i_5_n_0\
    );
\p_181_out__115_carry_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => data_in(6),
      I1 => \p_181_out__0_carry_n_5\,
      I2 => data_in(0),
      I3 => \p_181_out__115_carry_i_2_n_0\,
      O => \p_181_out__115_carry_i_6_n_0\
    );
\p_181_out__115_carry_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9666"
    )
        port map (
      I0 => data_in(5),
      I1 => \p_181_out__0_carry_n_6\,
      I2 => data_in(1),
      I3 => data_in(4),
      O => \p_181_out__115_carry_i_7_n_0\
    );
\p_181_out__115_carry_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => data_in(0),
      I1 => data_in(3),
      I2 => data_in(1),
      I3 => data_in(4),
      O => \p_181_out__115_carry_i_8_n_0\
    );
\p_181_out__34_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_181_out__34_carry_n_0\,
      CO(2) => \p_181_out__34_carry_n_1\,
      CO(1) => \p_181_out__34_carry_n_2\,
      CO(0) => \p_181_out__34_carry_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => data_in(1 downto 0),
      DI(1 downto 0) => B"01",
      O(3) => \p_181_out__34_carry_n_4\,
      O(2) => \p_181_out__34_carry_n_5\,
      O(1) => \p_181_out__34_carry_n_6\,
      O(0) => \NLW_p_181_out__34_carry_O_UNCONNECTED\(0),
      S(3) => \p_181_out__34_carry_i_1_n_0\,
      S(2) => \p_181_out__34_carry_i_2_n_0\,
      S(1) => \p_181_out__34_carry_i_3_n_0\,
      S(0) => data_in(0)
    );
\p_181_out__34_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_181_out__34_carry_n_0\,
      CO(3) => \p_181_out__34_carry__0_n_0\,
      CO(2) => \p_181_out__34_carry__0_n_1\,
      CO(1) => \p_181_out__34_carry__0_n_2\,
      CO(0) => \p_181_out__34_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data_in(5 downto 2),
      O(3) => \p_181_out__34_carry__0_n_4\,
      O(2) => \p_181_out__34_carry__0_n_5\,
      O(1) => \p_181_out__34_carry__0_n_6\,
      O(0) => \p_181_out__34_carry__0_n_7\,
      S(3) => \p_181_out__34_carry__0_i_1_n_0\,
      S(2) => \p_181_out__34_carry__0_i_2_n_0\,
      S(1) => \p_181_out__34_carry__0_i_3_n_0\,
      S(0) => \p_181_out__34_carry__0_i_4_n_0\
    );
\p_181_out__34_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(5),
      I1 => data_in(7),
      O => \p_181_out__34_carry__0_i_1_n_0\
    );
\p_181_out__34_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(4),
      I1 => data_in(6),
      O => \p_181_out__34_carry__0_i_2_n_0\
    );
\p_181_out__34_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(3),
      I1 => data_in(5),
      O => \p_181_out__34_carry__0_i_3_n_0\
    );
\p_181_out__34_carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(2),
      I1 => data_in(4),
      O => \p_181_out__34_carry__0_i_4_n_0\
    );
\p_181_out__34_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_181_out__34_carry__0_n_0\,
      CO(3) => \p_181_out__34_carry__1_n_0\,
      CO(2) => \p_181_out__34_carry__1_n_1\,
      CO(1) => \p_181_out__34_carry__1_n_2\,
      CO(0) => \p_181_out__34_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data_in(9 downto 6),
      O(3) => \p_181_out__34_carry__1_n_4\,
      O(2) => \p_181_out__34_carry__1_n_5\,
      O(1) => \p_181_out__34_carry__1_n_6\,
      O(0) => \p_181_out__34_carry__1_n_7\,
      S(3) => \p_181_out__34_carry__1_i_1_n_0\,
      S(2) => \p_181_out__34_carry__1_i_2_n_0\,
      S(1) => \p_181_out__34_carry__1_i_3_n_0\,
      S(0) => \p_181_out__34_carry__1_i_4_n_0\
    );
\p_181_out__34_carry__1_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(9),
      I1 => data_in(11),
      O => \p_181_out__34_carry__1_i_1_n_0\
    );
\p_181_out__34_carry__1_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(8),
      I1 => data_in(10),
      O => \p_181_out__34_carry__1_i_2_n_0\
    );
\p_181_out__34_carry__1_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(7),
      I1 => data_in(9),
      O => \p_181_out__34_carry__1_i_3_n_0\
    );
\p_181_out__34_carry__1_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(6),
      I1 => data_in(8),
      O => \p_181_out__34_carry__1_i_4_n_0\
    );
\p_181_out__34_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_181_out__34_carry__1_n_0\,
      CO(3) => \p_181_out__34_carry__2_n_0\,
      CO(2) => \p_181_out__34_carry__2_n_1\,
      CO(1) => \p_181_out__34_carry__2_n_2\,
      CO(0) => \p_181_out__34_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data_in(13 downto 10),
      O(3) => \p_181_out__34_carry__2_n_4\,
      O(2) => \p_181_out__34_carry__2_n_5\,
      O(1) => \p_181_out__34_carry__2_n_6\,
      O(0) => \p_181_out__34_carry__2_n_7\,
      S(3) => \p_181_out__34_carry__2_i_1_n_0\,
      S(2) => \p_181_out__34_carry__2_i_2_n_0\,
      S(1) => \p_181_out__34_carry__2_i_3_n_0\,
      S(0) => \p_181_out__34_carry__2_i_4_n_0\
    );
\p_181_out__34_carry__2_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(13),
      I1 => data_in(15),
      O => \p_181_out__34_carry__2_i_1_n_0\
    );
\p_181_out__34_carry__2_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(12),
      I1 => data_in(14),
      O => \p_181_out__34_carry__2_i_2_n_0\
    );
\p_181_out__34_carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(11),
      I1 => data_in(13),
      O => \p_181_out__34_carry__2_i_3_n_0\
    );
\p_181_out__34_carry__2_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(10),
      I1 => data_in(12),
      O => \p_181_out__34_carry__2_i_4_n_0\
    );
\p_181_out__34_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_181_out__34_carry__2_n_0\,
      CO(3) => \NLW_p_181_out__34_carry__3_CO_UNCONNECTED\(3),
      CO(2) => \p_181_out__34_carry__3_n_1\,
      CO(1) => \NLW_p_181_out__34_carry__3_CO_UNCONNECTED\(1),
      CO(0) => \p_181_out__34_carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => data_in(14),
      O(3 downto 2) => \NLW_p_181_out__34_carry__3_O_UNCONNECTED\(3 downto 2),
      O(1) => \p_181_out__34_carry__3_n_6\,
      O(0) => \p_181_out__34_carry__3_n_7\,
      S(3 downto 2) => B"01",
      S(1) => \p_181_out__34_carry__3_i_1_n_0\,
      S(0) => \p_181_out__34_carry__3_i_2_n_0\
    );
\p_181_out__34_carry__3_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(15),
      O => \p_181_out__34_carry__3_i_1_n_0\
    );
\p_181_out__34_carry__3_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(14),
      O => \p_181_out__34_carry__3_i_2_n_0\
    );
\p_181_out__34_carry_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(1),
      I1 => data_in(3),
      O => \p_181_out__34_carry_i_1_n_0\
    );
\p_181_out__34_carry_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(0),
      I1 => data_in(2),
      O => \p_181_out__34_carry_i_2_n_0\
    );
\p_181_out__34_carry_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(1),
      O => \p_181_out__34_carry_i_3_n_0\
    );
\p_181_out__74_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_181_out__74_carry_n_0\,
      CO(2) => \p_181_out__74_carry_n_1\,
      CO(1) => \p_181_out__74_carry_n_2\,
      CO(0) => \p_181_out__74_carry_n_3\,
      CYINIT => '0',
      DI(3) => \p_181_out__74_carry_i_1_n_0\,
      DI(2) => \p_181_out__74_carry_i_2_n_0\,
      DI(1) => \p_181_out__74_carry_i_3_n_0\,
      DI(0) => '0',
      O(3) => \p_181_out__74_carry_n_4\,
      O(2) => \p_181_out__74_carry_n_5\,
      O(1) => \p_181_out__74_carry_n_6\,
      O(0) => \p_181_out__74_carry_n_7\,
      S(3) => \p_181_out__74_carry_i_4_n_0\,
      S(2) => \p_181_out__74_carry_i_5_n_0\,
      S(1) => \p_181_out__74_carry_i_6_n_0\,
      S(0) => \p_181_out__74_carry_i_7_n_0\
    );
\p_181_out__74_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_181_out__74_carry_n_0\,
      CO(3) => \p_181_out__74_carry__0_n_0\,
      CO(2) => \p_181_out__74_carry__0_n_1\,
      CO(1) => \p_181_out__74_carry__0_n_2\,
      CO(0) => \p_181_out__74_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => data_in(7),
      DI(2) => \p_181_out__74_carry__0_i_1_n_0\,
      DI(1) => \p_181_out__74_carry__0_i_2_n_0\,
      DI(0) => \p_181_out__74_carry__0_i_3_n_0\,
      O(3) => \p_181_out__74_carry__0_n_4\,
      O(2) => \p_181_out__74_carry__0_n_5\,
      O(1) => \p_181_out__74_carry__0_n_6\,
      O(0) => \p_181_out__74_carry__0_n_7\,
      S(3) => \p_181_out__74_carry__0_i_4_n_0\,
      S(2) => \p_181_out__74_carry__0_i_5_n_0\,
      S(1) => \p_181_out__74_carry__0_i_6_n_0\,
      S(0) => \p_181_out__74_carry__0_i_7_n_0\
    );
\p_181_out__74_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(6),
      I1 => data_in(15),
      O => \p_181_out__74_carry__0_i_1_n_0\
    );
\p_181_out__74_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => data_in(13),
      I1 => data_in(4),
      O => \p_181_out__74_carry__0_i_2_n_0\
    );
\p_181_out__74_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => data_in(12),
      I1 => data_in(3),
      O => \p_181_out__74_carry__0_i_3_n_0\
    );
\p_181_out__74_carry__0_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"87"
    )
        port map (
      I0 => data_in(15),
      I1 => data_in(6),
      I2 => data_in(7),
      O => \p_181_out__74_carry__0_i_4_n_0\
    );
\p_181_out__74_carry__0_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9699"
    )
        port map (
      I0 => data_in(15),
      I1 => data_in(6),
      I2 => data_in(5),
      I3 => data_in(14),
      O => \p_181_out__74_carry__0_i_5_n_0\
    );
\p_181_out__74_carry__0_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B44B"
    )
        port map (
      I0 => data_in(4),
      I1 => data_in(13),
      I2 => data_in(14),
      I3 => data_in(5),
      O => \p_181_out__74_carry__0_i_6_n_0\
    );
\p_181_out__74_carry__0_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B44B"
    )
        port map (
      I0 => data_in(3),
      I1 => data_in(12),
      I2 => data_in(13),
      I3 => data_in(4),
      O => \p_181_out__74_carry__0_i_7_n_0\
    );
\p_181_out__74_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_181_out__74_carry__0_n_0\,
      CO(3) => \p_181_out__74_carry__1_n_0\,
      CO(2) => \p_181_out__74_carry__1_n_1\,
      CO(1) => \p_181_out__74_carry__1_n_2\,
      CO(0) => \p_181_out__74_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => \p_181_out__74_carry__1_i_1_n_0\,
      DI(0) => \p_181_out__74_carry__1_i_2_n_0\,
      O(3) => \p_181_out__74_carry__1_n_4\,
      O(2) => \p_181_out__74_carry__1_n_5\,
      O(1) => \p_181_out__74_carry__1_n_6\,
      O(0) => \p_181_out__74_carry__1_n_7\,
      S(3) => \p_181_out__74_carry__1_i_3_n_0\,
      S(2) => \p_181_out__74_carry__1_i_4_n_0\,
      S(1) => \p_181_out__74_carry__1_i_5_n_0\,
      S(0) => \p_181_out__74_carry__1_i_6_n_0\
    );
\p_181_out__74_carry__1_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(9),
      O => \p_181_out__74_carry__1_i_1_n_0\
    );
\p_181_out__74_carry__1_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(7),
      O => \p_181_out__74_carry__1_i_2_n_0\
    );
\p_181_out__74_carry__1_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(11),
      O => \p_181_out__74_carry__1_i_3_n_0\
    );
\p_181_out__74_carry__1_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(10),
      O => \p_181_out__74_carry__1_i_4_n_0\
    );
\p_181_out__74_carry__1_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(8),
      I1 => data_in(9),
      O => \p_181_out__74_carry__1_i_5_n_0\
    );
\p_181_out__74_carry__1_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(7),
      I1 => data_in(8),
      O => \p_181_out__74_carry__1_i_6_n_0\
    );
\p_181_out__74_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_181_out__74_carry__1_n_0\,
      CO(3) => \p_181_out__74_carry__2_n_0\,
      CO(2) => \p_181_out__74_carry__2_n_1\,
      CO(1) => \p_181_out__74_carry__2_n_2\,
      CO(0) => \p_181_out__74_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \p_181_out__74_carry__2_n_4\,
      O(2) => \p_181_out__74_carry__2_n_5\,
      O(1) => \p_181_out__74_carry__2_n_6\,
      O(0) => \p_181_out__74_carry__2_n_7\,
      S(3) => data_in(15),
      S(2) => \p_181_out__74_carry__2_i_1_n_0\,
      S(1) => \p_181_out__74_carry__2_i_2_n_0\,
      S(0) => \p_181_out__74_carry__2_i_3_n_0\
    );
\p_181_out__74_carry__2_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(14),
      O => \p_181_out__74_carry__2_i_1_n_0\
    );
\p_181_out__74_carry__2_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(13),
      O => \p_181_out__74_carry__2_i_2_n_0\
    );
\p_181_out__74_carry__2_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(12),
      O => \p_181_out__74_carry__2_i_3_n_0\
    );
\p_181_out__74_carry_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => data_in(11),
      I1 => data_in(2),
      O => \p_181_out__74_carry_i_1_n_0\
    );
\p_181_out__74_carry_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => data_in(10),
      I1 => data_in(1),
      O => \p_181_out__74_carry_i_2_n_0\
    );
\p_181_out__74_carry_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => data_in(9),
      I1 => data_in(0),
      O => \p_181_out__74_carry_i_3_n_0\
    );
\p_181_out__74_carry_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B44B"
    )
        port map (
      I0 => data_in(2),
      I1 => data_in(11),
      I2 => data_in(12),
      I3 => data_in(3),
      O => \p_181_out__74_carry_i_4_n_0\
    );
\p_181_out__74_carry_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B44B"
    )
        port map (
      I0 => data_in(1),
      I1 => data_in(10),
      I2 => data_in(11),
      I3 => data_in(2),
      O => \p_181_out__74_carry_i_5_n_0\
    );
\p_181_out__74_carry_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2DD2"
    )
        port map (
      I0 => data_in(0),
      I1 => data_in(9),
      I2 => data_in(10),
      I3 => data_in(1),
      O => \p_181_out__74_carry_i_6_n_0\
    );
\p_181_out__74_carry_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(0),
      I1 => data_in(9),
      O => \p_181_out__74_carry_i_7_n_0\
    );
\p_182_out__11_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_182_out__11_carry_n_0\,
      CO(2) => \p_182_out__11_carry_n_1\,
      CO(1) => \p_182_out__11_carry_n_2\,
      CO(0) => \p_182_out__11_carry_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => data_in(1 downto 0),
      DI(1 downto 0) => B"01",
      O(3) => \p_182_out__11_carry_n_4\,
      O(2) => \p_182_out__11_carry_n_5\,
      O(1) => \p_182_out__11_carry_n_6\,
      O(0) => \NLW_p_182_out__11_carry_O_UNCONNECTED\(0),
      S(3) => \p_182_out__11_carry_i_1_n_0\,
      S(2) => \p_182_out__11_carry_i_2_n_0\,
      S(1) => \p_182_out__11_carry_i_3_n_0\,
      S(0) => data_in(0)
    );
\p_182_out__11_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_182_out__11_carry_n_0\,
      CO(3) => \p_182_out__11_carry__0_n_0\,
      CO(2) => \p_182_out__11_carry__0_n_1\,
      CO(1) => \p_182_out__11_carry__0_n_2\,
      CO(0) => \p_182_out__11_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data_in(5 downto 2),
      O(3) => \p_182_out__11_carry__0_n_4\,
      O(2) => \p_182_out__11_carry__0_n_5\,
      O(1) => \p_182_out__11_carry__0_n_6\,
      O(0) => \p_182_out__11_carry__0_n_7\,
      S(3) => \p_182_out__11_carry__0_i_1_n_0\,
      S(2) => \p_182_out__11_carry__0_i_2_n_0\,
      S(1) => \p_182_out__11_carry__0_i_3_n_0\,
      S(0) => \p_182_out__11_carry__0_i_4_n_0\
    );
\p_182_out__11_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(5),
      I1 => data_in(7),
      O => \p_182_out__11_carry__0_i_1_n_0\
    );
\p_182_out__11_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(4),
      I1 => data_in(6),
      O => \p_182_out__11_carry__0_i_2_n_0\
    );
\p_182_out__11_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(3),
      I1 => data_in(5),
      O => \p_182_out__11_carry__0_i_3_n_0\
    );
\p_182_out__11_carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(2),
      I1 => data_in(4),
      O => \p_182_out__11_carry__0_i_4_n_0\
    );
\p_182_out__11_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_182_out__11_carry__0_n_0\,
      CO(3) => \p_182_out__11_carry__1_n_0\,
      CO(2) => \p_182_out__11_carry__1_n_1\,
      CO(1) => \p_182_out__11_carry__1_n_2\,
      CO(0) => \p_182_out__11_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data_in(9 downto 6),
      O(3) => \p_182_out__11_carry__1_n_4\,
      O(2) => \p_182_out__11_carry__1_n_5\,
      O(1) => \p_182_out__11_carry__1_n_6\,
      O(0) => \p_182_out__11_carry__1_n_7\,
      S(3) => \p_182_out__11_carry__1_i_1_n_0\,
      S(2) => \p_182_out__11_carry__1_i_2_n_0\,
      S(1) => \p_182_out__11_carry__1_i_3_n_0\,
      S(0) => \p_182_out__11_carry__1_i_4_n_0\
    );
\p_182_out__11_carry__1_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(9),
      I1 => data_in(11),
      O => \p_182_out__11_carry__1_i_1_n_0\
    );
\p_182_out__11_carry__1_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(8),
      I1 => data_in(10),
      O => \p_182_out__11_carry__1_i_2_n_0\
    );
\p_182_out__11_carry__1_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(7),
      I1 => data_in(9),
      O => \p_182_out__11_carry__1_i_3_n_0\
    );
\p_182_out__11_carry__1_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(6),
      I1 => data_in(8),
      O => \p_182_out__11_carry__1_i_4_n_0\
    );
\p_182_out__11_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_182_out__11_carry__1_n_0\,
      CO(3) => \p_182_out__11_carry__2_n_0\,
      CO(2) => \p_182_out__11_carry__2_n_1\,
      CO(1) => \p_182_out__11_carry__2_n_2\,
      CO(0) => \p_182_out__11_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data_in(13 downto 10),
      O(3) => \p_182_out__11_carry__2_n_4\,
      O(2) => \p_182_out__11_carry__2_n_5\,
      O(1) => \p_182_out__11_carry__2_n_6\,
      O(0) => \p_182_out__11_carry__2_n_7\,
      S(3) => \p_182_out__11_carry__2_i_1_n_0\,
      S(2) => \p_182_out__11_carry__2_i_2_n_0\,
      S(1) => \p_182_out__11_carry__2_i_3_n_0\,
      S(0) => \p_182_out__11_carry__2_i_4_n_0\
    );
\p_182_out__11_carry__2_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(13),
      I1 => data_in(15),
      O => \p_182_out__11_carry__2_i_1_n_0\
    );
\p_182_out__11_carry__2_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(12),
      I1 => data_in(14),
      O => \p_182_out__11_carry__2_i_2_n_0\
    );
\p_182_out__11_carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(11),
      I1 => data_in(13),
      O => \p_182_out__11_carry__2_i_3_n_0\
    );
\p_182_out__11_carry__2_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(10),
      I1 => data_in(12),
      O => \p_182_out__11_carry__2_i_4_n_0\
    );
\p_182_out__11_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_182_out__11_carry__2_n_0\,
      CO(3) => \NLW_p_182_out__11_carry__3_CO_UNCONNECTED\(3),
      CO(2) => \p_182_out__11_carry__3_n_1\,
      CO(1) => \NLW_p_182_out__11_carry__3_CO_UNCONNECTED\(1),
      CO(0) => \p_182_out__11_carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => data_in(14),
      O(3 downto 2) => \NLW_p_182_out__11_carry__3_O_UNCONNECTED\(3 downto 2),
      O(1) => \p_182_out__11_carry__3_n_6\,
      O(0) => \p_182_out__11_carry__3_n_7\,
      S(3 downto 2) => B"01",
      S(1) => \p_182_out__11_carry__3_i_1_n_0\,
      S(0) => \p_182_out__11_carry__3_i_2_n_0\
    );
\p_182_out__11_carry__3_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(15),
      O => \p_182_out__11_carry__3_i_1_n_0\
    );
\p_182_out__11_carry__3_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(14),
      O => \p_182_out__11_carry__3_i_2_n_0\
    );
\p_182_out__11_carry_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(1),
      I1 => data_in(3),
      O => \p_182_out__11_carry_i_1_n_0\
    );
\p_182_out__11_carry_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => data_in(0),
      I1 => data_in(2),
      O => \p_182_out__11_carry_i_2_n_0\
    );
\p_182_out__11_carry_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(1),
      O => \p_182_out__11_carry_i_3_n_0\
    );
\p_182_out__3_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_182_out__3_carry_n_0\,
      CO(2) => \p_182_out__3_carry_n_1\,
      CO(1) => \p_182_out__3_carry_n_2\,
      CO(0) => \p_182_out__3_carry_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2 downto 1) => data_in(14 downto 13),
      DI(0) => '0',
      O(3) => \p_182_out__3_carry_n_4\,
      O(2) => \p_182_out__3_carry_n_5\,
      O(1) => \p_182_out__3_carry_n_6\,
      O(0) => \p_182_out__3_carry_n_7\,
      S(3) => \p_182_out__3_carry_i_1_n_0\,
      S(2) => \p_182_out__3_carry_i_2_n_0\,
      S(1) => \p_182_out__3_carry_i_3_n_0\,
      S(0) => data_in(12)
    );
\p_182_out__3_carry_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(15),
      O => \p_182_out__3_carry_i_1_n_0\
    );
\p_182_out__3_carry_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(14),
      O => \p_182_out__3_carry_i_2_n_0\
    );
\p_182_out__3_carry_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(13),
      O => \p_182_out__3_carry_i_3_n_0\
    );
\p_182_out__48_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_182_out__48_carry_n_0\,
      CO(2) => \p_182_out__48_carry_n_1\,
      CO(1) => \p_182_out__48_carry_n_2\,
      CO(0) => \p_182_out__48_carry_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1) => data_in(9),
      DI(0) => '0',
      O(3) => \p_182_out__48_carry_n_4\,
      O(2) => \p_182_out__48_carry_n_5\,
      O(1) => \p_182_out__48_carry_n_6\,
      O(0) => \p_182_out__48_carry_n_7\,
      S(3 downto 2) => data_in(11 downto 10),
      S(1) => \p_182_out__48_carry_i_1_n_0\,
      S(0) => data_in(8)
    );
\p_182_out__48_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_182_out__48_carry_n_0\,
      CO(3) => \p_182_out__48_carry__0_n_0\,
      CO(2) => \p_182_out__48_carry__0_n_1\,
      CO(1) => \p_182_out__48_carry__0_n_2\,
      CO(0) => \p_182_out__48_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \p_182_out__48_carry__0_n_4\,
      O(2) => \p_182_out__48_carry__0_n_5\,
      O(1) => \p_182_out__48_carry__0_n_6\,
      O(0) => \p_182_out__48_carry__0_n_7\,
      S(3) => \p_182_out__48_carry__0_i_1_n_0\,
      S(2 downto 0) => data_in(14 downto 12)
    );
\p_182_out__48_carry__0_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(15),
      O => \p_182_out__48_carry__0_i_1_n_0\
    );
\p_182_out__48_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_182_out__48_carry__0_n_0\,
      CO(3 downto 0) => \NLW_p_182_out__48_carry__1_CO_UNCONNECTED\(3 downto 0),
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 1) => \NLW_p_182_out__48_carry__1_O_UNCONNECTED\(3 downto 1),
      O(0) => \p_182_out__48_carry__1_n_7\,
      S(3 downto 0) => B"0001"
    );
\p_182_out__48_carry_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => data_in(9),
      O => \p_182_out__48_carry_i_1_n_0\
    );
\p_182_out__64_carry\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \p_182_out__64_carry_n_0\,
      CO(2) => \p_182_out__64_carry_n_1\,
      CO(1) => \p_182_out__64_carry_n_2\,
      CO(0) => \p_182_out__64_carry_n_3\,
      CYINIT => '0',
      DI(3) => \p_182_out__64_carry_i_1_n_0\,
      DI(2) => \p_182_out__64_carry_i_2_n_0\,
      DI(1) => \p_182_out__64_carry_i_3_n_0\,
      DI(0) => \p_182_out__64_carry_i_4_n_0\,
      O(3 downto 0) => p_182_out(7 downto 4),
      S(3) => \p_182_out__64_carry_i_5_n_0\,
      S(2) => \p_182_out__64_carry_i_6_n_0\,
      S(1) => \p_182_out__64_carry_i_7_n_0\,
      S(0) => \p_182_out__64_carry_i_8_n_0\
    );
\p_182_out__64_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_182_out__64_carry_n_0\,
      CO(3) => \p_182_out__64_carry__0_n_0\,
      CO(2) => \p_182_out__64_carry__0_n_1\,
      CO(1) => \p_182_out__64_carry__0_n_2\,
      CO(0) => \p_182_out__64_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \p_182_out__64_carry__0_i_1_n_0\,
      DI(2) => \p_182_out__64_carry__0_i_2_n_0\,
      DI(1) => \p_182_out__64_carry__0_i_3_n_0\,
      DI(0) => \p_182_out__64_carry__0_i_4_n_0\,
      O(3 downto 0) => p_182_out(11 downto 8),
      S(3) => \p_182_out__64_carry__0_i_5_n_0\,
      S(2) => \p_182_out__64_carry__0_i_6_n_0\,
      S(1) => \p_182_out__64_carry__0_i_7_n_0\,
      S(0) => \p_182_out__64_carry__0_i_8_n_0\
    );
\p_182_out__64_carry__0_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => data_in(4),
      I1 => \p_182_out__48_carry_n_7\,
      I2 => \p_182_out__11_carry__0_n_4\,
      O => \p_182_out__64_carry__0_i_1_n_0\
    );
\p_182_out__64_carry__0_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => data_in(3),
      I1 => \p_182_out__11_carry__0_n_5\,
      I2 => data_in(7),
      O => \p_182_out__64_carry__0_i_2_n_0\
    );
\p_182_out__64_carry__0_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => data_in(2),
      I1 => \p_182_out__11_carry__0_n_6\,
      I2 => data_in(6),
      O => \p_182_out__64_carry__0_i_3_n_0\
    );
\p_182_out__64_carry__0_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => data_in(1),
      I1 => \p_182_out__11_carry__0_n_7\,
      I2 => data_in(5),
      O => \p_182_out__64_carry__0_i_4_n_0\
    );
\p_182_out__64_carry__0_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => data_in(5),
      I1 => \p_182_out__11_carry__1_n_7\,
      I2 => data_in(9),
      I3 => \p_182_out__64_carry__0_i_1_n_0\,
      O => \p_182_out__64_carry__0_i_5_n_0\
    );
\p_182_out__64_carry__0_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => data_in(4),
      I1 => \p_182_out__48_carry_n_7\,
      I2 => \p_182_out__11_carry__0_n_4\,
      I3 => \p_182_out__64_carry__0_i_2_n_0\,
      O => \p_182_out__64_carry__0_i_6_n_0\
    );
\p_182_out__64_carry__0_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => data_in(3),
      I1 => \p_182_out__11_carry__0_n_5\,
      I2 => data_in(7),
      I3 => \p_182_out__64_carry__0_i_3_n_0\,
      O => \p_182_out__64_carry__0_i_7_n_0\
    );
\p_182_out__64_carry__0_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => data_in(2),
      I1 => \p_182_out__11_carry__0_n_6\,
      I2 => data_in(6),
      I3 => \p_182_out__64_carry__0_i_4_n_0\,
      O => \p_182_out__64_carry__0_i_8_n_0\
    );
\p_182_out__64_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_182_out__64_carry__0_n_0\,
      CO(3) => \p_182_out__64_carry__1_n_0\,
      CO(2) => \p_182_out__64_carry__1_n_1\,
      CO(1) => \p_182_out__64_carry__1_n_2\,
      CO(0) => \p_182_out__64_carry__1_n_3\,
      CYINIT => '0',
      DI(3) => \p_182_out__64_carry__1_i_1_n_0\,
      DI(2) => \p_182_out__64_carry__1_i_2_n_0\,
      DI(1) => \p_182_out__64_carry__1_i_3_n_0\,
      DI(0) => \p_182_out__64_carry__1_i_4_n_0\,
      O(3 downto 0) => p_182_out(15 downto 12),
      S(3) => \p_182_out__64_carry__1_i_5_n_0\,
      S(2) => \p_182_out__64_carry__1_i_6_n_0\,
      S(1) => \p_182_out__64_carry__1_i_7_n_0\,
      S(0) => \p_182_out__64_carry__1_i_8_n_0\
    );
\p_182_out__64_carry__1_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => data_in(8),
      I1 => \p_182_out__3_carry_n_7\,
      I2 => \p_182_out__11_carry__1_n_4\,
      O => \p_182_out__64_carry__1_i_1_n_0\
    );
\p_182_out__64_carry__1_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => data_in(7),
      I1 => data_in(11),
      I2 => \p_182_out__11_carry__1_n_5\,
      O => \p_182_out__64_carry__1_i_2_n_0\
    );
\p_182_out__64_carry__1_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => data_in(6),
      I1 => data_in(10),
      I2 => \p_182_out__11_carry__1_n_6\,
      O => \p_182_out__64_carry__1_i_3_n_0\
    );
\p_182_out__64_carry__1_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => data_in(5),
      I1 => \p_182_out__11_carry__1_n_7\,
      I2 => data_in(9),
      O => \p_182_out__64_carry__1_i_4_n_0\
    );
\p_182_out__64_carry__1_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \p_182_out__48_carry_n_6\,
      I1 => \p_182_out__3_carry_n_6\,
      I2 => \p_182_out__11_carry__2_n_7\,
      I3 => \p_182_out__64_carry__1_i_1_n_0\,
      O => \p_182_out__64_carry__1_i_5_n_0\
    );
\p_182_out__64_carry__1_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => data_in(8),
      I1 => \p_182_out__3_carry_n_7\,
      I2 => \p_182_out__11_carry__1_n_4\,
      I3 => \p_182_out__64_carry__1_i_2_n_0\,
      O => \p_182_out__64_carry__1_i_6_n_0\
    );
\p_182_out__64_carry__1_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => data_in(7),
      I1 => data_in(11),
      I2 => \p_182_out__11_carry__1_n_5\,
      I3 => \p_182_out__64_carry__1_i_3_n_0\,
      O => \p_182_out__64_carry__1_i_7_n_0\
    );
\p_182_out__64_carry__1_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => data_in(6),
      I1 => data_in(10),
      I2 => \p_182_out__11_carry__1_n_6\,
      I3 => \p_182_out__64_carry__1_i_4_n_0\,
      O => \p_182_out__64_carry__1_i_8_n_0\
    );
\p_182_out__64_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_182_out__64_carry__1_n_0\,
      CO(3) => \p_182_out__64_carry__2_n_0\,
      CO(2) => \p_182_out__64_carry__2_n_1\,
      CO(1) => \p_182_out__64_carry__2_n_2\,
      CO(0) => \p_182_out__64_carry__2_n_3\,
      CYINIT => '0',
      DI(3) => \p_182_out__64_carry__2_i_1_n_0\,
      DI(2) => \p_182_out__64_carry__2_i_2_n_0\,
      DI(1) => \p_182_out__64_carry__2_i_3_n_0\,
      DI(0) => \p_182_out__64_carry__2_i_4_n_0\,
      O(3 downto 0) => p_182_out(19 downto 16),
      S(3) => \p_182_out__64_carry__2_i_5_n_0\,
      S(2) => \p_182_out__64_carry__2_i_6_n_0\,
      S(1) => \p_182_out__64_carry__2_i_7_n_0\,
      S(0) => \p_182_out__64_carry__2_i_8_n_0\
    );
\p_182_out__64_carry__2_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \p_182_out__48_carry__0_n_7\,
      I1 => \p_182_out__64_carry__2_i_9_n_3\,
      I2 => \p_182_out__11_carry__2_n_4\,
      O => \p_182_out__64_carry__2_i_1_n_0\
    );
\p_182_out__64_carry__2_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \p_182_out__48_carry_n_4\,
      I1 => \p_182_out__3_carry_n_4\,
      I2 => \p_182_out__11_carry__2_n_5\,
      O => \p_182_out__64_carry__2_i_2_n_0\
    );
\p_182_out__64_carry__2_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \p_182_out__48_carry_n_5\,
      I1 => \p_182_out__3_carry_n_5\,
      I2 => \p_182_out__11_carry__2_n_6\,
      O => \p_182_out__64_carry__2_i_3_n_0\
    );
\p_182_out__64_carry__2_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \p_182_out__48_carry_n_6\,
      I1 => \p_182_out__3_carry_n_6\,
      I2 => \p_182_out__11_carry__2_n_7\,
      O => \p_182_out__64_carry__2_i_4_n_0\
    );
\p_182_out__64_carry__2_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"E81717E8"
    )
        port map (
      I0 => \p_182_out__11_carry__2_n_4\,
      I1 => \p_182_out__64_carry__2_i_9_n_3\,
      I2 => \p_182_out__48_carry__0_n_7\,
      I3 => \p_182_out__11_carry__3_n_7\,
      I4 => \p_182_out__48_carry__0_n_6\,
      O => \p_182_out__64_carry__2_i_5_n_0\
    );
\p_182_out__64_carry__2_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \p_182_out__64_carry__2_i_2_n_0\,
      I1 => \p_182_out__48_carry__0_n_7\,
      I2 => \p_182_out__64_carry__2_i_9_n_3\,
      I3 => \p_182_out__11_carry__2_n_4\,
      O => \p_182_out__64_carry__2_i_6_n_0\
    );
\p_182_out__64_carry__2_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \p_182_out__48_carry_n_4\,
      I1 => \p_182_out__3_carry_n_4\,
      I2 => \p_182_out__11_carry__2_n_5\,
      I3 => \p_182_out__64_carry__2_i_3_n_0\,
      O => \p_182_out__64_carry__2_i_7_n_0\
    );
\p_182_out__64_carry__2_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \p_182_out__48_carry_n_5\,
      I1 => \p_182_out__3_carry_n_5\,
      I2 => \p_182_out__11_carry__2_n_6\,
      I3 => \p_182_out__64_carry__2_i_4_n_0\,
      O => \p_182_out__64_carry__2_i_8_n_0\
    );
\p_182_out__64_carry__2_i_9\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_182_out__3_carry_n_0\,
      CO(3 downto 1) => \NLW_p_182_out__64_carry__2_i_9_CO_UNCONNECTED\(3 downto 1),
      CO(0) => \p_182_out__64_carry__2_i_9_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_p_182_out__64_carry__2_i_9_O_UNCONNECTED\(3 downto 0),
      S(3 downto 0) => B"0001"
    );
\p_182_out__64_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \p_182_out__64_carry__2_n_0\,
      CO(3) => \NLW_p_182_out__64_carry__3_CO_UNCONNECTED\(3),
      CO(2) => \p_182_out__64_carry__3_n_1\,
      CO(1) => \p_182_out__64_carry__3_n_2\,
      CO(0) => \p_182_out__64_carry__3_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => \p_182_out__64_carry__3_i_1_n_0\,
      DI(1) => \p_182_out__64_carry__3_i_2_n_0\,
      DI(0) => \p_182_out__64_carry__3_i_3_n_0\,
      O(3 downto 0) => p_182_out(23 downto 20),
      S(3) => \p_182_out__48_carry__1_n_7\,
      S(2) => \p_182_out__64_carry__3_i_4_n_0\,
      S(1) => \p_182_out__64_carry__3_i_5_n_0\,
      S(0) => \p_182_out__64_carry__3_i_6_n_0\
    );
\p_182_out__64_carry__3_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \p_182_out__48_carry__0_n_4\,
      I1 => \p_182_out__11_carry__3_n_1\,
      O => \p_182_out__64_carry__3_i_1_n_0\
    );
\p_182_out__64_carry__3_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \p_182_out__48_carry__0_n_5\,
      I1 => \p_182_out__11_carry__3_n_6\,
      O => \p_182_out__64_carry__3_i_2_n_0\
    );
\p_182_out__64_carry__3_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \p_182_out__48_carry__0_n_6\,
      I1 => \p_182_out__11_carry__3_n_7\,
      O => \p_182_out__64_carry__3_i_3_n_0\
    );
\p_182_out__64_carry__3_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => \p_182_out__11_carry__3_n_1\,
      I1 => \p_182_out__48_carry__0_n_4\,
      I2 => \p_182_out__48_carry__1_n_7\,
      O => \p_182_out__64_carry__3_i_4_n_0\
    );
\p_182_out__64_carry__3_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => \p_182_out__11_carry__3_n_6\,
      I1 => \p_182_out__48_carry__0_n_5\,
      I2 => \p_182_out__11_carry__3_n_1\,
      I3 => \p_182_out__48_carry__0_n_4\,
      O => \p_182_out__64_carry__3_i_5_n_0\
    );
\p_182_out__64_carry__3_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => \p_182_out__11_carry__3_n_7\,
      I1 => \p_182_out__48_carry__0_n_6\,
      I2 => \p_182_out__11_carry__3_n_6\,
      I3 => \p_182_out__48_carry__0_n_5\,
      O => \p_182_out__64_carry__3_i_6_n_0\
    );
\p_182_out__64_carry_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => data_in(0),
      I1 => data_in(4),
      I2 => \p_182_out__11_carry_n_4\,
      O => \p_182_out__64_carry_i_1_n_0\
    );
\p_182_out__64_carry_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => data_in(3),
      I1 => \p_182_out__11_carry_n_5\,
      O => \p_182_out__64_carry_i_2_n_0\
    );
\p_182_out__64_carry_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => data_in(2),
      I1 => \p_182_out__11_carry_n_6\,
      O => \p_182_out__64_carry_i_3_n_0\
    );
\p_182_out__64_carry_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => data_in(1),
      I1 => data_in(0),
      O => \p_182_out__64_carry_i_4_n_0\
    );
\p_182_out__64_carry_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => data_in(1),
      I1 => \p_182_out__11_carry__0_n_7\,
      I2 => data_in(5),
      I3 => \p_182_out__64_carry_i_1_n_0\,
      O => \p_182_out__64_carry_i_5_n_0\
    );
\p_182_out__64_carry_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => data_in(0),
      I1 => data_in(4),
      I2 => \p_182_out__11_carry_n_4\,
      I3 => \p_182_out__64_carry_i_2_n_0\,
      O => \p_182_out__64_carry_i_6_n_0\
    );
\p_182_out__64_carry_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9666"
    )
        port map (
      I0 => data_in(3),
      I1 => \p_182_out__11_carry_n_5\,
      I2 => \p_182_out__11_carry_n_6\,
      I3 => data_in(2),
      O => \p_182_out__64_carry_i_7_n_0\
    );
\p_182_out__64_carry_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => data_in(0),
      I1 => data_in(1),
      I2 => \p_182_out__11_carry_n_6\,
      I3 => data_in(2),
      O => \p_182_out__64_carry_i_8_n_0\
    );
\samples[0][3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(1),
      I1 => data_in(0),
      O => p_182_out(3)
    );
\samples[2][3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(3),
      I1 => data_in(0),
      O => p_181_out(3)
    );
\samples[4][26]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => reset_n,
      O => \^p_0_in\
    );
\samples[4][26]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => din_rdy,
      I1 => din_rdy_d,
      O => din_rdy_posedge
    );
\samples[4][3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \p_180_out__0_carry_n_5\,
      I1 => data_in(0),
      O => p_180_out(3)
    );
\samples[8][7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(7),
      I1 => data_in(0),
      O => p_1_in(7)
    );
\samples[9][6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data_in(0),
      I1 => \p_0_out_inferred__1/i___169_carry_n_5\,
      O => \samples[9][6]_i_1_n_0\
    );
\samples_reg[0][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_182_out(10),
      Q => \samples_reg[0]_6\(10),
      R => \^p_0_in\
    );
\samples_reg[0][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_182_out(11),
      Q => \samples_reg[0]_6\(11),
      R => \^p_0_in\
    );
\samples_reg[0][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_182_out(12),
      Q => \samples_reg[0]_6\(12),
      R => \^p_0_in\
    );
\samples_reg[0][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_182_out(13),
      Q => \samples_reg[0]_6\(13),
      R => \^p_0_in\
    );
\samples_reg[0][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_182_out(14),
      Q => \samples_reg[0]_6\(14),
      R => \^p_0_in\
    );
\samples_reg[0][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_182_out(15),
      Q => \samples_reg[0]_6\(15),
      R => \^p_0_in\
    );
\samples_reg[0][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_182_out(16),
      Q => \samples_reg[0]_6\(16),
      R => \^p_0_in\
    );
\samples_reg[0][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_182_out(17),
      Q => \samples_reg[0]_6\(17),
      R => \^p_0_in\
    );
\samples_reg[0][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_182_out(18),
      Q => \samples_reg[0]_6\(18),
      R => \^p_0_in\
    );
\samples_reg[0][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_182_out(19),
      Q => \samples_reg[0]_6\(19),
      R => \^p_0_in\
    );
\samples_reg[0][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_182_out(20),
      Q => \samples_reg[0]_6\(20),
      R => \^p_0_in\
    );
\samples_reg[0][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_182_out(21),
      Q => \samples_reg[0]_6\(21),
      R => \^p_0_in\
    );
\samples_reg[0][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_182_out(22),
      Q => \samples_reg[0]_6\(22),
      R => \^p_0_in\
    );
\samples_reg[0][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_182_out(23),
      Q => \samples_reg[0]_6\(23),
      R => \^p_0_in\
    );
\samples_reg[0][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => data_in(0),
      Q => \samples_reg[0]_6\(2),
      R => \^p_0_in\
    );
\samples_reg[0][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_182_out(3),
      Q => \samples_reg[0]_6\(3),
      R => \^p_0_in\
    );
\samples_reg[0][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_182_out(4),
      Q => \samples_reg[0]_6\(4),
      R => \^p_0_in\
    );
\samples_reg[0][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_182_out(5),
      Q => \samples_reg[0]_6\(5),
      R => \^p_0_in\
    );
\samples_reg[0][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_182_out(6),
      Q => \samples_reg[0]_6\(6),
      R => \^p_0_in\
    );
\samples_reg[0][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_182_out(7),
      Q => \samples_reg[0]_6\(7),
      R => \^p_0_in\
    );
\samples_reg[0][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_182_out(8),
      Q => \samples_reg[0]_6\(8),
      R => \^p_0_in\
    );
\samples_reg[0][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_182_out(9),
      Q => \samples_reg[0]_6\(9),
      R => \^p_0_in\
    );
\samples_reg[2][0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_181_out(0),
      Q => \samples_reg[2]_9\(0),
      R => \^p_0_in\
    );
\samples_reg[2][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_181_out(10),
      Q => \samples_reg[2]_9\(10),
      R => \^p_0_in\
    );
\samples_reg[2][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_181_out(11),
      Q => \samples_reg[2]_9\(11),
      R => \^p_0_in\
    );
\samples_reg[2][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_181_out(12),
      Q => \samples_reg[2]_9\(12),
      R => \^p_0_in\
    );
\samples_reg[2][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_181_out(13),
      Q => \samples_reg[2]_9\(13),
      R => \^p_0_in\
    );
\samples_reg[2][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_181_out(14),
      Q => \samples_reg[2]_9\(14),
      R => \^p_0_in\
    );
\samples_reg[2][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_181_out(15),
      Q => \samples_reg[2]_9\(15),
      R => \^p_0_in\
    );
\samples_reg[2][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_181_out(16),
      Q => \samples_reg[2]_9\(16),
      R => \^p_0_in\
    );
\samples_reg[2][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_181_out(17),
      Q => \samples_reg[2]_9\(17),
      R => \^p_0_in\
    );
\samples_reg[2][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_181_out(18),
      Q => \samples_reg[2]_9\(18),
      R => \^p_0_in\
    );
\samples_reg[2][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_181_out(19),
      Q => \samples_reg[2]_9\(19),
      R => \^p_0_in\
    );
\samples_reg[2][1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_181_out(1),
      Q => \samples_reg[2]_9\(1),
      R => \^p_0_in\
    );
\samples_reg[2][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_181_out(20),
      Q => \samples_reg[2]_9\(20),
      R => \^p_0_in\
    );
\samples_reg[2][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_181_out(21),
      Q => \samples_reg[2]_9\(21),
      R => \^p_0_in\
    );
\samples_reg[2][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_181_out(22),
      Q => \samples_reg[2]_9\(22),
      R => \^p_0_in\
    );
\samples_reg[2][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_181_out(23),
      Q => \samples_reg[2]_9\(23),
      R => \^p_0_in\
    );
\samples_reg[2][24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_181_out(24),
      Q => \samples_reg[2]_9\(24),
      R => \^p_0_in\
    );
\samples_reg[2][25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_181_out(25),
      Q => \samples_reg[2]_9\(25),
      R => \^p_0_in\
    );
\samples_reg[2][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => data_in(2),
      Q => \samples_reg[2]_9\(2),
      R => \^p_0_in\
    );
\samples_reg[2][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_181_out(3),
      Q => \samples_reg[2]_9\(3),
      R => \^p_0_in\
    );
\samples_reg[2][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_181_out(4),
      Q => \samples_reg[2]_9\(4),
      R => \^p_0_in\
    );
\samples_reg[2][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_181_out(5),
      Q => \samples_reg[2]_9\(5),
      R => \^p_0_in\
    );
\samples_reg[2][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_181_out(6),
      Q => \samples_reg[2]_9\(6),
      R => \^p_0_in\
    );
\samples_reg[2][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_181_out(7),
      Q => \samples_reg[2]_9\(7),
      R => \^p_0_in\
    );
\samples_reg[2][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_181_out(8),
      Q => \samples_reg[2]_9\(8),
      R => \^p_0_in\
    );
\samples_reg[2][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_181_out(9),
      Q => \samples_reg[2]_9\(9),
      R => \^p_0_in\
    );
\samples_reg[4][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_180_out(10),
      Q => \samples_reg[4]_2\(10),
      R => \^p_0_in\
    );
\samples_reg[4][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_180_out(11),
      Q => \samples_reg[4]_2\(11),
      R => \^p_0_in\
    );
\samples_reg[4][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_180_out(12),
      Q => \samples_reg[4]_2\(12),
      R => \^p_0_in\
    );
\samples_reg[4][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_180_out(13),
      Q => \samples_reg[4]_2\(13),
      R => \^p_0_in\
    );
\samples_reg[4][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_180_out(14),
      Q => \samples_reg[4]_2\(14),
      R => \^p_0_in\
    );
\samples_reg[4][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_180_out(15),
      Q => \samples_reg[4]_2\(15),
      R => \^p_0_in\
    );
\samples_reg[4][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_180_out(16),
      Q => \samples_reg[4]_2\(16),
      R => \^p_0_in\
    );
\samples_reg[4][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_180_out(17),
      Q => \samples_reg[4]_2\(17),
      R => \^p_0_in\
    );
\samples_reg[4][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_180_out(18),
      Q => \samples_reg[4]_2\(18),
      R => \^p_0_in\
    );
\samples_reg[4][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_180_out(19),
      Q => \samples_reg[4]_2\(19),
      R => \^p_0_in\
    );
\samples_reg[4][1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => data_in(1),
      Q => \samples_reg[4]_2\(1),
      R => \^p_0_in\
    );
\samples_reg[4][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_180_out(20),
      Q => \samples_reg[4]_2\(20),
      R => \^p_0_in\
    );
\samples_reg[4][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_180_out(21),
      Q => \samples_reg[4]_2\(21),
      R => \^p_0_in\
    );
\samples_reg[4][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_180_out(22),
      Q => \samples_reg[4]_2\(22),
      R => \^p_0_in\
    );
\samples_reg[4][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_180_out(23),
      Q => \samples_reg[4]_2\(23),
      R => \^p_0_in\
    );
\samples_reg[4][24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_180_out(24),
      Q => \samples_reg[4]_2\(24),
      R => \^p_0_in\
    );
\samples_reg[4][25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_180_out(25),
      Q => \samples_reg[4]_2\(25),
      R => \^p_0_in\
    );
\samples_reg[4][26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_180_out(26),
      Q => \samples_reg[4]_2\(26),
      R => \^p_0_in\
    );
\samples_reg[4][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_180_out(2),
      Q => \samples_reg[4]_2\(2),
      R => \^p_0_in\
    );
\samples_reg[4][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_180_out(3),
      Q => \samples_reg[4]_2\(3),
      R => \^p_0_in\
    );
\samples_reg[4][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_180_out(4),
      Q => \samples_reg[4]_2\(4),
      R => \^p_0_in\
    );
\samples_reg[4][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_180_out(5),
      Q => \samples_reg[4]_2\(5),
      R => \^p_0_in\
    );
\samples_reg[4][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_180_out(6),
      Q => \samples_reg[4]_2\(6),
      R => \^p_0_in\
    );
\samples_reg[4][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_180_out(7),
      Q => \samples_reg[4]_2\(7),
      R => \^p_0_in\
    );
\samples_reg[4][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_180_out(8),
      Q => \samples_reg[4]_2\(8),
      R => \^p_0_in\
    );
\samples_reg[4][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_180_out(9),
      Q => \samples_reg[4]_2\(9),
      R => \^p_0_in\
    );
\samples_reg[6][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_179_out(10),
      Q => \samples_reg[6]_3\(10),
      R => \^p_0_in\
    );
\samples_reg[6][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_179_out(11),
      Q => \samples_reg[6]_3\(11),
      R => \^p_0_in\
    );
\samples_reg[6][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_179_out(12),
      Q => \samples_reg[6]_3\(12),
      R => \^p_0_in\
    );
\samples_reg[6][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_179_out(13),
      Q => \samples_reg[6]_3\(13),
      R => \^p_0_in\
    );
\samples_reg[6][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_179_out(14),
      Q => \samples_reg[6]_3\(14),
      R => \^p_0_in\
    );
\samples_reg[6][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_179_out(15),
      Q => \samples_reg[6]_3\(15),
      R => \^p_0_in\
    );
\samples_reg[6][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_179_out(16),
      Q => \samples_reg[6]_3\(16),
      R => \^p_0_in\
    );
\samples_reg[6][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_179_out(17),
      Q => \samples_reg[6]_3\(17),
      R => \^p_0_in\
    );
\samples_reg[6][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_179_out(18),
      Q => \samples_reg[6]_3\(18),
      R => \^p_0_in\
    );
\samples_reg[6][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_179_out(19),
      Q => \samples_reg[6]_3\(19),
      R => \^p_0_in\
    );
\samples_reg[6][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_179_out(20),
      Q => \samples_reg[6]_3\(20),
      R => \^p_0_in\
    );
\samples_reg[6][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_179_out(21),
      Q => \samples_reg[6]_3\(21),
      R => \^p_0_in\
    );
\samples_reg[6][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_179_out(22),
      Q => \samples_reg[6]_3\(22),
      R => \^p_0_in\
    );
\samples_reg[6][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_179_out(23),
      Q => \samples_reg[6]_3\(23),
      R => \^p_0_in\
    );
\samples_reg[6][24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_179_out(24),
      Q => \samples_reg[6]_3\(24),
      R => \^p_0_in\
    );
\samples_reg[6][25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_179_out(25),
      Q => \samples_reg[6]_3\(25),
      R => \^p_0_in\
    );
\samples_reg[6][26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_179_out(26),
      Q => \samples_reg[6]_3\(26),
      R => \^p_0_in\
    );
\samples_reg[6][27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_179_out(27),
      Q => \samples_reg[6]_3\(27),
      R => \^p_0_in\
    );
\samples_reg[6][28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_179_out(28),
      Q => \samples_reg[6]_3\(28),
      R => \^p_0_in\
    );
\samples_reg[6][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_179_out(5),
      Q => \samples_reg[6]_3\(5),
      R => \^p_0_in\
    );
\samples_reg[6][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_179_out(6),
      Q => \samples_reg[6]_3\(6),
      R => \^p_0_in\
    );
\samples_reg[6][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_179_out(7),
      Q => \samples_reg[6]_3\(7),
      R => \^p_0_in\
    );
\samples_reg[6][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_179_out(8),
      Q => \samples_reg[6]_3\(8),
      R => \^p_0_in\
    );
\samples_reg[6][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_179_out(9),
      Q => \samples_reg[6]_3\(9),
      R => \^p_0_in\
    );
\samples_reg[8][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_1_in(10),
      Q => \samples_reg[8]_4\(10),
      R => \^p_0_in\
    );
\samples_reg[8][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_1_in(11),
      Q => \samples_reg[8]_4\(11),
      R => \^p_0_in\
    );
\samples_reg[8][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_1_in(12),
      Q => \samples_reg[8]_4\(12),
      R => \^p_0_in\
    );
\samples_reg[8][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_1_in(13),
      Q => \samples_reg[8]_4\(13),
      R => \^p_0_in\
    );
\samples_reg[8][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_1_in(14),
      Q => \samples_reg[8]_4\(14),
      R => \^p_0_in\
    );
\samples_reg[8][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_1_in(15),
      Q => \samples_reg[8]_4\(15),
      R => \^p_0_in\
    );
\samples_reg[8][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_1_in(16),
      Q => \samples_reg[8]_4\(16),
      R => \^p_0_in\
    );
\samples_reg[8][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_1_in(17),
      Q => \samples_reg[8]_4\(17),
      R => \^p_0_in\
    );
\samples_reg[8][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_1_in(18),
      Q => \samples_reg[8]_4\(18),
      R => \^p_0_in\
    );
\samples_reg[8][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_1_in(19),
      Q => \samples_reg[8]_4\(19),
      R => \^p_0_in\
    );
\samples_reg[8][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_1_in(20),
      Q => \samples_reg[8]_4\(20),
      R => \^p_0_in\
    );
\samples_reg[8][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_1_in(21),
      Q => \samples_reg[8]_4\(21),
      R => \^p_0_in\
    );
\samples_reg[8][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_1_in(22),
      Q => \samples_reg[8]_4\(22),
      R => \^p_0_in\
    );
\samples_reg[8][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_1_in(23),
      Q => \samples_reg[8]_4\(23),
      R => \^p_0_in\
    );
\samples_reg[8][24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_1_in(24),
      Q => \samples_reg[8]_4\(24),
      R => \^p_0_in\
    );
\samples_reg[8][25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_1_in(25),
      Q => \samples_reg[8]_4\(25),
      R => \^p_0_in\
    );
\samples_reg[8][26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_1_in(26),
      Q => \samples_reg[8]_4\(26),
      R => \^p_0_in\
    );
\samples_reg[8][27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_1_in(27),
      Q => \samples_reg[8]_4\(27),
      R => \^p_0_in\
    );
\samples_reg[8][28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_1_in(28),
      Q => \samples_reg[8]_4\(28),
      R => \^p_0_in\
    );
\samples_reg[8][29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_1_in(29),
      Q => \samples_reg[8]_4\(29),
      R => \^p_0_in\
    );
\samples_reg[8][30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_1_in(30),
      Q => \samples_reg[8]_4\(30),
      R => \^p_0_in\
    );
\samples_reg[8][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => data_in(3),
      Q => \samples_reg[8]_4\(3),
      R => \^p_0_in\
    );
\samples_reg[8][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => data_in(4),
      Q => \samples_reg[8]_4\(4),
      R => \^p_0_in\
    );
\samples_reg[8][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => data_in(5),
      Q => \samples_reg[8]_4\(5),
      R => \^p_0_in\
    );
\samples_reg[8][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => data_in(6),
      Q => \samples_reg[8]_4\(6),
      R => \^p_0_in\
    );
\samples_reg[8][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_1_in(7),
      Q => \samples_reg[8]_4\(7),
      R => \^p_0_in\
    );
\samples_reg[8][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_1_in(8),
      Q => \samples_reg[8]_4\(8),
      R => \^p_0_in\
    );
\samples_reg[8][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => p_1_in(9),
      Q => \samples_reg[8]_4\(9),
      R => \^p_0_in\
    );
\samples_reg[9][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__1/i___221_carry_n_4\,
      Q => \samples_reg[9]_5\(10),
      R => \^p_0_in\
    );
\samples_reg[9][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__1/i___221_carry__0_n_7\,
      Q => \samples_reg[9]_5\(11),
      R => \^p_0_in\
    );
\samples_reg[9][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__1/i___221_carry__0_n_6\,
      Q => \samples_reg[9]_5\(12),
      R => \^p_0_in\
    );
\samples_reg[9][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__1/i___221_carry__0_n_5\,
      Q => \samples_reg[9]_5\(13),
      R => \^p_0_in\
    );
\samples_reg[9][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__1/i___221_carry__0_n_4\,
      Q => \samples_reg[9]_5\(14),
      R => \^p_0_in\
    );
\samples_reg[9][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__1/i___221_carry__1_n_7\,
      Q => \samples_reg[9]_5\(15),
      R => \^p_0_in\
    );
\samples_reg[9][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__1/i___221_carry__1_n_6\,
      Q => \samples_reg[9]_5\(16),
      R => \^p_0_in\
    );
\samples_reg[9][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__1/i___221_carry__1_n_5\,
      Q => \samples_reg[9]_5\(17),
      R => \^p_0_in\
    );
\samples_reg[9][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__1/i___221_carry__1_n_4\,
      Q => \samples_reg[9]_5\(18),
      R => \^p_0_in\
    );
\samples_reg[9][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__1/i___221_carry__2_n_7\,
      Q => \samples_reg[9]_5\(19),
      R => \^p_0_in\
    );
\samples_reg[9][1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__1/i__carry_n_6\,
      Q => \samples_reg[9]_5\(1),
      R => \^p_0_in\
    );
\samples_reg[9][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__1/i___221_carry__2_n_6\,
      Q => \samples_reg[9]_5\(20),
      R => \^p_0_in\
    );
\samples_reg[9][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__1/i___221_carry__2_n_5\,
      Q => \samples_reg[9]_5\(21),
      R => \^p_0_in\
    );
\samples_reg[9][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__1/i___221_carry__2_n_4\,
      Q => \samples_reg[9]_5\(22),
      R => \^p_0_in\
    );
\samples_reg[9][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__1/i___221_carry__3_n_7\,
      Q => \samples_reg[9]_5\(23),
      R => \^p_0_in\
    );
\samples_reg[9][24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__1/i___221_carry__3_n_6\,
      Q => \samples_reg[9]_5\(24),
      R => \^p_0_in\
    );
\samples_reg[9][25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__1/i___221_carry__3_n_5\,
      Q => \samples_reg[9]_5\(25),
      R => \^p_0_in\
    );
\samples_reg[9][26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__1/i___221_carry__3_n_4\,
      Q => \samples_reg[9]_5\(26),
      R => \^p_0_in\
    );
\samples_reg[9][27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__1/i___221_carry__4_n_7\,
      Q => \samples_reg[9]_5\(27),
      R => \^p_0_in\
    );
\samples_reg[9][28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__1/i___221_carry__4_n_6\,
      Q => \samples_reg[9]_5\(28),
      R => \^p_0_in\
    );
\samples_reg[9][29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__1/i___221_carry__4_n_5\,
      Q => \samples_reg[9]_5\(29),
      R => \^p_0_in\
    );
\samples_reg[9][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__1/i__carry_n_5\,
      Q => \samples_reg[9]_5\(2),
      R => \^p_0_in\
    );
\samples_reg[9][30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__1/i___221_carry__4_n_4\,
      Q => \samples_reg[9]_5\(30),
      R => \^p_0_in\
    );
\samples_reg[9][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__1/i__carry_n_4\,
      Q => \samples_reg[9]_5\(3),
      R => \^p_0_in\
    );
\samples_reg[9][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__1/i___169_carry_n_7\,
      Q => \samples_reg[9]_5\(4),
      R => \^p_0_in\
    );
\samples_reg[9][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__1/i___169_carry_n_6\,
      Q => \samples_reg[9]_5\(5),
      R => \^p_0_in\
    );
\samples_reg[9][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \samples[9][6]_i_1_n_0\,
      Q => \samples_reg[9]_5\(6),
      R => \^p_0_in\
    );
\samples_reg[9][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__1/i___221_carry_n_7\,
      Q => \samples_reg[9]_5\(7),
      R => \^p_0_in\
    );
\samples_reg[9][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__1/i___221_carry_n_6\,
      Q => \samples_reg[9]_5\(8),
      R => \^p_0_in\
    );
\samples_reg[9][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__1/i___221_carry_n_5\,
      Q => \samples_reg[9]_5\(9),
      R => \^p_0_in\
    );
\sum[0][17]_i_10\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[0]_6\(11),
      I1 => \sum_reg[1]_23\(11),
      O => \sum[0][17]_i_10_n_0\
    );
\sum[0][17]_i_11\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[0]_6\(10),
      I1 => \sum_reg[1]_23\(10),
      O => \sum[0][17]_i_11_n_0\
    );
\sum[0][17]_i_13\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[0]_6\(9),
      I1 => \sum_reg[1]_23\(9),
      O => \sum[0][17]_i_13_n_0\
    );
\sum[0][17]_i_14\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[0]_6\(8),
      I1 => \sum_reg[1]_23\(8),
      O => \sum[0][17]_i_14_n_0\
    );
\sum[0][17]_i_15\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[0]_6\(7),
      I1 => \sum_reg[1]_23\(7),
      O => \sum[0][17]_i_15_n_0\
    );
\sum[0][17]_i_16\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[0]_6\(6),
      I1 => \sum_reg[1]_23\(6),
      O => \sum[0][17]_i_16_n_0\
    );
\sum[0][17]_i_17\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[0]_6\(5),
      I1 => \sum_reg[1]_23\(5),
      O => \sum[0][17]_i_17_n_0\
    );
\sum[0][17]_i_18\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[0]_6\(4),
      I1 => \sum_reg[1]_23\(4),
      O => \sum[0][17]_i_18_n_0\
    );
\sum[0][17]_i_19\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[0]_6\(3),
      I1 => \sum_reg[1]_23\(3),
      O => \sum[0][17]_i_19_n_0\
    );
\sum[0][17]_i_20\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[0]_6\(2),
      I1 => \sum_reg[1]_23\(2),
      O => \sum[0][17]_i_20_n_0\
    );
\sum[0][17]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[0]_6\(17),
      I1 => \sum_reg[1]_23\(17),
      O => \sum[0][17]_i_3_n_0\
    );
\sum[0][17]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[0]_6\(16),
      I1 => \sum_reg[1]_23\(16),
      O => \sum[0][17]_i_4_n_0\
    );
\sum[0][17]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[0]_6\(15),
      I1 => \sum_reg[1]_23\(15),
      O => \sum[0][17]_i_5_n_0\
    );
\sum[0][17]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[0]_6\(14),
      I1 => \sum_reg[1]_23\(14),
      O => \sum[0][17]_i_6_n_0\
    );
\sum[0][17]_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[0]_6\(13),
      I1 => \sum_reg[1]_23\(13),
      O => \sum[0][17]_i_8_n_0\
    );
\sum[0][17]_i_9\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[0]_6\(12),
      I1 => \sum_reg[1]_23\(12),
      O => \sum[0][17]_i_9_n_0\
    );
\sum[0][21]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[0]_6\(21),
      I1 => \sum_reg[1]_23\(21),
      O => \sum[0][21]_i_2_n_0\
    );
\sum[0][21]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[0]_6\(20),
      I1 => \sum_reg[1]_23\(20),
      O => \sum[0][21]_i_3_n_0\
    );
\sum[0][21]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[0]_6\(19),
      I1 => \sum_reg[1]_23\(19),
      O => \sum[0][21]_i_4_n_0\
    );
\sum[0][21]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[0]_6\(18),
      I1 => \sum_reg[1]_23\(18),
      O => \sum[0][21]_i_5_n_0\
    );
\sum[0][25]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \sum_reg[1]_23\(23),
      O => \sum[0][25]_i_2_n_0\
    );
\sum[0][25]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \sum_reg[1]_23\(24),
      I1 => \sum_reg[1]_23\(25),
      O => \sum[0][25]_i_3_n_0\
    );
\sum[0][25]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \sum_reg[1]_23\(23),
      I1 => \sum_reg[1]_23\(24),
      O => \sum[0][25]_i_4_n_0\
    );
\sum[0][25]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[1]_23\(23),
      I1 => \samples_reg[0]_6\(23),
      O => \sum[0][25]_i_5_n_0\
    );
\sum[0][25]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[0]_6\(22),
      I1 => \sum_reg[1]_23\(22),
      O => \sum[0][25]_i_6_n_0\
    );
\sum[0][29]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \sum_reg[1]_23\(28),
      I1 => \sum_reg[1]_23\(29),
      O => \sum[0][29]_i_2_n_0\
    );
\sum[0][29]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \sum_reg[1]_23\(27),
      I1 => \sum_reg[1]_23\(28),
      O => \sum[0][29]_i_3_n_0\
    );
\sum[0][29]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \sum_reg[1]_23\(26),
      I1 => \sum_reg[1]_23\(27),
      O => \sum[0][29]_i_4_n_0\
    );
\sum[0][29]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \sum_reg[1]_23\(25),
      I1 => \sum_reg[1]_23\(26),
      O => \sum[0][29]_i_5_n_0\
    );
\sum[0][31]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \sum_reg[1]_23\(30),
      I1 => \sum_reg[1]_23\(31),
      O => \sum[0][31]_i_2_n_0\
    );
\sum[0][31]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \sum_reg[1]_23\(29),
      I1 => \sum_reg[1]_23\(30),
      O => \sum[0][31]_i_3_n_0\
    );
\sum[9][11]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[10]_15\(11),
      I1 => \samples_reg[9]_5\(11),
      O => \sum[9][11]_i_2_n_0\
    );
\sum[9][11]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[10]_15\(10),
      I1 => \samples_reg[9]_5\(10),
      O => \sum[9][11]_i_3_n_0\
    );
\sum[9][11]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[10]_15\(9),
      I1 => \samples_reg[9]_5\(9),
      O => \sum[9][11]_i_4_n_0\
    );
\sum[9][11]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[10]_15\(8),
      I1 => \samples_reg[9]_5\(8),
      O => \sum[9][11]_i_5_n_0\
    );
\sum[9][15]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[10]_15\(15),
      I1 => \samples_reg[9]_5\(15),
      O => \sum[9][15]_i_2_n_0\
    );
\sum[9][15]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[10]_15\(14),
      I1 => \samples_reg[9]_5\(14),
      O => \sum[9][15]_i_3_n_0\
    );
\sum[9][15]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[10]_15\(13),
      I1 => \samples_reg[9]_5\(13),
      O => \sum[9][15]_i_4_n_0\
    );
\sum[9][15]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[10]_15\(12),
      I1 => \samples_reg[9]_5\(12),
      O => \sum[9][15]_i_5_n_0\
    );
\sum[9][19]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[10]_15\(19),
      I1 => \samples_reg[9]_5\(19),
      O => \sum[9][19]_i_2_n_0\
    );
\sum[9][19]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[10]_15\(18),
      I1 => \samples_reg[9]_5\(18),
      O => \sum[9][19]_i_3_n_0\
    );
\sum[9][19]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[10]_15\(17),
      I1 => \samples_reg[9]_5\(17),
      O => \sum[9][19]_i_4_n_0\
    );
\sum[9][19]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[10]_15\(16),
      I1 => \samples_reg[9]_5\(16),
      O => \sum[9][19]_i_5_n_0\
    );
\sum[9][23]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[10]_15\(23),
      I1 => \samples_reg[9]_5\(23),
      O => \sum[9][23]_i_2_n_0\
    );
\sum[9][23]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[10]_15\(22),
      I1 => \samples_reg[9]_5\(22),
      O => \sum[9][23]_i_3_n_0\
    );
\sum[9][23]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[10]_15\(21),
      I1 => \samples_reg[9]_5\(21),
      O => \sum[9][23]_i_4_n_0\
    );
\sum[9][23]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[10]_15\(20),
      I1 => \samples_reg[9]_5\(20),
      O => \sum[9][23]_i_5_n_0\
    );
\sum[9][27]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[10]_15\(27),
      I1 => \samples_reg[9]_5\(27),
      O => \sum[9][27]_i_2_n_0\
    );
\sum[9][27]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[10]_15\(26),
      I1 => \samples_reg[9]_5\(26),
      O => \sum[9][27]_i_3_n_0\
    );
\sum[9][27]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[10]_15\(25),
      I1 => \samples_reg[9]_5\(25),
      O => \sum[9][27]_i_4_n_0\
    );
\sum[9][27]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[10]_15\(24),
      I1 => \samples_reg[9]_5\(24),
      O => \sum[9][27]_i_5_n_0\
    );
\sum[9][31]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[9]_5\(30),
      I1 => \sum_reg[10]_15\(31),
      O => \sum[9][31]_i_2_n_0\
    );
\sum[9][31]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \samples_reg[9]_5\(30),
      I1 => \sum_reg[10]_15\(30),
      O => \sum[9][31]_i_3_n_0\
    );
\sum[9][31]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[10]_15\(29),
      I1 => \samples_reg[9]_5\(29),
      O => \sum[9][31]_i_4_n_0\
    );
\sum[9][31]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[10]_15\(28),
      I1 => \samples_reg[9]_5\(28),
      O => \sum[9][31]_i_5_n_0\
    );
\sum[9][3]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[10]_15\(3),
      I1 => \samples_reg[9]_5\(3),
      O => \sum[9][3]_i_2_n_0\
    );
\sum[9][3]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[10]_15\(2),
      I1 => \samples_reg[9]_5\(2),
      O => \sum[9][3]_i_3_n_0\
    );
\sum[9][3]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[10]_15\(1),
      I1 => \samples_reg[9]_5\(1),
      O => \sum[9][3]_i_4_n_0\
    );
\sum[9][3]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[10]_15\(0),
      I1 => \samples_reg[0]_6\(2),
      O => \sum[9][3]_i_5_n_0\
    );
\sum[9][7]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[10]_15\(7),
      I1 => \samples_reg[9]_5\(7),
      O => \sum[9][7]_i_2_n_0\
    );
\sum[9][7]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[10]_15\(6),
      I1 => \samples_reg[9]_5\(6),
      O => \sum[9][7]_i_3_n_0\
    );
\sum[9][7]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[10]_15\(5),
      I1 => \samples_reg[9]_5\(5),
      O => \sum[9][7]_i_4_n_0\
    );
\sum[9][7]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \sum_reg[10]_15\(4),
      I1 => \samples_reg[9]_5\(4),
      O => \sum[9][7]_i_5_n_0\
    );
\sum_reg[0][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[0][17]_i_1_n_5\,
      Q => filtered_data(0),
      R => \^p_0_in\
    );
\sum_reg[0][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[0][17]_i_1_n_4\,
      Q => filtered_data(1),
      R => \^p_0_in\
    );
\sum_reg[0][17]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \sum_reg[0][17]_i_2_n_0\,
      CO(3) => \sum_reg[0][17]_i_1_n_0\,
      CO(2) => \sum_reg[0][17]_i_1_n_1\,
      CO(1) => \sum_reg[0][17]_i_1_n_2\,
      CO(0) => \sum_reg[0][17]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \samples_reg[0]_6\(17 downto 14),
      O(3) => \sum_reg[0][17]_i_1_n_4\,
      O(2) => \sum_reg[0][17]_i_1_n_5\,
      O(1 downto 0) => \NLW_sum_reg[0][17]_i_1_O_UNCONNECTED\(1 downto 0),
      S(3) => \sum[0][17]_i_3_n_0\,
      S(2) => \sum[0][17]_i_4_n_0\,
      S(1) => \sum[0][17]_i_5_n_0\,
      S(0) => \sum[0][17]_i_6_n_0\
    );
\sum_reg[0][17]_i_12\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \sum_reg[0][17]_i_12_n_0\,
      CO(2) => \sum_reg[0][17]_i_12_n_1\,
      CO(1) => \sum_reg[0][17]_i_12_n_2\,
      CO(0) => \sum_reg[0][17]_i_12_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \samples_reg[0]_6\(5 downto 2),
      O(3 downto 0) => \NLW_sum_reg[0][17]_i_12_O_UNCONNECTED\(3 downto 0),
      S(3) => \sum[0][17]_i_17_n_0\,
      S(2) => \sum[0][17]_i_18_n_0\,
      S(1) => \sum[0][17]_i_19_n_0\,
      S(0) => \sum[0][17]_i_20_n_0\
    );
\sum_reg[0][17]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \sum_reg[0][17]_i_7_n_0\,
      CO(3) => \sum_reg[0][17]_i_2_n_0\,
      CO(2) => \sum_reg[0][17]_i_2_n_1\,
      CO(1) => \sum_reg[0][17]_i_2_n_2\,
      CO(0) => \sum_reg[0][17]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \samples_reg[0]_6\(13 downto 10),
      O(3 downto 0) => \NLW_sum_reg[0][17]_i_2_O_UNCONNECTED\(3 downto 0),
      S(3) => \sum[0][17]_i_8_n_0\,
      S(2) => \sum[0][17]_i_9_n_0\,
      S(1) => \sum[0][17]_i_10_n_0\,
      S(0) => \sum[0][17]_i_11_n_0\
    );
\sum_reg[0][17]_i_7\: unisim.vcomponents.CARRY4
     port map (
      CI => \sum_reg[0][17]_i_12_n_0\,
      CO(3) => \sum_reg[0][17]_i_7_n_0\,
      CO(2) => \sum_reg[0][17]_i_7_n_1\,
      CO(1) => \sum_reg[0][17]_i_7_n_2\,
      CO(0) => \sum_reg[0][17]_i_7_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \samples_reg[0]_6\(9 downto 6),
      O(3 downto 0) => \NLW_sum_reg[0][17]_i_7_O_UNCONNECTED\(3 downto 0),
      S(3) => \sum[0][17]_i_13_n_0\,
      S(2) => \sum[0][17]_i_14_n_0\,
      S(1) => \sum[0][17]_i_15_n_0\,
      S(0) => \sum[0][17]_i_16_n_0\
    );
\sum_reg[0][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[0][21]_i_1_n_7\,
      Q => filtered_data(2),
      R => \^p_0_in\
    );
\sum_reg[0][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[0][21]_i_1_n_6\,
      Q => filtered_data(3),
      R => \^p_0_in\
    );
\sum_reg[0][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[0][21]_i_1_n_5\,
      Q => filtered_data(4),
      R => \^p_0_in\
    );
\sum_reg[0][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[0][21]_i_1_n_4\,
      Q => filtered_data(5),
      R => \^p_0_in\
    );
\sum_reg[0][21]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \sum_reg[0][17]_i_1_n_0\,
      CO(3) => \sum_reg[0][21]_i_1_n_0\,
      CO(2) => \sum_reg[0][21]_i_1_n_1\,
      CO(1) => \sum_reg[0][21]_i_1_n_2\,
      CO(0) => \sum_reg[0][21]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \samples_reg[0]_6\(21 downto 18),
      O(3) => \sum_reg[0][21]_i_1_n_4\,
      O(2) => \sum_reg[0][21]_i_1_n_5\,
      O(1) => \sum_reg[0][21]_i_1_n_6\,
      O(0) => \sum_reg[0][21]_i_1_n_7\,
      S(3) => \sum[0][21]_i_2_n_0\,
      S(2) => \sum[0][21]_i_3_n_0\,
      S(1) => \sum[0][21]_i_4_n_0\,
      S(0) => \sum[0][21]_i_5_n_0\
    );
\sum_reg[0][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[0][25]_i_1_n_7\,
      Q => filtered_data(6),
      R => \^p_0_in\
    );
\sum_reg[0][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[0][25]_i_1_n_6\,
      Q => filtered_data(7),
      R => \^p_0_in\
    );
\sum_reg[0][24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[0][25]_i_1_n_5\,
      Q => filtered_data(8),
      R => \^p_0_in\
    );
\sum_reg[0][25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[0][25]_i_1_n_4\,
      Q => filtered_data(9),
      R => \^p_0_in\
    );
\sum_reg[0][25]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \sum_reg[0][21]_i_1_n_0\,
      CO(3) => \sum_reg[0][25]_i_1_n_0\,
      CO(2) => \sum_reg[0][25]_i_1_n_1\,
      CO(1) => \sum_reg[0][25]_i_1_n_2\,
      CO(0) => \sum_reg[0][25]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => \sum_reg[1]_23\(24 downto 23),
      DI(1) => \sum[0][25]_i_2_n_0\,
      DI(0) => \samples_reg[0]_6\(22),
      O(3) => \sum_reg[0][25]_i_1_n_4\,
      O(2) => \sum_reg[0][25]_i_1_n_5\,
      O(1) => \sum_reg[0][25]_i_1_n_6\,
      O(0) => \sum_reg[0][25]_i_1_n_7\,
      S(3) => \sum[0][25]_i_3_n_0\,
      S(2) => \sum[0][25]_i_4_n_0\,
      S(1) => \sum[0][25]_i_5_n_0\,
      S(0) => \sum[0][25]_i_6_n_0\
    );
\sum_reg[0][26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[0][29]_i_1_n_7\,
      Q => filtered_data(10),
      R => \^p_0_in\
    );
\sum_reg[0][27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[0][29]_i_1_n_6\,
      Q => filtered_data(11),
      R => \^p_0_in\
    );
\sum_reg[0][28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[0][29]_i_1_n_5\,
      Q => filtered_data(12),
      R => \^p_0_in\
    );
\sum_reg[0][29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[0][29]_i_1_n_4\,
      Q => filtered_data(13),
      R => \^p_0_in\
    );
\sum_reg[0][29]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \sum_reg[0][25]_i_1_n_0\,
      CO(3) => \sum_reg[0][29]_i_1_n_0\,
      CO(2) => \sum_reg[0][29]_i_1_n_1\,
      CO(1) => \sum_reg[0][29]_i_1_n_2\,
      CO(0) => \sum_reg[0][29]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[1]_23\(28 downto 25),
      O(3) => \sum_reg[0][29]_i_1_n_4\,
      O(2) => \sum_reg[0][29]_i_1_n_5\,
      O(1) => \sum_reg[0][29]_i_1_n_6\,
      O(0) => \sum_reg[0][29]_i_1_n_7\,
      S(3) => \sum[0][29]_i_2_n_0\,
      S(2) => \sum[0][29]_i_3_n_0\,
      S(1) => \sum[0][29]_i_4_n_0\,
      S(0) => \sum[0][29]_i_5_n_0\
    );
\sum_reg[0][30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[0][31]_i_1_n_7\,
      Q => filtered_data(14),
      R => \^p_0_in\
    );
\sum_reg[0][31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[0][31]_i_1_n_6\,
      Q => filtered_data(15),
      R => \^p_0_in\
    );
\sum_reg[0][31]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \sum_reg[0][29]_i_1_n_0\,
      CO(3 downto 1) => \NLW_sum_reg[0][31]_i_1_CO_UNCONNECTED\(3 downto 1),
      CO(0) => \sum_reg[0][31]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => \sum_reg[1]_23\(29),
      O(3 downto 2) => \NLW_sum_reg[0][31]_i_1_O_UNCONNECTED\(3 downto 2),
      O(1) => \sum_reg[0][31]_i_1_n_6\,
      O(0) => \sum_reg[0][31]_i_1_n_7\,
      S(3 downto 2) => B"00",
      S(1) => \sum[0][31]_i_2_n_0\,
      S(0) => \sum[0][31]_i_3_n_0\
    );
\sum_reg[10][0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__40/i__carry_n_7\,
      Q => \sum_reg[10]_15\(0),
      R => \^p_0_in\
    );
\sum_reg[10][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__40/i__carry__1_n_5\,
      Q => \sum_reg[10]_15\(10),
      R => \^p_0_in\
    );
\sum_reg[10][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__40/i__carry__1_n_4\,
      Q => \sum_reg[10]_15\(11),
      R => \^p_0_in\
    );
\sum_reg[10][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__40/i__carry__2_n_7\,
      Q => \sum_reg[10]_15\(12),
      R => \^p_0_in\
    );
\sum_reg[10][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__40/i__carry__2_n_6\,
      Q => \sum_reg[10]_15\(13),
      R => \^p_0_in\
    );
\sum_reg[10][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__40/i__carry__2_n_5\,
      Q => \sum_reg[10]_15\(14),
      R => \^p_0_in\
    );
\sum_reg[10][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__40/i__carry__2_n_4\,
      Q => \sum_reg[10]_15\(15),
      R => \^p_0_in\
    );
\sum_reg[10][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__40/i__carry__3_n_7\,
      Q => \sum_reg[10]_15\(16),
      R => \^p_0_in\
    );
\sum_reg[10][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__40/i__carry__3_n_6\,
      Q => \sum_reg[10]_15\(17),
      R => \^p_0_in\
    );
\sum_reg[10][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__40/i__carry__3_n_5\,
      Q => \sum_reg[10]_15\(18),
      R => \^p_0_in\
    );
\sum_reg[10][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__40/i__carry__3_n_4\,
      Q => \sum_reg[10]_15\(19),
      R => \^p_0_in\
    );
\sum_reg[10][1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__40/i__carry_n_6\,
      Q => \sum_reg[10]_15\(1),
      R => \^p_0_in\
    );
\sum_reg[10][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__40/i__carry__4_n_7\,
      Q => \sum_reg[10]_15\(20),
      R => \^p_0_in\
    );
\sum_reg[10][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__40/i__carry__4_n_6\,
      Q => \sum_reg[10]_15\(21),
      R => \^p_0_in\
    );
\sum_reg[10][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__40/i__carry__4_n_5\,
      Q => \sum_reg[10]_15\(22),
      R => \^p_0_in\
    );
\sum_reg[10][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__40/i__carry__4_n_4\,
      Q => \sum_reg[10]_15\(23),
      R => \^p_0_in\
    );
\sum_reg[10][24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__40/i__carry__5_n_7\,
      Q => \sum_reg[10]_15\(24),
      R => \^p_0_in\
    );
\sum_reg[10][25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__40/i__carry__5_n_6\,
      Q => \sum_reg[10]_15\(25),
      R => \^p_0_in\
    );
\sum_reg[10][26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__40/i__carry__5_n_5\,
      Q => \sum_reg[10]_15\(26),
      R => \^p_0_in\
    );
\sum_reg[10][27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__40/i__carry__5_n_4\,
      Q => \sum_reg[10]_15\(27),
      R => \^p_0_in\
    );
\sum_reg[10][28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__40/i__carry__6_n_7\,
      Q => \sum_reg[10]_15\(28),
      R => \^p_0_in\
    );
\sum_reg[10][29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__40/i__carry__6_n_6\,
      Q => \sum_reg[10]_15\(29),
      R => \^p_0_in\
    );
\sum_reg[10][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__40/i__carry_n_5\,
      Q => \sum_reg[10]_15\(2),
      R => \^p_0_in\
    );
\sum_reg[10][30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__40/i__carry__6_n_5\,
      Q => \sum_reg[10]_15\(30),
      R => \^p_0_in\
    );
\sum_reg[10][31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__40/i__carry__6_n_4\,
      Q => \sum_reg[10]_15\(31),
      R => \^p_0_in\
    );
\sum_reg[10][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__40/i__carry_n_4\,
      Q => \sum_reg[10]_15\(3),
      R => \^p_0_in\
    );
\sum_reg[10][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__40/i__carry__0_n_7\,
      Q => \sum_reg[10]_15\(4),
      R => \^p_0_in\
    );
\sum_reg[10][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__40/i__carry__0_n_6\,
      Q => \sum_reg[10]_15\(5),
      R => \^p_0_in\
    );
\sum_reg[10][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__40/i__carry__0_n_5\,
      Q => \sum_reg[10]_15\(6),
      R => \^p_0_in\
    );
\sum_reg[10][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__40/i__carry__0_n_4\,
      Q => \sum_reg[10]_15\(7),
      R => \^p_0_in\
    );
\sum_reg[10][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__40/i__carry__1_n_7\,
      Q => \sum_reg[10]_15\(8),
      R => \^p_0_in\
    );
\sum_reg[10][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__40/i__carry__1_n_6\,
      Q => \sum_reg[10]_15\(9),
      R => \^p_0_in\
    );
\sum_reg[11][0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => sum_reg_gate_n_0,
      Q => \sum_reg[11]_0\(0),
      R => \^p_0_in\
    );
\sum_reg[11][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[12]_14\(10),
      Q => \sum_reg[11]_0\(10),
      R => \^p_0_in\
    );
\sum_reg[11][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[12]_14\(11),
      Q => \sum_reg[11]_0\(11),
      R => \^p_0_in\
    );
\sum_reg[11][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[12]_14\(12),
      Q => \sum_reg[11]_0\(12),
      R => \^p_0_in\
    );
\sum_reg[11][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[12]_14\(13),
      Q => \sum_reg[11]_0\(13),
      R => \^p_0_in\
    );
\sum_reg[11][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[12]_14\(14),
      Q => \sum_reg[11]_0\(14),
      R => \^p_0_in\
    );
\sum_reg[11][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[12]_14\(15),
      Q => \sum_reg[11]_0\(15),
      R => \^p_0_in\
    );
\sum_reg[11][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[12]_14\(16),
      Q => \sum_reg[11]_0\(16),
      R => \^p_0_in\
    );
\sum_reg[11][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[12]_14\(17),
      Q => \sum_reg[11]_0\(17),
      R => \^p_0_in\
    );
\sum_reg[11][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[12]_14\(18),
      Q => \sum_reg[11]_0\(18),
      R => \^p_0_in\
    );
\sum_reg[11][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[12]_14\(19),
      Q => \sum_reg[11]_0\(19),
      R => \^p_0_in\
    );
\sum_reg[11][1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[12]_14\(1),
      Q => \sum_reg[11]_0\(1),
      R => \^p_0_in\
    );
\sum_reg[11][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[12]_14\(20),
      Q => \sum_reg[11]_0\(20),
      R => \^p_0_in\
    );
\sum_reg[11][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[12]_14\(21),
      Q => \sum_reg[11]_0\(21),
      R => \^p_0_in\
    );
\sum_reg[11][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[12]_14\(22),
      Q => \sum_reg[11]_0\(22),
      R => \^p_0_in\
    );
\sum_reg[11][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[12]_14\(23),
      Q => \sum_reg[11]_0\(23),
      R => \^p_0_in\
    );
\sum_reg[11][24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[12]_14\(24),
      Q => \sum_reg[11]_0\(24),
      R => \^p_0_in\
    );
\sum_reg[11][25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[12]_14\(25),
      Q => \sum_reg[11]_0\(25),
      R => \^p_0_in\
    );
\sum_reg[11][26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[12]_14\(26),
      Q => \sum_reg[11]_0\(26),
      R => \^p_0_in\
    );
\sum_reg[11][27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[12]_14\(27),
      Q => \sum_reg[11]_0\(27),
      R => \^p_0_in\
    );
\sum_reg[11][28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[12]_14\(28),
      Q => \sum_reg[11]_0\(28),
      R => \^p_0_in\
    );
\sum_reg[11][29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[12]_14\(29),
      Q => \sum_reg[11]_0\(29),
      R => \^p_0_in\
    );
\sum_reg[11][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[12]_14\(2),
      Q => \sum_reg[11]_0\(2),
      R => \^p_0_in\
    );
\sum_reg[11][30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[12]_14\(30),
      Q => \sum_reg[11]_0\(30),
      R => \^p_0_in\
    );
\sum_reg[11][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[12]_14\(3),
      Q => \sum_reg[11]_0\(3),
      R => \^p_0_in\
    );
\sum_reg[11][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[12]_14\(4),
      Q => \sum_reg[11]_0\(4),
      R => \^p_0_in\
    );
\sum_reg[11][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[12]_14\(5),
      Q => \sum_reg[11]_0\(5),
      R => \^p_0_in\
    );
\sum_reg[11][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[12]_14\(6),
      Q => \sum_reg[11]_0\(6),
      R => \^p_0_in\
    );
\sum_reg[11][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[12]_14\(7),
      Q => \sum_reg[11]_0\(7),
      R => \^p_0_in\
    );
\sum_reg[11][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[12]_14\(8),
      Q => \sum_reg[11]_0\(8),
      R => \^p_0_in\
    );
\sum_reg[11][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[12]_14\(9),
      Q => \sum_reg[11]_0\(9),
      R => \^p_0_in\
    );
\sum_reg[12][0]_inst_fir_filter_inst_sum_reg_r_1\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[13][0]_srl2___inst_fir_filter_inst_sum_reg_r_0_n_0\,
      Q => \sum_reg[12][0]_inst_fir_filter_inst_sum_reg_r_1_n_0\,
      R => '0'
    );
\sum_reg[12][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__38/i__carry__1_n_6\,
      Q => \sum_reg[12]_14\(10),
      R => \^p_0_in\
    );
\sum_reg[12][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__38/i__carry__1_n_5\,
      Q => \sum_reg[12]_14\(11),
      R => \^p_0_in\
    );
\sum_reg[12][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__38/i__carry__1_n_4\,
      Q => \sum_reg[12]_14\(12),
      R => \^p_0_in\
    );
\sum_reg[12][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__38/i__carry__2_n_7\,
      Q => \sum_reg[12]_14\(13),
      R => \^p_0_in\
    );
\sum_reg[12][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__38/i__carry__2_n_6\,
      Q => \sum_reg[12]_14\(14),
      R => \^p_0_in\
    );
\sum_reg[12][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__38/i__carry__2_n_5\,
      Q => \sum_reg[12]_14\(15),
      R => \^p_0_in\
    );
\sum_reg[12][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__38/i__carry__2_n_4\,
      Q => \sum_reg[12]_14\(16),
      R => \^p_0_in\
    );
\sum_reg[12][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__38/i__carry__3_n_7\,
      Q => \sum_reg[12]_14\(17),
      R => \^p_0_in\
    );
\sum_reg[12][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__38/i__carry__3_n_6\,
      Q => \sum_reg[12]_14\(18),
      R => \^p_0_in\
    );
\sum_reg[12][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__38/i__carry__3_n_5\,
      Q => \sum_reg[12]_14\(19),
      R => \^p_0_in\
    );
\sum_reg[12][1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__38/i__carry_n_7\,
      Q => \sum_reg[12]_14\(1),
      R => \^p_0_in\
    );
\sum_reg[12][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__38/i__carry__3_n_4\,
      Q => \sum_reg[12]_14\(20),
      R => \^p_0_in\
    );
\sum_reg[12][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__38/i__carry__4_n_7\,
      Q => \sum_reg[12]_14\(21),
      R => \^p_0_in\
    );
\sum_reg[12][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__38/i__carry__4_n_6\,
      Q => \sum_reg[12]_14\(22),
      R => \^p_0_in\
    );
\sum_reg[12][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__38/i__carry__4_n_5\,
      Q => \sum_reg[12]_14\(23),
      R => \^p_0_in\
    );
\sum_reg[12][24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__38/i__carry__4_n_4\,
      Q => \sum_reg[12]_14\(24),
      R => \^p_0_in\
    );
\sum_reg[12][25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__38/i__carry__5_n_7\,
      Q => \sum_reg[12]_14\(25),
      R => \^p_0_in\
    );
\sum_reg[12][26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__38/i__carry__5_n_6\,
      Q => \sum_reg[12]_14\(26),
      R => \^p_0_in\
    );
\sum_reg[12][27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__38/i__carry__5_n_5\,
      Q => \sum_reg[12]_14\(27),
      R => \^p_0_in\
    );
\sum_reg[12][28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__38/i__carry__5_n_4\,
      Q => \sum_reg[12]_14\(28),
      R => \^p_0_in\
    );
\sum_reg[12][29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__38/i__carry__6_n_7\,
      Q => \sum_reg[12]_14\(29),
      R => \^p_0_in\
    );
\sum_reg[12][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__38/i__carry_n_6\,
      Q => \sum_reg[12]_14\(2),
      R => \^p_0_in\
    );
\sum_reg[12][30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__38/i__carry__6_n_6\,
      Q => \sum_reg[12]_14\(30),
      R => \^p_0_in\
    );
\sum_reg[12][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__38/i__carry_n_5\,
      Q => \sum_reg[12]_14\(3),
      R => \^p_0_in\
    );
\sum_reg[12][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__38/i__carry_n_4\,
      Q => \sum_reg[12]_14\(4),
      R => \^p_0_in\
    );
\sum_reg[12][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__38/i__carry__0_n_7\,
      Q => \sum_reg[12]_14\(5),
      R => \^p_0_in\
    );
\sum_reg[12][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__38/i__carry__0_n_6\,
      Q => \sum_reg[12]_14\(6),
      R => \^p_0_in\
    );
\sum_reg[12][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__38/i__carry__0_n_5\,
      Q => \sum_reg[12]_14\(7),
      R => \^p_0_in\
    );
\sum_reg[12][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__38/i__carry__0_n_4\,
      Q => \sum_reg[12]_14\(8),
      R => \^p_0_in\
    );
\sum_reg[12][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__38/i__carry__1_n_7\,
      Q => \sum_reg[12]_14\(9),
      R => \^p_0_in\
    );
\sum_reg[13][0]_srl2___inst_fir_filter_inst_sum_reg_r_0\: unisim.vcomponents.SRL16E
     port map (
      A0 => '1',
      A1 => '0',
      A2 => '0',
      A3 => '0',
      CE => din_rdy_posedge,
      CLK => clk,
      D => \p_0_out_inferred__36/i__carry_n_7\,
      Q => \sum_reg[13][0]_srl2___inst_fir_filter_inst_sum_reg_r_0_n_0\
    );
\sum_reg[13][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[14]_12\(10),
      Q => \sum_reg[13]_13\(10),
      R => \^p_0_in\
    );
\sum_reg[13][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[14]_12\(11),
      Q => \sum_reg[13]_13\(11),
      R => \^p_0_in\
    );
\sum_reg[13][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[14]_12\(12),
      Q => \sum_reg[13]_13\(12),
      R => \^p_0_in\
    );
\sum_reg[13][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[14]_12\(13),
      Q => \sum_reg[13]_13\(13),
      R => \^p_0_in\
    );
\sum_reg[13][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[14]_12\(14),
      Q => \sum_reg[13]_13\(14),
      R => \^p_0_in\
    );
\sum_reg[13][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[14]_12\(15),
      Q => \sum_reg[13]_13\(15),
      R => \^p_0_in\
    );
\sum_reg[13][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[14]_12\(16),
      Q => \sum_reg[13]_13\(16),
      R => \^p_0_in\
    );
\sum_reg[13][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[14]_12\(17),
      Q => \sum_reg[13]_13\(17),
      R => \^p_0_in\
    );
\sum_reg[13][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[14]_12\(18),
      Q => \sum_reg[13]_13\(18),
      R => \^p_0_in\
    );
\sum_reg[13][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[14]_12\(19),
      Q => \sum_reg[13]_13\(19),
      R => \^p_0_in\
    );
\sum_reg[13][1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[14]_12\(1),
      Q => \sum_reg[13]_13\(1),
      R => \^p_0_in\
    );
\sum_reg[13][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[14]_12\(20),
      Q => \sum_reg[13]_13\(20),
      R => \^p_0_in\
    );
\sum_reg[13][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[14]_12\(21),
      Q => \sum_reg[13]_13\(21),
      R => \^p_0_in\
    );
\sum_reg[13][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[14]_12\(22),
      Q => \sum_reg[13]_13\(22),
      R => \^p_0_in\
    );
\sum_reg[13][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[14]_12\(23),
      Q => \sum_reg[13]_13\(23),
      R => \^p_0_in\
    );
\sum_reg[13][24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[14]_12\(24),
      Q => \sum_reg[13]_13\(24),
      R => \^p_0_in\
    );
\sum_reg[13][25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[14]_12\(25),
      Q => \sum_reg[13]_13\(25),
      R => \^p_0_in\
    );
\sum_reg[13][26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[14]_12\(26),
      Q => \sum_reg[13]_13\(26),
      R => \^p_0_in\
    );
\sum_reg[13][27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[14]_12\(27),
      Q => \sum_reg[13]_13\(27),
      R => \^p_0_in\
    );
\sum_reg[13][28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[14]_12\(28),
      Q => \sum_reg[13]_13\(28),
      R => \^p_0_in\
    );
\sum_reg[13][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[14]_12\(2),
      Q => \sum_reg[13]_13\(2),
      R => \^p_0_in\
    );
\sum_reg[13][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[14]_12\(3),
      Q => \sum_reg[13]_13\(3),
      R => \^p_0_in\
    );
\sum_reg[13][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[14]_12\(4),
      Q => \sum_reg[13]_13\(4),
      R => \^p_0_in\
    );
\sum_reg[13][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[14]_12\(5),
      Q => \sum_reg[13]_13\(5),
      R => \^p_0_in\
    );
\sum_reg[13][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[14]_12\(6),
      Q => \sum_reg[13]_13\(6),
      R => \^p_0_in\
    );
\sum_reg[13][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[14]_12\(7),
      Q => \sum_reg[13]_13\(7),
      R => \^p_0_in\
    );
\sum_reg[13][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[14]_12\(8),
      Q => \sum_reg[13]_13\(8),
      R => \^p_0_in\
    );
\sum_reg[13][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[14]_12\(9),
      Q => \sum_reg[13]_13\(9),
      R => \^p_0_in\
    );
\sum_reg[14][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__36/i__carry__1_n_5\,
      Q => \sum_reg[14]_12\(10),
      R => \^p_0_in\
    );
\sum_reg[14][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__36/i__carry__1_n_4\,
      Q => \sum_reg[14]_12\(11),
      R => \^p_0_in\
    );
\sum_reg[14][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__36/i__carry__2_n_7\,
      Q => \sum_reg[14]_12\(12),
      R => \^p_0_in\
    );
\sum_reg[14][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__36/i__carry__2_n_6\,
      Q => \sum_reg[14]_12\(13),
      R => \^p_0_in\
    );
\sum_reg[14][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__36/i__carry__2_n_5\,
      Q => \sum_reg[14]_12\(14),
      R => \^p_0_in\
    );
\sum_reg[14][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__36/i__carry__2_n_4\,
      Q => \sum_reg[14]_12\(15),
      R => \^p_0_in\
    );
\sum_reg[14][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__36/i__carry__3_n_7\,
      Q => \sum_reg[14]_12\(16),
      R => \^p_0_in\
    );
\sum_reg[14][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__36/i__carry__3_n_6\,
      Q => \sum_reg[14]_12\(17),
      R => \^p_0_in\
    );
\sum_reg[14][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__36/i__carry__3_n_5\,
      Q => \sum_reg[14]_12\(18),
      R => \^p_0_in\
    );
\sum_reg[14][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__36/i__carry__3_n_4\,
      Q => \sum_reg[14]_12\(19),
      R => \^p_0_in\
    );
\sum_reg[14][1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__36/i__carry_n_6\,
      Q => \sum_reg[14]_12\(1),
      R => \^p_0_in\
    );
\sum_reg[14][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__36/i__carry__4_n_7\,
      Q => \sum_reg[14]_12\(20),
      R => \^p_0_in\
    );
\sum_reg[14][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__36/i__carry__4_n_6\,
      Q => \sum_reg[14]_12\(21),
      R => \^p_0_in\
    );
\sum_reg[14][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__36/i__carry__4_n_5\,
      Q => \sum_reg[14]_12\(22),
      R => \^p_0_in\
    );
\sum_reg[14][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__36/i__carry__4_n_4\,
      Q => \sum_reg[14]_12\(23),
      R => \^p_0_in\
    );
\sum_reg[14][24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__36/i__carry__5_n_7\,
      Q => \sum_reg[14]_12\(24),
      R => \^p_0_in\
    );
\sum_reg[14][25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__36/i__carry__5_n_6\,
      Q => \sum_reg[14]_12\(25),
      R => \^p_0_in\
    );
\sum_reg[14][26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__36/i__carry__5_n_5\,
      Q => \sum_reg[14]_12\(26),
      R => \^p_0_in\
    );
\sum_reg[14][27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__36/i__carry__5_n_4\,
      Q => \sum_reg[14]_12\(27),
      R => \^p_0_in\
    );
\sum_reg[14][28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__36/i__carry__6_n_7\,
      Q => \sum_reg[14]_12\(28),
      R => \^p_0_in\
    );
\sum_reg[14][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__36/i__carry_n_5\,
      Q => \sum_reg[14]_12\(2),
      R => \^p_0_in\
    );
\sum_reg[14][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__36/i__carry_n_4\,
      Q => \sum_reg[14]_12\(3),
      R => \^p_0_in\
    );
\sum_reg[14][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__36/i__carry__0_n_7\,
      Q => \sum_reg[14]_12\(4),
      R => \^p_0_in\
    );
\sum_reg[14][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__36/i__carry__0_n_6\,
      Q => \sum_reg[14]_12\(5),
      R => \^p_0_in\
    );
\sum_reg[14][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__36/i__carry__0_n_5\,
      Q => \sum_reg[14]_12\(6),
      R => \^p_0_in\
    );
\sum_reg[14][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__36/i__carry__0_n_4\,
      Q => \sum_reg[14]_12\(7),
      R => \^p_0_in\
    );
\sum_reg[14][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__36/i__carry__1_n_7\,
      Q => \sum_reg[14]_12\(8),
      R => \^p_0_in\
    );
\sum_reg[14][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__36/i__carry__1_n_6\,
      Q => \sum_reg[14]_12\(9),
      R => \^p_0_in\
    );
\sum_reg[15][0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[16]_10\(0),
      Q => \sum_reg[15]_11\(0),
      R => \^p_0_in\
    );
\sum_reg[15][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[16]_10\(10),
      Q => \sum_reg[15]_11\(10),
      R => \^p_0_in\
    );
\sum_reg[15][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[16]_10\(11),
      Q => \sum_reg[15]_11\(11),
      R => \^p_0_in\
    );
\sum_reg[15][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[16]_10\(12),
      Q => \sum_reg[15]_11\(12),
      R => \^p_0_in\
    );
\sum_reg[15][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[16]_10\(13),
      Q => \sum_reg[15]_11\(13),
      R => \^p_0_in\
    );
\sum_reg[15][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[16]_10\(14),
      Q => \sum_reg[15]_11\(14),
      R => \^p_0_in\
    );
\sum_reg[15][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[16]_10\(15),
      Q => \sum_reg[15]_11\(15),
      R => \^p_0_in\
    );
\sum_reg[15][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[16]_10\(16),
      Q => \sum_reg[15]_11\(16),
      R => \^p_0_in\
    );
\sum_reg[15][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[16]_10\(17),
      Q => \sum_reg[15]_11\(17),
      R => \^p_0_in\
    );
\sum_reg[15][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[16]_10\(18),
      Q => \sum_reg[15]_11\(18),
      R => \^p_0_in\
    );
\sum_reg[15][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[16]_10\(19),
      Q => \sum_reg[15]_11\(19),
      R => \^p_0_in\
    );
\sum_reg[15][1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[16]_10\(1),
      Q => \sum_reg[15]_11\(1),
      R => \^p_0_in\
    );
\sum_reg[15][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[16]_10\(20),
      Q => \sum_reg[15]_11\(20),
      R => \^p_0_in\
    );
\sum_reg[15][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[16]_10\(21),
      Q => \sum_reg[15]_11\(21),
      R => \^p_0_in\
    );
\sum_reg[15][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[16]_10\(22),
      Q => \sum_reg[15]_11\(22),
      R => \^p_0_in\
    );
\sum_reg[15][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[16]_10\(23),
      Q => \sum_reg[15]_11\(23),
      R => \^p_0_in\
    );
\sum_reg[15][24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[16]_10\(24),
      Q => \sum_reg[15]_11\(24),
      R => \^p_0_in\
    );
\sum_reg[15][25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[16]_10\(25),
      Q => \sum_reg[15]_11\(25),
      R => \^p_0_in\
    );
\sum_reg[15][26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[16]_10\(26),
      Q => \sum_reg[15]_11\(26),
      R => \^p_0_in\
    );
\sum_reg[15][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[16]_10\(2),
      Q => \sum_reg[15]_11\(2),
      R => \^p_0_in\
    );
\sum_reg[15][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[16]_10\(3),
      Q => \sum_reg[15]_11\(3),
      R => \^p_0_in\
    );
\sum_reg[15][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[16]_10\(4),
      Q => \sum_reg[15]_11\(4),
      R => \^p_0_in\
    );
\sum_reg[15][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[16]_10\(5),
      Q => \sum_reg[15]_11\(5),
      R => \^p_0_in\
    );
\sum_reg[15][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[16]_10\(6),
      Q => \sum_reg[15]_11\(6),
      R => \^p_0_in\
    );
\sum_reg[15][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[16]_10\(7),
      Q => \sum_reg[15]_11\(7),
      R => \^p_0_in\
    );
\sum_reg[15][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[16]_10\(8),
      Q => \sum_reg[15]_11\(8),
      R => \^p_0_in\
    );
\sum_reg[15][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[16]_10\(9),
      Q => \sum_reg[15]_11\(9),
      R => \^p_0_in\
    );
\sum_reg[16][0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \samples_reg[2]_9\(0),
      Q => \sum_reg[16]_10\(0),
      R => \^p_0_in\
    );
\sum_reg[16][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__34/i__carry__1_n_7\,
      Q => \sum_reg[16]_10\(10),
      R => \^p_0_in\
    );
\sum_reg[16][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__34/i__carry__1_n_6\,
      Q => \sum_reg[16]_10\(11),
      R => \^p_0_in\
    );
\sum_reg[16][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__34/i__carry__1_n_5\,
      Q => \sum_reg[16]_10\(12),
      R => \^p_0_in\
    );
\sum_reg[16][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__34/i__carry__1_n_4\,
      Q => \sum_reg[16]_10\(13),
      R => \^p_0_in\
    );
\sum_reg[16][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__34/i__carry__2_n_7\,
      Q => \sum_reg[16]_10\(14),
      R => \^p_0_in\
    );
\sum_reg[16][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__34/i__carry__2_n_6\,
      Q => \sum_reg[16]_10\(15),
      R => \^p_0_in\
    );
\sum_reg[16][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__34/i__carry__2_n_5\,
      Q => \sum_reg[16]_10\(16),
      R => \^p_0_in\
    );
\sum_reg[16][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__34/i__carry__2_n_4\,
      Q => \sum_reg[16]_10\(17),
      R => \^p_0_in\
    );
\sum_reg[16][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__34/i__carry__3_n_7\,
      Q => \sum_reg[16]_10\(18),
      R => \^p_0_in\
    );
\sum_reg[16][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__34/i__carry__3_n_6\,
      Q => \sum_reg[16]_10\(19),
      R => \^p_0_in\
    );
\sum_reg[16][1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \samples_reg[2]_9\(1),
      Q => \sum_reg[16]_10\(1),
      R => \^p_0_in\
    );
\sum_reg[16][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__34/i__carry__3_n_5\,
      Q => \sum_reg[16]_10\(20),
      R => \^p_0_in\
    );
\sum_reg[16][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__34/i__carry__3_n_4\,
      Q => \sum_reg[16]_10\(21),
      R => \^p_0_in\
    );
\sum_reg[16][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__34/i__carry__4_n_7\,
      Q => \sum_reg[16]_10\(22),
      R => \^p_0_in\
    );
\sum_reg[16][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__34/i__carry__4_n_6\,
      Q => \sum_reg[16]_10\(23),
      R => \^p_0_in\
    );
\sum_reg[16][24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__34/i__carry__4_n_5\,
      Q => \sum_reg[16]_10\(24),
      R => \^p_0_in\
    );
\sum_reg[16][25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__34/i__carry__4_n_4\,
      Q => \sum_reg[16]_10\(25),
      R => \^p_0_in\
    );
\sum_reg[16][26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__34/i__carry__5_n_7\,
      Q => \sum_reg[16]_10\(26),
      R => \^p_0_in\
    );
\sum_reg[16][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__34/i__carry_n_7\,
      Q => \sum_reg[16]_10\(2),
      R => \^p_0_in\
    );
\sum_reg[16][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__34/i__carry_n_6\,
      Q => \sum_reg[16]_10\(3),
      R => \^p_0_in\
    );
\sum_reg[16][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__34/i__carry_n_5\,
      Q => \sum_reg[16]_10\(4),
      R => \^p_0_in\
    );
\sum_reg[16][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__34/i__carry_n_4\,
      Q => \sum_reg[16]_10\(5),
      R => \^p_0_in\
    );
\sum_reg[16][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__34/i__carry__0_n_7\,
      Q => \sum_reg[16]_10\(6),
      R => \^p_0_in\
    );
\sum_reg[16][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__34/i__carry__0_n_6\,
      Q => \sum_reg[16]_10\(7),
      R => \^p_0_in\
    );
\sum_reg[16][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__34/i__carry__0_n_5\,
      Q => \sum_reg[16]_10\(8),
      R => \^p_0_in\
    );
\sum_reg[16][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__34/i__carry__0_n_4\,
      Q => \sum_reg[16]_10\(9),
      R => \^p_0_in\
    );
\sum_reg[17][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[18]_7\(10),
      Q => \sum_reg[17]_8\(10),
      R => \^p_0_in\
    );
\sum_reg[17][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[18]_7\(11),
      Q => \sum_reg[17]_8\(11),
      R => \^p_0_in\
    );
\sum_reg[17][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[18]_7\(12),
      Q => \sum_reg[17]_8\(12),
      R => \^p_0_in\
    );
\sum_reg[17][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[18]_7\(13),
      Q => \sum_reg[17]_8\(13),
      R => \^p_0_in\
    );
\sum_reg[17][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[18]_7\(14),
      Q => \sum_reg[17]_8\(14),
      R => \^p_0_in\
    );
\sum_reg[17][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[18]_7\(15),
      Q => \sum_reg[17]_8\(15),
      R => \^p_0_in\
    );
\sum_reg[17][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[18]_7\(16),
      Q => \sum_reg[17]_8\(16),
      R => \^p_0_in\
    );
\sum_reg[17][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[18]_7\(17),
      Q => \sum_reg[17]_8\(17),
      R => \^p_0_in\
    );
\sum_reg[17][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[18]_7\(18),
      Q => \sum_reg[17]_8\(18),
      R => \^p_0_in\
    );
\sum_reg[17][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[18]_7\(19),
      Q => \sum_reg[17]_8\(19),
      R => \^p_0_in\
    );
\sum_reg[17][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[18]_7\(20),
      Q => \sum_reg[17]_8\(20),
      R => \^p_0_in\
    );
\sum_reg[17][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[18]_7\(21),
      Q => \sum_reg[17]_8\(21),
      R => \^p_0_in\
    );
\sum_reg[17][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[18]_7\(22),
      Q => \sum_reg[17]_8\(22),
      R => \^p_0_in\
    );
\sum_reg[17][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[18]_7\(23),
      Q => \sum_reg[17]_8\(23),
      R => \^p_0_in\
    );
\sum_reg[17][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[18]_7\(2),
      Q => \sum_reg[17]_8\(2),
      R => \^p_0_in\
    );
\sum_reg[17][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[18]_7\(3),
      Q => \sum_reg[17]_8\(3),
      R => \^p_0_in\
    );
\sum_reg[17][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[18]_7\(4),
      Q => \sum_reg[17]_8\(4),
      R => \^p_0_in\
    );
\sum_reg[17][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[18]_7\(5),
      Q => \sum_reg[17]_8\(5),
      R => \^p_0_in\
    );
\sum_reg[17][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[18]_7\(6),
      Q => \sum_reg[17]_8\(6),
      R => \^p_0_in\
    );
\sum_reg[17][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[18]_7\(7),
      Q => \sum_reg[17]_8\(7),
      R => \^p_0_in\
    );
\sum_reg[17][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[18]_7\(8),
      Q => \sum_reg[17]_8\(8),
      R => \^p_0_in\
    );
\sum_reg[17][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[18]_7\(9),
      Q => \sum_reg[17]_8\(9),
      R => \^p_0_in\
    );
\sum_reg[18][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \samples_reg[0]_6\(10),
      Q => \sum_reg[18]_7\(10),
      R => \^p_0_in\
    );
\sum_reg[18][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \samples_reg[0]_6\(11),
      Q => \sum_reg[18]_7\(11),
      R => \^p_0_in\
    );
\sum_reg[18][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \samples_reg[0]_6\(12),
      Q => \sum_reg[18]_7\(12),
      R => \^p_0_in\
    );
\sum_reg[18][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \samples_reg[0]_6\(13),
      Q => \sum_reg[18]_7\(13),
      R => \^p_0_in\
    );
\sum_reg[18][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \samples_reg[0]_6\(14),
      Q => \sum_reg[18]_7\(14),
      R => \^p_0_in\
    );
\sum_reg[18][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \samples_reg[0]_6\(15),
      Q => \sum_reg[18]_7\(15),
      R => \^p_0_in\
    );
\sum_reg[18][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \samples_reg[0]_6\(16),
      Q => \sum_reg[18]_7\(16),
      R => \^p_0_in\
    );
\sum_reg[18][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \samples_reg[0]_6\(17),
      Q => \sum_reg[18]_7\(17),
      R => \^p_0_in\
    );
\sum_reg[18][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \samples_reg[0]_6\(18),
      Q => \sum_reg[18]_7\(18),
      R => \^p_0_in\
    );
\sum_reg[18][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \samples_reg[0]_6\(19),
      Q => \sum_reg[18]_7\(19),
      R => \^p_0_in\
    );
\sum_reg[18][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \samples_reg[0]_6\(20),
      Q => \sum_reg[18]_7\(20),
      R => \^p_0_in\
    );
\sum_reg[18][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \samples_reg[0]_6\(21),
      Q => \sum_reg[18]_7\(21),
      R => \^p_0_in\
    );
\sum_reg[18][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \samples_reg[0]_6\(22),
      Q => \sum_reg[18]_7\(22),
      R => \^p_0_in\
    );
\sum_reg[18][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \samples_reg[0]_6\(23),
      Q => \sum_reg[18]_7\(23),
      R => \^p_0_in\
    );
\sum_reg[18][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \samples_reg[0]_6\(2),
      Q => \sum_reg[18]_7\(2),
      R => \^p_0_in\
    );
\sum_reg[18][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \samples_reg[0]_6\(3),
      Q => \sum_reg[18]_7\(3),
      R => \^p_0_in\
    );
\sum_reg[18][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \samples_reg[0]_6\(4),
      Q => \sum_reg[18]_7\(4),
      R => \^p_0_in\
    );
\sum_reg[18][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \samples_reg[0]_6\(5),
      Q => \sum_reg[18]_7\(5),
      R => \^p_0_in\
    );
\sum_reg[18][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \samples_reg[0]_6\(6),
      Q => \sum_reg[18]_7\(6),
      R => \^p_0_in\
    );
\sum_reg[18][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \samples_reg[0]_6\(7),
      Q => \sum_reg[18]_7\(7),
      R => \^p_0_in\
    );
\sum_reg[18][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \samples_reg[0]_6\(8),
      Q => \sum_reg[18]_7\(8),
      R => \^p_0_in\
    );
\sum_reg[18][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \samples_reg[0]_6\(9),
      Q => \sum_reg[18]_7\(9),
      R => \^p_0_in\
    );
\sum_reg[1][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[2]_22\(10),
      Q => \sum_reg[1]_23\(10),
      R => \^p_0_in\
    );
\sum_reg[1][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[2]_22\(11),
      Q => \sum_reg[1]_23\(11),
      R => \^p_0_in\
    );
\sum_reg[1][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[2]_22\(12),
      Q => \sum_reg[1]_23\(12),
      R => \^p_0_in\
    );
\sum_reg[1][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[2]_22\(13),
      Q => \sum_reg[1]_23\(13),
      R => \^p_0_in\
    );
\sum_reg[1][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[2]_22\(14),
      Q => \sum_reg[1]_23\(14),
      R => \^p_0_in\
    );
\sum_reg[1][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[2]_22\(15),
      Q => \sum_reg[1]_23\(15),
      R => \^p_0_in\
    );
\sum_reg[1][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[2]_22\(16),
      Q => \sum_reg[1]_23\(16),
      R => \^p_0_in\
    );
\sum_reg[1][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[2]_22\(17),
      Q => \sum_reg[1]_23\(17),
      R => \^p_0_in\
    );
\sum_reg[1][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[2]_22\(18),
      Q => \sum_reg[1]_23\(18),
      R => \^p_0_in\
    );
\sum_reg[1][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[2]_22\(19),
      Q => \sum_reg[1]_23\(19),
      R => \^p_0_in\
    );
\sum_reg[1][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[2]_22\(20),
      Q => \sum_reg[1]_23\(20),
      R => \^p_0_in\
    );
\sum_reg[1][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[2]_22\(21),
      Q => \sum_reg[1]_23\(21),
      R => \^p_0_in\
    );
\sum_reg[1][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[2]_22\(22),
      Q => \sum_reg[1]_23\(22),
      R => \^p_0_in\
    );
\sum_reg[1][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[2]_22\(23),
      Q => \sum_reg[1]_23\(23),
      R => \^p_0_in\
    );
\sum_reg[1][24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[2]_22\(24),
      Q => \sum_reg[1]_23\(24),
      R => \^p_0_in\
    );
\sum_reg[1][25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[2]_22\(25),
      Q => \sum_reg[1]_23\(25),
      R => \^p_0_in\
    );
\sum_reg[1][26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[2]_22\(26),
      Q => \sum_reg[1]_23\(26),
      R => \^p_0_in\
    );
\sum_reg[1][27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[2]_22\(27),
      Q => \sum_reg[1]_23\(27),
      R => \^p_0_in\
    );
\sum_reg[1][28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[2]_22\(28),
      Q => \sum_reg[1]_23\(28),
      R => \^p_0_in\
    );
\sum_reg[1][29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[2]_22\(29),
      Q => \sum_reg[1]_23\(29),
      R => \^p_0_in\
    );
\sum_reg[1][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[2]_22\(2),
      Q => \sum_reg[1]_23\(2),
      R => \^p_0_in\
    );
\sum_reg[1][30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[2]_22\(30),
      Q => \sum_reg[1]_23\(30),
      R => \^p_0_in\
    );
\sum_reg[1][31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[2]_22\(31),
      Q => \sum_reg[1]_23\(31),
      R => \^p_0_in\
    );
\sum_reg[1][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[2]_22\(3),
      Q => \sum_reg[1]_23\(3),
      R => \^p_0_in\
    );
\sum_reg[1][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[2]_22\(4),
      Q => \sum_reg[1]_23\(4),
      R => \^p_0_in\
    );
\sum_reg[1][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[2]_22\(5),
      Q => \sum_reg[1]_23\(5),
      R => \^p_0_in\
    );
\sum_reg[1][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[2]_22\(6),
      Q => \sum_reg[1]_23\(6),
      R => \^p_0_in\
    );
\sum_reg[1][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[2]_22\(7),
      Q => \sum_reg[1]_23\(7),
      R => \^p_0_in\
    );
\sum_reg[1][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[2]_22\(8),
      Q => \sum_reg[1]_23\(8),
      R => \^p_0_in\
    );
\sum_reg[1][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[2]_22\(9),
      Q => \sum_reg[1]_23\(9),
      R => \^p_0_in\
    );
\sum_reg[2][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__48/i__carry__1_n_5\,
      Q => \sum_reg[2]_22\(10),
      R => \^p_0_in\
    );
\sum_reg[2][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__48/i__carry__1_n_4\,
      Q => \sum_reg[2]_22\(11),
      R => \^p_0_in\
    );
\sum_reg[2][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__48/i__carry__2_n_7\,
      Q => \sum_reg[2]_22\(12),
      R => \^p_0_in\
    );
\sum_reg[2][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__48/i__carry__2_n_6\,
      Q => \sum_reg[2]_22\(13),
      R => \^p_0_in\
    );
\sum_reg[2][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__48/i__carry__2_n_5\,
      Q => \sum_reg[2]_22\(14),
      R => \^p_0_in\
    );
\sum_reg[2][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__48/i__carry__2_n_4\,
      Q => \sum_reg[2]_22\(15),
      R => \^p_0_in\
    );
\sum_reg[2][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__48/i__carry__3_n_7\,
      Q => \sum_reg[2]_22\(16),
      R => \^p_0_in\
    );
\sum_reg[2][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__48/i__carry__3_n_6\,
      Q => \sum_reg[2]_22\(17),
      R => \^p_0_in\
    );
\sum_reg[2][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__48/i__carry__3_n_5\,
      Q => \sum_reg[2]_22\(18),
      R => \^p_0_in\
    );
\sum_reg[2][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__48/i__carry__3_n_4\,
      Q => \sum_reg[2]_22\(19),
      R => \^p_0_in\
    );
\sum_reg[2][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__48/i__carry__4_n_7\,
      Q => \sum_reg[2]_22\(20),
      R => \^p_0_in\
    );
\sum_reg[2][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__48/i__carry__4_n_6\,
      Q => \sum_reg[2]_22\(21),
      R => \^p_0_in\
    );
\sum_reg[2][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__48/i__carry__4_n_5\,
      Q => \sum_reg[2]_22\(22),
      R => \^p_0_in\
    );
\sum_reg[2][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__48/i__carry__4_n_4\,
      Q => \sum_reg[2]_22\(23),
      R => \^p_0_in\
    );
\sum_reg[2][24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__48/i__carry__5_n_7\,
      Q => \sum_reg[2]_22\(24),
      R => \^p_0_in\
    );
\sum_reg[2][25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__48/i__carry__5_n_6\,
      Q => \sum_reg[2]_22\(25),
      R => \^p_0_in\
    );
\sum_reg[2][26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__48/i__carry__5_n_5\,
      Q => \sum_reg[2]_22\(26),
      R => \^p_0_in\
    );
\sum_reg[2][27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__48/i__carry__5_n_4\,
      Q => \sum_reg[2]_22\(27),
      R => \^p_0_in\
    );
\sum_reg[2][28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__48/i__carry__6_n_7\,
      Q => \sum_reg[2]_22\(28),
      R => \^p_0_in\
    );
\sum_reg[2][29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__48/i__carry__6_n_6\,
      Q => \sum_reg[2]_22\(29),
      R => \^p_0_in\
    );
\sum_reg[2][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__48/i__carry_n_5\,
      Q => \sum_reg[2]_22\(2),
      R => \^p_0_in\
    );
\sum_reg[2][30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__48/i__carry__6_n_5\,
      Q => \sum_reg[2]_22\(30),
      R => \^p_0_in\
    );
\sum_reg[2][31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__48/i__carry__6_n_4\,
      Q => \sum_reg[2]_22\(31),
      R => \^p_0_in\
    );
\sum_reg[2][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__48/i__carry_n_4\,
      Q => \sum_reg[2]_22\(3),
      R => \^p_0_in\
    );
\sum_reg[2][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__48/i__carry__0_n_7\,
      Q => \sum_reg[2]_22\(4),
      R => \^p_0_in\
    );
\sum_reg[2][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__48/i__carry__0_n_6\,
      Q => \sum_reg[2]_22\(5),
      R => \^p_0_in\
    );
\sum_reg[2][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__48/i__carry__0_n_5\,
      Q => \sum_reg[2]_22\(6),
      R => \^p_0_in\
    );
\sum_reg[2][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__48/i__carry__0_n_4\,
      Q => \sum_reg[2]_22\(7),
      R => \^p_0_in\
    );
\sum_reg[2][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__48/i__carry__1_n_7\,
      Q => \sum_reg[2]_22\(8),
      R => \^p_0_in\
    );
\sum_reg[2][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__48/i__carry__1_n_6\,
      Q => \sum_reg[2]_22\(9),
      R => \^p_0_in\
    );
\sum_reg[3][0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[4]_20\(0),
      Q => \sum_reg[3]_21\(0),
      R => \^p_0_in\
    );
\sum_reg[3][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[4]_20\(10),
      Q => \sum_reg[3]_21\(10),
      R => \^p_0_in\
    );
\sum_reg[3][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[4]_20\(11),
      Q => \sum_reg[3]_21\(11),
      R => \^p_0_in\
    );
\sum_reg[3][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[4]_20\(12),
      Q => \sum_reg[3]_21\(12),
      R => \^p_0_in\
    );
\sum_reg[3][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[4]_20\(13),
      Q => \sum_reg[3]_21\(13),
      R => \^p_0_in\
    );
\sum_reg[3][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[4]_20\(14),
      Q => \sum_reg[3]_21\(14),
      R => \^p_0_in\
    );
\sum_reg[3][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[4]_20\(15),
      Q => \sum_reg[3]_21\(15),
      R => \^p_0_in\
    );
\sum_reg[3][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[4]_20\(16),
      Q => \sum_reg[3]_21\(16),
      R => \^p_0_in\
    );
\sum_reg[3][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[4]_20\(17),
      Q => \sum_reg[3]_21\(17),
      R => \^p_0_in\
    );
\sum_reg[3][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[4]_20\(18),
      Q => \sum_reg[3]_21\(18),
      R => \^p_0_in\
    );
\sum_reg[3][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[4]_20\(19),
      Q => \sum_reg[3]_21\(19),
      R => \^p_0_in\
    );
\sum_reg[3][1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[4]_20\(1),
      Q => \sum_reg[3]_21\(1),
      R => \^p_0_in\
    );
\sum_reg[3][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[4]_20\(20),
      Q => \sum_reg[3]_21\(20),
      R => \^p_0_in\
    );
\sum_reg[3][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[4]_20\(21),
      Q => \sum_reg[3]_21\(21),
      R => \^p_0_in\
    );
\sum_reg[3][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[4]_20\(22),
      Q => \sum_reg[3]_21\(22),
      R => \^p_0_in\
    );
\sum_reg[3][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[4]_20\(23),
      Q => \sum_reg[3]_21\(23),
      R => \^p_0_in\
    );
\sum_reg[3][24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[4]_20\(24),
      Q => \sum_reg[3]_21\(24),
      R => \^p_0_in\
    );
\sum_reg[3][25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[4]_20\(25),
      Q => \sum_reg[3]_21\(25),
      R => \^p_0_in\
    );
\sum_reg[3][26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[4]_20\(26),
      Q => \sum_reg[3]_21\(26),
      R => \^p_0_in\
    );
\sum_reg[3][27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[4]_20\(27),
      Q => \sum_reg[3]_21\(27),
      R => \^p_0_in\
    );
\sum_reg[3][28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[4]_20\(28),
      Q => \sum_reg[3]_21\(28),
      R => \^p_0_in\
    );
\sum_reg[3][29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[4]_20\(29),
      Q => \sum_reg[3]_21\(29),
      R => \^p_0_in\
    );
\sum_reg[3][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[4]_20\(2),
      Q => \sum_reg[3]_21\(2),
      R => \^p_0_in\
    );
\sum_reg[3][30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[4]_20\(30),
      Q => \sum_reg[3]_21\(30),
      R => \^p_0_in\
    );
\sum_reg[3][31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[4]_20\(31),
      Q => \sum_reg[3]_21\(31),
      R => \^p_0_in\
    );
\sum_reg[3][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[4]_20\(3),
      Q => \sum_reg[3]_21\(3),
      R => \^p_0_in\
    );
\sum_reg[3][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[4]_20\(4),
      Q => \sum_reg[3]_21\(4),
      R => \^p_0_in\
    );
\sum_reg[3][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[4]_20\(5),
      Q => \sum_reg[3]_21\(5),
      R => \^p_0_in\
    );
\sum_reg[3][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[4]_20\(6),
      Q => \sum_reg[3]_21\(6),
      R => \^p_0_in\
    );
\sum_reg[3][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[4]_20\(7),
      Q => \sum_reg[3]_21\(7),
      R => \^p_0_in\
    );
\sum_reg[3][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[4]_20\(8),
      Q => \sum_reg[3]_21\(8),
      R => \^p_0_in\
    );
\sum_reg[3][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[4]_20\(9),
      Q => \sum_reg[3]_21\(9),
      R => \^p_0_in\
    );
\sum_reg[4][0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__46/i__carry_n_7\,
      Q => \sum_reg[4]_20\(0),
      R => \^p_0_in\
    );
\sum_reg[4][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__46/i__carry__1_n_5\,
      Q => \sum_reg[4]_20\(10),
      R => \^p_0_in\
    );
\sum_reg[4][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__46/i__carry__1_n_4\,
      Q => \sum_reg[4]_20\(11),
      R => \^p_0_in\
    );
\sum_reg[4][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__46/i__carry__2_n_7\,
      Q => \sum_reg[4]_20\(12),
      R => \^p_0_in\
    );
\sum_reg[4][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__46/i__carry__2_n_6\,
      Q => \sum_reg[4]_20\(13),
      R => \^p_0_in\
    );
\sum_reg[4][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__46/i__carry__2_n_5\,
      Q => \sum_reg[4]_20\(14),
      R => \^p_0_in\
    );
\sum_reg[4][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__46/i__carry__2_n_4\,
      Q => \sum_reg[4]_20\(15),
      R => \^p_0_in\
    );
\sum_reg[4][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__46/i__carry__3_n_7\,
      Q => \sum_reg[4]_20\(16),
      R => \^p_0_in\
    );
\sum_reg[4][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__46/i__carry__3_n_6\,
      Q => \sum_reg[4]_20\(17),
      R => \^p_0_in\
    );
\sum_reg[4][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__46/i__carry__3_n_5\,
      Q => \sum_reg[4]_20\(18),
      R => \^p_0_in\
    );
\sum_reg[4][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__46/i__carry__3_n_4\,
      Q => \sum_reg[4]_20\(19),
      R => \^p_0_in\
    );
\sum_reg[4][1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__46/i__carry_n_6\,
      Q => \sum_reg[4]_20\(1),
      R => \^p_0_in\
    );
\sum_reg[4][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__46/i__carry__4_n_7\,
      Q => \sum_reg[4]_20\(20),
      R => \^p_0_in\
    );
\sum_reg[4][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__46/i__carry__4_n_6\,
      Q => \sum_reg[4]_20\(21),
      R => \^p_0_in\
    );
\sum_reg[4][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__46/i__carry__4_n_5\,
      Q => \sum_reg[4]_20\(22),
      R => \^p_0_in\
    );
\sum_reg[4][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__46/i__carry__4_n_4\,
      Q => \sum_reg[4]_20\(23),
      R => \^p_0_in\
    );
\sum_reg[4][24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__46/i__carry__5_n_7\,
      Q => \sum_reg[4]_20\(24),
      R => \^p_0_in\
    );
\sum_reg[4][25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__46/i__carry__5_n_6\,
      Q => \sum_reg[4]_20\(25),
      R => \^p_0_in\
    );
\sum_reg[4][26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__46/i__carry__5_n_5\,
      Q => \sum_reg[4]_20\(26),
      R => \^p_0_in\
    );
\sum_reg[4][27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__46/i__carry__5_n_4\,
      Q => \sum_reg[4]_20\(27),
      R => \^p_0_in\
    );
\sum_reg[4][28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__46/i__carry__6_n_7\,
      Q => \sum_reg[4]_20\(28),
      R => \^p_0_in\
    );
\sum_reg[4][29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__46/i__carry__6_n_6\,
      Q => \sum_reg[4]_20\(29),
      R => \^p_0_in\
    );
\sum_reg[4][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__46/i__carry_n_5\,
      Q => \sum_reg[4]_20\(2),
      R => \^p_0_in\
    );
\sum_reg[4][30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__46/i__carry__6_n_5\,
      Q => \sum_reg[4]_20\(30),
      R => \^p_0_in\
    );
\sum_reg[4][31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__46/i__carry__6_n_4\,
      Q => \sum_reg[4]_20\(31),
      R => \^p_0_in\
    );
\sum_reg[4][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__46/i__carry_n_4\,
      Q => \sum_reg[4]_20\(3),
      R => \^p_0_in\
    );
\sum_reg[4][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__46/i__carry__0_n_7\,
      Q => \sum_reg[4]_20\(4),
      R => \^p_0_in\
    );
\sum_reg[4][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__46/i__carry__0_n_6\,
      Q => \sum_reg[4]_20\(5),
      R => \^p_0_in\
    );
\sum_reg[4][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__46/i__carry__0_n_5\,
      Q => \sum_reg[4]_20\(6),
      R => \^p_0_in\
    );
\sum_reg[4][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__46/i__carry__0_n_4\,
      Q => \sum_reg[4]_20\(7),
      R => \^p_0_in\
    );
\sum_reg[4][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__46/i__carry__1_n_7\,
      Q => \sum_reg[4]_20\(8),
      R => \^p_0_in\
    );
\sum_reg[4][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__46/i__carry__1_n_6\,
      Q => \sum_reg[4]_20\(9),
      R => \^p_0_in\
    );
\sum_reg[5][0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg_gate__0_n_0\,
      Q => \sum_reg[5]_1\(0),
      R => \^p_0_in\
    );
\sum_reg[5][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[6]_19\(10),
      Q => \sum_reg[5]_1\(10),
      R => \^p_0_in\
    );
\sum_reg[5][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[6]_19\(11),
      Q => \sum_reg[5]_1\(11),
      R => \^p_0_in\
    );
\sum_reg[5][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[6]_19\(12),
      Q => \sum_reg[5]_1\(12),
      R => \^p_0_in\
    );
\sum_reg[5][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[6]_19\(13),
      Q => \sum_reg[5]_1\(13),
      R => \^p_0_in\
    );
\sum_reg[5][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[6]_19\(14),
      Q => \sum_reg[5]_1\(14),
      R => \^p_0_in\
    );
\sum_reg[5][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[6]_19\(15),
      Q => \sum_reg[5]_1\(15),
      R => \^p_0_in\
    );
\sum_reg[5][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[6]_19\(16),
      Q => \sum_reg[5]_1\(16),
      R => \^p_0_in\
    );
\sum_reg[5][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[6]_19\(17),
      Q => \sum_reg[5]_1\(17),
      R => \^p_0_in\
    );
\sum_reg[5][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[6]_19\(18),
      Q => \sum_reg[5]_1\(18),
      R => \^p_0_in\
    );
\sum_reg[5][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[6]_19\(19),
      Q => \sum_reg[5]_1\(19),
      R => \^p_0_in\
    );
\sum_reg[5][1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[6]_19\(1),
      Q => \sum_reg[5]_1\(1),
      R => \^p_0_in\
    );
\sum_reg[5][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[6]_19\(20),
      Q => \sum_reg[5]_1\(20),
      R => \^p_0_in\
    );
\sum_reg[5][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[6]_19\(21),
      Q => \sum_reg[5]_1\(21),
      R => \^p_0_in\
    );
\sum_reg[5][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[6]_19\(22),
      Q => \sum_reg[5]_1\(22),
      R => \^p_0_in\
    );
\sum_reg[5][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[6]_19\(23),
      Q => \sum_reg[5]_1\(23),
      R => \^p_0_in\
    );
\sum_reg[5][24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[6]_19\(24),
      Q => \sum_reg[5]_1\(24),
      R => \^p_0_in\
    );
\sum_reg[5][25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[6]_19\(25),
      Q => \sum_reg[5]_1\(25),
      R => \^p_0_in\
    );
\sum_reg[5][26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[6]_19\(26),
      Q => \sum_reg[5]_1\(26),
      R => \^p_0_in\
    );
\sum_reg[5][27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[6]_19\(27),
      Q => \sum_reg[5]_1\(27),
      R => \^p_0_in\
    );
\sum_reg[5][28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[6]_19\(28),
      Q => \sum_reg[5]_1\(28),
      R => \^p_0_in\
    );
\sum_reg[5][29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[6]_19\(29),
      Q => \sum_reg[5]_1\(29),
      R => \^p_0_in\
    );
\sum_reg[5][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[6]_19\(2),
      Q => \sum_reg[5]_1\(2),
      R => \^p_0_in\
    );
\sum_reg[5][30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[6]_19\(30),
      Q => \sum_reg[5]_1\(30),
      R => \^p_0_in\
    );
\sum_reg[5][31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[6]_19\(31),
      Q => \sum_reg[5]_1\(31),
      R => \^p_0_in\
    );
\sum_reg[5][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[6]_19\(3),
      Q => \sum_reg[5]_1\(3),
      R => \^p_0_in\
    );
\sum_reg[5][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[6]_19\(4),
      Q => \sum_reg[5]_1\(4),
      R => \^p_0_in\
    );
\sum_reg[5][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[6]_19\(5),
      Q => \sum_reg[5]_1\(5),
      R => \^p_0_in\
    );
\sum_reg[5][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[6]_19\(6),
      Q => \sum_reg[5]_1\(6),
      R => \^p_0_in\
    );
\sum_reg[5][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[6]_19\(7),
      Q => \sum_reg[5]_1\(7),
      R => \^p_0_in\
    );
\sum_reg[5][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[6]_19\(8),
      Q => \sum_reg[5]_1\(8),
      R => \^p_0_in\
    );
\sum_reg[5][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[6]_19\(9),
      Q => \sum_reg[5]_1\(9),
      R => \^p_0_in\
    );
\sum_reg[6][0]_inst_fir_filter_inst_sum_reg_r_1\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[7][0]_srl2___inst_fir_filter_inst_sum_reg_r_0_n_0\,
      Q => \sum_reg[6][0]_inst_fir_filter_inst_sum_reg_r_1_n_0\,
      R => '0'
    );
\sum_reg[6][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__44/i__carry__1_n_6\,
      Q => \sum_reg[6]_19\(10),
      R => \^p_0_in\
    );
\sum_reg[6][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__44/i__carry__1_n_5\,
      Q => \sum_reg[6]_19\(11),
      R => \^p_0_in\
    );
\sum_reg[6][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__44/i__carry__1_n_4\,
      Q => \sum_reg[6]_19\(12),
      R => \^p_0_in\
    );
\sum_reg[6][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__44/i__carry__2_n_7\,
      Q => \sum_reg[6]_19\(13),
      R => \^p_0_in\
    );
\sum_reg[6][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__44/i__carry__2_n_6\,
      Q => \sum_reg[6]_19\(14),
      R => \^p_0_in\
    );
\sum_reg[6][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__44/i__carry__2_n_5\,
      Q => \sum_reg[6]_19\(15),
      R => \^p_0_in\
    );
\sum_reg[6][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__44/i__carry__2_n_4\,
      Q => \sum_reg[6]_19\(16),
      R => \^p_0_in\
    );
\sum_reg[6][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__44/i__carry__3_n_7\,
      Q => \sum_reg[6]_19\(17),
      R => \^p_0_in\
    );
\sum_reg[6][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__44/i__carry__3_n_6\,
      Q => \sum_reg[6]_19\(18),
      R => \^p_0_in\
    );
\sum_reg[6][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__44/i__carry__3_n_5\,
      Q => \sum_reg[6]_19\(19),
      R => \^p_0_in\
    );
\sum_reg[6][1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__44/i__carry_n_7\,
      Q => \sum_reg[6]_19\(1),
      R => \^p_0_in\
    );
\sum_reg[6][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__44/i__carry__3_n_4\,
      Q => \sum_reg[6]_19\(20),
      R => \^p_0_in\
    );
\sum_reg[6][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__44/i__carry__4_n_7\,
      Q => \sum_reg[6]_19\(21),
      R => \^p_0_in\
    );
\sum_reg[6][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__44/i__carry__4_n_6\,
      Q => \sum_reg[6]_19\(22),
      R => \^p_0_in\
    );
\sum_reg[6][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__44/i__carry__4_n_5\,
      Q => \sum_reg[6]_19\(23),
      R => \^p_0_in\
    );
\sum_reg[6][24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__44/i__carry__4_n_4\,
      Q => \sum_reg[6]_19\(24),
      R => \^p_0_in\
    );
\sum_reg[6][25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__44/i__carry__5_n_7\,
      Q => \sum_reg[6]_19\(25),
      R => \^p_0_in\
    );
\sum_reg[6][26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__44/i__carry__5_n_6\,
      Q => \sum_reg[6]_19\(26),
      R => \^p_0_in\
    );
\sum_reg[6][27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__44/i__carry__5_n_5\,
      Q => \sum_reg[6]_19\(27),
      R => \^p_0_in\
    );
\sum_reg[6][28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__44/i__carry__5_n_4\,
      Q => \sum_reg[6]_19\(28),
      R => \^p_0_in\
    );
\sum_reg[6][29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__44/i__carry__6_n_7\,
      Q => \sum_reg[6]_19\(29),
      R => \^p_0_in\
    );
\sum_reg[6][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__44/i__carry_n_6\,
      Q => \sum_reg[6]_19\(2),
      R => \^p_0_in\
    );
\sum_reg[6][30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__44/i__carry__6_n_6\,
      Q => \sum_reg[6]_19\(30),
      R => \^p_0_in\
    );
\sum_reg[6][31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__44/i__carry__6_n_5\,
      Q => \sum_reg[6]_19\(31),
      R => \^p_0_in\
    );
\sum_reg[6][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__44/i__carry_n_5\,
      Q => \sum_reg[6]_19\(3),
      R => \^p_0_in\
    );
\sum_reg[6][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__44/i__carry_n_4\,
      Q => \sum_reg[6]_19\(4),
      R => \^p_0_in\
    );
\sum_reg[6][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__44/i__carry__0_n_7\,
      Q => \sum_reg[6]_19\(5),
      R => \^p_0_in\
    );
\sum_reg[6][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__44/i__carry__0_n_6\,
      Q => \sum_reg[6]_19\(6),
      R => \^p_0_in\
    );
\sum_reg[6][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__44/i__carry__0_n_5\,
      Q => \sum_reg[6]_19\(7),
      R => \^p_0_in\
    );
\sum_reg[6][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__44/i__carry__0_n_4\,
      Q => \sum_reg[6]_19\(8),
      R => \^p_0_in\
    );
\sum_reg[6][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__44/i__carry__1_n_7\,
      Q => \sum_reg[6]_19\(9),
      R => \^p_0_in\
    );
\sum_reg[7][0]_srl2___inst_fir_filter_inst_sum_reg_r_0\: unisim.vcomponents.SRL16E
     port map (
      A0 => '1',
      A1 => '0',
      A2 => '0',
      A3 => '0',
      CE => din_rdy_posedge,
      CLK => clk,
      D => \p_0_out_inferred__42/i__carry_n_7\,
      Q => \sum_reg[7][0]_srl2___inst_fir_filter_inst_sum_reg_r_0_n_0\
    );
\sum_reg[7][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[8]_17\(10),
      Q => \sum_reg[7]_18\(10),
      R => \^p_0_in\
    );
\sum_reg[7][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[8]_17\(11),
      Q => \sum_reg[7]_18\(11),
      R => \^p_0_in\
    );
\sum_reg[7][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[8]_17\(12),
      Q => \sum_reg[7]_18\(12),
      R => \^p_0_in\
    );
\sum_reg[7][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[8]_17\(13),
      Q => \sum_reg[7]_18\(13),
      R => \^p_0_in\
    );
\sum_reg[7][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[8]_17\(14),
      Q => \sum_reg[7]_18\(14),
      R => \^p_0_in\
    );
\sum_reg[7][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[8]_17\(15),
      Q => \sum_reg[7]_18\(15),
      R => \^p_0_in\
    );
\sum_reg[7][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[8]_17\(16),
      Q => \sum_reg[7]_18\(16),
      R => \^p_0_in\
    );
\sum_reg[7][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[8]_17\(17),
      Q => \sum_reg[7]_18\(17),
      R => \^p_0_in\
    );
\sum_reg[7][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[8]_17\(18),
      Q => \sum_reg[7]_18\(18),
      R => \^p_0_in\
    );
\sum_reg[7][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[8]_17\(19),
      Q => \sum_reg[7]_18\(19),
      R => \^p_0_in\
    );
\sum_reg[7][1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[8]_17\(1),
      Q => \sum_reg[7]_18\(1),
      R => \^p_0_in\
    );
\sum_reg[7][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[8]_17\(20),
      Q => \sum_reg[7]_18\(20),
      R => \^p_0_in\
    );
\sum_reg[7][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[8]_17\(21),
      Q => \sum_reg[7]_18\(21),
      R => \^p_0_in\
    );
\sum_reg[7][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[8]_17\(22),
      Q => \sum_reg[7]_18\(22),
      R => \^p_0_in\
    );
\sum_reg[7][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[8]_17\(23),
      Q => \sum_reg[7]_18\(23),
      R => \^p_0_in\
    );
\sum_reg[7][24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[8]_17\(24),
      Q => \sum_reg[7]_18\(24),
      R => \^p_0_in\
    );
\sum_reg[7][25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[8]_17\(25),
      Q => \sum_reg[7]_18\(25),
      R => \^p_0_in\
    );
\sum_reg[7][26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[8]_17\(26),
      Q => \sum_reg[7]_18\(26),
      R => \^p_0_in\
    );
\sum_reg[7][27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[8]_17\(27),
      Q => \sum_reg[7]_18\(27),
      R => \^p_0_in\
    );
\sum_reg[7][28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[8]_17\(28),
      Q => \sum_reg[7]_18\(28),
      R => \^p_0_in\
    );
\sum_reg[7][29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[8]_17\(29),
      Q => \sum_reg[7]_18\(29),
      R => \^p_0_in\
    );
\sum_reg[7][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[8]_17\(2),
      Q => \sum_reg[7]_18\(2),
      R => \^p_0_in\
    );
\sum_reg[7][30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[8]_17\(30),
      Q => \sum_reg[7]_18\(30),
      R => \^p_0_in\
    );
\sum_reg[7][31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[8]_17\(31),
      Q => \sum_reg[7]_18\(31),
      R => \^p_0_in\
    );
\sum_reg[7][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[8]_17\(3),
      Q => \sum_reg[7]_18\(3),
      R => \^p_0_in\
    );
\sum_reg[7][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[8]_17\(4),
      Q => \sum_reg[7]_18\(4),
      R => \^p_0_in\
    );
\sum_reg[7][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[8]_17\(5),
      Q => \sum_reg[7]_18\(5),
      R => \^p_0_in\
    );
\sum_reg[7][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[8]_17\(6),
      Q => \sum_reg[7]_18\(6),
      R => \^p_0_in\
    );
\sum_reg[7][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[8]_17\(7),
      Q => \sum_reg[7]_18\(7),
      R => \^p_0_in\
    );
\sum_reg[7][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[8]_17\(8),
      Q => \sum_reg[7]_18\(8),
      R => \^p_0_in\
    );
\sum_reg[7][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[8]_17\(9),
      Q => \sum_reg[7]_18\(9),
      R => \^p_0_in\
    );
\sum_reg[8][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__42/i__carry__1_n_5\,
      Q => \sum_reg[8]_17\(10),
      R => \^p_0_in\
    );
\sum_reg[8][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__42/i__carry__1_n_4\,
      Q => \sum_reg[8]_17\(11),
      R => \^p_0_in\
    );
\sum_reg[8][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__42/i__carry__2_n_7\,
      Q => \sum_reg[8]_17\(12),
      R => \^p_0_in\
    );
\sum_reg[8][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__42/i__carry__2_n_6\,
      Q => \sum_reg[8]_17\(13),
      R => \^p_0_in\
    );
\sum_reg[8][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__42/i__carry__2_n_5\,
      Q => \sum_reg[8]_17\(14),
      R => \^p_0_in\
    );
\sum_reg[8][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__42/i__carry__2_n_4\,
      Q => \sum_reg[8]_17\(15),
      R => \^p_0_in\
    );
\sum_reg[8][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__42/i__carry__3_n_7\,
      Q => \sum_reg[8]_17\(16),
      R => \^p_0_in\
    );
\sum_reg[8][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__42/i__carry__3_n_6\,
      Q => \sum_reg[8]_17\(17),
      R => \^p_0_in\
    );
\sum_reg[8][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__42/i__carry__3_n_5\,
      Q => \sum_reg[8]_17\(18),
      R => \^p_0_in\
    );
\sum_reg[8][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__42/i__carry__3_n_4\,
      Q => \sum_reg[8]_17\(19),
      R => \^p_0_in\
    );
\sum_reg[8][1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__42/i__carry_n_6\,
      Q => \sum_reg[8]_17\(1),
      R => \^p_0_in\
    );
\sum_reg[8][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__42/i__carry__4_n_7\,
      Q => \sum_reg[8]_17\(20),
      R => \^p_0_in\
    );
\sum_reg[8][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__42/i__carry__4_n_6\,
      Q => \sum_reg[8]_17\(21),
      R => \^p_0_in\
    );
\sum_reg[8][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__42/i__carry__4_n_5\,
      Q => \sum_reg[8]_17\(22),
      R => \^p_0_in\
    );
\sum_reg[8][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__42/i__carry__4_n_4\,
      Q => \sum_reg[8]_17\(23),
      R => \^p_0_in\
    );
\sum_reg[8][24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__42/i__carry__5_n_7\,
      Q => \sum_reg[8]_17\(24),
      R => \^p_0_in\
    );
\sum_reg[8][25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__42/i__carry__5_n_6\,
      Q => \sum_reg[8]_17\(25),
      R => \^p_0_in\
    );
\sum_reg[8][26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__42/i__carry__5_n_5\,
      Q => \sum_reg[8]_17\(26),
      R => \^p_0_in\
    );
\sum_reg[8][27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__42/i__carry__5_n_4\,
      Q => \sum_reg[8]_17\(27),
      R => \^p_0_in\
    );
\sum_reg[8][28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__42/i__carry__6_n_7\,
      Q => \sum_reg[8]_17\(28),
      R => \^p_0_in\
    );
\sum_reg[8][29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__42/i__carry__6_n_6\,
      Q => \sum_reg[8]_17\(29),
      R => \^p_0_in\
    );
\sum_reg[8][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__42/i__carry_n_5\,
      Q => \sum_reg[8]_17\(2),
      R => \^p_0_in\
    );
\sum_reg[8][30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__42/i__carry__6_n_5\,
      Q => \sum_reg[8]_17\(30),
      R => \^p_0_in\
    );
\sum_reg[8][31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__42/i__carry__6_n_4\,
      Q => \sum_reg[8]_17\(31),
      R => \^p_0_in\
    );
\sum_reg[8][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__42/i__carry_n_4\,
      Q => \sum_reg[8]_17\(3),
      R => \^p_0_in\
    );
\sum_reg[8][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__42/i__carry__0_n_7\,
      Q => \sum_reg[8]_17\(4),
      R => \^p_0_in\
    );
\sum_reg[8][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__42/i__carry__0_n_6\,
      Q => \sum_reg[8]_17\(5),
      R => \^p_0_in\
    );
\sum_reg[8][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__42/i__carry__0_n_5\,
      Q => \sum_reg[8]_17\(6),
      R => \^p_0_in\
    );
\sum_reg[8][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__42/i__carry__0_n_4\,
      Q => \sum_reg[8]_17\(7),
      R => \^p_0_in\
    );
\sum_reg[8][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__42/i__carry__1_n_7\,
      Q => \sum_reg[8]_17\(8),
      R => \^p_0_in\
    );
\sum_reg[8][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \p_0_out_inferred__42/i__carry__1_n_6\,
      Q => \sum_reg[8]_17\(9),
      R => \^p_0_in\
    );
\sum_reg[9][0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[9][3]_i_1_n_7\,
      Q => \sum_reg[9]_16\(0),
      R => \^p_0_in\
    );
\sum_reg[9][10]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[9][11]_i_1_n_5\,
      Q => \sum_reg[9]_16\(10),
      R => \^p_0_in\
    );
\sum_reg[9][11]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[9][11]_i_1_n_4\,
      Q => \sum_reg[9]_16\(11),
      R => \^p_0_in\
    );
\sum_reg[9][11]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \sum_reg[9][7]_i_1_n_0\,
      CO(3) => \sum_reg[9][11]_i_1_n_0\,
      CO(2) => \sum_reg[9][11]_i_1_n_1\,
      CO(1) => \sum_reg[9][11]_i_1_n_2\,
      CO(0) => \sum_reg[9][11]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[10]_15\(11 downto 8),
      O(3) => \sum_reg[9][11]_i_1_n_4\,
      O(2) => \sum_reg[9][11]_i_1_n_5\,
      O(1) => \sum_reg[9][11]_i_1_n_6\,
      O(0) => \sum_reg[9][11]_i_1_n_7\,
      S(3) => \sum[9][11]_i_2_n_0\,
      S(2) => \sum[9][11]_i_3_n_0\,
      S(1) => \sum[9][11]_i_4_n_0\,
      S(0) => \sum[9][11]_i_5_n_0\
    );
\sum_reg[9][12]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[9][15]_i_1_n_7\,
      Q => \sum_reg[9]_16\(12),
      R => \^p_0_in\
    );
\sum_reg[9][13]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[9][15]_i_1_n_6\,
      Q => \sum_reg[9]_16\(13),
      R => \^p_0_in\
    );
\sum_reg[9][14]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[9][15]_i_1_n_5\,
      Q => \sum_reg[9]_16\(14),
      R => \^p_0_in\
    );
\sum_reg[9][15]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[9][15]_i_1_n_4\,
      Q => \sum_reg[9]_16\(15),
      R => \^p_0_in\
    );
\sum_reg[9][15]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \sum_reg[9][11]_i_1_n_0\,
      CO(3) => \sum_reg[9][15]_i_1_n_0\,
      CO(2) => \sum_reg[9][15]_i_1_n_1\,
      CO(1) => \sum_reg[9][15]_i_1_n_2\,
      CO(0) => \sum_reg[9][15]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[10]_15\(15 downto 12),
      O(3) => \sum_reg[9][15]_i_1_n_4\,
      O(2) => \sum_reg[9][15]_i_1_n_5\,
      O(1) => \sum_reg[9][15]_i_1_n_6\,
      O(0) => \sum_reg[9][15]_i_1_n_7\,
      S(3) => \sum[9][15]_i_2_n_0\,
      S(2) => \sum[9][15]_i_3_n_0\,
      S(1) => \sum[9][15]_i_4_n_0\,
      S(0) => \sum[9][15]_i_5_n_0\
    );
\sum_reg[9][16]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[9][19]_i_1_n_7\,
      Q => \sum_reg[9]_16\(16),
      R => \^p_0_in\
    );
\sum_reg[9][17]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[9][19]_i_1_n_6\,
      Q => \sum_reg[9]_16\(17),
      R => \^p_0_in\
    );
\sum_reg[9][18]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[9][19]_i_1_n_5\,
      Q => \sum_reg[9]_16\(18),
      R => \^p_0_in\
    );
\sum_reg[9][19]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[9][19]_i_1_n_4\,
      Q => \sum_reg[9]_16\(19),
      R => \^p_0_in\
    );
\sum_reg[9][19]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \sum_reg[9][15]_i_1_n_0\,
      CO(3) => \sum_reg[9][19]_i_1_n_0\,
      CO(2) => \sum_reg[9][19]_i_1_n_1\,
      CO(1) => \sum_reg[9][19]_i_1_n_2\,
      CO(0) => \sum_reg[9][19]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[10]_15\(19 downto 16),
      O(3) => \sum_reg[9][19]_i_1_n_4\,
      O(2) => \sum_reg[9][19]_i_1_n_5\,
      O(1) => \sum_reg[9][19]_i_1_n_6\,
      O(0) => \sum_reg[9][19]_i_1_n_7\,
      S(3) => \sum[9][19]_i_2_n_0\,
      S(2) => \sum[9][19]_i_3_n_0\,
      S(1) => \sum[9][19]_i_4_n_0\,
      S(0) => \sum[9][19]_i_5_n_0\
    );
\sum_reg[9][1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[9][3]_i_1_n_6\,
      Q => \sum_reg[9]_16\(1),
      R => \^p_0_in\
    );
\sum_reg[9][20]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[9][23]_i_1_n_7\,
      Q => \sum_reg[9]_16\(20),
      R => \^p_0_in\
    );
\sum_reg[9][21]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[9][23]_i_1_n_6\,
      Q => \sum_reg[9]_16\(21),
      R => \^p_0_in\
    );
\sum_reg[9][22]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[9][23]_i_1_n_5\,
      Q => \sum_reg[9]_16\(22),
      R => \^p_0_in\
    );
\sum_reg[9][23]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[9][23]_i_1_n_4\,
      Q => \sum_reg[9]_16\(23),
      R => \^p_0_in\
    );
\sum_reg[9][23]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \sum_reg[9][19]_i_1_n_0\,
      CO(3) => \sum_reg[9][23]_i_1_n_0\,
      CO(2) => \sum_reg[9][23]_i_1_n_1\,
      CO(1) => \sum_reg[9][23]_i_1_n_2\,
      CO(0) => \sum_reg[9][23]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[10]_15\(23 downto 20),
      O(3) => \sum_reg[9][23]_i_1_n_4\,
      O(2) => \sum_reg[9][23]_i_1_n_5\,
      O(1) => \sum_reg[9][23]_i_1_n_6\,
      O(0) => \sum_reg[9][23]_i_1_n_7\,
      S(3) => \sum[9][23]_i_2_n_0\,
      S(2) => \sum[9][23]_i_3_n_0\,
      S(1) => \sum[9][23]_i_4_n_0\,
      S(0) => \sum[9][23]_i_5_n_0\
    );
\sum_reg[9][24]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[9][27]_i_1_n_7\,
      Q => \sum_reg[9]_16\(24),
      R => \^p_0_in\
    );
\sum_reg[9][25]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[9][27]_i_1_n_6\,
      Q => \sum_reg[9]_16\(25),
      R => \^p_0_in\
    );
\sum_reg[9][26]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[9][27]_i_1_n_5\,
      Q => \sum_reg[9]_16\(26),
      R => \^p_0_in\
    );
\sum_reg[9][27]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[9][27]_i_1_n_4\,
      Q => \sum_reg[9]_16\(27),
      R => \^p_0_in\
    );
\sum_reg[9][27]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \sum_reg[9][23]_i_1_n_0\,
      CO(3) => \sum_reg[9][27]_i_1_n_0\,
      CO(2) => \sum_reg[9][27]_i_1_n_1\,
      CO(1) => \sum_reg[9][27]_i_1_n_2\,
      CO(0) => \sum_reg[9][27]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[10]_15\(27 downto 24),
      O(3) => \sum_reg[9][27]_i_1_n_4\,
      O(2) => \sum_reg[9][27]_i_1_n_5\,
      O(1) => \sum_reg[9][27]_i_1_n_6\,
      O(0) => \sum_reg[9][27]_i_1_n_7\,
      S(3) => \sum[9][27]_i_2_n_0\,
      S(2) => \sum[9][27]_i_3_n_0\,
      S(1) => \sum[9][27]_i_4_n_0\,
      S(0) => \sum[9][27]_i_5_n_0\
    );
\sum_reg[9][28]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[9][31]_i_1_n_7\,
      Q => \sum_reg[9]_16\(28),
      R => \^p_0_in\
    );
\sum_reg[9][29]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[9][31]_i_1_n_6\,
      Q => \sum_reg[9]_16\(29),
      R => \^p_0_in\
    );
\sum_reg[9][2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[9][3]_i_1_n_5\,
      Q => \sum_reg[9]_16\(2),
      R => \^p_0_in\
    );
\sum_reg[9][30]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[9][31]_i_1_n_5\,
      Q => \sum_reg[9]_16\(30),
      R => \^p_0_in\
    );
\sum_reg[9][31]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[9][31]_i_1_n_4\,
      Q => \sum_reg[9]_16\(31),
      R => \^p_0_in\
    );
\sum_reg[9][31]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \sum_reg[9][27]_i_1_n_0\,
      CO(3) => \NLW_sum_reg[9][31]_i_1_CO_UNCONNECTED\(3),
      CO(2) => \sum_reg[9][31]_i_1_n_1\,
      CO(1) => \sum_reg[9][31]_i_1_n_2\,
      CO(0) => \sum_reg[9][31]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => \samples_reg[9]_5\(30),
      DI(1 downto 0) => \sum_reg[10]_15\(29 downto 28),
      O(3) => \sum_reg[9][31]_i_1_n_4\,
      O(2) => \sum_reg[9][31]_i_1_n_5\,
      O(1) => \sum_reg[9][31]_i_1_n_6\,
      O(0) => \sum_reg[9][31]_i_1_n_7\,
      S(3) => \sum[9][31]_i_2_n_0\,
      S(2) => \sum[9][31]_i_3_n_0\,
      S(1) => \sum[9][31]_i_4_n_0\,
      S(0) => \sum[9][31]_i_5_n_0\
    );
\sum_reg[9][3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[9][3]_i_1_n_4\,
      Q => \sum_reg[9]_16\(3),
      R => \^p_0_in\
    );
\sum_reg[9][3]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \sum_reg[9][3]_i_1_n_0\,
      CO(2) => \sum_reg[9][3]_i_1_n_1\,
      CO(1) => \sum_reg[9][3]_i_1_n_2\,
      CO(0) => \sum_reg[9][3]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[10]_15\(3 downto 0),
      O(3) => \sum_reg[9][3]_i_1_n_4\,
      O(2) => \sum_reg[9][3]_i_1_n_5\,
      O(1) => \sum_reg[9][3]_i_1_n_6\,
      O(0) => \sum_reg[9][3]_i_1_n_7\,
      S(3) => \sum[9][3]_i_2_n_0\,
      S(2) => \sum[9][3]_i_3_n_0\,
      S(1) => \sum[9][3]_i_4_n_0\,
      S(0) => \sum[9][3]_i_5_n_0\
    );
\sum_reg[9][4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[9][7]_i_1_n_7\,
      Q => \sum_reg[9]_16\(4),
      R => \^p_0_in\
    );
\sum_reg[9][5]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[9][7]_i_1_n_6\,
      Q => \sum_reg[9]_16\(5),
      R => \^p_0_in\
    );
\sum_reg[9][6]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[9][7]_i_1_n_5\,
      Q => \sum_reg[9]_16\(6),
      R => \^p_0_in\
    );
\sum_reg[9][7]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[9][7]_i_1_n_4\,
      Q => \sum_reg[9]_16\(7),
      R => \^p_0_in\
    );
\sum_reg[9][7]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \sum_reg[9][3]_i_1_n_0\,
      CO(3) => \sum_reg[9][7]_i_1_n_0\,
      CO(2) => \sum_reg[9][7]_i_1_n_1\,
      CO(1) => \sum_reg[9][7]_i_1_n_2\,
      CO(0) => \sum_reg[9][7]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \sum_reg[10]_15\(7 downto 4),
      O(3) => \sum_reg[9][7]_i_1_n_4\,
      O(2) => \sum_reg[9][7]_i_1_n_5\,
      O(1) => \sum_reg[9][7]_i_1_n_6\,
      O(0) => \sum_reg[9][7]_i_1_n_7\,
      S(3) => \sum[9][7]_i_2_n_0\,
      S(2) => \sum[9][7]_i_3_n_0\,
      S(1) => \sum[9][7]_i_4_n_0\,
      S(0) => \sum[9][7]_i_5_n_0\
    );
\sum_reg[9][8]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[9][11]_i_1_n_7\,
      Q => \sum_reg[9]_16\(8),
      R => \^p_0_in\
    );
\sum_reg[9][9]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => \sum_reg[9][11]_i_1_n_6\,
      Q => \sum_reg[9]_16\(9),
      R => \^p_0_in\
    );
sum_reg_gate: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \sum_reg[12][0]_inst_fir_filter_inst_sum_reg_r_1_n_0\,
      I1 => sum_reg_r_1_n_0,
      O => sum_reg_gate_n_0
    );
\sum_reg_gate__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \sum_reg[6][0]_inst_fir_filter_inst_sum_reg_r_1_n_0\,
      I1 => sum_reg_r_1_n_0,
      O => \sum_reg_gate__0_n_0\
    );
sum_reg_r: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => '1',
      Q => sum_reg_r_n_0,
      R => \^p_0_in\
    );
sum_reg_r_0: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => sum_reg_r_n_0,
      Q => sum_reg_r_0_n_0,
      R => \^p_0_in\
    );
sum_reg_r_1: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => din_rdy_posedge,
      D => sum_reg_r_0_n_0,
      Q => sum_reg_r_1_n_0,
      R => \^p_0_in\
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
  signal din_rdy_d : STD_LOGIC;
  signal dout_rdy_flg_i_1_n_0 : STD_LOGIC;
  signal dout_rdy_flg_i_2_n_0 : STD_LOGIC;
  signal dout_rdy_flg_reg_n_0 : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal sample_count : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \sample_count[1]_i_2_n_0\ : STD_LOGIC;
  signal \sample_count[7]_i_1_n_0\ : STD_LOGIC;
  signal \sample_count[7]_i_3_n_0\ : STD_LOGIC;
  signal sample_count_24 : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of dout_rdy_INST_0 : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of dout_rdy_flg_i_1 : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \sample_count[0]_i_1\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \sample_count[1]_i_2\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \sample_count[2]_i_1\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \sample_count[3]_i_1\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \sample_count[4]_i_1\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \sample_count[7]_i_3\ : label is "soft_lutpair31";
begin
din_rdy_d_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => p_0_in,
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
      INIT => X"DF000200"
    )
        port map (
      I0 => din_rdy,
      I1 => din_rdy_d,
      I2 => dout_rdy_flg_i_2_n_0,
      I3 => en,
      I4 => dout_rdy_flg_reg_n_0,
      O => dout_rdy_flg_i_1_n_0
    );
dout_rdy_flg_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => sample_count(2),
      I1 => sample_count(4),
      I2 => sample_count(1),
      I3 => sample_count(6),
      I4 => \sample_count[1]_i_2_n_0\,
      O => dout_rdy_flg_i_2_n_0
    );
dout_rdy_flg_reg: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => '1',
      CLR => p_0_in,
      D => dout_rdy_flg_i_1_n_0,
      Q => dout_rdy_flg_reg_n_0
    );
fir_filter_inst: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fir_filter
     port map (
      clk => clk,
      data_in(15 downto 0) => data_in(15 downto 0),
      data_out(15 downto 0) => data_out(15 downto 0),
      din_rdy => din_rdy,
      din_rdy_d => din_rdy_d,
      en => en,
      p_0_in => p_0_in,
      reset_n => reset_n
    );
\sample_count[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sample_count(0),
      O => sample_count_24(0)
    );
\sample_count[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000FFFEFFFF0000"
    )
        port map (
      I0 => \sample_count[1]_i_2_n_0\,
      I1 => sample_count(6),
      I2 => sample_count(4),
      I3 => sample_count(2),
      I4 => sample_count(1),
      I5 => sample_count(0),
      O => sample_count_24(1)
    );
\sample_count[1]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFD"
    )
        port map (
      I0 => sample_count(0),
      I1 => sample_count(5),
      I2 => sample_count(7),
      I3 => sample_count(3),
      O => \sample_count[1]_i_2_n_0\
    );
\sample_count[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => sample_count(0),
      I1 => sample_count(1),
      I2 => sample_count(2),
      O => sample_count_24(2)
    );
\sample_count[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => sample_count(3),
      I1 => sample_count(0),
      I2 => sample_count(1),
      I3 => sample_count(2),
      O => sample_count_24(3)
    );
\sample_count[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6AAAAAAA"
    )
        port map (
      I0 => sample_count(4),
      I1 => sample_count(2),
      I2 => sample_count(1),
      I3 => sample_count(0),
      I4 => sample_count(3),
      O => sample_count_24(4)
    );
\sample_count[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => sample_count(5),
      I1 => sample_count(3),
      I2 => sample_count(0),
      I3 => sample_count(1),
      I4 => sample_count(2),
      I5 => sample_count(4),
      O => sample_count_24(5)
    );
\sample_count[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6AAAAAAA"
    )
        port map (
      I0 => sample_count(6),
      I1 => sample_count(4),
      I2 => \sample_count[7]_i_3_n_0\,
      I3 => sample_count(3),
      I4 => sample_count(5),
      O => sample_count_24(6)
    );
\sample_count[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => din_rdy,
      I1 => din_rdy_d,
      I2 => en,
      O => \sample_count[7]_i_1_n_0\
    );
\sample_count[7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => sample_count(7),
      I1 => sample_count(5),
      I2 => sample_count(3),
      I3 => \sample_count[7]_i_3_n_0\,
      I4 => sample_count(4),
      I5 => sample_count(6),
      O => sample_count_24(7)
    );
\sample_count[7]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => sample_count(2),
      I1 => sample_count(1),
      I2 => sample_count(0),
      O => \sample_count[7]_i_3_n_0\
    );
\sample_count_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[7]_i_1_n_0\,
      CLR => p_0_in,
      D => sample_count_24(0),
      Q => sample_count(0)
    );
\sample_count_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[7]_i_1_n_0\,
      CLR => p_0_in,
      D => sample_count_24(1),
      Q => sample_count(1)
    );
\sample_count_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[7]_i_1_n_0\,
      CLR => p_0_in,
      D => sample_count_24(2),
      Q => sample_count(2)
    );
\sample_count_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[7]_i_1_n_0\,
      CLR => p_0_in,
      D => sample_count_24(3),
      Q => sample_count(3)
    );
\sample_count_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[7]_i_1_n_0\,
      CLR => p_0_in,
      D => sample_count_24(4),
      Q => sample_count(4)
    );
\sample_count_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[7]_i_1_n_0\,
      CLR => p_0_in,
      D => sample_count_24(5),
      Q => sample_count(5)
    );
\sample_count_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[7]_i_1_n_0\,
      CLR => p_0_in,
      D => sample_count_24(6),
      Q => sample_count(6)
    );
\sample_count_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => clk,
      CE => \sample_count[7]_i_1_n_0\,
      CLR => p_0_in,
      D => sample_count_24(7),
      Q => sample_count(7)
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
