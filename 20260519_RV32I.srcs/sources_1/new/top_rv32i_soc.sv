`timescale 1ns / 1ps


module top_rv32i_soc (
    input clk,
    input rst
);

    // logic 연결...
    logic [31:0] instr_addr, instr_code;
    instruction_mem U_INSTR_MEM (.*);
    rv32i_cpu U_RV32I_CPU (.*);



endmodule
