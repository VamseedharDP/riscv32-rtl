`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.10.2026 12:32:19
// Design Name: 
// Module Name: data_mem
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


module data_mem(
    input clk,
    input memRead,
    input [31:0] memAddr,
    input memWrt,
    input [31:0] wrt_data,
    output [31:0] rd_data
    );
    reg [31:0] dataMem_arr [0:255]; 
    
    reg [8:0] i;
    initial begin
        for (i = 0; i < 256; i = i + 1) begin
            dataMem_arr[i] = 32'd0;
        end
    end
    
    // write is sequential logic
    always @ (posedge clk) begin
        if (memWrt)
            dataMem_arr[memAddr[9:2]] <= wrt_data;
    end
    
    // read is combinational
    assign rd_data =  memRead ? dataMem_arr[memAddr[9:2]] : 32'b0;
endmodule
