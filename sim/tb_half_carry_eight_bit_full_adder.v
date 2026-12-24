`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.11.2026 23:27:38
// Design Name: 
// Module Name: tb_half_carry_eight_bit_full_adder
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


module tb_half_carry_eight_bit_full_adder;

    reg [7:0] a;
    reg [7:0] b;
    reg       carry_in;
    
    wire [7:0] result;
    wire       half_carry, carry_out;
    
    half_carry_eight_bit_full_adder uut (
        .A(a),
        .B(b),
        .Cin(carry_in),
        .half_carry(half_carry),
        .Cout(carry_out),
        .S(result)
    );
    
    initial begin
        a = 8'h46; b = 8'h64; carry_in = 1'b0;
        #10
        
        a = 8'h46; b = 8'h6A; carry_in = 1'b0;
        #10

        a = 8'h46; b = 8'h69; carry_in = 1'b1;
        #10

        a = 8'hFF; b = 8'h01; carry_in = 1'b0;
        #10

        a = 8'hFE; b = 8'h01; carry_in = 1'b1;
        #10
        
        $finish;
    end
endmodule
