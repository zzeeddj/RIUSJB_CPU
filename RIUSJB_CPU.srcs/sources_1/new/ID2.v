module ID2(
    input  [6:0]  opcode,
    input  [2:0]  funct3,
    input  [6:0]  funct7,
    input  [31:0] instr,
    input  [3:0]  state,
    
    output reg [3:0]  ALUOp,
    output reg [31:0] imm,
    output reg        reg_we,
    output reg        alu_src,
    
    output reg        is_lw,
    output reg        is_sw,
    output reg        is_beq,
    output reg        is_jal,
    output reg        is_jalr
);

localparam ALU_ADD = 4'b0000;
localparam ALU_SUB = 4'b0001;
localparam ALU_SLL = 4'b0010;
localparam ALU_SRL = 4'b0011;
localparam ALU_SRA = 4'b0100;
localparam ALU_AND = 4'b0101;
localparam ALU_OR  = 4'b0110;
localparam ALU_XOR = 4'b0111;
localparam ALU_SLT = 4'b1000;
localparam ALU_SLTU= 4'b1001;

wire [31:0] imm_i, imm_u, imm_s, imm_b, imm_j;

assign imm_i = {{20{instr[31]}}, instr[31:20]};

assign imm_u = {instr[31:12], 12'b0};

assign imm_s = {{20{instr[31]}}, instr[31:25], instr[11:7]};

assign imm_b = {{20{instr[31]}}, instr[7], instr[30:25], instr[11:8], 1'b0};

assign imm_j = {{12{instr[31]}}, instr[19:12], instr[20], instr[30:21], 1'b0};

always @(*) begin
    ALUOp = ALU_ADD;
    reg_we = 1'b0;
    alu_src = 1'b0;
    is_lw = 1'b0;
    is_sw = 1'b0;
    is_beq = 1'b0;
    is_jal = 1'b0;
    is_jalr = 1'b0;
    imm = 32'd0;
    
    case (opcode)
        7'b0110011: begin  
            reg_we = 1'b1;
            alu_src = 1'b0;
            case ({funct7, funct3})
                {7'b0000000, 3'b000}: ALUOp = ALU_ADD;
                {7'b0100000, 3'b000}: ALUOp = ALU_SUB;
                {7'b0000000, 3'b001}: ALUOp = ALU_SLL;
                {7'b0000000, 3'b101}: ALUOp = ALU_SRL;
                {7'b0100000, 3'b101}: ALUOp = ALU_SRA;
                {7'b0000000, 3'b010}: ALUOp = ALU_SLT;
                {7'b0000000, 3'b011}: ALUOp = ALU_SLTU;
                {7'b0000000, 3'b100}: ALUOp = ALU_XOR;
                {7'b0000000, 3'b110}: ALUOp = ALU_OR;
                {7'b0000000, 3'b111}: ALUOp = ALU_AND;
                default: ALUOp = ALU_ADD;
            endcase
        end
        
        7'b0010011: begin  
            reg_we = 1'b1;
            alu_src = 1'b1;
            imm = imm_i;
            case (funct3)
                3'b000: ALUOp = ALU_ADD;
                3'b001: ALUOp = ALU_SLL;
                3'b010: ALUOp = ALU_SLT;
                3'b011: ALUOp = ALU_SLTU;
                3'b100: ALUOp = ALU_XOR;
                3'b101: ALUOp = (funct7 == 7'b0000000) ? ALU_SRL : ALU_SRA;
                3'b110: ALUOp = ALU_OR;
                3'b111: ALUOp = ALU_AND;
                default: ALUOp = ALU_ADD;
            endcase
        end
        
        7'b0000011: begin 
            reg_we = 1'b1;
            alu_src = 1'b1;
            is_lw = 1'b1;
            imm = imm_i;
            ALUOp = ALU_ADD;
        end
        
        7'b0100011: begin  
            reg_we = 1'b0;
            alu_src = 1'b1;
            is_sw = 1'b1;
            imm = imm_s;
            ALUOp = ALU_ADD;
        end
        
        7'b0110111: begin  
            reg_we = 1'b1;
            imm = imm_u;
        end
        
        7'b1100011: begin  
            reg_we = 1'b0;
            alu_src = 1'b0;
            is_beq = 1'b1;
            imm = imm_b;
            ALUOp = ALU_SUB;
        end
        
        7'b1101111: begin 
            reg_we = 1'b1;
            is_jal = 1'b1;
            imm = imm_j;
        end
        
        7'b1100111: begin  
            reg_we = 1'b1;
            alu_src = 1'b1;
            is_jalr = 1'b1;
            imm = imm_i;
            ALUOp = ALU_ADD;
        end
        
        default: begin
            reg_we = 1'b0;
            imm = 32'd0;
        end
    endcase
end

endmodule