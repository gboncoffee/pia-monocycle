`include "decoder_consts.vh"

module next_pc (
                input wire [31:0]               pc,
                input wire                      clk,
                input wire                      takeBranch,
                input wire [31:0]               imm,
                input wire [31:0]               a,
                input wire [`JMP_TYPE_SIZE-1:0] jmpType,
                input wire                      halt,
                output wire [31:0]              nextPC
                );
    assign nextPC = halt == 1 ? pc :
                    jmpType == `JMP_NO_JMP_2 ? pc + 2 :
                    jmpType == `JMP_NO_JMP_4 ? pc + 4 :
                    jmpType == `JMP_COND ? (takeBranch == 1 ? pc + imm :
                                            pc + 4) :
                    jmpType == `JMP_UNCOND_IMM ? imm :
                    jmpType == `JMP_UNCOND_RIMM ? pc + imm :
                    jmpType == `JMP_UNCOND_REG ? a :
                    32'b0;
endmodule // next_pc
