`timescale 1ns / 1ps
module RIU_CPU_TOP (
    input wire clk_100M,
    input wire [7:0] BT,
    input wire [35:0] SW,
    output wire [35:0] LED,
    output wire [2:0] RYG1,
    output wire [2:0] RYG2,
    output wire [7:0] SEG,
    output wire [7:0] AN
);

wire rst_n;
wire led_sel1, led_sel2, led_sel3;
wire seg_sel1, seg_sel2;

assign rst_n = ~BT[0];
assign led_sel1  = SW[1];
assign led_sel2  = SW[2];
assign led_sel3  = SW[3];
assign seg_sel1  = SW[4];
assign seg_sel2  = SW[5];

reg [19:0] filter_cnt;
reg key_sync1, key_sync2;
reg key_stable;

always @(posedge clk_100M) begin
    key_sync1 <= BT[1];
    key_sync2 <= key_sync1;
end

always @(posedge clk_100M) begin
    if(key_sync2 != key_stable) begin
        filter_cnt <= filter_cnt + 1'b1;
        if(filter_cnt == 20'd999999) begin
            key_stable <= key_sync2;
            filter_cnt <= 20'd0;
        end
    end else begin
        filter_cnt <= 20'd0;
    end
end

reg key_last;
always @(posedge clk_100M) begin
    key_last <= key_stable;
end
wire step_pulse = (~key_stable) & key_last;

wire cpu_en;
assign cpu_en = step_pulse;

wire [31:0] pc;
wire [31:0] ir;
wire [31:0] wdata;
wire [3:0]  pipe_st;
wire [31:0] alu_res;
wire [31:0] mdr;
wire [31:0] pc_latch;
wire        flag_z;
wire        flag_c; 
wire        flag_o;  

RIU_CPU u_cpu (
    .clk(clk_100M),
    .rst_n(rst_n),
    .cpu_en(cpu_en),
    .pc_out(pc),
    .ir_out(ir),
    .wb_data_out(wdata),
    .pipe_st_out(pipe_st),
    .alu_res_out(alu_res),
    .mdr_out(mdr),
    .pc_buf_out(pc_latch),
    .flag_z_out(flag_z),
    .flag_c_out(flag_c),  
    .flag_o_out(flag_o)   
);

wire z_flag  = flag_z;
wire n_flag  = alu_res[31];
wire o_flag  = flag_o;  
wire c_flag  = flag_c;  

reg [31:0] led_pc;
always @(posedge clk_100M or negedge rst_n) begin
    if(!rst_n)
        led_pc <= 32'd0;
    else if(pipe_st == 4'b0001)
        led_pc <= pc;
end

wire [31:0] led_data;
reg [31:0] led_data_r;
always @(*) begin
    if(led_sel3) begin
        led_data_r = mdr;
    end
    else if(!led_sel2) begin
        if(led_sel1) begin
            led_data_r = ir;
        end
        else begin
            led_data_r = led_pc;
        end
    end
    else begin
        if(led_sel1) begin
            led_data_r = {28'b0,o_flag,c_flag,z_flag,n_flag};
        end
        else begin
            led_data_r = wdata;
        end
    end
end
assign led_data = led_data_r;

assign LED[31:0] = led_data;
assign LED[35:32] = pipe_st;

assign RYG1[2] = n_flag;
assign RYG1[1] = o_flag;
assign RYG1[0] = z_flag;

assign RYG2[2] = c_flag;
assign RYG2[1] = (pipe_st == 4'b0011) || (pipe_st == 4'b0110);
assign RYG2[0] = (pipe_st == 4'b0101) || (pipe_st == 4'b1000) || (pipe_st == 4'b1001);

wire [31:0] seg_data;
assign seg_data = (!seg_sel2 && !seg_sel1) ? ir
                : (!seg_sel2 &&  seg_sel1) ? pc
                : ( seg_sel2 && !seg_sel1) ? mdr
                :                             wdata;

Display u_display (
    .rst_n(rst_n),
    .clk(clk_100M),
    .Data(seg_data),
    .SEG(SEG),
    .AN(AN)
);

endmodule