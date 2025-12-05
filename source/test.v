`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/04/2025 05:28:54 PM
// Design Name: 
// Module Name: test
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


`timescale 1ns / 1ps

module tb_top();

    reg clk;
    wire out_led;

    top t_ins(.clk(clk),.out_pin(out_led));

    initial begin
        clk = 0;
        forever #10 clk = ~clk;
    end

    initial begin
   
        #1000;
        #40000;  
        $stop;
    end

endmodule
