/* Annotate this macro before synthesis */
`define RUN_TRACE

/* WIDTH */ 
`define NPC_OP_WIDTH   2
`define SEXT_OP_WIDTH  3
`define ALU_OP_WIDTH   4
`define DRAM_SEL_WIDTH 3
`define RF_WSEL_WIDTH  2

/* NPC operation */
`define NPC_PC4     2'b00 
`define NPC_JAL     2'b01 
`define NPC_JALR    2'b10
`define NPC_BRANCH  2'b11

/* EXT operation */
`define SEXT_I      3'b000 
`define SEXT_S      3'b001
`define SEXT_B      3'b010
`define SEXT_U      3'b011
`define SEXT_J      3'b100

/* ALU operation */
`define ALU_ADD     4'b0000
`define ALU_SUB     4'b0001
`define ALU_SLT     4'b0010
`define ALU_SLTU    4'b0011
`define ALU_AND     4'b0100
`define ALU_OR      4'b0101
`define ALU_XOR     4'b0110
`define ALU_SLL     4'b0111
`define ALU_SRL     4'b1000
`define ALU_SRA     4'b1001
`define ALU_BEQ     4'b1010
`define ALU_BNE     4'b1011
`define ALU_BLT     4'b1100
`define ALU_BLTU    4'b1101
`define ALU_BGE     4'b1110
`define ALU_BGEU    4'b1111

/* PREM operation */
`define DRAM_SEL_LW  3'b000
`define DRAM_SEL_LH  3'b001
`define DRAM_SEL_LHU 3'b010
`define DRAM_SEL_LB  3'b011
`define DRAM_SEL_LBU 3'b100
`define DRAM_SEL_SW  3'b101
`define DRAM_SEL_SH  3'b110
`define DRAM_SEL_SB  3'b111

/* ALU selection */
`define ALU_ASEL_RD1  1'b0
`define ALU_ASEL_PC   1'b1
`define ALU_BSEL_RD2  1'b0
`define ALU_BSEL_SEXT 1'b1

/* RF selection */
`define RF_WSEL_ALUC  2'b00
`define RF_WSEL_DRAM  2'b01
`define RF_WSEL_PC4   2'b10
`define RF_WSEL_SEXT  2'b11

/* opcode */
`define OPCODE_R     7'b0110011
`define OPCODE_I     7'b0010011
`define OPCODE_L     7'b0000011
`define OPCODE_S     7'b0100011
`define OPCODE_B     7'b1100011
`define OPCODE_LUI   7'b0110111
`define OPCODE_J     7'b1101111
`define OPCODE_JALR  7'b1100111
`define OPCODE_AUIPC 7'b0010111

/* The port address of the peripheral I/0 interface circuit */
`define PERI_ADDR_DIG   32'hFFFF_F000
`define PERI_ADDR_LED   32'hFFFF_F060
`define PERI_ADDR_SW    32'hFFFF_F070
`define PERI_ADDR_BTN   32'hFFFF_F078
`define PERI_ADDR_TIMER_A 32'hFFFF_F020
`define PERI_ADDR_TIMER_B 32'hFFFF_F024
