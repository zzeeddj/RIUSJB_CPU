`timescale 1ns / 1ps
module reg_buffe #(parameter WIDTH = 32)(
    input  wire                 clk,
    input  wire                 rst_n,
    input  wire                 we,
    input  wire [WIDTH-1:0]     data_in,
    output reg  [WIDTH-1:0]     data_out
);
always @(posedge clk or negedge rst_n) begin
    if(!rst_n)
        data_out <= 0;
    else if(we)
        data_out <= data_in;
end
endmodule