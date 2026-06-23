`timescale 1ns / 1ps
module reg_file(
    input  wire        clk,
    input  wire        rst_n,
    input  wire        we,
    input  wire [4:0]  w_addr,
    input  wire [31:0] w_data,
    input  wire [4:0]  r_addr1,
    input  wire [4:0]  r_addr2,
    output reg  [31:0] r_data1,
    output reg  [31:0] r_data2
);
reg [31:0] regs [0:31];
integer i;
always @(*) begin
    if(r_addr1 == 5'd0)
        r_data1 = 32'd0;
    else
        r_data1 = regs[r_addr1];
end
always @(*) begin
    if(r_addr2 == 5'd0)
        r_data2 = 32'd0;
    else
        r_data2 = regs[r_addr2];
end
always @(posedge clk or negedge rst_n) begin
    if(!rst_n)begin
        for(i=0;i<32;i=i+1)
            regs[i] <= 32'd0;
    end
    else begin
        if(we && w_addr != 5'd0)
            regs[w_addr] <= w_data;
    end
end
endmodule