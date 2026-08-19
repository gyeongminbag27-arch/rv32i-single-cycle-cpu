`timescale 1ns / 1ps


module instruction_mem (
    input  logic [31:0] instr_addr,
    output logic [31:0] instr_code

);

    logic [31:0] instr_rom[0:15];  // 32 bit 명령어 -> 16개 저장

    initial begin
        instr_rom[0]  = 32'h0031_02b3;  //x5 =x2+x3 
        instr_rom[1]  = 32'h0041_82b3;  //x5 =x4+x3
        // g 선생의 코드
        instr_rom[2]  = 32'h4041_8333;  // SUB  x6  = x3 - x4
        instr_rom[3]  = 32'h0041_93b3;  // SLL  x7  = x3 << x4[4:0]
        instr_rom[4]  = 32'h0041_a433;  // SLT  x8  = signed(x3 < x4)
        instr_rom[5]  = 32'h0041_b4b3;  // SLTU x9  = unsigned(x3 < x4)
        instr_rom[6]  = 32'h0041_c533;  // XOR  x10 = x3 ^ x4
        instr_rom[7]  = 32'h0041_d5b3;  // SRL  x11 = x3 >> x4[4:0]
        instr_rom[8]  = 32'h4041_d633;  // SRA  x12 = x3 >>> x4[4:0]
        instr_rom[9]  = 32'h0041_e6b3;  // OR   x13 = x3 | x4
        instr_rom[10] = 32'h0041_f733;  // AND  x14 = x3 & x4

        instr_rom[11] = 32'h0000_0000;
        instr_rom[12] = 32'h0000_0000;
        instr_rom[13] = 32'h0000_0000;
        instr_rom[14] = 32'h0000_0000;
        instr_rom[15] = 32'h0000_0000;
    end

    assign instr_code = instr_rom[instr_addr[31:2]];

endmodule
