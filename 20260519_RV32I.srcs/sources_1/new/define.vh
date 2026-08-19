// 중복 사용 미리 선언 
// OP-CODE instruction code [6:0]
`define R_TYPE 7'b011_0011

// R-type instruction
// {funct7[6],funct3} = 4bit
// code optimize 
`define ADD     4'b0_000
`define SUB     4'b1_000
`define SLL     4'b0_001
`define SLT     4'b0_010
`define SLTU    4'b0_011
`define XOR     4'b0_100
`define SRL     4'b0_101
`define SRA     4'b1_101
`define OR      4'b0_110
`define AND     4'b0_111


