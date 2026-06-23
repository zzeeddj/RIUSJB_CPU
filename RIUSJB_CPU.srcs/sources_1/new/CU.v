module CU(
    input         clk,
    input         rst_n,
    input         cpu_en,
    input  [6:0]  opcode,
    input         is_lw,
    input         is_sw,
    input         is_beq,
    input         is_jal,
    input         is_jalr,
    input         zero_flag,
    
    output reg    PC_en,
    output reg    IR_en,
    output reg    Reg_we,
    output reg    ALU_en,
    output reg    Mem_we,
    output reg    ld_mdr,
    output reg    PC0_en,
    output reg [1:0] PC_s,
    output [3:0]  state,
    output        stall
);

// 状态编码
localparam S_IFETCH = 4'b0001;
localparam S_DECODE = 4'b0010;
localparam S_EXE    = 4'b0011;
localparam S_MEM    = 4'b0100;
localparam S_WB     = 4'b0101;
localparam S_BEQ    = 4'b0110;
localparam S_BRANCH = 4'b0111;
localparam S_JAL    = 4'b1000;
localparam S_JALR   = 4'b1001;

reg [3:0] current_state;
reg [3:0] next_state;

assign stall = 1'b0;
assign state = current_state;

// 第一段：状态转移
always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        current_state <= S_IFETCH;
    else if (cpu_en)
        current_state <= next_state;
end

// 第二段：下一状态逻辑
always @(*) begin
    case (current_state)
        S_IFETCH: next_state = S_DECODE;
        
        S_DECODE: begin
            if (is_beq)
                next_state = S_BEQ;
            else if (is_jal)
                next_state = S_JAL;
            else if (is_jalr)
                next_state = S_EXE;
            else
                next_state = S_EXE;
        end
        
        S_EXE: begin
            if (is_jalr)
                next_state = S_JALR;
            else if (is_lw || is_sw)
                next_state = S_MEM;
            else
                next_state = S_WB;
        end
        
        S_BEQ: next_state = S_BRANCH;
        
        S_BRANCH: next_state = S_IFETCH;
        
        S_JAL: next_state = S_IFETCH;
        
        S_JALR: next_state = S_WB;
        
        S_MEM: begin
            if (is_lw)
                next_state = S_WB;
            else
                next_state = S_IFETCH;
        end
        
        S_WB: next_state = S_IFETCH;
        
        default: next_state = S_IFETCH;
    endcase
end

// 第三段：输出控制信号
always @(*) begin
    PC_en   = 1'b0;
    IR_en   = 1'b0;
    Reg_we  = 1'b0;
    ALU_en  = 1'b0;
    Mem_we  = 1'b0;
    ld_mdr  = 1'b0;
    PC0_en  = 1'b0;
    PC_s    = 2'b00;
    
    case (current_state)
        S_IFETCH: begin
            PC_en = 1'b1;
            IR_en = 1'b1;
            PC0_en = 1'b1;
            PC_s = 2'b00;
        end
        
        S_DECODE: begin
        end
        
        S_EXE: begin
            ALU_en = 1'b1;
        end
        
        S_BEQ: begin
            ALU_en = 1'b1;
        end
        
        S_BRANCH: begin
            if (zero_flag) begin
                PC_en = 1'b1;
                PC_s = 2'b01;
                PC0_en = 1'b1;
            end
        end
        
        S_JAL: begin
            PC_en = 1'b1;
            PC_s = 2'b01;
            PC0_en = 1'b1;
            Reg_we = 1'b1;  // 新增：JAL指令写返回地址到寄存器
        end
        
        S_JALR: begin
            PC_en = 1'b1;
            PC_s = 2'b10;
            PC0_en = 1'b1;
        end
        
        S_MEM: begin
            if (is_sw) begin
                Mem_we = 1'b1;
            end
            if (is_lw) begin
                ld_mdr = 1'b1;
            end
        end
        
        S_WB: begin
            Reg_we = 1'b1;
        end
    endcase
end

endmodule