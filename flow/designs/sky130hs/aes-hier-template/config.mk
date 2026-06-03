# Global / Input
export DESIGN_NICKNAME = aes-hier-template
export DESIGN_NAME     = aes_cipher_top
export PLATFORM        = sky130hs

export VERILOG_FILES = $(sort $(wildcard $(DESIGN_HOME)/src/aes/*.v))
export SDC_FILE      = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/constraint.sdc

# Synthesis
export SYNTH_HIERARCHICAL = 1

# Hardened sub-blocks (floorplanned as macros at top level).
# Add any RTL module names here. By default, each module uses the shared
# block.mk configuration. Add <module>/config.mk only when a block needs
# module-specific tuning.
export BLOCKS = aes_key_expand_128

# Floorplan
export CORE_UTILIZATION  = 35
export CORE_ASPECT_RATIO = 1
export CORE_MARGIN       = 4

# Distribute signal pins evenly across all four edges.
export IO_CONSTRAINTS = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/io.tcl
export IO_EDGE_MARGIN ?= 5
export IO_SLOT_WINDOW_RATIO ?= 0.45
export PLACE_PINS_ARGS = -min_distance 4 -min_distance_in_tracks

# Placement
export PLACE_DENSITY_LB_ADDON = 0.15

# PDN: create parent-owned rings around hardened macros, hook the rings to each
# macro's met4 power pins, then block later met4/met5 signal routing over the
# macro bodies.
export PDN_TCL = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/pdn.tcl
export POST_PDN_TCL = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/macro_routing_blockages.tcl

# CTS
export CTS_CLUSTER_SIZE     = 10
export CTS_CLUSTER_DIAMETER = 50

# AES synthesis settings from the sky130hs flat reference flow
export REMOVE_ABC_BUFFERS    = 1
export SWAP_ARITH_OPERATORS  = 1
export TNS_END_PERCENT       = 100

# Routing policy: allow signal detours through met4-met5 and clock detours
# through met4, while the FastRoute adjustments prefer the lower layers.
override export MIN_ROUTING_LAYER     = met1
override export MIN_CLK_ROUTING_LAYER = met2
override export MAX_ROUTING_LAYER     = met5
export FASTROUTE_TCL = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/fastroute.tcl
export PRE_GLOBAL_ROUTE_TCL = $(FASTROUTE_TCL)
