`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/21/2026 05:39:08 PM
// Design Name: 
// Module Name: Main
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


module Main(
    output reg sck,
    output reg cs,
    input miso,
    output reg mosi,
    input clk
    );
    reg state;
    reg [6:0] counter;
    initial begin
        counter = 0;
        state = 0;    
        cs = 1;
    end



    always @(posedge clk)begin
        counter <= counter +1;
        if(counter >= 31)begin
            counter <= 0;
            sck <= ~sck;
        end


    end
    always @(posedge clk)begin
        if(sck)begin


        end


    end




endmodule
