`timescale 1ns / 1ps
`include "defines.vh"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/07/08 16:11:51
// Design Name: 
// Module Name: RF_wD_MUX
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


module RF_wD_MUX(
    input wire  [`RF_WSEL_WIDTH-1:0] rf_wsel,
    input wire  [31:0]               alu_c,
    input wire  [31:0]               DRAM_rdo,
    input wire  [31:0]               pc4,
    input wire  [31:0]               sext,
    output reg  [31:0]               wD
    );

    always @(*) begin
        case (rf_wsel) 
            `RF_WSEL_ALUC: wD = alu_c;
            `RF_WSEL_DRAM: wD = DRAM_rdo;
            `RF_WSEL_PC4:  wD = pc4;
            `RF_WSEL_SEXT: wD = sext;
            default:       wD = 32'b0;
        endcase
    end

endmodule
