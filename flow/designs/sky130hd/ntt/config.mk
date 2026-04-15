# Global / Input
export DESIGN_NICKNAME = ntt
export DESIGN_NAME = NTT
export PLATFORM    = sky130hd

export VERILOG_FILES = $(sort $(wildcard $(DESIGN_HOME)/src/$(DESIGN_NICKNAME)/*.v))
export SDC_FILE      = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/constraint.sdc

# Synthesis
export ADDER_MAP_FILE :=

# Floorplan
export CORE_UTILIZATION = 20          # Reduce from 30 → more floorplan headroom
export CORE_ASPECT_RATIO = 1
export CORE_MARGIN = 10
export PLACE_PINS_ARGS = -min_distance 4 -min_distance_in_tracks

# Placement
export PLACE_DENSITY = 0.4
export PLACE_DENSITY_LB_ADDON = -0.15  # Relax lower bound density (allows placer more flexibility)

# CTS
export CTS_CLUSTER_SIZE = 30
export CTS_CLUSTER_DIAMETER = 100
export CTS_BUF_DISTANCE = 600
export TNS_END_PERCENT = 2             # Reduce from 5 → fewer buffers inserted
export SETUP_SLACK_MARGIN = 0.2

# Global Routing
export FASTROUTE_TCL = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/fastroute.tcl
