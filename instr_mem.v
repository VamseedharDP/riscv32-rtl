`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.10.2026 19:15:16
// Design Name: 
// Module Name: instr_mem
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


module instr_mem(
    input [31:0] instr_addr, // pc
    output [31:0] instruction
    );
    
    reg [31:0] instrMem_arr [0:255]; // array of 256 instructions(each of 32 bits or 4 bytes)
    
    initial begin 
        $readmemh("test_instr.hex", instrMem_arr); // system task- reads hex data from external file
    end
    
    assign instruction = instrMem_arr[instr_addr[9:2]]; 
endmodule
