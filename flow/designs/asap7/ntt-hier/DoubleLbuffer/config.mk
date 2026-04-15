export PLATFORM        = asap7
export DESIGN_NAME     = DoubleLbuffer
export DESIGN_NICKNAME = ntt-hier_DoubleLbuffer

export VERILOG_FILES = $(sort $(wildcard $(DESIGN_HOME)/src/ntt/*.v))
export SDC_FILE      = $(DESIGN_HOME)/$(PLATFORM)/ntt-hier/DoubleLbuffer/constraint.sdc

# Disable adder mapping
export ADDER_MAP_FILE :=

# Floorplan — DoubleLbuffer is register-heavy; higher utilization is safe (Phase 1 conservative)
export CORE_UTILIZATION  = 45
export CORE_ASPECT_RATIO = 1
export CORE_MARGIN       = 2

# Placement
export PLACE_DENSITY = 0.60

# CTS — conservative clustering for dense register array
export CTS_CLUSTER_SIZE     = 12
export CTS_CLUSTER_DIAMETER = 50

# PDN — use platform default for block-level PDN
export PDN_TCL ?= $(PLATFORM_DIR)/openRoad/pdn/BLOCK_grid_strategy.tcl

# Routing — allow M6 for less constraint
export MAX_ROUTING_LAYER = M6
