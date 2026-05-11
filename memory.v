`include "parameters.vh"
`timescale 1ns/1ps;

module memory (
               input wire [31:0]  pc,
               input wire [31:0]  addr,
               input wire [31:0]  d,
               input wire         we,
               input wire         clk,
               output wire [31:0] instruction,
               output wire [31:0] data
               );

    reg [7:0] memory[0:`MEMORY_SIZE-1];

    initial begin
        $readmemh("program.hex", memory);
    end

    assign data = {
                   (addr + 3 >= `MEMORY_SIZE) ? 8'b0 : memory[addr + 3],
                   (addr + 2 >= `MEMORY_SIZE) ? 8'b0 : memory[addr + 2],
                   (addr + 1 >= `MEMORY_SIZE) ? 8'b0 : memory[addr + 1],
                   (addr >= `MEMORY_SIZE) ? 8'b0 : memory[addr]
                   };

    assign instruction = {
                          (pc + 3 >= `MEMORY_SIZE) ? 8'b0 : memory[pc + 3],
                          (pc + 2 >= `MEMORY_SIZE) ? 8'b0 : memory[pc + 2],
                          (pc + 1 >= `MEMORY_SIZE) ? 8'b0 : memory[pc + 1],
                          (pc >= `MEMORY_SIZE) ? 8'b0 : memory[pc]
                          };

    always @(posedge clk) begin
        if (we) begin
            $display("MEM WRITE: time=%0t we=%b addr=%0d d=%08x bytes=%02x %02x %02x %02x",
                     $time, we, addr, d, d[7:0], d[15:8], d[23:16], d[31:24]);

            if (addr <= `MEMORY_SIZE) memory[addr] <= d[7:0];
            if (addr + 1 <= `MEMORY_SIZE) memory[addr + 1] <= d[15:8];
            if (addr + 2 <= `MEMORY_SIZE) memory[addr + 2] <= d[23:16];
            if (addr + 3 <= `MEMORY_SIZE) memory[addr + 3] <= d[31:24];
        end
    end
endmodule // memory
