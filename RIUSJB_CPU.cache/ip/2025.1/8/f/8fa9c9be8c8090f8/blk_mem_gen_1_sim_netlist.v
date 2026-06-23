// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1 (win64) Build 6140274 Thu May 22 00:12:29 MDT 2025
// Date        : Mon Jun 22 20:30:25 2026
// Host        : ZED running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ blk_mem_gen_1_sim_netlist.v
// Design      : blk_mem_gen_1
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a100tcsg324-2L
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "blk_mem_gen_1,blk_mem_gen_v8_4_11,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_11,Vivado 2025.1" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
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
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_blk_mem_gen_v8_4_11 U0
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 19632)
`pragma protect data_block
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
3Ic67usw1sHEBzkpUExwvGKFUAxKRgUz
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
