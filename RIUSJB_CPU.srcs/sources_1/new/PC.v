module PC(
    input         clk,
    input         rst_n,
    input         pc0_write,
    input  [31:0] pc_in,
    output [31:0] pc0_out
);

reg [31:0] pc0_reg;

always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        pc0_reg <= 32'd0;
    else if (pc0_write)
        pc0_reg <= pc_in;
end

assign pc0_out = pc0_reg;

endmodule