// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.1.2 (win64) Build 5164865 Thu Sep  5 14:37:11 MDT 2024
// Date        : Mon Jan 13 15:03:07 2025
// Host        : DonGun running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               d:/Projects/ERN24004/Projects/PYNQ-Z1/ADC/ADC.gen/sources_1/bd/adcv3/ip/adcv3_filter_map_3/adcv3_filter_map_3_stub.v
// Design      : adcv3_filter_map_3
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "filter_map,Vivado 2024.1.2" *)
module adcv3_filter_map_3(sg_in, en1, en2, en3, en4)
/* synthesis syn_black_box black_box_pad_pin="sg_in[3:0],en1,en2,en3,en4" */;
  input [3:0]sg_in;
  output en1;
  output en2;
  output en3;
  output en4;
endmodule
