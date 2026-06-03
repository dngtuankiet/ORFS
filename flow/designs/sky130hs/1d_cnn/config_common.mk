export DESIGN_NAME = CNN_1D_Core
export PLATFORM    = sky130hs

export CNN_1D_CONFIG_DIR = $(DESIGN_HOME)/$(PLATFORM)/1d_cnn
export CNN_1D_DIR = $(DESIGN_HOME)/src/1d_cnn
export CNN_1D_SRAM_DIR = $(DESIGN_HOME)/src/1d_cnn_sky130hd
export SKY130RAM_DIR = $(FLOW_HOME)/platforms/sky130ram

export VERILOG_INCLUDE_DIRS = $(CNN_1D_DIR) $(CNN_1D_SRAM_DIR)

export VERILOG_FILES = \
  $(CNN_1D_SRAM_DIR)/Dual_Port_BRAM_sram.v \
  $(CNN_1D_DIR)/Global_Arbiter.v \
  $(CNN_1D_DIR)/Instruction_Memory.v \
  $(CNN_1D_DIR)/Weight_Bank_Memory.v \
  $(CNN_1D_DIR)/Bias_Bank_Memory.v \
  $(CNN_1D_DIR)/Ping_Pong_FMAP_Bank_Memory.v \
  $(CNN_1D_DIR)/IFM_Arbiter.v \
  $(CNN_1D_DIR)/Line_Buffer.v \
  $(CNN_1D_DIR)/PE.v \
  $(CNN_1D_DIR)/PEA.v \
  $(CNN_1D_DIR)/Controller.v \
  $(CNN_1D_DIR)/CNN_1D_Core.v

SDC_FILE ?= $(CNN_1D_CONFIG_DIR)/constraint.sdc
export SDC_FILE
export IO_CONSTRAINTS = $(CNN_1D_CONFIG_DIR)/io.tcl
export PDN_TCL = $(CNN_1D_CONFIG_DIR)/pdn.tcl
export TAPCELL_TCL = $(CNN_1D_CONFIG_DIR)/tapcell.tcl

export ADDITIONAL_LIBS = \
  $(SKY130RAM_DIR)/sky130_sram_1rw1r_64x256_8/sky130_sram_1rw1r_64x256_8_TT_1p8V_25C.lib

export ADDITIONAL_LEFS = \
  $(SKY130RAM_DIR)/sky130_sram_1rw1r_64x256_8/sky130_sram_1rw1r_64x256_8.lef

export ADDITIONAL_GDS = \
  $(SKY130RAM_DIR)/sky130_sram_1rw1r_64x256_8/sky130_sram_1rw1r_64x256_8.gds

# Distribute signal pins evenly across all four edges with AES-style spacing.
export IO_EDGE_MARGIN ?= 5
export IO_SLOT_WINDOW_RATIO ?= 0.28
export PLACE_PINS_ARGS = -min_distance 4 -min_distance_in_tracks

# Hybrid memory policy:
# - 1024x64 instruction memory maps to four SRAM macros.
# - 1024x16 banks synthesize as logic, so allow one 16k-bit inferred memory.
export SYNTH_MEMORY_MAX_BITS = 16384

# The PE array and controller address generators contain multipliers and
# add/sub trees. Let Yosys choose arithmetic operand order for better mapping.
export SWAP_ARITH_OPERATORS ?= 1

# This design has many sequential elements from the synthesized 16-bit banks.
# Use a tighter CTS clustering baseline than the generic platform default.
export CTS_CLUSTER_SIZE ?= 16
export CTS_CLUSTER_DIAMETER ?= 50
export CTS_BUF_DISTANCE ?= 300

export ABC_AREA ?= 1
export TNS_END_PERCENT ?= 100
export SETUP_SLACK_MARGIN ?= 1.0
export HOLD_SLACK_MARGIN ?= 0.5
