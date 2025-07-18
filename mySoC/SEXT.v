`timescale 1ns / 1ps
`include "defines.vh"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/07/08 15:04:09
// Design Name: 
// Module Name: SEXT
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


module SEXT(
    input wire [24:0]                din,
    input wire [`SEXT_OP_WIDTH-1:0]  sext_op,
    output reg [31:0]                sext
    );

    always @(*) begin
        case(sext_op)
            `SEXT_I: sext = {{20{din[24]}}, din[24:13]};
            `SEXT_S: sext = {{20{din[24]}}, din[24:18], din[4:0]};
            `SEXT_B: sext = {{20{din[24]}}, din[0], din[23:18], din[4:1], 1'b0};
            `SEXT_U: sext = {din[24:5], 12'b0};
            `SEXT_J: sext = {{12{din[24]}}, din[12:5], din[13], din[23:14], 1'b0};
            default: sext = 32'b0;
        endcase 
    end

endmodule
