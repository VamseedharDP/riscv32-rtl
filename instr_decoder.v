`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.10.2026 09:11:27
// Design Name: 
// Module Name: instr_decoder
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

module instr_decoder( 
    input [31:0] instruction,
    output [6:0] OP,
    output [4:0] rd,
    output [2:0] funct3,
    output [4:0] rs1,rs2,
    output [6:0] funct7
    );
    
    assign { funct7, rs2, rs1, funct3, rd, OP} = instruction[31:0];
    
endmodule
