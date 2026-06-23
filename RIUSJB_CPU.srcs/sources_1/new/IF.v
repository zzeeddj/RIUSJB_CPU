module IF(
    input         clk,
    input         rst_n,
    input         stall,
    input         pc_en,
    input  [1:0]  pc_s,
    input  [31:0] pc_plus4,
    input  [31:0] pc_branch,
    input  [31:0] pc_jalr,
    output [31:0] PC,
    output [31:0] instruction,
    output [31:0] pc_plus4_out
);

reg [31:0] PC_reg;
reg [31:0] imem [0:63];

wire [31:0] pc_next;
assign pc_next = (pc_s == 2'b00) ? pc_plus4 :
                 (pc_s == 2'b01) ? pc_branch : pc_jalr;

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        PC_reg <= 32'd0;
    end else if (!stall && pc_en) begin
        PC_reg <= pc_next;
    end
end

assign pc_plus4_out = PC_reg + 32'd4;
assign PC = PC_reg;
assign instruction = imem[PC_reg[7:2]];

integer i;
initial begin
    for(i=0;i<64;i=i+1) imem[i] = 32'h00000013;

    imem[0]  = 32'h01000513;  // addi x10(a0), x0, 0x10  
    imem[1]  = 32'h00306593;  // ori  x11(a1), x0, 3      
    imem[2]  = 32'h03004613;  // xori x12(a2), x0, 0x30   
    imem[3]  = 32'h014000EF;  // jal  x1(ra), BankSum     
    imem[4]  = 32'h00062483;  // lw   x9(s0), 0(x12)      
    imem[5]  = 32'h00000013;  // nop
    imem[6]  = 32'h00000013;  // nop
    imem[7]  = 32'h0300006F;  // jal  x0, L2              

    imem[8]  = 32'h00050293;  // addi x5(t0), x10, 0     
    imem[9]  = 32'h00058313;  // addi x6(t1), x11, 0     
    imem[10] = 32'h00000393;  // addi x7(t2), x0, 0        
    imem[11] = 32'h0002A403;  // lw   x8(t3), 0(x5)     
    imem[12] = 32'h008383B3;  // add  x7(t2), x7, x8       
    imem[13] = 32'h00428293;  // addi x5(t0), x5, 4        
    imem[14] = 32'hFFF30313;  // addi x6(t1), x6, -1     
    imem[15] = 32'h00030463;  // beq  x6, x0, exit         
    imem[16] = 32'hFEDFF06F;  // jal  x0, L                
    imem[17] = 32'h00762023;  // sw   x7(t2), 0(x12)       
    imem[18] = 32'h00008067;  // jalr x0, 0(x1)           

    imem[19] = 32'h01000F13;  // addi x30, x0, 16         
    imem[20] = 32'h000F0D03;  // lw   x26, 0(x30)
    imem[21] = 32'h004F0D83;  // lw   x27, 4(x30)
    imem[22] = 32'h01BF2023;  // sw   x27, 0(x30)          
    imem[23] = 32'h01AF2223;  // sw   x26, 4(x30)
    imem[24] = 32'h000F0D03;  // lw   x26, 0(x30)          
    imem[25] = 32'h004F0D83;  // lw   x27, 4(x30)
    imem[26] = 32'h01AD8E33;  // add  x28, x26, x27        
    imem[27] = 32'h07C00F23;  // sw   x28, 124(x0)         
    imem[28] = 32'h07C02F83;  // lw   x31, 124(x0)        

    imem[29] = 32'h87600093;  // addi x1, x0, -0x78A      x1=0xFFFFF876
    imem[30] = 32'h00400113;  // addi x2, x0, 4            x2=4
    imem[31] = 32'h002081B3;  // add  x3, x1, x2
    imem[32] = 32'h40208233;  // sub  x4, x1, x2
    imem[33] = 32'h002092B3;  // sll  x5, x1, x2
    imem[34] = 32'h0020D333;  // srl  x6, x1, x2
    imem[35] = 32'h4020D3B3;  // sra  x7, x1, x2
    imem[36] = 32'h0020A433;  // slt  x8, x1, x2
    imem[37] = 32'h0020B4B3;  // sltu x9, x1, x2
    imem[38] = 32'h00530533;  // and  x10, x6, x5
    imem[39] = 32'h005365B3;  // or   x11, x6, x5
    imem[40] = 32'h00534633;  // xor  x12, x6, x5
    imem[41] = 32'h800006B7;  // lui  x13, 0x80000        x13=0x80000000
    imem[42] = 32'hFFF68713;  // addi x14, x13, -1
    imem[43] = 32'h12370793;  // addi x15, x14, 0x123
    imem[44] = 32'h00379813;  // slli x16, x15, 3
    imem[45] = 32'h0037D893;  // srli x17, x15, 3
    imem[46] = 32'h4037D913;  // srai x18, x15, 3
    imem[47] = 32'hFFF9A993;  // slti x19, x18, -1
    imem[48] = 32'hFFF9BA13;  // sltiu x20, x18, -1
    imem[49] = 32'h0019AA93;  // slti x21, x18, 1
    imem[50] = 32'h0019BB13;  // sltiu x22, x18, 1
    imem[51] = 32'h0FF74B93;  // andi x23, x14, 0xFF
    imem[52] = 32'h0FF76C13;  // ori  x24, x14, 0xFF
    imem[53] = 32'h00010C93;  // lui  x25, 0x00010
    imem[54] = 32'hFFF68D13;  // addi x26, x13, -1
    imem[55] = 32'hFFF6CD93;  // xori x27, x13, -1
end

endmodule