module register_bank (
                      input wire [3:0]   rd,
                      input wire [3:0]   rs,
                      input wire [31:0]  d,
                      input wire         we,
                      input wire         clk,
                      output wire [31:0] rdv,
                      output wire [31:0] rsv
                      );
    reg [31:0] registers[0:15];

    integer    i;
    initial begin
        for (i = 0; i < 16; i = i + 1) begin
            registers[i] = 0;
        end

        forever begin
            #2 $display("ra: %x sp: %x sa: %x sb: %x ta: %x tb: %x",
                        registers[0],
                        registers[1],
                        registers[2],
                        registers[3],
                        registers[8],
                        registers[9]);
        end
    end

    assign rdv = registers[rd];
    assign rsv = registers[rs];

    always @(posedge clk) begin
        if (we) registers[rd] <= d;
    end;
endmodule // register_bank
