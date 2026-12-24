`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.11.2026 20:36:46
// Design Name: 
// Module Name: z80_decoder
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


module z80_decoder(
    input wire [7:0] ir,
    
    // Bank register selection
    output reg [2:0] reg_src,
    output reg [2:0] reg_dst
    );
    
    wire [1:0] x = ir[7:6];
    wire [2:0] y = ir[5:3];
    wire [2:0] z = ir[2:0];
    wire [1:0] p =  y[2:1];
    wire       q =  y[0];
    
    // FOR x = 1
    wire is_ld_r_r = (x == 2'b01) && (y != 3'b110); // Exclude LD (HL), r and LD (HL), (HL) which is HALT
    wire is_halt   = (x == 2'b01) && (y == 3'b110) && (z == 3'b110);
endmodule
