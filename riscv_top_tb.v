`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.10.2026 10:45:00
// Design Name: 
// Module Name: riscv_top_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module riscv_top_tb;

    reg clk;
    reg rst;

    riscv_top uut (
        .clk(clk),
        .rst(rst)
    );

    // waveform signals
    wire [31:0] pc          = uut.pc_cur;
    wire [31:0] instruction = uut.instruction;
    wire [31:0] alu_result  = uut.alu_result;
    wire [31:0] wrt_data    = uut.wrt_rd;
    wire        regWrt      = uut.regWrt;
    wire        memWrt      = uut.memWrt;

    // clock generation (10ns period)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // simple check task
    task check;
        input [31:0] actual;
        input [31:0] expected;
        input [50*8-1:0] instr;
        begin
            if (actual === expected)
                $display("PASSED: %0s", instr);
            else
                $display("FAILED: %0s (actual: %h, expected: %h)", instr, actual, expected);
        end
    endtask

    initial begin
        // reset
        rst = 1;
        #20;
        rst = 0;

        // wait for program execution
        #450;

        // IEEE Paper Instructions
        check(uut.u_reg_file.reg_arr[8],  32'd8,         "ADDI x8, x0, 8 (s0)");
        check(uut.u_reg_file.reg_arr[9],  32'd9,         "ADDI x9, x0, 9 (s1)");
        check(uut.u_reg_file.reg_arr[10], 32'd10,        "ADDI x10, x0, 10 (a0)");
        check(uut.u_reg_file.reg_arr[6],  32'd17,        "ADD  t1, s0, s1 (17 from Fig 7&8)");
        check(uut.u_reg_file.reg_arr[7],  32'd2,         "SUB  t2, a0, s0 (2 from Sec VI)");
        check(uut.u_reg_file.reg_arr[28], 32'd9,         "OR   t3, s0, s1 (9)");
        check(uut.u_reg_file.reg_arr[29], 32'd8,         "AND  t4, s0, s1 (8)");
        check(uut.u_reg_file.reg_arr[30], 32'd1,         "XOR  t5, s0, s1 (1)");
        check(uut.u_reg_file.reg_arr[31], 32'd1,         "SLT  t6, s0, s1 (1)");

        // Additional Core Instructions
        check(uut.u_reg_file.reg_arr[1],  32'h12345000, "LUI   x1, 0x12345");
        check(uut.u_reg_file.reg_arr[2],  32'h00001028, "AUIPC x2, 1");
        check(uut.u_reg_file.reg_arr[3],  32'd32,        "SLLI  x3, x8, 2");
        check(uut.u_reg_file.reg_arr[4],  32'd16,        "SRLI  x4, x3, 1");
        check(uut.u_reg_file.reg_arr[5],  32'd13,        "ORI   x5, x8, 5");
        check(uut.u_reg_file.reg_arr[11], 32'd8,         "ANDI  x11, x8, 12");
        check(uut.u_reg_file.reg_arr[12], 32'd7,         "XORI  x12, x8, 15");
        check(uut.u_reg_file.reg_arr[13], 32'd1,         "SLTI  x13, x8, 10");
        check(uut.u_reg_file.reg_arr[14], 32'd4,         "SLL   x14, x31, x7");
        check(uut.u_reg_file.reg_arr[15], 32'd8,         "SRL   x15, x3, x7");
        check(uut.u_data_mem.dataMem_arr[1], 32'd17,    "SW    x6, 4(x0)");
        check(uut.u_reg_file.reg_arr[16], 32'd17,        "LW    x16, 4(x0)");
        check(uut.u_reg_file.reg_arr[19], 32'd0,         "BEQ   x16, x6, 8  (branch taken -> x19 skipped)");
        check(uut.u_reg_file.reg_arr[17], 32'h00000064, "JAL   x17, 8");
        check(uut.u_reg_file.reg_arr[18], 32'h0000006C, "JALR  x18, 0(x17)");

        $finish;
    end

endmodule
