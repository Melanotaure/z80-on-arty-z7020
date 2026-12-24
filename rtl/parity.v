`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 21.11.2026 16:19:04
// Design Name: 
// Module Name: parity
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


module parity(
    input wire [7:0] val,
    output wire res
    );
    
    assign res = ~(val[0] ^ val[1] ^ val[2] ^ val[3] ^ val[4] ^ val[5] ^ val[6] ^ val[7]);
endmodule
