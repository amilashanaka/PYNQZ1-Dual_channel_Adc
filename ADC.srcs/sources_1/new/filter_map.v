`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.12.2024 16:04:57
// Design Name: 
// Module Name: filter_map
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module filter_map(

    input wire [3:0]  sg_in,
    output wire en1,
output wire en2,
output wire en3,

output wire en4


    );
    
    assign en1 =sg_in[0]? 1:0;
     assign en2 =sg_in[1]? 1:0;
      assign en3 =sg_in[2]? 1:0;
       assign en4 =sg_in[3]? 1:0;
    
endmodule
