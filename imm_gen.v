`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.10.2026 09:11:52
// Design Name: 
// Module Name: imm_gen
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


module imm_gen(
    input [31:0] instr,
    output reg [31:0] imm_ext
    ); 
    always @ (*) begin
        case(instr[6:0])
            7'b0010011, 7'b0000011, 7'b1100111: imm_ext = { {20{instr[31]}}, instr[31:20]};  //I type
            7'b0100011: imm_ext = { {20{instr[31]}}, instr[31:25], instr[11:7]};  //S type
            7'b1100011: imm_ext = { {20{instr[31]}}, instr[7], instr[30:25], instr[11:8], 1'b0};  //B type
            7'b0110111, 7'b0010111: imm_ext = {instr[31:12], 12'b0};  //U type
            7'b1101111: imm_ext = {{12{instr[31]}}, instr[19:12], instr[20], instr[30:21], 1'b0};  //J type    
            default: imm_ext = 32'd0;       
        endcase
    end
endmodule
