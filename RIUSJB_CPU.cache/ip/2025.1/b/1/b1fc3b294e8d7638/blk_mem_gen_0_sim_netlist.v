// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
// Date        : Mon Jun 22 20:29:33 2026
// Host        : ZED running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ blk_mem_gen_0_sim_netlist.v
// Design      : blk_mem_gen_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-2L
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "blk_mem_gen_0,blk_mem_gen_v8_4_11,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_11,Vivado 2025.1" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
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
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_blk_mem_gen_v8_4_11 U0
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 19072)
`pragma protect data_block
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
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
