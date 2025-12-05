`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/03/2025 11:03:33 AM
// Design Name: 
// Module Name: data_generation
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
//

module data_generation(clk,rst,Axi_En,En,ready,FrameSize,valid,data,last);
   
    input clk,rst,En,Axi_En,ready;
    input [31:0]FrameSize;
    
    //M_AXIS
    output [31:0]data; 
    output valid,last;
    reg [31:0]counter; // 50 clk & count number of frame
    //ram
    wire [31:0] bram_out;
    //reg [15:0] bram_addr;
    
    // state machine
    localparam IDLE       = 2'b0;
    localparam Read_BRAM = 2'b01;
    localparam Wait_50    = 2'b10;
    reg [1:0] p_state, n_state;
   
    reg [31:0] addr_cnt;      
    reg [31:0] frame_cnt;   
    reg [31:0] wait_cnt;      // 50 clk wait

    blk_mem_gen_0 BRAM (.clka(clk),.ena(En),.addra(addr_cnt),.douta(bram_out));
    
  
    
    // p_state
    always @(posedge clk)begin
        if(rst)p_state <= IDLE;
        else p_state <= n_state;
    end
    
    // n_state
    always @(En, Axi_En, p_state, ready,p_state) begin
        n_state = p_state; 
        if(Axi_En)begin
        case (p_state)
            IDLE: begin
                if (En) n_state = Read_BRAM;
                else n_state = IDLE;
            end

            Read_BRAM: begin
                if (frame_cnt >= FrameSize - 1)
                    n_state = Wait_50;
                else
                    n_state = Read_BRAM;
            end

            Wait_50: begin
                if (wait_cnt >= 50 - 1) begin
                    if (En) n_state = Read_BRAM;
                    else  n_state = IDLE;
                end 
                else begin
                    n_state = Wait_50;
                end
            end
            default: n_state = IDLE;
        endcase
        end
    end
    
    // control signals
    always @(posedge clk) begin
        if (rst) begin
            addr_cnt  <= 0;
            frame_cnt <= 0;
            wait_cnt  <= 0;
        end 
        else begin
            case (n_state) 
                IDLE: begin
                    frame_cnt <= 0;
                    wait_cnt  <= 0;
                end

                Read_BRAM: begin
                    wait_cnt  <= 0; 
                    if (p_state == Read_BRAM) begin
                        frame_cnt <= frame_cnt + 1;
                        addr_cnt  <= addr_cnt + 1;
                    end 
                    else begin
                        frame_cnt <= 0;
                    end
                end

                Wait_50: begin
                   frame_cnt <= 0; 
                   if (p_state == Wait_50)
                       wait_cnt <= wait_cnt + 1;
                    else
                        wait_cnt <= 0;
                end
            endcase
        end
    end
    assign valid = (p_state == Read_BRAM);
    assign data  = bram_out;
    assign last  = (valid && (frame_cnt == FrameSize -1 ));
endmodule
