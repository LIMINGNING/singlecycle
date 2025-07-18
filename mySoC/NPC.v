`timescale 1ns / 1ps
`include "defines.vh"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/07/08 13:49:44
// Design Name: 
// Module Name: NPC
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


module NPC(
    input   wire                     rst,
    input   wire                     br,
    input   wire [31:0]              pc,
    input   wire [31:0]              offset,
    input   wire [31:0]              alu_c,
    input   wire [`NPC_OP_WIDTH-1:0] npc_op,
    output  reg  [31:0]              npc,
    output  wire [31:0]              pc_4
    );

    assign pc_4 = pc + 32'd4;

    always @(*) begin
        if (rst) begin
            npc = 32'h0000_0000; /* Reset NPC to 0 */
        end 
        else begin
            case (npc_op)
                `NPC_PC4:    npc = pc_4;                    /* Sequential execution */
                `NPC_JAL:    npc = pc + offset;             /* JAL instruction */
                `NPC_JALR:   npc = alu_c;                   /* JALR instruction */
                `NPC_BRANCH: npc = br ? pc + offset : pc_4; /* Branch instruction */
                default:     npc = pc_4;
            endcase
        end
    end

endmodule
