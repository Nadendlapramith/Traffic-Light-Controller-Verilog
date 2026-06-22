`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.06.2026 17:14:09
// Design Name: 
// Module Name: traffic_light_controller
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


module traffic_light_controller(
    input clk,
    input rst,
    output reg red,
    output reg yellow,
    output reg green
);

reg [1:0] state;
reg [3:0] count;

// State definitions
parameter GREEN  = 2'b00;
parameter YELLOW = 2'b01;
parameter RED    = 2'b10;

always @(posedge clk or posedge rst)
begin
    if (rst)
    begin
        state <= GREEN;
        count <= 0;
    end
    else
    begin
        case(state)

            GREEN:
            begin
                if(count < 9)
                    count <= count + 1;
                else
                begin
                    count <= 0;
                    state <= YELLOW;
                end
            end

            YELLOW:
            begin
                if(count < 4)
                    count <= count + 1;
                else
                begin
                    count <= 0;
                    state <= RED;
                end
            end

            RED:
            begin
                if(count < 9)
                    count <= count + 1;
                else
                begin
                    count <= 0;
                    state <= GREEN;
                end
            end

            default:
            begin
                state <= GREEN;
                count <= 0;
            end

        endcase
    end
end

always @(*)
begin
    case(state)
        GREEN:
        begin
            green = 1'b1;
            yellow = 1'b0;
            red = 1'b0;
        end

        YELLOW:
        begin
            green = 1'b0;
            yellow = 1'b1;
            red = 1'b0;
        end

        RED:
        begin
            green = 1'b0;
            yellow = 1'b0;
            red = 1'b1;
        end

        default:
        begin
            green = 1'b0;
            yellow = 1'b0;
            red = 1'b0;
        end
    endcase
end

endmodule
