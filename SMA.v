`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.01.2025 18:49:13
// Design Name: 
// Module Name: SMA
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


module SMA(
    input clk,
    input rst,
    input [7:0] command,
    output reg fan,
    output reg ac,
    output reg light,
    output reg tv,
    output reg grinder
);

reg [7:0] current_state;

always @(posedge clk or posedge rst)
   begin
    if (rst)
      begin
        current_state <= 8'b00000000;
        fan <= 0;
        ac <= 0;
        light <= 0;
        tv <= 0;
        grinder <= 0;
    end 
    else
     begin
        case (command)
            8'b01100001:
              begin 
                fan <= 1;
              end
            8'b01100010:
              begin 
                fan <= 0;
             end
            8'b01100100:
             begin 
                ac <= 1;
             end
            8'b01100101:
             begin 
                ac <= 0;
             end
            8'b01101000:
             begin 
                light <= 1;
             end
            8'b01101001:
             begin 
                light <= 0;
             end
            8'b01110000:
             begin 
                tv <= 1;
             end
            8'b01110001:
             begin 
                tv <= 0;
             end
            8'b10000000:
             begin 
                grinder <= 1;
             end
            8'b10000001:
             begin 
                grinder <= 0;
             end
            default: begin
                fan <= 0;
                ac <= 0;
                light <= 0;
                tv <= 0;
                grinder <= 0;
            end
        endcase
    end
end

endmodule
