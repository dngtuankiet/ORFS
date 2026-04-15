# Global / Input
export DESIGN_NICKNAME = ntt-hier
export DESIGN_NAME     = NTT
export PLATFORM        = asap7

export VERILOG_FILES = $(sort $(wildcard $(DESIGN_HOME)/src/ntt/*.v))
export SDC_FILE      = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/constraint.sdc

# Synthesis
export ADDER_MAP_FILE   :=
export SYNTH_HIERARCHICAL = 1

# Hardened sub-blocks (floorplanned as macros at top level)
export BLOCKS = NTTradixButterflyUnit64 DoubleLbuffer

# Floorplan — Phase 1 (OPTION A): Conservative for first-pass convergence
export CORE_UTILIZATION  = 30
export CORE_ASPECT_RATIO = 1
export CORE_MARGIN       = 5
export PLACE_PINS_ARGS   = -min_distance 2 -min_distance_in_tracks

# Macro placement — relaxed halo for better placement flexibility
export MACRO_PLACE_HALO  = 8 8
export MACRO_ROWS_HALO_X = 2
export MACRO_ROWS_HALO_Y = 2

# Placement — slightly relaxed to allow CTS/buffer insertion
export PLACE_DENSITY          = 0.50
export PLACE_DENSITY_LB_ADDON = -0.05

# CTS — more conservative clustering (less aggressive tree construction)
export CTS_CLUSTER_SIZE     = 15
export CTS_CLUSTER_DIAMETER = 60
export TNS_END_PERCENT      = 100

# PDN — use platform default (proven on aes-block hierarchical designs)
export PDN_TCL ?= $(PLATFORM_DIR)/openRoad/pdn/BLOCKS_grid_strategy.tcl

# Global Routing — use design-local fastroute.tcl (0.30 layer adj, better for macro-heavy top)
export FASTROUTE_TCL = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/fastroute.tcl
