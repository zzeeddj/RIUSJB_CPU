`timescale 1ns / 1ps
module IR(
    input wire clk,
    input wire rst_n,
    input wire IR_Write,
    input wire [31:0] inst_in,
    output reg [31:0] inst_out
);
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        inst_out <= 32'h00000000;
    end else if (IR_Write) begin
        inst_out <= inst_in;
    end
end
endmodule