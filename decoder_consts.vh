`ifndef DECODER_CONSTS_VH_
`define DECODER_CONSTS_VH_

`define BRANCH_BEQ 0
`define BRANCH_BNE 1
`define BRANCH_BGE 2
`define BRANCH_BLT 3
`define BRANCH_BGEU 4
`define BRANCH_BLTU 5
`define BRANCH_BZ 6
`define BRANCH_BNZ 7

`define BRANCH_TYPE_SIZE 4

`define JMP_NO_JMP_2 0
`define JMP_NO_JMP_4 1
`define JMP_COND 2
`define JMP_UNCOND_IMM 3
`define JMP_UNCOND_RIMM 4
`define JMP_UNCOND_REG 5

`define JMP_TYPE_SIZE 3

`define ULA_B_REG 0
`define ULA_B_IMM 1
`define ULA_B_PC 2

`define ULA_B_TYPE_SIZE 2

`endif //  `ifndef DECODER_CONSTS_VH_
