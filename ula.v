`include "ula_consts.vh"

module ula (
            input wire [31:0]           a,
            input wire [31:0]           b,
            input wire [`FUNC_SIZE-1:0] f,
            output wire [31:0]          r
            );
    assign r = f == `FUNC_ADD ? a + b :
               f == `FUNC_SLL ? a << b :
               f == `FUNC_SRL ? a >> b :
               f == `FUNC_AND ? a & b :
               f == `FUNC_OR ? a | b :
               f == `FUNC_XOR ? a ^ b :
               f == `FUNC_NOT ? (a != 0 ? 0 : 1) :
               f == `FUNC_INV ? ~a :
               f == `FUNC_SUB ? a - b :
               f == `FUNC_MOV ? b :
               f == `FUNC_LUI ? {b[15:0], a[15:0]} :
               a;
endmodule // ula
