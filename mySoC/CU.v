`timescale 1ns / 1ps
`include "defines.vh"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/07/08 16:28:39
// Design Name: 
// Module Name: CU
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


module CU(
    input wire [6:0]                     opcode,
    input wire [2:0]                     funct3,
    input wire [6:0]                     funct7,
    output wire [`NPC_OP_WIDTH-1:0]      npc_op,
    output wire [`ALU_OP_WIDTH-1:0]      alu_op,
    output wire                          alu_asel,
    output wire                          alu_bsel,
    output wire [`RF_WSEL_WIDTH-1:0]     rf_wsel,
    output wire [`DRAM_SEL_WIDTH-1:0]    dram_sel,
    output wire                          rf_we,
    output wire                          ram_we,
    output wire [`SEXT_OP_WIDTH-1:0]     sext_op
    );

    wire ADD    =      (opcode == `OPCODE_R) && (funct3 == 3'b000) && (funct7 == 7'b0);
    wire SUB    =      (opcode == `OPCODE_R) && (funct3 == 3'b000) && (funct7 == 7'b0100000);
    wire AND    =      (opcode == `OPCODE_R) && (funct3 == 3'b111) && (funct7 == 7'b0);
    wire OR     =      (opcode == `OPCODE_R) && (funct3 == 3'b110) && (funct7 == 7'b0);
    wire XOR    =      (opcode == `OPCODE_R) && (funct3 == 3'b100) && (funct7 == 7'b0);
    wire SLL    =      (opcode == `OPCODE_R) && (funct3 == 3'b001) && (funct7 == 7'b0);
    wire SRL    =      (opcode == `OPCODE_R) && (funct3 == 3'b101) && (funct7 == 7'b0);
    wire SRA    =      (opcode == `OPCODE_R) && (funct3 == 3'b101) && (funct7 == 7'b0100000);
    wire SLT    =      (opcode == `OPCODE_R) && (funct3 == 3'b010) && (funct7 == 7'b0);
    wire SLTU   =      (opcode == `OPCODE_R) && (funct3 == 3'b011) && (funct7 == 7'b0);
    wire ADDI   =      (opcode == `OPCODE_I) && (funct3 == 3'b000);
    wire ANDI   =      (opcode == `OPCODE_I) && (funct3 == 3'b111);
    wire ORI    =      (opcode == `OPCODE_I) && (funct3 == 3'b110);
    wire XORI   =      (opcode == `OPCODE_I) && (funct3 == 3'b100);
    wire SLLI   =      (opcode == `OPCODE_I) && (funct3 == 3'b001);
    wire SRLI   =      (opcode == `OPCODE_I) && (funct3 == 3'b101) && (funct7[5] == 1'b0);
    wire SRAI   =      (opcode == `OPCODE_I) && (funct3 == 3'b101) && (funct7[5] == 1'b1);
    wire SLTI   =      (opcode == `OPCODE_I) && (funct3 == 3'b010);
    wire SLTIU  =      (opcode == `OPCODE_I) && (funct3 == 3'b011);
    wire LB     =      (opcode == `OPCODE_L) && (funct3 == 3'b000);
    wire LBU    =      (opcode == `OPCODE_L) && (funct3 == 3'b100);
    wire LH     =      (opcode == `OPCODE_L) && (funct3 == 3'b001);
    wire LHU    =      (opcode == `OPCODE_L) && (funct3 == 3'b101);
    wire LW     =      (opcode == `OPCODE_L) && (funct3 == 3'b010);
    wire JALR   =      (opcode == `OPCODE_JALR) && (funct3 == 3'b000);
    wire SB     =      (opcode == `OPCODE_S) && (funct3 == 3'b000);
    wire SH     =      (opcode == `OPCODE_S) && (funct3 == 3'b001);
    wire SW     =      (opcode == `OPCODE_S) && (funct3 == 3'b010);
    wire BEQ    =      (opcode == `OPCODE_B) && (funct3 == 3'b000);
    wire BNE    =      (opcode == `OPCODE_B) && (funct3 == 3'b001);
    wire BLT    =      (opcode == `OPCODE_B) && (funct3 == 3'b100);
    wire BLTU   =      (opcode == `OPCODE_B) && (funct3 == 3'b110);
    wire BGE    =      (opcode == `OPCODE_B) && (funct3 == 3'b101);
    wire BGEU   =      (opcode == `OPCODE_B) && (funct3 == 3'b111);
    wire LUI    =      (opcode == `OPCODE_LUI);
    wire AUIPC  =      (opcode == `OPCODE_AUIPC);
    wire JAL    =      (opcode == `OPCODE_J);

    wire npc_op_pc4     = ADD | SUB | AND | OR | XOR | SLL | SRL | SRA | SLT | SLTU |
                          ADDI | ANDI | ORI | XORI | SLLI | SRLI | SRAI | SLTI | SLTIU |
                          LB | LBU | LH | LHU | LW |
                          SB | SH | SW |
                          LUI | AUIPC;
    wire npc_op_jalr    = JALR;
    wire npc_op_branch  = BEQ | BNE | BLT | BLTU | BGE | BGEU;
    wire npc_op_jal     = JAL;

    assign npc_op = {2{npc_op_pc4}} & `NPC_PC4 |
                    {2{npc_op_jalr}} & `NPC_JALR |
                    {2{npc_op_branch}} & `NPC_BRANCH |
                    {2{npc_op_jal}} & `NPC_JAL;

    assign rf_we = (ADD | SUB | AND | OR | XOR | SLL | SRL | SRA | SLT | SLTU |
                 ADDI | ANDI | ORI | XORI | SLLI | SRLI | SRAI | SLTI | SLTIU |
                 LB | LBU | LH | LHU | LW |
                 JALR |
                 JAL |
                 LUI | AUIPC) ? 1'b1 : 1'b0;

    wire rf_wsel_alu  = ADD | SUB | AND | OR | XOR | SLL | SRL | SRA | SLT | SLTU |
                        ADDI | ANDI | ORI | XORI | SLLI | SRLI | SRAI | SLTI | SLTIU |
                        AUIPC;
    wire rf_wsel_dram = LB | LBU | LH | LHU | LW;
    wire rf_wsel_pc4  = JAL | JALR;
    wire rf_wsel_ext  = LUI;

    assign rf_wsel = {2{rf_wsel_alu}} & `RF_WSEL_ALUC |
                     {2{rf_wsel_dram}} & `RF_WSEL_DRAM |
                     {2{rf_wsel_pc4}} & `RF_WSEL_PC4 |
                     {2{rf_wsel_ext}} & `RF_WSEL_SEXT;

    wire sext_op_i = ADDI | ANDI | ORI | XORI | SLLI | SRLI | SRAI | SLTI | SLTIU |
                     LB | LBU | LH | LHU | LW |
                     JALR;
    wire sext_op_s = SB | SH | SW;
    wire sext_op_b = BEQ | BNE | BLT | BLTU | BGE | BGEU;
    wire sext_op_u = LUI | AUIPC;
    wire sext_op_j = JAL; 

    assign sext_op = {3{sext_op_i}} & `SEXT_I |
                     {3{sext_op_s}} & `SEXT_S |
                     {3{sext_op_b}} & `SEXT_B |
                     {3{sext_op_u}} & `SEXT_U |
                     {3{sext_op_j}} & `SEXT_J;

    wire alu_op_add = ADD | LB | LBU | LH | LHU | LW |
                      JALR | SB | SH | SW | ADDI | AUIPC;
    wire alu_op_sub = SUB;
    wire alu_op_and = AND | ANDI;
    wire alu_op_or  = OR | ORI;
    wire alu_op_xor = XOR | XORI;
    wire alu_op_sll = SLL | SLLI;
    wire alu_op_srl = SRL | SRLI;
    wire alu_op_sra = SRA | SRAI;
    wire alu_op_slt = SLT | SLTI;
    wire alu_op_sltu = SLTU | SLTIU;
    wire alu_op_beq = BEQ;
    wire alu_op_bne = BNE;
    wire alu_op_blt = BLT;
    wire alu_op_bltu = BLTU;
    wire alu_op_bge = BGE;
    wire alu_op_bgeu = BGEU;

    assign alu_op = {4{alu_op_add}} & `ALU_ADD |
                    {4{alu_op_sub}} & `ALU_SUB |
                    {4{alu_op_and}} & `ALU_AND |
                    {4{alu_op_or}} & `ALU_OR |
                    {4{alu_op_xor}} & `ALU_XOR |
                    {4{alu_op_sll}} & `ALU_SLL |
                    {4{alu_op_srl}} & `ALU_SRL |
                    {4{alu_op_sra}} & `ALU_SRA |
                    {4{alu_op_slt}} & `ALU_SLT |
                    {4{alu_op_sltu}} & `ALU_SLTU |
                    {4{alu_op_beq}} & `ALU_BEQ |
                    {4{alu_op_bne}} & `ALU_BNE |
                    {4{alu_op_blt}} & `ALU_BLT |
                    {4{alu_op_bltu}} & `ALU_BLTU |
                    {4{alu_op_bge}} & `ALU_BGE |
                    {4{alu_op_bgeu}} & `ALU_BGEU;


    wire alu_asel_rd1 = ADD | SUB | AND | OR | XOR | SLL | SRL | SRA | SLT | SLTU |
                   ADDI | ANDI | ORI | XORI | SLLI | SRLI | SRAI | SLTI | SLTIU |
                   LB | LBU | LH | LHU | LW |
                   JALR |
                   SB | SH | SW |
                   BEQ | BNE | BLT | BLTU | BGE | BGEU;
    wire alu_asel_pc = AUIPC;

    assign alu_asel = {2{alu_asel_rd1}} & `ALU_ASEL_RD1 |
                      {2{alu_asel_pc}} & `ALU_ASEL_PC;


    wire alu_bsel_rd2 = ADD | SUB | AND | OR | XOR | SLL | SRL | SRA | SLT | SLTU |
                        BEQ | BNE | BLT | BLTU | BGE | BGEU;
    wire alu_bsel_sext = ADDI | ANDI | ORI | XORI | SLLI | SRLI | SRAI | SLTI | SLTIU |
                         LB | LBU | LH | LHU | LW |
                         JALR |
                         SB | SH | SW |
                         AUIPC;

    assign alu_bsel = {2{alu_bsel_rd2}} & `ALU_BSEL_RD2 |
                      {2{alu_bsel_sext}} & `ALU_BSEL_SEXT;

    assign ram_we = (SB | SH | SW) ? 1'b1 : 1'b0;

    wire dram_sel_lb = LB;
    wire dram_sel_lbu = LBU;
    wire dram_sel_lh = LH;
    wire dram_sel_lhu = LHU;
    wire dram_sel_lw = LW;
    wire dram_sel_sb = SB;
    wire dram_sel_sh = SH;
    wire dram_sel_sw = SW;
    assign dram_sel = {3{dram_sel_lb}} & `DRAM_SEL_LB |
                      {3{dram_sel_lbu}} & `DRAM_SEL_LBU |
                      {3{dram_sel_lh}} & `DRAM_SEL_LH |
                      {3{dram_sel_lhu}} & `DRAM_SEL_LHU |
                      {3{dram_sel_lw}} & `DRAM_SEL_LW |
                      {3{dram_sel_sb}} & `DRAM_SEL_SB |
                      {3{dram_sel_sh}} & `DRAM_SEL_SH |
                      {3{dram_sel_sw}} & `DRAM_SEL_SW;

endmodule