
module MDR(
    input         clk,
    input         rst_n,
    input         ld_mdr,       
    input  [31:0] data_in,      
    output [31:0] data_out       
);

reg [31:0] mdr_reg;

always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        mdr_reg <= 32'd0;
    else if (ld_mdr)
        mdr_reg <= data_in;
end

assign data_out = mdr_reg;

endmodule