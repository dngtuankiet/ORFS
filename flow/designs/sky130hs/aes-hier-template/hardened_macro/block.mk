# Shared hardened-block configuration.
#
# ORFS invokes the root wrapper block.mk once for each module listed in BLOCKS
# when there is no <module>/config.mk override. The parent Makefile injects
# DESIGN_NAME and DESIGN_NICKNAME for the selected RTL module.
export PLATFORM = sky130hs

export VERILOG_FILES = $(sort $(wildcard $(DESIGN_HOME)/src/aes/*.v))
export SDC_FILE      = $(DESIGN_HOME)/$(PLATFORM)/aes-hier-template/hardened_macro/block.sdc

# Floorplan
export CORE_UTILIZATION  = 35
export CORE_ASPECT_RATIO = 1
export CORE_MARGIN       = 8

# Distribute macro signal pins evenly across all four edges. The shared script
# discovers the selected block's ports dynamically.
export IO_CONSTRAINTS = $(DESIGN_HOME)/$(PLATFORM)/aes-hier-template/io.tcl
export IO_EDGE_MARGIN ?= 5
export IO_SLOT_WINDOW_RATIO ?= 0.45
export PLACE_PINS_ARGS = -min_distance 4 -min_distance_in_tracks

# Placement
export PLACE_DENSITY = 0.50

# AES synthesis settings from the sky130hs flat reference flow
export REMOVE_ABC_BUFFERS   = 1
export SWAP_ARITH_OPERATORS = 1
export TNS_END_PERCENT      = 100

# Export met4 power stripes for the parent-level PDN connection.
export PDN_TCL = $(DESIGN_HOME)/$(PLATFORM)/aes-hier-template/hardened_macro/block_pdn.tcl

# Keep upper layers out of ordinary macro signal routing. The parent creates a
# met4 ring after macro instantiation and hooks it to the exported met4 power
# pins through the top-level met5 mesh.
override export MIN_ROUTING_LAYER     = met1
override export MIN_CLK_ROUTING_LAYER = met2
export FASTROUTE_TCL = $(DESIGN_HOME)/$(PLATFORM)/aes-hier-template/hardened_macro/block_fastroute.tcl
export PRE_GLOBAL_ROUTE_TCL = $(FASTROUTE_TCL)

# The sky130hs platform assigns met5 unconditionally, so use override to keep
# ordinary block signal routing below the parent-owned met4 ring.
override export MAX_ROUTING_LAYER = met3
