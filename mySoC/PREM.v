`timescale 1ns / 1ps
`include "defines.vh"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/07/08 15:23:49
// Design Name: 
// Module Name: PREM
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


module PREM(
    input   wire [31:0]                wdin,
    input   wire [31:0]                adr,
    input   wire                       we_in,
    input   wire [`DRAM_SEL_WIDTH-1:0] dram_sel,
    input   wire [31:0]                DRAM_rdata_in,
    output  wire                       we_out,
    output  wire [31:0]                addr_out,
    output  reg  [31:0]                wdout,
    output  reg  [31:0]                rdo
    );

    assign we_out = we_in;
    assign addr_out = adr;

    always @(*) begin
        case (dram_sel) 
            `DRAM_SEL_LW: begin
                rdo = DRAM_rdata_in;
            end
            `DRAM_SEL_LB: begin
                case (adr[1:0]) 
                    0: rdo = {{24{DRAM_rdata_in[7]}}, DRAM_rdata_in[7:0]};
                    1: rdo = {{24{DRAM_rdata_in[15]}}, DRAM_rdata_in[15:8]};
                    2: rdo = {{24{DRAM_rdata_in[23]}}, DRAM_rdata_in[23:16]};
                    3: rdo = {{24{DRAM_rdata_in[31]}}, DRAM_rdata_in[31:24]};
                    default: rdo = 32'b0;
                endcase 
            end
            `DRAM_SEL_LBU: begin
                case (adr[1:0]) 
                    0: rdo = {{24{1'b0}}, DRAM_rdata_in[7:0]};
                    1: rdo = {{24{1'b0}}, DRAM_rdata_in[15:8]};
                    2: rdo = {{24{1'b0}}, DRAM_rdata_in[23:16]};
                    3: rdo = {{24{1'b0}}, DRAM_rdata_in[31:24]};
                    default: rdo = 32'b0;
                endcase 
            end
            `DRAM_SEL_LH: begin
                case (adr[1:0]) 
                    0: rdo = {{16{DRAM_rdata_in[15]}}, DRAM_rdata_in[15:0]};
                    1: rdo = {{16{DRAM_rdata_in[23]}}, DRAM_rdata_in[23:8]};
                    2: rdo = {{16{DRAM_rdata_in[31]}}, DRAM_rdata_in[31:16]};
                    default: rdo = 32'b0;
                endcase 
            end
            `DRAM_SEL_LHU: begin
                case (adr[1:0]) 
                    0: rdo = {{16{1'b0}}, DRAM_rdata_in[15:0]};
                    1: rdo = {{16{1'b0}}, DRAM_rdata_in[23:8]};
                    2: rdo = {{16{1'b0}}, DRAM_rdata_in[31:16]};
                    default: rdo = 32'b0;
                endcase 
            end
            `DRAM_SEL_SW: begin
                wdout = wdin;
            end
            `DRAM_SEL_SB: begin
                case (adr[1:0]) 
                    0: begin
                        wdout = {DRAM_rdata_in[31:8],wdin[7:0]};
                    end
                    1: begin
                        wdout = {DRAM_rdata_in[31:16], wdin[7:0], DRAM_rdata_in[7:0]};
                    end
                    2: begin
                        wdout = {DRAM_rdata_in[31:24], wdin[7:0], DRAM_rdata_in[15:0]};
                    end
                    3: begin
                        wdout = {wdin[7:0], DRAM_rdata_in[23:0]};
                    end
                    default: wdout = 32'b0;
                endcase 
            end
            `DRAM_SEL_SH: begin
                case (adr[1:0]) 
                    0: begin
                        wdout = {DRAM_rdata_in[31:16], wdin[15:0]};
                    end
                    1: begin
                        wdout = {DRAM_rdata_in[31:24], wdin[15:0], DRAM_rdata_in[7:0]};
                    end
                    2: begin
                        wdout = {wdin[15:0], DRAM_rdata_in[15:0]};
                    end
                    default: wdout = 32'b0;
                endcase 
            end
            default: begin
                wdout = wdin;
                rdo = 32'b0;
            end
        endcase 
    end

endmodule