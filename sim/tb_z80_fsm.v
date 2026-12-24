`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.11.2026 22:43:10
// Design Name: 
// Module Name: tb_z80_fsm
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


module tb_z80_fsm;

    reg clk     = 1'b0;
    reg rst_n   = 1'b0;
    reg wait_n  = 1'b1;
    
    wire m1_n, mreq_n, rd_n, wr_n, rfsh_n, halt_n;
    
    // Z80 clock at 4 MHz (period 250 ns)
    always #125 clk = ~clk;
    
    integer cycles = 0;
    
    always @(posedge clk) begin
        if (rst_n && halt_n)
            cycles <= cycles + 1;
    end
    
    z80_fsm dut (
        .clk    (clk),
        .rst_n  (rst_n),
        .wait_n (wait_n),
        .m1_n   (m1_n),
        .mreq_n (mreq_n),
        .rd_n   (rd_n),
        .wr_n   (wr_n),
        .rfsh_n (rfsh_n),
        .halt_n (halt_n),
        .pc_to_addr_bus(pc_to_addr_bus),
        .ir_to_addr_bus(ir_to_addr_bus),
        .lock_addr_bus (lock_addr_bus),
        .read_data_bus (read_data_bus),
        .inc_pc        (inc_pc)
    );
    
    initial begin
        // Clean reset sequence
        rst_n = 1'b0;
        repeat (2) @(posedge clk);
        @(negedge clk);
        rst_n = 1'b1;
        
        while (cycles < 8) begin
            @(posedge clk);
            #1;
        end
        
        $finish;
    end
endmodule
