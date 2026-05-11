`timescale 1ns / 1ps

module ula_TB ();
    reg [31:0]  a;
    reg [31:0]  b;
    reg [3:0]   f;
    wire [31:0] r;

`include "ula_consts.vh"

    ula DUT (
             .a(a),
             .b(b),
             .f(f),
             .r(r)
             );

    initial begin
        a = 10; b = 5; f = `FUNC_ADD; #10 if (r != 15) $display("FUNC_ADD ERROR: got %0d", r);
        else $display("FUNC_ADD OK.");

        a = 1; b = 2; f = `FUNC_SLL; #10 if (r != (1 << 2)) $display("FUNC_SLL ERROR: got %0d", r);
        else $display("FUNC_SLL OK.");

        a = 4; b = 1; f = `FUNC_SRL; #10 if (r != (4 >> 1)) $display("FUNC_SRL ERROR: got %0d", r);
        else $display("FUNC_SRL OK.");

        a = 6; b = 3; f = `FUNC_AND; #10 if (r != (6 & 3)) $display("FUNC_AND ERROR: got %0d", r);
        else $display("FUNC_AND OK.");

        a = 6; b = 1; f = `FUNC_OR; #10 if (r != (6 | 1)) $display("FUNC_OR ERROR: got %0d", r);
        else $display("FUNC_OR OK.");

        a = 6; b = 3; f = `FUNC_XOR; #10 if (r != (6 ^ 3)) $display("FUNC_XOR ERROR: got %0d", r);
        else $display("FUNC_XOR OK.");

        a = 1; b = 0; f = `FUNC_NOT; #10 if (r != 0) $display("FUNC_NOT ERROR (a=1): got %0d", r);
        else $display("FUNC_NOT OK (a=1).");
        a = 0; b = 0; f = `FUNC_NOT; #10 if (r != 1) $display("FUNC_NOT ERROR (a=0): got %0d", r);
        else $display("FUNC_NOT OK (a=0).");

        a = 32'h0000_FFFF; b = 0; f = `FUNC_INV; #10 if (r != ~a) $display("FUNC_INV ERROR: got %h", r);
        else $display("FUNC_INV OK.");

        a = 10; b = 3; f = `FUNC_SUB; #10 if (r != 7) $display("FUNC_SUB ERROR: got %0d", r);
        else $display("FUNC_SUB OK.");

        a = 0; b = 12345; f = `FUNC_MOV; #10 if (r != b) $display("FUNC_MOV ERROR: got %0d", r);
        else $display("FUNC_MOV OK.");

        a = 1; b = 1; f = `FUNC_LUI; #10 if (r != 'h10001) $display("FUNC_LUI ERROR: got %0h", r);
        else $display("FUNC_LUI OK.");

        $finish();
    end
endmodule // ula_TB
