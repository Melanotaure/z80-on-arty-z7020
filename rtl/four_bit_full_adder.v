//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.11.2026 20:37:55
// Design Name: 
// Module Name: four_bit_full_adder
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


module four_bit_full_adder(
    input   [3:0]   A,
    input   [3:0]   B,
    input           Cin,
    output  [3:0]   S,
    output          Cout
    );

    assign {Cout, S} = A + B + Cin;
endmodule
