`timescale 1ns / 1ps
`include "defines.vh"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/07/08 14:38:48
// Design Name: 
// Module Name: RF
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


module RF(
    input  wire         clk,
    input  wire         rst,
    input  wire [4:0]   rR1,
    input  wire [4:0]   rR2,
    input  wire [4:0]   wR,
    input  wire [31:0]  wD,
    input  wire         rf_we,
    output wire [31:0]  rD1,
    output wire [31:0]  rD2
    );

    reg [31:0] rf [0:31];
    integer i;
    
    always @(posedge clk) begin
        if (rf_we && wR == 5'b0) begin
            rf[wR] <= 32'b0;
        end
        else if (rf_we && wR != 5'b0) begin
            rf[wR] <= wD;
        end
        else
            rf[wR] <= rf[wR];
    end

    assign rD1 = rf[rR1];
    assign rD2 = rf[rR2];

endmodule
