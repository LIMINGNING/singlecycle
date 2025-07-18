`timescale 1ns / 1ps

`include "defines.vh"

module myCPU (
    input  wire         cpu_rst,
    input  wire         cpu_clk,

    // Interface to IROM
`ifdef RUN_TRACE
    output wire [15:0]  inst_addr,
`else
    output wire [13:0]  inst_addr,
`endif
    input  wire [31:0]  inst,
    
    // Interface to Bridge
    output wire [31:0]  Bus_addr,
    input  wire [31:0]  Bus_rdata,
    output wire         Bus_we,
    output wire [31:0]  Bus_wdata

`ifdef RUN_TRACE
    ,// Debug Interface
    output wire         debug_wb_have_inst,
    output wire [31:0]  debug_wb_pc,
    output              debug_wb_ena,
    output wire [ 4:0]  debug_wb_reg,
    output wire [31:0]  debug_wb_value
`endif
);

    wire [31:0]                 npc;
    wire [31:0]                 pc;
    wire [31:0]                 pc4;
    wire [31:0]                 sext;
    wire [`SEXT_OP_WIDTH-1:0]   sext_op;
    wire                        alu_f;
    wire [31:0]                 alu_c;
    wire [`NPC_OP_WIDTH-1:0]    npc_op;
    wire [`ALU_OP_WIDTH-1:0]    alu_op;
    wire                        alu_asel;
    wire                        alu_bsel;
    wire [`RF_WSEL_WIDTH-1:0]   rf_wsel;
    wire [`DRAM_SEL_WIDTH-1:0]  dram_sel;
    wire                        rf_we;
    wire                        ram_we;
    wire [31:0]                 rD1;
    wire [31:0]                 rD2;
    wire [31:0]                 wD;
    wire [31:0]                 A;
    wire [31:0]                 B;
    wire [31:0]                 DRAM_rdo;

    assign inst_addr = pc;
    /* assign Bus_we = ram_we;
    assign Bus_wdata = rD2;
    assign Bus_addr = alu_c; */

    NPC U_NPC(
        .rst    (cpu_rst),
        .br     (alu_f),
        .pc     (pc),
        .offset (sext),
        .alu_c  (alu_c),
        .npc_op (npc_op),
        .npc    (npc),
        .pc_4   (pc4)
    );

    PC U_PC(
        .clk    (cpu_clk),
        .rst    (cpu_rst),
        .din    (npc),
        .pc     (pc)
    );

    SEXT U_SEXT(
        .din    (inst[31:7]),
        .sext_op(sext_op),
        .sext   (sext)
    );

    RF U_RF(
        .clk    (cpu_clk),
        .rst    (cpu_rst),
        .rR1    (inst[19:15]),
        .rR2    (inst[24:20]),
        .wR     (inst[11:7]),
        .wD     (wD),
        .rf_we  (rf_we),
        .rD1    (rD1),
        .rD2    (rD2)
    );

    ALU_input_MUX U_ALU_input_MUX(
        .rD1            (rD1),
        .rD2            (rD2),
        .pc             (pc),
        .sext           (sext),
        .alu_asel       (alu_asel),
        .alu_bsel       (alu_bsel),
        .A              (A),
        .B              (B)
    );

    ALU U_ALU(
        .A              (A),
        .B              (B),
        .alu_op         (alu_op),
        .alu_c          (alu_c),
        .alu_f          (alu_f)
    );

    PREM U_PREM(
        .wdin           (rD2),
        .adr            (alu_c),
        .we_in          (ram_we),
        .dram_sel       (dram_sel),
        .DRAM_rdata_in  (Bus_rdata),
        .we_out         (Bus_we),
        .addr_out       (Bus_addr),
        .wdout          (Bus_wdata),
        .rdo            (DRAM_rdo)
    );

    RF_wD_MUX U_RF_wD_MUX(
        .rf_wsel        (rf_wsel),
        .alu_c          (alu_c),
        .DRAM_rdo       (DRAM_rdo),
        .pc4            (pc4),
        .sext           (sext),
        .wD             (wD)
    );

    CU U_CU(
        .opcode         (inst[6:0]),
        .funct3         (inst[14:12]),
        .funct7         (inst[31:25]),
        .npc_op         (npc_op),
        .alu_op         (alu_op),
        .alu_asel       (alu_asel),
        .alu_bsel       (alu_bsel),
        .rf_wsel        (rf_wsel),
        .dram_sel       (dram_sel),
        .rf_we          (rf_we),
        .ram_we         (ram_we),
        .sext_op        (sext_op)
    );

`ifdef RUN_TRACE
    // Debug Interface
    assign debug_wb_have_inst = 1;
    assign debug_wb_pc        = pc;
    assign debug_wb_ena       = rf_we;
    assign debug_wb_reg       = inst[11:7];
    assign debug_wb_value     = wD;
`endif

endmodule
