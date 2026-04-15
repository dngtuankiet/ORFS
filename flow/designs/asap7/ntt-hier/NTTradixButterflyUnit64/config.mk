export PLATFORM        = asap7
export DESIGN_NAME     = NTTradixButterflyUnit64
export DESIGN_NICKNAME = ntt-hier_NTTradixButterflyUnit64

export VERILOG_FILES = $(sort $(wildcard $(DESIGN_HOME)/src/ntt/*.v))
export SDC_FILE      = $(DESIGN_HOME)/$(PLATFORM)/ntt-hier/NTTradixButterflyUnit64/constraint.sdc

# Disable adder mapping — NTT arithmetic logic conflicts with adder mapping
export ADDER_MAP_FILE :=

# Floorplan — die area intentionally oversized for GRT-0116 relief
# PLACE_DENSITY must stay close to CORE_UTILIZATION/100 or cells will cluster
# in a fraction of the die, defeating the utilization reduction.
# Ladder: if GRT still fails → util=12 / density=0.15
export CORE_UTILIZATION  = 18
export CORE_ASPECT_RATIO = 1
export CORE_MARGIN       = 4

# Match placement density to actual utilization so cells spread across the full die
export PLACE_DENSITY = 0.22

# CTS — conservative tree
export CTS_CLUSTER_SIZE = 12
export CTS_CLUSTER_DIAMETER = 50

# PDN — use platform default for block-level PDN
export PDN_TCL ?= $(PLATFORM_DIR)/openRoad/pdn/BLOCK_grid_strategy.tcl

# Routing — use all 7 layers; butterfly crossing-signals need M7 capacity
export MAX_ROUTING_LAYER = M7

# Suppress platform FASTROUTE_TCL so ROUTING_LAYER_ADJUSTMENT is used instead.
# 0 = no capacity reduction; GRT gets 100% of theoretical track count.
# Platform default (0.25) and previous attempt (0.10) were still too restrictive.
export FASTROUTE_TCL            =
export ROUTING_LAYER_ADJUSTMENT = 0
