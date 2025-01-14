-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2024.1.2 (win64) Build 5164865 Thu Sep  5 14:37:11 MDT 2024
-- Date        : Mon Jan 13 15:03:07 2025
-- Host        : DonGun running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               d:/Projects/ERN24004/Projects/PYNQ-Z1/ADC/ADC.gen/sources_1/bd/adcv3/ip/adcv3_filter_map_3/adcv3_filter_map_3_sim_netlist.vhdl
-- Design      : adcv3_filter_map_3
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity adcv3_filter_map_3 is
  port (
    sg_in : in STD_LOGIC_VECTOR ( 3 downto 0 );
    en1 : out STD_LOGIC;
    en2 : out STD_LOGIC;
    en3 : out STD_LOGIC;
    en4 : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of adcv3_filter_map_3 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of adcv3_filter_map_3 : entity is "adcv3_filter_map_3,filter_map,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of adcv3_filter_map_3 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of adcv3_filter_map_3 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of adcv3_filter_map_3 : entity is "filter_map,Vivado 2024.1.2";
end adcv3_filter_map_3;

architecture STRUCTURE of adcv3_filter_map_3 is
  signal \^sg_in\ : STD_LOGIC_VECTOR ( 3 downto 0 );
begin
  \^sg_in\(3 downto 0) <= sg_in(3 downto 0);
  en1 <= \^sg_in\(0);
  en2 <= \^sg_in\(1);
  en3 <= \^sg_in\(2);
  en4 <= \^sg_in\(3);
end STRUCTURE;
