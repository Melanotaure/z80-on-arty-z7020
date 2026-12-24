`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.11.2026 23:00:35
// Design Name: 
// Module Name: tb_four_bit_full_adder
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


module tb_four_bit_full_adder;

    reg [3:0] a;
    reg [3:0] b;
    reg       carry_in;
    
    wire [3:0] result;
    wire carry_out;
    
    four_bit_full_adder uut (
        .A(a),
        .B(b),
        .Cin(carry_in),
        .S(result),
        .Cout(carry_out)
    );
    
    initial begin
        a = 4'd4; b = 4'd6; carry_in = 1'b0;
        #10
        
        a = 4'd4; b = 4'd6; carry_in = 1'b1;
        #10

        a = 4'd15; b = 4'd1; carry_in = 1'b0;
        #10
        
        a = 4'd15; b = 4'd0; carry_in = 1'b1;
        #10

        $finish;
    end 
endmodule
