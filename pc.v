`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.10.2026 18:56:00
// Design Name: 
// Module Name: pc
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


 module pc(
    input clk,
    input rst,
    input [31:0] pc_next,
    output reg [31:0] pc_cur
    );  
    always @ (posedge clk) begin
        if(rst) begin
            pc_cur <= 32'b0;
        end
        else begin
            pc_cur <= pc_next; // pc_next -> from datapath
        end
    end  
    
endmodule
