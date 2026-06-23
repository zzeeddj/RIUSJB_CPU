// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
// Date        : Mon Jun 22 20:29:33 2026
// Host        : ZED running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim {e:/vivado
//               project/RIUSJB_CPU/RIUSJB_CPU.gen/sources_1/ip/blk_mem_gen_0/blk_mem_gen_0_sim_netlist.v}
// Design      : blk_mem_gen_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-2L
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "blk_mem_gen_0,blk_mem_gen_v8_4_11,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_11,Vivado 2025.1" *) 
(* NotValidForBitStream *)
module blk_mem_gen_0
   (clka,
    ena,
    addra,
    douta);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_mode = "slave BRAM_PORTA" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_ADDRESS_MODE BYTE_ADDRESS, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA EN" *) input ena;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [5:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [31:0]douta;

  wire [5:0]addra;
  wire clka;
  wire [31:0]douta;
  wire ena;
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
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     3.375199 mW" *) 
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
  (* C_INIT_FILE = "blk_mem_gen_0.mem" *) 
  (* C_INIT_FILE_NAME = "blk_mem_gen_0.mif" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "1" *) 
  (* C_MEM_TYPE = "3" *) 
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
  blk_mem_gen_0_blk_mem_gen_v8_4_11 U0
       (.addra(addra),
        .addrb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .clka(clka),
        .clkb(1'b0),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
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
        .wea(1'b0),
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 19056)
`pragma protect data_block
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
AJLM2aWg777pLEVARBvpRNnr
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
