module RIU_CPU(
    input         clk,
    input         rst_n,
    input         cpu_en,
    output [31:0] pc_out,
    output [31:0] ir_out,
    output [31:0] wb_data_out,
    output [3:0]  pipe_st_out,
    output [31:0] alu_res_out,
    output [31:0] mdr_out,
    output [31:0] pc_buf_out,
    output        flag_z_out,
    output        flag_c_out,  // 新增：进位标志输出
    output        flag_o_out   // 新增：溢出标志输出
);

// ========== 内部信号 ==========
wire [31:0] pc;
wire [31:0] pc_add4;
wire [31:0] pc_br;
wire [31:0] pc_buf;
wire [31:0] inst;
wire [31:0] alu_res;
wire [31:0] rs1_dat, rs2_dat;
wire [31:0] imm_val;
wire [31:0] mem_rdat;
wire [31:0] mdr_buf;
wire [6:0]  op;
wire [4:0]  rs1, rs2, rd;
wire [2:0]  f3;
wire [6:0]  f7;
wire [3:0]  alu_ctrl;
wire        reg_wr_id2;
wire        alu_sel;
wire        type_r, type_i, op_lui;
wire        op_lw, op_sw, op_beq, op_jal, op_jalr;
wire        stall_sig;
wire        pc_wr_en, ir_wr_en, alu_wr_en, mem_wr_en, reg_wr_cu;
wire        mdr_load_en, pc_buf_wr_en;
wire [1:0]  pc_mux_sel;
wire        flag_z;
wire        flag_c;   // 新增：进位标志内部连线
wire        flag_o;   // 新增：溢出标志内部连线

// ========== 流水线状态 ==========
wire [3:0] cur_st;

// ========== 流水线缓存寄存器 ==========
reg [31:0] ir_buf;
reg [31:0] opa_buf, opb_buf;
reg [31:0] alu_buf;
reg [4:0]  rd_buf;
reg        lui_buf;
reg        jal_buf;
reg        jalr_buf;

// ========== IR锁存 ==========
always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        ir_buf <= 32'd0;
    else if (cpu_en && ir_wr_en)
        ir_buf <= inst;
end

