`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.11.2026 19:22:42
// Design Name: 
// Module Name: z80_fsm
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


module z80_fsm(
    // CPU External Bus input signals
    input wire         clk,
    input wire         rst_n,
    input wire         wait_n,

    // CPU External Bus output signals
    output reg         m1_n,
    output reg         mreq_n,
    output reg         rd_n,
    output reg         wr_n,
    output reg         rfsh_n,
    output reg         halt_n,
    
    // Resgister Control
    output reg pc_to_addr_bus,
    output reg ir_to_addr_bus,
    output reg lock_addr_bus,
    output reg read_data_bus,
    output reg inc_pc
    );
    
    localparam M1_T1_0  = 5'd0;
    localparam M1_T1_1  = 5'd1;
    localparam M1_T2_0  = 5'd2;
    localparam M1_T2_1  = 5'd3;
    localparam M1_T3_0  = 5'd4;
    localparam M1_T3_1  = 5'd5;
    localparam M1_T4_0  = 5'd6;
    // localparam M1_T4_1  = 5'd7;

    reg [4:0] state;
    
    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n) begin
            // Internal state
            state   <= M1_T1_0;
            // External signals
            m1_n    <= 1'b1;
            mreq_n  <= 1'b1;
            rd_n    <= 1'b1;
            wr_n    <= 1'b1;
            rfsh_n  <= 1'b1;
            halt_n  <= 1'b1;
            // Internal control signals
            pc_to_addr_bus <= 1'b0;
            ir_to_addr_bus <= 1'b0;
            lock_addr_bus  <= 1'b0;
            read_data_bus  <= 1'b0;
            inc_pc         <= 1'b0;
        end else begin
            case (state)
                // M1 cycle: Opcode Fetch (4 T-states)
                M1_T1_0: begin
                    pc_to_addr_bus  <= 1'b1;
                    lock_addr_bus   <= 1'b0;
                    m1_n            <= 1'b0;
                    mreq_n          <= 1'b1;
                    wr_n            <= 1'b1;
                    rfsh_n          <= 1'b1;
                    state           <= M1_T1_1;
                end
                M1_T2_0: begin
                    state <= M1_T2_1;
                end
                M1_T3_0: begin
                    inc_pc          <= 1'b0;
                    pc_to_addr_bus  <= 1'b0;
                    lock_addr_bus   <= 1'b0;
                    read_data_bus   <= 1'b1;
                    m1_n            <= 1'b1;
                    mreq_n          <= 1'b1;
                    rd_n            <= 1'b1;
                    state           <= M1_T3_1;
                end
                M1_T4_0: begin
                    lock_addr_bus   <= 1'b1;
                    ir_to_addr_bus  <= 1'b0;
                    mreq_n          <= 1'b0;
                    state           <= M1_T1_0;
                end
                default: state <= M1_T1_0;
            endcase
        end
    end
    
    always @(negedge clk) begin
        case (state)
            M1_T1_1: begin
                mreq_n          <= 1'b0;
                rd_n            <= 1'b0;
                lock_addr_bus   <= 1'b1;
                state           <= M1_T2_0;
            end
            M1_T2_1: begin
                if (wait_n) begin
                    inc_pc  <= 1'b1;
                    state   <= M1_T3_0;
                end
            end
            M1_T3_1: begin
                read_data_bus   <= 1'b0;
                ir_to_addr_bus  <= 1'b1;
                lock_addr_bus   <= 1'b1;
                mreq_n          <= 1'b0;
                rfsh_n          <= 1'b0;
                state           <= M1_T4_0;
            end
        endcase
    end
endmodule
