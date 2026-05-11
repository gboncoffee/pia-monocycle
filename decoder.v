`include "decoder_consts.vh"
`include "ula_consts.vh"

module decoder (
                input wire [31:0]                   instruction,
                output wire [3:0]                   ulaFunc,
                output wire [3:0]                   rd,
                output wire [3:0]                   rs,
                output wire [31:0]                  imm,
                output wire [`JMP_TYPE_SIZE-1:0]    jmpType,
                output wire [`BRANCH_TYPE_SIZE-1:0] branchType,
                output wire                         regWE,
                output wire                         st,
                output wire                         ld,
                output wire [`ULA_B_TYPE_SIZE-1:0]  ulaBType,
                output wire                         halt,
                output wire                         is4Bytes
                );
    wire [3:0] opcode;
    wire [3:0] opcode2;

    assign opcode = instruction[3:0];
    assign opcode2 = instruction[11:8];

    assign halt = opcode == 'b1111 ? 1 : 0;

    // Stores.
    assign st = (opcode == 'b1010 && opcode2[2] == 1 && opcode2[3] == 0) ?
                1 : 0;
    // Loads.
    assign ld = (opcode == 'b1010 && opcode2[2] == 0 && opcode2[3] == 0) ?
                1 : 0;

    // rd is fixed to 0 in J instructions.
    assign rd = (opcode == 'b1101 || opcode == 'b1110) ? 0 : instruction[7:4];

    assign rs = instruction[15:12];

    // SI.
    assign imm = opcode[3] == 0 ? {{24{instruction[15]}}, instruction[15:8]} :
                 // I.
                 opcode == 'b1011 ? {
                                     opcode2 == 'b0110 ?
                                     11'b0 : {11{instruction[15]}},
                                     instruction[15:12],
                                     instruction[31:16]
                                     } :
                 // B.
                 opcode == 'b1100 ? {
                                     {16{instruction[16]}},
                                     instruction[31:17],
                                     1'b0
                                     } :
                 // J, not relative.
                 opcode == 'b1101 ? {4'b0,
                                     instruction[15:4],
                                     instruction[31:17],
                                     1'b0} :
                 // J, relative.
                 opcode == 'b1110 ? {{4{instruction[15]}},
                                     instruction[15:4],
                                     instruction[31:17],
                                     1'b0} :
                 32'b0;

    assign jmpType = // jr and jlr.
                     (opcode == 'b1010 &&
                      (opcode2 == 'b1001 || opcode2 == 'b1000)) ?
                     `JMP_UNCOND_REG :
                     // Branches.
                     opcode == 'b1100 ? `JMP_COND :
                     // J, real.
                     opcode == 'b1101 ? `JMP_UNCOND_IMM :
                     // J, relative.
                     opcode == 'b1110 ? `JMP_UNCOND_RIMM :
                     opcode == 'b1011 ? `JMP_NO_JMP_4 :
                     opcode == 'b1100 ? `JMP_NO_JMP_4 :
                     opcode == 'b1101 ? `JMP_NO_JMP_4 :
                     opcode == 'b1110 ? `JMP_NO_JMP_4 :
                     `JMP_NO_JMP_2;

    assign branchType = opcode2;

    assign ulaFunc = // C.
                     opcode[3] == 0 ? opcode :
                     // R.
                     (opcode == 'b1000 && opcode2 == 'b0110) ? `FUNC_SUB :
                     (opcode == 'b1000 && opcode2 == 'b1100) ? `FUNC_MOV :
                     (opcode == 'b1011 && opcode2 == 'b1100) ? `FUNC_MOV :
                     (opcode == 'b1011 && opcode2 == 'b1101) ? `FUNC_LUI :
                     opcode2;

    assign regWE = // Stores.
                   st == 1 ? 0 :
                   // jr.
                   (opcode == 'b1010 && opcode2 == 'b1000) ? 0 :
                   // Branches.
                   opcode == 'b1100 ? 0 :
                   // Long jumps.
                   (opcode == 'b1101 || opcode == 'b1110) ? instruction[16] :
                   1;

    assign ulaBType = // C.
                      opcode[3] == 0 ? `ULA_B_IMM :
                      // I.
                      opcode == 'b1011 ? `ULA_B_IMM :
                      0;

    assign is4Bytes = (opcode == 'b1011 ||
                       opcode == 'b1100 ||
                       opcode == 'b1101 ||
                       opcode == 'b1110) ? 1 : 0;
endmodule // decoder