// ========== ID阶段操作数锁存 ==========
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        opa_buf <= 32'd0;
        opb_buf <= 32'd0;
        rd_buf <= 5'd0;
        lui_buf <= 1'b0;
        jal_buf <= 1'b0;
        jalr_buf <= 1'b0;
    end else if (cpu_en && cur_st == 4'b0010) begin
        opa_buf <= rs1_dat;
        opb_buf <= rs2_dat;
        rd_buf <= rd;
        lui_buf <= (op == 7'b0110111);
        jal_buf <= op_jal;
        jalr_buf <= op_jalr;
    end
end

// ========== ALU结果缓存 ==========
always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        alu_buf <= 32'd0;
    else if (cpu_en && alu_wr_en)
        alu_buf <= alu_res;
end

// ========== 写回多路选择 ==========
wire [1:0] wdata_sel;
assign wdata_sel = ((jal_buf && (cur_st == 4'b1000)) || ((jal_buf || jalr_buf) && (cur_st == 4'b0101))) ? 2'b11 :
                  (op_lw && (cur_st == 4'b0101)) ? 2'b10 :
                  (lui_buf) ? 2'b01 : 2'b00;

wire [31:0] reg_wdata;
assign reg_wdata = (wdata_sel == 2'b00) ? alu_buf :
                   (wdata_sel == 2'b01) ? {ir_buf[31:12], 12'b0} :
                   (wdata_sel == 2'b10) ? mdr_buf : (pc_buf + 32'd4);

// ========== 模块例化 ==========
IF u_IF (
    .clk(clk),
    .rst_n(rst_n),
    .stall(stall_sig),
    .pc_en(pc_wr_en && cpu_en),
    .pc_s(pc_mux_sel),
    .pc_plus4(pc_add4),
    .pc_branch(pc_br),
    .pc_jalr(alu_res),
    .PC(pc),
    .instruction(inst),
    .pc_plus4_out(pc_add4)
);

PC u_PC (
    .clk(clk),
    .rst_n(rst_n),
    .pc0_write(pc_buf_wr_en && cpu_en),
    .pc_in(pc),
    .pc0_out(pc_buf)
);

BranchAdder u_BranchAdder (
    .pc0(pc_buf),
    .imm(imm_val),
    .branch_addr(pc_br)
);

ID1 u_ID1 (
    .instr(ir_buf),
    .opcode(op),
    .funct3(f3),
    .funct7(f7),
    .rs1_addr(rs1),
    .rs2_addr(rs2),
    .rd_addr(rd),
    .is_r_type(type_r),
    .is_i_type(type_i),
    .is_lui(op_lui)
);

CU u_CU (
    .clk(clk),
    .rst_n(rst_n),
    .cpu_en(cpu_en),
    .opcode(op),
    .is_lw(op_lw),
    .is_sw(op_sw),
    .is_beq(op_beq),
    .is_jal(op_jal),
    .is_jalr(op_jalr),
    .zero_flag(flag_z),
    .PC_en(pc_wr_en),
    .IR_en(ir_wr_en),
    .Reg_we(reg_wr_cu),
    .ALU_en(alu_wr_en),
    .Mem_we(mem_wr_en),
    .ld_mdr(mdr_load_en),
    .PC0_en(pc_buf_wr_en),
    .PC_s(pc_mux_sel),
    .state(cur_st),
    .stall(stall_sig)
);

ID2 u_ID2 (
    .opcode(op),
    .funct3(f3),
    .funct7(f7),
    .instr(ir_buf),
    .state(cur_st),
    .ALUOp(alu_ctrl),
    .imm(imm_val),
    .reg_we(reg_wr_id2),
    .alu_src(alu_sel),
    .is_lw(op_lw),
    .is_sw(op_sw),
    .is_beq(op_beq),
    .is_jal(op_jal),
    .is_jalr(op_jalr)
);

Regs u_Regs (
    .clk(clk),
    .rst_n(rst_n),
    .we(cpu_en && ((cur_st == 4'b0101) || (cur_st == 4'b1000)) && reg_wr_id2),
    .waddr(rd_buf),
    .wdata(reg_wdata),
    .raddr1(rs1),
    .rdata1(rs1_dat),
    .raddr2(rs2),
    .rdata2(rs2_dat)
);

// ========== JALR状态旁路逻辑（完全保留） ==========
wire [31:0] alu_a_in = (cur_st == 4'b1001) ? rs1_dat : opa_buf;
wire [31:0] alu_b_in = alu_sel ? imm_val : opb_buf;

ALU_32bit_new u_ALU (
    .A(alu_a_in),
    .B(alu_b_in),
    .ALUOp(alu_ctrl),
    .ALUOut(alu_res),
    .Zero(flag_z),
    .Carry(flag_c),    // 新增：连接进位标志
    .Overflow(flag_o)  // 新增：连接溢出标志
);

DM u_DM (
    .clk(clk),
    .mem_we(mem_wr_en && cpu_en),
    .addr(alu_buf),
    .wdata(opb_buf),
    .rdata(mem_rdat)
);

MDR u_MDR (
    .clk(clk),
    .rst_n(rst_n),
    .ld_mdr(mdr_load_en && cpu_en),
    .data_in(mem_rdat),
    .data_out(mdr_buf)
);

// 顶层观测输出
assign pc_out       = pc;
assign ir_out       = ir_buf;
assign wb_data_out  = reg_wdata;
assign pipe_st_out  = cur_st;
assign alu_res_out  = alu_buf;
assign mdr_out      = mdr_buf;
assign pc_buf_out   = pc_buf;
assign flag_z_out   = flag_z;
assign flag_c_out   = flag_c;  // 新增：进位标志输出
assign flag_o_out   = flag_o;  // 新增：溢出标志输出

endmodule