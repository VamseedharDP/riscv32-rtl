`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.10.2026 08:23:21
// Design Name: 
// Module Name: alu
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


module alu(
    input [3:0] alu_control, // to select the operation of alu
    input [31:0] src1, src2,
    input [4:0] sh_amt,
    output reg [31:0] alu_result
);

    always @ (*) begin
            case(alu_control)
                4'b0000: alu_result = src1 + src2; // add
                4'b0001: alu_result = src1 - src2; // subtract
                4'b0010: alu_result = src1 & src2; // bitwise AND
                4'b0011: alu_result = src1 | src2; // bitwise OR
                4'b0100: alu_result = src1 ^ src2; // biwise XOR
                4'b0101: alu_result = ($signed(src1) < $signed(src2)) ? 32'd1 : 32'd0; // set less than(slt) - signed
                4'b0110: alu_result = src1 << sh_amt; // shift left logical
                4'b0111: alu_result = src1 >> sh_amt; // shift right logical
                default: alu_result = 32'd0;
            endcase
        end

endmodule