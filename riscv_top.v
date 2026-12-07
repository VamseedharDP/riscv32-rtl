`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.10.2026 12:32:43
// Design Name: 
// Module Name: riscv_top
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

module riscv_top(
    input clk,
    input rst
    );

    // pc stage
    wire [31:0] pc_cur;
    wire [31:0] pc_plus4;
    wire [31:0] pc_target;
    wire [31:0] pc_next;

    // instruction memory
    wire [31:0] instruction;

    // instruction decoder
    wire [6:0] OP;
    wire [4:0] rd;
    wire [2:0] funct3;
    wire [4:0] rs1, rs2;
    wire [6:0] funct7;

    // control unit
    wire memRead, memWrt, aluSrc, regWrt, branch, jump, jalr;
    wire [1:0] aluOp;
    wire [2:0] resultSrc;

    // imm gen
    wire [31:0] imm_ext;

    // reg file
    wire [31:0] rd_rs1, rd_rs2;
    wire [31:0] wrt_rd;

    // alu
    wire [3:0] alu_control;
    wire [31:0] alu_src2;
    wire [31:0] alu_result;
    wire zero;

    // data mem
    wire [31:0] rd_data;

    // pc logic
    assign pc_plus4 = pc_cur + 32'd4;
    assign pc_target = pc_cur + imm_ext;
    assign pc_next = jalr ? {alu_result[31:1], 1'b0} :
                     ((branch & zero) | jump) ? pc_target : pc_plus4;

    // alu input mux
    assign alu_src2 = aluSrc ? imm_ext : rd_rs2;
    assign zero = (alu_result == 32'd0);

    // write back mux
    assign wrt_rd = (resultSrc == 3'b000) ? alu_result :
                    (resultSrc == 3'b001) ? rd_data :
                    (resultSrc == 3'b010) ? pc_plus4 :
                    (resultSrc == 3'b011) ? imm_ext :
                    (resultSrc == 3'b100) ? pc_target : 32'd0;

    // module instantiations

    pc u_pc (
        .clk(clk),
        .rst(rst),
        .pc_next(pc_next),
        .pc_cur(pc_cur)
    );

    instr_mem u_instr_mem (
        .instr_addr(pc_cur),
        .instruction(instruction)
    );

    instr_decoder u_instr_decoder (
        .instruction(instruction),
        .OP(OP),
        .rd(rd),
        .funct3(funct3),
        .rs1(rs1),
        .rs2(rs2),
        .funct7(funct7)
    );

    control_unit u_control_unit (
        .OP(OP),
        .memRead(memRead),
        .memWrt(memWrt),
        .aluSrc(aluSrc),
        .regWrt(regWrt),
        .branch(branch),
        .jump(jump),
        .jalr(jalr),
        .aluOp(aluOp),
        .resultSrc(resultSrc)
    );

    alu_decoder u_alu_decoder (
        .aluOp(aluOp),
        .funct3(funct3),
        .funct7_bit5(funct7[5]),
        .op_bit5(OP[5]),
        .alu_control(alu_control)
    );

    imm_gen u_imm_gen (
        .instr(instruction),
        .imm_ext(imm_ext)
    );

    reg_file u_reg_file (
        .clk(clk),
        .wrt_enable(regWrt),
        .rs1(rs1),
        .rs2(rs2),
        .rd(rd),
        .wrt_rd(wrt_rd),
        .rd_rs1(rd_rs1),
        .rd_rs2(rd_rs2)
    );

    alu u_alu (
        .alu_control(alu_control),
        .src1(rd_rs1),
        .src2(alu_src2),
        .sh_amt(alu_src2[4:0]),
        .alu_result(alu_result)
    );

    data_mem u_data_mem (
        .clk(clk),
        .memRead(memRead),
        .memAddr(alu_result),
        .memWrt(memWrt),
        .wrt_data(rd_rs2),
        .rd_data(rd_data)
    );

endmodule
