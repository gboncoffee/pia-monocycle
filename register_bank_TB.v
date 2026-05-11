`timescale 1ns / 1ps

module register_bank_TB ();
    reg [3:0]   rd;
    reg [3:0]   rs;
    reg [31:0]  d;
    reg         we;
    reg         clk;
    wire [31:0] rdv;
    wire [31:0] rsv;

    register_bank DUT (
                       .rd(rd),
                       .rs(rs),
                       .d(d),
                       .we(we),
                       .clk(clk),
                       .rdv(rdv),
                       .rsv(rsv)
                       );

    initial begin
        clk = 0;
        forever begin
            #1 clk = ~clk;
        end;
    end;

    initial begin
        we = 1;
        rd = 0;
        d = 1;
        #10 if (rdv != 1) $display("ERROR!");
        else $display("OK.");

        we = 1;
        rd = 1;
        d = 2;
        #10 if (rdv != 2) $display("ERROR!");
        else $display("OK.");

        d = 3;
        we = 0;
        rd = 0;
        rs = 1;
        #10 if (rdv != 1 || rsv != 2) $display("ERROR!");
        else $display("OK.");

        $finish();
    end
endmodule // register_bank_TB
