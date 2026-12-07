`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.10.2026 20:27:05
// Design Name: 
// Module Name: reg_file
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


module reg_file(
    input clk,
    input wrt_enable,
    input [4:0] rs1,    //rs1 address
    input [4:0] rs2,    //rs2 address
    input [4:0] rd,     //rd address
    input [31:0] wrt_rd,
    output [31:0] rd_rs1,
    output [31:0] rd_rs2
);

reg [31:0] reg_arr [0:31]; // array of 32, 32-bit registers -> register file 

reg [5:0] i;
initial begin 
    for (i = 0; i < 32; i = i +1) begin
        reg_arr[i] = 32'd0;
    end
end

always @ (posedge clk) begin // write logic is sequential as it should not overwrite random registers when not required. 
    if(wrt_enable && rd != 5'd0)  
            reg_arr[rd] <= wrt_rd;
end

// read is combinational as it doesnt need to store a value  
assign rd_rs1 = (rs1 != 0) ? reg_arr[rs1] : 0;
assign rd_rs2 = (rs2 != 0) ? reg_arr[rs2] : 0;
    
endmodule
