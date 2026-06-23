module ID1(
    input  [31:0] instr,        
    output [6:0]  opcode,      
    output [2:0]  funct3,       
    output [6:0]  funct7,       
    output [4:0]  rs1_addr,     
    output [4:0]  rs2_addr,     
    output [4:0]  rd_addr,     
    output        is_r_type,   
    output        is_i_type,   
    output        is_lui        
);

assign opcode   = instr[6:0];
assign rs1_addr = instr[19:15];
assign rs2_addr = instr[24:20];
assign rd_addr  = instr[11:7];
assign funct3   = instr[14:12];
assign funct7   = instr[31:25];

assign is_r_type = (opcode == 7'b0110011);
assign is_i_type = (opcode == 7'b0010011);
assign is_lui    = (opcode == 7'b0110111);

endmodule