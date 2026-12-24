`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.11.2026 18:58:54
// Design Name: 
// Module Name: dual_edge_example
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


module dual_edge_example(
    input clk,
    input rst,
    input entree,
    output reg sig1,
    output reg sig2
    );
    
    // 1. Premier signal : change sur le front montant (posedge)
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sig1 <= 1'b0;
        end else begin
            sig1 <= entree;
        end
    end

    // 2. Signal suivant : s'active sur le front descendant (negedge) du même cycle
    always @(negedge clk or posedge rst) begin
        if (rst) begin
            sig2 <= 1'b0;
        end else begin
            sig2 <= sig1;
        end
    end

endmodule
