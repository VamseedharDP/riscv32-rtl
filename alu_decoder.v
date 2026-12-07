`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.10.2026 21:03:07
// Design Name: 
// Module Name: alu_decoder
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


module alu_decoder(
    input [1:0] aluOp,
    input [2:0] funct3,
    input funct7_bit5,
    input op_bit5,       //  1 for R-type, 0 for I-type
    output reg [3:0] alu_control
    );

    always @ (*) begin
        case(aluOp)
            2'b00: alu_control = 4'b0000; // add (for lw and stroe word)
            2'b01: alu_control = 4'b0001; // subtract (for branching comparisions)
            2'b10: begin
                case(funct3)
                    3'b000: alu_control = (funct7_bit5 & op_bit5) ? 4'b0001 : 4'b0000; // sub(R-type) or add
                    3'b111: alu_control = 4'b0010; // and
                    3'b110: alu_control = 4'b0011; // or
                    3'b100: alu_control = 4'b0100; // xor
                    3'b010: alu_control = 4'b0101; // set less than
                    3'b001: alu_control = 4'b0110; // sll
                    3'b101: alu_control = 4'b0111; // srl
                    default: alu_control = 4'b0000;
                endcase
            end
            default: alu_control = 4'b0000;
        endcase
    end

endmodule
