module Regs(
    input         clk,           
    input         rst_n,        
    input         we,           
    input  [4:0]  waddr,         
    input  [31:0] wdata,         
    input  [4:0]  raddr1,        
    input  [4:0]  raddr2,        
    output [31:0] rdata1,        
    output [31:0] rdata2         
);

reg [31:0] reg_file [0:31];

integer i;
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        for (i = 0; i < 32; i = i + 1)
            reg_file[i] <= 32'd0;
    end else if (we && (waddr != 5'd0)) begin
        reg_file[waddr] <= wdata;
    end
end

assign rdata1 = (raddr1 == 5'd0) ? 32'd0 : reg_file[raddr1];
assign rdata2 = (raddr2 == 5'd0) ? 32'd0 : reg_file[raddr2];

endmodule