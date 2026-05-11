`include "decoder_consts.vh"
`timescale 1ns / 1ps;

module pia ();
    reg                          clk;
    reg [31:0]                   pc;
    wire                         halt;
    wire [31:0]                  nextPC;
    wire [31:0]                  memoryAddr;
    wire [31:0]                  memoryD;
    wire                         st;
    wire [31:0]                  instruction;
    wire [31:0]                  memoryData;
    wire [3:0]                   rd;
    wire [3:0]                   rs;
    wire [31:0]                  rdv;
    wire [31:0]                  rsv;
    wire [31:0]                  regD;
    wire                         regWE;
    wire                         ld;
    wire [31:0]                  ulaA;
    wire [31:0]                  ulaB;
    wire [3:0]                   ulaF;
    wire [31:0]                  ulaR;
    wire [31:0]                  imm;
    wire [`BRANCH_TYPE_SIZE-1:0] branchType;
    wire [`JMP_TYPE_SIZE-1:0]    jmpType;
    wire [`ULA_B_TYPE_SIZE-1:0]  ulaBType;
    wire                         takeBranch;
    wire                         is4Bytes;

    initial begin
        pc = 0;
        clk = 0;
        $dumpfile("pia.vcd");
        $dumpvars(0, pia);

        $monitor("PC: %h", pc);

        #10000 $display("TIMEOUT!");
        $finish();
    end

    always @(halt) begin
        if (halt) begin
            #1
                $display("HALT!");
            $finish();
        end
    end

    always begin
        #1 clk = ~clk;
    end

    always @(posedge clk) begin
        pc <= nextPC;
    end

    assign regD = ld == 1 ? memoryData :
                  (jmpType != `JMP_NO_JMP_4 &&
                   jmpType != `JMP_NO_JMP_2) ?
                  (is4Bytes == 1 ? pc + 4 : pc + 2) :
                  ulaR;

    assign ulaA = rdv;
    assign ulaB = ulaBType == `ULA_B_REG ? rsv :
                  ulaBType == `ULA_B_IMM ? imm :
                  ulaBType == `ULA_B_PC ? pc :
                  0;

    assign memoryAddr = rsv;
    assign memoryD = rdv;

    memory memory (
                   .pc(pc),
                   .addr(memoryAddr),
                   .d(memoryD),
                   .we(st),
                   .clk(clk),
                   .instruction(instruction),
                   .data(memoryData)
                   );

    register_bank register_bank (
                                 .rd(rd),
                                 .rs(rs),
                                 .d(regD),
                                 .we(regWE),
                                 .clk(clk),
                                 .rdv(rdv),
                                 .rsv(rsv)
                                 );

    ula ula (
             .a(ulaA),
             .b(ulaB),
             .f(ulaF),
             .r(ulaR)
             );

    decoder decoder (
                     .instruction(instruction),
                     .ulaFunc(ulaF),
                     .rd(rd),
                     .rs(rs),
                     .imm(imm),
                     .jmpType(jmpType),
                     .branchType(branchType),
                     .regWE(regWE),
                     .st(st),
                     .ld(ld),
                     .ulaBType(ulaBType),
                     .halt(halt),
                     .is4Bytes(is4Bytes)
                     );

    next_pc next_pc (
                     .pc(pc),
                     .clk(clk),
                     .takeBranch(takeBranch),
                     .imm(imm),
                     .a(rdv),
                     .jmpType(jmpType),
                     .halt(halt),
                     .nextPC(nextPC)
                     );

    branch_unit branch_unit (
                             .a(rdv),
                             .b(rsv),
                             .branchType(branchType),
                             .take(takeBranch)
                             );
endmodule // pia
