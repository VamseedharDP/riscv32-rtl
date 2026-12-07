`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.10.2026 08:23:21
// Design Name: 
// Module Name: control_unit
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

module control_unit(
    input [6:0] OP,
    output memRead, memWrt, aluSrc, regWrt, branch, jump, jalr,
    output [1:0] aluOp,
    output [2:0] resultSrc
);
    reg [11:0] control_sig; // memRead_memWrt_aluSrc_regWrt_branch_jump_jalr_aluOp(2)_resultSrc(3)

    always @ (*) begin
        case(OP)
            7'b0110011: control_sig = 12'b0_0_0_1_0_0_0_10_000; // R type
            7'b0010011: control_sig = 12'b0_0_1_1_0_0_0_10_000; // I type
            7'b0000011: control_sig = 12'b1_0_1_1_0_0_0_00_001; // LW
            7'b0100011: control_sig = 12'b0_1_1_0_0_0_0_00_000; // SW
            7'b1100011: control_sig = 12'b0_0_0_0_1_0_0_01_000; // B type
            7'b1101111: control_sig = 12'b0_0_0_1_0_1_0_00_010; // JAL
            7'b1100111: control_sig = 12'b0_0_1_1_0_0_1_00_010; // JALR
            7'b0110111: control_sig = 12'b0_0_0_1_0_0_0_00_011; // LUI
            7'b0010111: control_sig = 12'b0_0_0_1_0_0_0_00_100; // AUIPC
            default:    control_sig = 12'b0_0_0_0_0_0_0_00_000;
        endcase
    end

    assign {memRead, memWrt, aluSrc, regWrt, branch, jump, jalr, aluOp, resultSrc} = control_sig;

endmodule
