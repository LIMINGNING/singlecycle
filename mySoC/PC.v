`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/07/08 13:31:18
// Design Name: 
// Module Name: PC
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


module PC(
    input   wire        clk,
    input   wire        rst,
    input   wire [31:0] din,
    output  reg  [31:0] pc
    );

    reg flag; /* Make sure the first pc is 0x0000_0000 after reset */

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            pc <= 32'h0000_0000; /* Reset PC to 0 */
            flag <= 1;
        end
        else if(flag) begin
            pc <= 32'h0000_0000; /* Reset PC to 0 */
            flag <= 0;
        end
        else begin
            pc <= din;
            flag <= flag; /* Set flag to indicate PC has been updated */
        end
    end

endmodule
