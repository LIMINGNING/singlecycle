`timescale 1ns / 1ps
`include "defines.vh"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/07/08 16:02:41
// Design Name: 
// Module Name: ALU_input_MUX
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


module ALU_input_MUX(
    input wire [31:0] rD1,
    input wire [31:0] rD2,
    input wire [31:0] pc,
    input wire [31:0] sext,
    input wire        alu_asel,
    input wire        alu_bsel,
    output reg [31:0] A,
    output reg [31:0] B
    );

    always @(*) begin
        case (alu_asel) 
            `ALU_ASEL_RD1: A = rD1;
            `ALU_ASEL_PC:  A = pc;
            default: A = 32'b0;
        endcase
    end

    always @(*) begin
        case (alu_bsel) 
            `ALU_BSEL_RD2:  B = rD2;
            `ALU_BSEL_SEXT: B = sext;
            default: B = 32'b0;
        endcase
    end

endmodule
