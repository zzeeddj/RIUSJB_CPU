`timescale 1ns / 1ps
module Display(
    input  wire        rst_n,   
    input  wire        clk,
    input  wire [31:0] Data,    
    output reg  [7:0]  SEG,
    output reg  [7:0]  AN
);
    reg [16:0] count;
    wire clk_fresh = count[16];
    always @(negedge rst_n or posedge clk) begin
        if (!rst_n)
            count <= 0;
        else
            count <= count + 1'b1;
    end

    reg [2:0] bit_select;
    always @(negedge rst_n or posedge clk_fresh) begin
        if (!rst_n)
            bit_select <= 0;
        else
            bit_select <= bit_select + 1'b1;
    end

    always @(*) begin
        case(bit_select)
            3'd0: AN = 8'b11111110;
            3'd1: AN = 8'b11111101;
            3'd2: AN = 8'b11111011;
            3'd3: AN = 8'b11110111;
            3'd4: AN = 8'b11101111;
            3'd5: AN = 8'b11011111;
            3'd6: AN = 8'b10111111;
            3'd7: AN = 8'b01111111;
            default: AN = 8'b11111111;
        endcase
    end

    reg [3:0] data_x;
    always @(*) begin
        case(bit_select)
            3'd0: data_x = Data[3:0];
            3'd1: data_x = Data[7:4];
            3'd2: data_x = Data[11:8];
            3'd3: data_x = Data[15:12];
            3'd4: data_x = Data[19:16];
            3'd5: data_x = Data[23:20];
            3'd6: data_x = Data[27:24];
            3'd7: data_x = Data[31:28];
            default: data_x = 4'd0;
        endcase
    end

    always @(*) begin
        case(data_x)
            4'h0: SEG = 8'b00000011;
            4'h1: SEG = 8'b10011111;
            4'h2: SEG = 8'b00100101;
            4'h3: SEG = 8'b00001101;
            4'h4: SEG = 8'b10011001;
            4'h5: SEG = 8'b01001001;
            4'h6: SEG = 8'b01000001;
            4'h7: SEG = 8'b00011111;
            4'h8: SEG = 8'b00000001;
            4'h9: SEG = 8'b00001001;
            4'hA: SEG = 8'b00010001;
            4'hB: SEG = 8'b11000001;
            4'hC: SEG = 8'b01100011;
            4'hD: SEG = 8'b10000101;
            4'hE: SEG = 8'b01100001;
            4'hF: SEG = 8'b01110001;
            default: SEG = 8'b11111111;
        endcase
    end
endmodule