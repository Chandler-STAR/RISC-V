# Verilog Makefile for Windows
# 使用: make [target]

# 工具路径（如果环境变量已配置，可以直接使用命令名）
IVERILOG = iverilog
VVP = vvp
GTKWAVE = gtkwave

# 目录结构
RTL_DIR = rtl
SIM_DIR = sim
OUT_DIR = sim

# 设计文件
RTL_FILES = $(RTL_DIR)/adder.v
TB_FILE = $(SIM_DIR)/adder_tb.v
VVP_FILE = $(OUT_DIR)/adder_tb.vvp
VCD_FILE = $(OUT_DIR)/adder_tb.vcd

# 默认目标
all: compile simulate

# 编译
compile:
	@echo "编译Verilog文件..."
	$(IVERILOG) -o $(VVP_FILE) $(TB_FILE) $(RTL_FILES)

# 仿真
simulate: compile
	@echo "运行仿真..."
	$(VVP) $(VVP_FILE)
	@echo "仿真完成！波形文件: $(VCD_FILE)"

# 查看波形
wave:
	@echo "打开波形查看器..."
	$(GTKWAVE) $(VCD_FILE) &

# 一键完成：编译+仿真+查看波形
run: simulate wave

# 清理
clean:
	@echo "清理生成的文件..."
	del /q $(VVP_FILE) 2>nul || true
	del /q $(VCD_FILE) 2>nul || true
	@echo "清理完成"

# 帮助信息
help:
	@echo "可用命令:"
	@echo "  make           - 编译并仿真"
	@echo "  make compile   - 仅编译"
	@echo "  make simulate  - 编译并仿真"
	@echo "  make wave      - 查看波形(需先仿真)"
	@echo "  make run       - 编译+仿真+查看波形"
	@echo "  make clean     - 清理生成的文件"
	@echo "  make help      - 显示此帮助"

.PHONY: all compile simulate wave run clean help