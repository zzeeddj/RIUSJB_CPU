module ALU_32bit_new(
    input  [31:0] A,
    input  [31:0] B,
    input  [3:0]  ALUOp,
    output reg [31:0] ALUOut,
    output reg Zero,
    output reg Carry,   
    output reg Overflow 
);

localparam ALU_ADD  = 4'b0000;
localparam ALU_SUB  = 4'b0001;
localparam ALU_SLL  = 4'b0010;
localparam ALU_SRL  = 4'b0011;
localparam ALU_SRA  = 4'b0100;
localparam ALU_AND  = 4'b0101;
localparam ALU_OR   = 4'b0110;
localparam ALU_XOR  = 4'b0111;
localparam ALU_SLT  = 4'b1000;
localparam ALU_SLTU = 4'b1001;

reg [32:0] add_ext;

always @(*) begin
    Carry = 1'b0;
    Overflow = 1'b0;

    case(ALUOp)
        ALU_ADD: begin
            add_ext = {1'b0, A} + {1'b0, B};
            ALUOut = add_ext[31:0];
            Carry = add_ext[32];
            Overflow = (A[31] == B[31]) && (ALUOut[31] != A[31]);
        end

        ALU_SUB: begin
            ALUOut = A - B;
            Carry = (A < B) ? 1'b1 : 1'b0;
            Overflow = (A[31] != B[31]) && (ALUOut[31] != A[31]);
        end

        ALU_SLL:  ALUOut = A << B[4:0];
        ALU_SRL:  ALUOut = A >> B[4:0];
        ALU_SRA:  ALUOut = $signed(A) >>> B[4:0];
        ALU_AND:  ALUOut = A & B;
        ALU_OR:   ALUOut = A | B;
        ALU_XOR:  ALUOut = A ^ B;
        ALU_SLT:  ALUOut = ($signed(A) < $signed(B)) ? 32'd1 : 32'd0;
        ALU_SLTU: ALUOut = (A < B) ? 32'd1 : 32'd0;
        default:  ALUOut = 32'd0;
    endcase
    
    Zero = (ALUOut == 32'd0);
end

endmodule