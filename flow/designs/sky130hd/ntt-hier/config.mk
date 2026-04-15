# Global / Input
export DESIGN_NICKNAME = ntt-hier
export DESIGN_NAME     = NTT
export PLATFORM        = sky130hd

export VERILOG_FILES = $(sort $(wildcard $(DESIGN_HOME)/src/ntt/*.v))
export SDC_FILE      = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/constraint.sdc

# Synthesis
export ADDER_MAP_FILE   :=
export SYNTH_HIERARCHICAL = 1

# Hardened sub-blocks (floorplanned as macros at top level)
export BLOCKS = NTTradixButterflyUnit64 DoubleLbuffer

# Floorplan
export CORE_UTILIZATION  = 20
export CORE_ASPECT_RATIO = 1
export CORE_MARGIN       = 10
export PLACE_PINS_ARGS   = -min_distance 4 -min_distance_in_tracks

# Macro placement halo (large — blocks are wide datapaths)
export MACRO_PLACE_HALO  = 40 40
export MACRO_ROWS_HALO_X = 14
export MACRO_ROWS_HALO_Y = 14

# Placement
export PLACE_DENSITY          = 0.35
export PLACE_DENSITY_LB_ADDON = -0.15

# CTS
export CTS_CLUSTER_SIZE     = 30
export CTS_CLUSTER_DIAMETER = 100
export CTS_BUF_DISTANCE     = 600
export TNS_END_PERCENT      = 2
export SETUP_SLACK_MARGIN   = 0.2

# PDN — custom strategy that handles hardened macro connections
export PDN_TCL = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/BLOCKS_pdn.tcl

# Global Routing
export FASTROUTE_TCL = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/fastroute.tcl
