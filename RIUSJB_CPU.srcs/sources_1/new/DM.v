module DM(
    input         clk,
    input         mem_we,        
    input  [31:0] addr,         
    input  [31:0] wdata,       
    output [31:0] rdata        
);

blk_mem_gen_1 u_data_memory (
    .clka(clk),
    .ena(1'b1),
    .wea(mem_we),
    .addra(addr[7:2]),    
    .dina(wdata),
    .douta(rdata)
);

endmodule