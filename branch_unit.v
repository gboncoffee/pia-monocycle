`include "decoder_consts.vh"

module branch_unit (
                    input wire [31:0]                  a,
                    input wire [31:0]                  b,
                    input wire [`BRANCH_TYPE_SIZE-1:0] branchType,
                    output wire                        take
                    );
    assign take = branchType == `BRANCH_BEQ && a == b ? 1 :
                  branchType == `BRANCH_BNE && a != b ? 1 :
                  branchType == `BRANCH_BGE && $signed(a) >= $signed(b) ? 1 :
                  branchType == `BRANCH_BLT && $signed(a) < $signed(b) ? 1 :
                  branchType == `BRANCH_BLTU && a < b ? 1 :
                  branchType == `BRANCH_BZ && a == 0 ? 1 :
                  branchType == `BRANCH_BNZ && a != 0 ? 1 :
                  0;
endmodule // branch_unit
