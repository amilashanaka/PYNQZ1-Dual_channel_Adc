-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2024.1.2 (win64) Build 5164865 Thu Sep  5 14:37:11 MDT 2024
-- Date        : Mon Jan 13 15:03:07 2025
-- Host        : DonGun running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               d:/Projects/ERN24004/Projects/PYNQ-Z1/ADC/ADC.gen/sources_1/bd/adcv3/ip/adcv3_filter_map_3/adcv3_filter_map_3_stub.vhdl
-- Design      : adcv3_filter_map_3
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity adcv3_filter_map_3 is
  Port ( 
    sg_in : in STD_LOGIC_VECTOR ( 3 downto 0 );
    en1 : out STD_LOGIC;
    en2 : out STD_LOGIC;
    en3 : out STD_LOGIC;
    en4 : out STD_LOGIC
  );

end adcv3_filter_map_3;

architecture stub of adcv3_filter_map_3 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "sg_in[3:0],en1,en2,en3,en4";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "filter_map,Vivado 2024.1.2";
begin
end;
