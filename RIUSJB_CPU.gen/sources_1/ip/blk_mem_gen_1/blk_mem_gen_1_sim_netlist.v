// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
// Date        : Mon Jun 22 20:30:25 2026
// Host        : ZED running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim {e:/vivado
//               project/RIUSJB_CPU/RIUSJB_CPU.gen/sources_1/ip/blk_mem_gen_1/blk_mem_gen_1_sim_netlist.v}
// Design      : blk_mem_gen_1
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-2L
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "blk_mem_gen_1,blk_mem_gen_v8_4_11,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_11,Vivado 2025.1" *) 
(* NotValidForBitStream *)
module blk_mem_gen_1
   (clka,
    ena,
    wea,
    addra,
    dina,
    douta);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_mode = "slave BRAM_PORTA" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_ADDRESS_MODE BYTE_ADDRESS, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA EN" *) input ena;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) input [0:0]wea;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [5:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [31:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [31:0]douta;

  wire [5:0]addra;
  wire clka;
  wire [31:0]dina;
  wire [31:0]douta;
  wire ena;
  wire [0:0]wea;
  wire NLW_U0_dbiterr_UNCONNECTED;
  wire NLW_U0_rsta_busy_UNCONNECTED;
  wire NLW_U0_rstb_busy_UNCONNECTED;
  wire NLW_U0_s_axi_arready_UNCONNECTED;
  wire NLW_U0_s_axi_awready_UNCONNECTED;
  wire NLW_U0_s_axi_bvalid_UNCONNECTED;
  wire NLW_U0_s_axi_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_rlast_UNCONNECTED;
  wire NLW_U0_s_axi_rvalid_UNCONNECTED;
  wire NLW_U0_s_axi_sbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_wready_UNCONNECTED;
  wire NLW_U0_sbiterr_UNCONNECTED;
  wire [31:0]NLW_U0_doutb_UNCONNECTED;
  wire [5:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [5:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [31:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

  (* C_ADDRA_WIDTH = "6" *) 
  (* C_ADDRB_WIDTH = "6" *) 
  (* C_ALGORITHM = "1" *) 
  (* C_AXI_ID_WIDTH = "4" *) 
  (* C_AXI_SLAVE_TYPE = "0" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_BYTE_SIZE = "9" *) 
  (* C_COMMON_CLK = "0" *) 
  (* C_COUNT_18K_BRAM = "1" *) 
  (* C_COUNT_36K_BRAM = "0" *) 
  (* C_CTRL_ECC_ALGO = "NONE" *) 
  (* C_DEFAULT_DATA = "0" *) 
  (* C_DISABLE_WARN_BHV_COLL = "0" *) 
  (* C_DISABLE_WARN_BHV_RANGE = "0" *) 
  (* C_ELABORATION_DIR = "./" *) 
  (* C_ENABLE_32BIT_ADDRESS = "0" *) 
  (* C_EN_DEEPSLEEP_PIN = "0" *) 
  (* C_EN_ECC_PIPE = "0" *) 
  (* C_EN_RDADDRA_CHG = "0" *) 
  (* C_EN_RDADDRB_CHG = "0" *) 
  (* C_EN_SAFETY_CKT = "0" *) 
  (* C_EN_SHUTDOWN_PIN = "0" *) 
  (* C_EN_SLEEP_PIN = "0" *) 
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     3.53845 mW" *) 
  (* C_FAMILY = "artix7" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_ENA = "1" *) 
  (* C_HAS_ENB = "0" *) 
  (* C_HAS_INJECTERR = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_REGCEA = "0" *) 
  (* C_HAS_REGCEB = "0" *) 
  (* C_HAS_RSTA = "0" *) 
  (* C_HAS_RSTB = "0" *) 
  (* C_HAS_SOFTECC_INPUT_REGS_A = "0" *) 
  (* C_HAS_SOFTECC_OUTPUT_REGS_B = "0" *) 
  (* C_INITA_VAL = "0" *) 
  (* C_INITB_VAL = "0" *) 
  (* C_INIT_FILE = "blk_mem_gen_1.mem" *) 
  (* C_INIT_FILE_NAME = "blk_mem_gen_1.mif" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "1" *) 
  (* C_MEM_TYPE = "0" *) 
  (* C_MUX_PIPELINE_STAGES = "0" *) 
  (* C_PRIM_TYPE = "1" *) 
  (* C_READ_DEPTH_A = "64" *) 
  (* C_READ_DEPTH_B = "64" *) 
  (* C_READ_LATENCY_A = "1" *) 
  (* C_READ_LATENCY_B = "1" *) 
  (* C_READ_WIDTH_A = "32" *) 
  (* C_READ_WIDTH_B = "32" *) 
  (* C_RSTRAM_A = "0" *) 
  (* C_RSTRAM_B = "0" *) 
  (* C_RST_PRIORITY_A = "CE" *) 
  (* C_RST_PRIORITY_B = "CE" *) 
  (* C_SIM_COLLISION_CHECK = "ALL" *) 
  (* C_USE_BRAM_BLOCK = "0" *) 
  (* C_USE_BYTE_WEA = "0" *) 
  (* C_USE_BYTE_WEB = "0" *) 
  (* C_USE_DEFAULT_DATA = "0" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_SOFTECC = "0" *) 
  (* C_USE_URAM = "0" *) 
  (* C_WEA_WIDTH = "1" *) 
  (* C_WEB_WIDTH = "1" *) 
  (* C_WRITE_DEPTH_A = "64" *) 
  (* C_WRITE_DEPTH_B = "64" *) 
  (* C_WRITE_MODE_A = "WRITE_FIRST" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "32" *) 
  (* C_WRITE_WIDTH_B = "32" *) 
  (* C_XDEVICEFAMILY = "artix7" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  blk_mem_gen_1_blk_mem_gen_v8_4_11 U0
       (.addra(addra),
        .addrb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .clka(clka),
        .clkb(1'b0),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina(dina),
        .dinb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .douta(douta),
        .doutb(NLW_U0_doutb_UNCONNECTED[31:0]),
        .eccpipece(1'b0),
        .ena(ena),
        .enb(1'b0),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[5:0]),
        .regcea(1'b1),
        .regceb(1'b1),
        .rsta(1'b0),
        .rsta_busy(NLW_U0_rsta_busy_UNCONNECTED),
        .rstb(1'b0),
        .rstb_busy(NLW_U0_rstb_busy_UNCONNECTED),
        .s_aclk(1'b0),
        .s_aresetn(1'b0),
        .s_axi_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arburst({1'b0,1'b0}),
        .s_axi_arid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arready(NLW_U0_s_axi_arready_UNCONNECTED),
        .s_axi_arsize({1'b0,1'b0,1'b0}),
        .s_axi_arvalid(1'b0),
        .s_axi_awaddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awburst({1'b0,1'b0}),
        .s_axi_awid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awready(NLW_U0_s_axi_awready_UNCONNECTED),
        .s_axi_awsize({1'b0,1'b0,1'b0}),
        .s_axi_awvalid(1'b0),
        .s_axi_bid(NLW_U0_s_axi_bid_UNCONNECTED[3:0]),
        .s_axi_bready(1'b0),
        .s_axi_bresp(NLW_U0_s_axi_bresp_UNCONNECTED[1:0]),
        .s_axi_bvalid(NLW_U0_s_axi_bvalid_UNCONNECTED),
        .s_axi_dbiterr(NLW_U0_s_axi_dbiterr_UNCONNECTED),
        .s_axi_injectdbiterr(1'b0),
        .s_axi_injectsbiterr(1'b0),
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[5:0]),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[31:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[3:0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_sbiterr(NLW_U0_s_axi_sbiterr_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wlast(1'b0),
        .s_axi_wready(NLW_U0_s_axi_wready_UNCONNECTED),
        .s_axi_wstrb(1'b0),
        .s_axi_wvalid(1'b0),
        .sbiterr(NLW_U0_sbiterr_UNCONNECTED),
        .shutdown(1'b0),
        .sleep(1'b0),
        .wea(wea),
        .web(1'b0));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2025.1"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
gydSV72FvW4hnoyUt6yZFJHfJqjRQWPUfYIuDKP0fpjrPOkLRbJGBr4Z9msYTvoIHRlYtXJ2YMY0
d1TIQb+FK4gKsTRru9wr397OxuFBsTRf4e+ZjpYZEdsnqYWcgMSzhN4yhPvO06GyZO15y/LKBxa8
3OKwxVlOLYXhv+sxdXg=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
WHB6Zbfa5Qi47krP9T4L8UnPOlr881dWx7UcYaZfNGIQQM0gadcoXbhucIpRaUuyOKxv6yhKveRN
h0l+N9+KX6rbZ6+TRhP9JAMuPhlpI7T42QtRv5zx9+m3ct5S0NMszbFaK8zeTAYra5BGP7BHmtkr
MpKfLK5sFyaTE/A7ACtAace9MwFTHDZdl9uUs4aY6KJlm6GaypKduiqkNugukJp5vlFPX/ZapJqG
KMtMhI6grhcuYb1FJrwRZ4jW7hs9HxddSdGLzsZ0HsBcO/qaCPTst+ZA0YIQfd5ULlFmPqq39FfO
p1P+2hEH2n+LycbMj5cn4Dxfqv2R8eucM78R3w==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
SmAzQA1VEuJXtJi5vXa2Jg7YvRqAJs6PX9HTZ1YqrJw4VfonBW3726gJ81BjlizpMkcf/Uk5sFIK
aPedVhEs4xCIZylz7gXYDshtytOA/pXUID2qV9nXr8qfI+FydSADUF3ScYDZmlkclFqlZrGq6DQ7
da3lJAzt2h/iR+cczrA=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
iAph5JWb/chMQpLPX1UoLjQDxN5l2I8McM/k2xN5wRht7HXoE6F5yV8luDjn3zkI6vnfUYo7BaI1
mogRRx+R3XcwxvhHr+lngh4+/YLVex1TFncl+kiUMAsu3M/FjFSiqGMVMdKTNLDqr35DuZJVyuiF
lTwXob/KkbQDJiJjBEoxbt+968rKRKRyJGcqIjm4mqRBdqMcgo3HOJFG74SFsWAQrxvXfBhdLSG3
OfoLfls9XDojBjp7G83k0h82g1eeWgBfydm/OcX9o48Pst93NvI4ua8WShZL8MCvRWYqWZrrjrWi
cfUjXAF5SDACjq1/OU6arz/Idz6/a7AP/jmexw==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
BY49GZBxBT/gjZDPyaSWlti/sctckoR7jK6NuWdhnF9tiyNfVU7BqjjwxSnyMi0Uucv1BKHXC18h
8hQbFWnNtrq71ilURotXux7sssHlVJ2i1CsJWU18DOcBWxm2ai89uwvxDJh3TJkBJixB5KPvsDhL
lWOjTvZWPoR+Ixy+Tzo+U5Vx7z7SOakRwTrn3u7+c3vmCEBphE+HKeJExhBAoOEd0SXK5iwXaByW
D7Wb7zq6NNUmnCyaJ2BG9kGxLVsf+md7SlocuaFsYyaRZhwPyTucxIlz1tLYwcytKzx0ovoax3no
nYgzlzP/F0/PDWk9BqXgr/tuclc4EZYX0cf4ng==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2025.1-2029.x", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
qGnCvL35qO7cbUEKCL50yDv1UvezcqBz601zctKop1954QlcjemzZWZHg1zJ00nJaToNdH2S8AKX
n8hNJvbQ+x5HEGL5DoSU9m5qjXd8xxocnZ0yzuZX/dGCT8kDn3gWJR2Gz13pT+w2LQUno1fX+MsC
ehgwvjBBT6GeYjdxHi+aybQUP9AblSxX/z3vh857SGCPohEWvghOgORCHAe45YD+ZWnL62FLxMM2
c+Ozq/Au/Q4q1Yzlzcfv8Mnsvg7OqOeEamQHbuYOfdkJUuYqOwsskEWW348u7FXtsf8m7P3pZyyz
IWyTDAW4igGguMPLHfbtK/twZx8ScJQmOKzglg==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Hz+6K8+wh5/fukU4ZWNDXGsq6hreSVCSPP67nA6kUz9Vpjy4TtTnOrrl1BWY0ivEC7Ldyw8VI60A
VO/WPlt409LdAZdMZGsEZ1JuTZ0m9LPcgu9CPCyoMECctmd8LHE+otY6etTmYABB9syY61rk2hrv
RgbcyT/HCK9TzWxSm+XMqvx2nvagCLkMDPh/JZv51fj2zcKaBPnxsz8rnDipaeo0fEyVRC3Y1F/V
U3RmXojBjIumPHSJkQ537dENJEIA0Ra65u8EM/+ItUn1bcryLcIbKy1xGadrHmHdHRUoRcAodO2C
B48bNVeL0VnGg8P9ACIB04lMNzn5p6A1tPOb4Q==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
YDpb+UeT0rJ543Q8wCo2xSS3gpVAT+JoStgBlV5IMjJoUOWkiOPn691FGChmDi3BTq5NxC73KHHR
1galACCjeTGq6cv+0Zc2Ocm1oobdrnSPHp7TMDr5Zle8FX6WywJCiGdoWBODggZSlbOASIK/PVfY
cZM2z60M6RSvzsi3TnYHiKYHpju8THVoSgRd6r31GcbiSy9TjjARERXan0OVc79jGuAg90mmDEEq
91eqmn6NZ9yLI2fgBjFUZbtFCpmJ8WGxOL1h39niWnRK3ZXnk8jcpnZUlxLbYTPO0Z3vVr1zrvcn
RVQloU0OLqg7M95zSs7NtX5Vzvb6jGbMehWV+WMMyxWmxL2XOwsAwPSeX2dI2r77pioY7X6VzH7f
/JxMAnq9udra3WGPsUkD1G0CvPkCC3zdxjpVaflY37ztX9UONhKtzMQa8lJc1IL8GhXRY3R9Lg2c
HIeXSGkpNNuFDqKT6Khe/6Casq+SjFJq+IH9IUtz6RUZTkbFb0Xhgm2P

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Q+63zFEYw/LeMgxa7g8g79GGvSyIKDKD8RvvC4DHDQuGObf6n9OGZX4e17v/E/+EDEwUhsWQHFDI
Lp/aH+6fNRmhu9BEWVjxq2WRrQSl4eQjfIaSOXu2dlYh3JjRJwiUp4LteVh8RFAf5t5sRQO4dRIK
x+h28yliSgibaWEAv5FaJQ1EFbNwmgedAaSYjgf2A3afBUcBh5Uy9VHbW/zRzdhhJdsVNBjZYcFy
CVLOcf1toCRp8J4U5FlnFMOzFegUbdXFQhq2VmIhPRxWjrfTk6iR4BcMEN9UMij/5IHRAeBdksyD
CqEKsyFxosbI5KVMRZ1Ln75Zipn0JdsGekHkxg==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
DPUa5DLPYRWvbPnX0U412yoWvvvHyuq43DrYmDJGTK0cR5U4U6th8icYgizC1/hUAEzt19kM/hVa
zZh7bXSWACYLpcfhPY8dRTVGDZVjpbkraw0ceBryLP7jc6Jt5JdNw88tZtZpprCB7nQ25lUL82Hf
WTwL1ZqgGIvtfHhxO0JF5L5ES5giedwQ6u5ffXG3UB6ELcpQD1NvpW5lAz4mfXyvVDCAPZN581TF
tlAy79iKbPKlJ2zFn1BS2cuRIHHe2JRxwPo+0n5VD5CXVgg+lCYxTnCxI8CdyFaTumbs4IfAKwVI
wSN/btbwDUhW9hAHWHIRo+BpdJ4qeGcTDPKtsA==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
mf5hcf6JE6yLm0jNCQnHMVmogjLlPz6re0FwG67yvOJ3FuEorru0emIeAKEwgOoxjUYNWvcM7QAH
/UEeB2EIdjLl6glPAUda0HjtaCU2rdncVdM8k6DSMBggc4yo18Qx5F+1TD/RoBgoo0jNkMdDy6wJ
JHjqlN+R01z3yYIMQ9f2z6ZaYncbBYEp4+YAb7g1D7CSMxP5cFRpQznRpYp0JwqJfT9CHzlKgdab
8B288NxeLM66iYodiTS+GSRGLGtDWXpz9yeiuiPe6kJxae2GJyHIMSfluO/0Slc3m24DQNdbojf8
jdc0G2UnrDe5mCUTfYiDmpOWTUJOdYo0FK0N2g==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 19616)
`pragma protect data_block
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
rG/cg0vJ8TY=
`pragma protect end_protected
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
