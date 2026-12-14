`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/14/2026 11:06:55 PM
// Design Name: 
// Module Name: decoder_2_4_behavioral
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


module decoder_2_4_behavioral(y,i,en);
    input [1:0]i;
    input en;
    output reg[3:0]y;
    always @ (*) begin
          case({en,i})
          3'b100: y=4'b0001;
          3'b101: y=4'b0010;
          3'b110: y=4'b0100;
          3'b111: y=4'b1000;
          3'b000,
          3'b001,
          3'b010,
          3'b011 : y = 4'b0000;
          default: $display("error");
        endcase
      end
          
endmodule
