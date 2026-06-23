module BranchAdder(
    input  [31:0] pc0,
    input  [31:0] imm,
    output [31:0] branch_addr
);

assign branch_addr = pc0 + imm;

endmodule