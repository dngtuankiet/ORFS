# Global / Input
export DESIGN_NICKNAME = aes
export DESIGN_NAME = aes_cipher_top
export PLATFORM    = sky130hd

export VERILOG_FILES = $(sort $(wildcard $(DESIGN_HOME)/src/$(DESIGN_NICKNAME)/*.v))
export SDC_FILE      = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/constraint.sdc

# Synthesis
export REMOVE_ABC_BUFFERS = 1
export SWAP_ARITH_OPERATORS = 1

# Floorplan
export CORE_UTILIZATION = 40
export CORE_ASPECT_RATIO = 1
export CORE_MARGIN = 2
export PLACE_PINS_ARGS = -min_distance 4 -min_distance_in_tracks

# Placement
export PLACE_DENSITY = 0.6

# CTS
export CTS_CLUSTER_SIZE = 20
export CTS_CLUSTER_DIAMETER = 50
export TNS_END_PERCENT = 100

# Global Routing
export FASTROUTE_TCL = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/fastroute.tcl
