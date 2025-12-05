`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/03/2025 09:53:47 PM
// Design Name: 
// Module Name: top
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


module top(input clk, output out_pin);
    
    // clk destributer
    wire clk1,clk2,rst;
    //reg rst;
    clk_wiz_0 clk_ins(.clk_out1(clk1),.clk_out2(clk2),.reset(1'b0),.clk_in1(clk));
    
    //assign #5 clk_ins.reset = 1'b0;   
    
    
    //lfsr
    //reg [31:0]seed;
    wire [31:0]outLFSR;
    wire rdo;
    lfsr #(32)lfsr_t(.clk(clk1),.rst(1'b0),.seed(32'd1024),.q(outLFSR),.rdo(rdo));
    //assign #5 lfsr_t.rst = 1'b0;  
    
    
    //data_generation
    //reg Axi_En,ready;
    wire En = 1'b1;
    wire valid,last;
    wire [31:0]M_data;
    //reg [31:0] FrameSize;
    data_generation ram_d(.clk(clk1),.rst(1'b0),.Axi_En(1'b1),.En(1'b1),.ready(1'b1),.FrameSize(32'd64000),.valid(valid),.data(M_data),.last(last));
    //assign #5 ram_d.rst = 1'b0;  
  
    reg [31:0] final_d;
    always@(posedge clk1)begin
        if(En)final_d <= M_data;
        else final_d <= outLFSR;
    end
    assign out_pin = ^outLFSR;
endmodule
