transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib riviera/xpm
vlib riviera/blk_mem_gen_v8_4_11
vlib riviera/xil_defaultlib

vmap xpm riviera/xpm
vmap blk_mem_gen_v8_4_11 riviera/blk_mem_gen_v8_4_11
vmap xil_defaultlib riviera/xil_defaultlib

vlog -work xpm  -incr "+incdir+../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" -l xpm -l blk_mem_gen_v8_4_11 -l xil_defaultlib \
"E:/Xilinx/2025.1/Vivado/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -93  -incr \
"E:/Xilinx/2025.1/Vivado/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work blk_mem_gen_v8_4_11  -incr -v2k5 "+incdir+../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" -l xpm -l blk_mem_gen_v8_4_11 -l xil_defaultlib \
"../../ipstatic/simulation/blk_mem_gen_v8_4.v" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" -l xpm -l blk_mem_gen_v8_4_11 -l xil_defaultlib \
"../../../RIUSJB_CPU.gen/sources_1/ip/blk_mem_gen_0/sim/blk_mem_gen_0.v" \

vlog -work blk_mem_gen_v8_4_11  -incr -v2k5 "+incdir+../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" -l xpm -l blk_mem_gen_v8_4_11 -l xil_defaultlib \
"../../ipstatic/simulation/blk_mem_gen_v8_4.v" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../../Xilinx/2025.1/Vivado/data/rsb/busdef" -l xpm -l blk_mem_gen_v8_4_11 -l xil_defaultlib \
"../../../RIUSJB_CPU.gen/sources_1/ip/blk_mem_gen_1/sim/blk_mem_gen_1.v" \
"../../../RIUSJB_CPU.srcs/sources_1/new/ALU_32bit_new.v" \
"../../../RIUSJB_CPU.srcs/sources_1/new/CU.v" \
"../../../RIUSJB_CPU.srcs/sources_1/new/DM.v" \
"../../../RIUSJB_CPU.srcs/sources_1/new/ID1.v" \
"../../../RIUSJB_CPU.srcs/sources_1/new/ID2.v" \
"../../../RIUSJB_CPU.srcs/sources_1/new/MDR.v" \
"../../../RIUSJB_CPU.srcs/sources_1/new/PC.v" \
"../../../RIUSJB_CPU.srcs/sources_1/new/RIU_CPU.v" \
"../../../RIUSJB_CPU.srcs/sources_1/new/Display.v" \
"../../../RIUSJB_CPU.srcs/sources_1/new/RIU_CPU_TOP.v" \
"../../../RIUSJB_CPU.srcs/sources_1/new/BranchAdder.v" \
"../../../RIUSJB_CPU.srcs/sources_1/new/IF.v" \
"../../../RIUSJB_CPU.srcs/sources_1/new/Regs.v" \
"../../../RIUSJB_CPU.srcs/sim_1/new/tbcpu.v" \

vlog -work xil_defaultlib \
"glbl.v"

