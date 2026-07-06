# Global / Input
export DESIGN_NICKNAME = sc_ntt-hier-template
export DESIGN_NAME     = OptimizedSCRadix2NTT
export PLATFORM        = sky130hs

export VERILOG_FILES = $(sort $(wildcard $(DESIGN_HOME)/src/sc_ntt/*.v))
export SDC_FILE      = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/constraint.sdc

# Synthesis
export SYNTH_HIERARCHICAL = 1
export SWAP_ARITH_OPERATORS = 

# Hardened sub-blocks (floorplanned as macros at top level).
#
# Keep the small tail commutators (_5 through _7) as standard-cell logic in
# the parent. Their abstract, ring, and channel overhead would dominate their
# useful area. By default, each selected module uses the shared block.mk
# configuration. Add <module>/config.mk only when a block needs
# module-specific tuning.
export BLOCKS = \
  SCScheduledTapCommutator \
  SCCTButterflyPE \
  SCCTButterflyPE_1 \
  SCCTButterflyPE_2 \
  SCCTButterflyPE_3 \
  SCCTButterflyPE_4 \
  SCCTButterflyPE_5 \
  SCCTButterflyPE_6 \
  SCCTButterflyPE_7 \
  SCScheduledTapCommutator_1 \
  SCScheduledTapCommutator_2 \
  SCScheduledTapCommutator_3 \
  SCScheduledTapCommutator_4

# Force parent synthesis to use the hardened macro abstracts for these modules.
# This keeps child-internal helper RTL such as ModMul out of top-level ABC.
export SYNTH_BLACKBOXES = $(BLOCKS)

# Floorplan
export CORE_UTILIZATION  = 20
export CORE_ASPECT_RATIO = 1
export CORE_MARGIN       = 10

# Leave routing channels for 13 macro abstracts and their parent-owned met4
# rings. This matches the sky130hs platform default but is explicit because it
# is a key design constraint for this macro-heavy parent.
export MACRO_PLACE_HALO = 40 40

# Anchor the serial pipeline macros in a folded row order so neighboring stages
# stay physically close. The smaller tail commutators remain standard-cell
# logic in the parent.
export MACRO_PLACEMENT_TCL = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/macro_placement.tcl

# Distribute signal pins evenly across all four edges.
export IO_CONSTRAINTS = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/io.tcl
export IO_EDGE_MARGIN ?= 5
export IO_SLOT_WINDOW_RATIO ?= 0.28
export PLACE_PINS_ARGS = -min_distance 4 -min_distance_in_tracks

# Placement
export PLACE_DENSITY = 0.35

# PDN: create parent-owned rings around hardened macros, hook the rings to each
# macro's met4 power pins, then block later met4/met5 signal routing over the
# macro bodies.
export PDN_TCL = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/pdn.tcl
export POST_PDN_TCL = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/macro_routing_blockages.tcl

# CTS
export CTS_CLUSTER_SIZE     = 30
export CTS_CLUSTER_DIAMETER = 100
export CTS_BUF_DISTANCE     = 600

# SC NTT timing-repair settings from the sky130hs flat reference flow.
export SETUP_SLACK_MARGIN = 0.2
export TNS_END_PERCENT    = 5

# Routing policy: allow signal detours through met4-met5 and clock detours
# through met4, while the FastRoute adjustments prefer the lower layers.
override export MIN_ROUTING_LAYER     = met1
override export MIN_CLK_ROUTING_LAYER = met2
override export MAX_ROUTING_LAYER     = met5
export FASTROUTE_TCL = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/fastroute.tcl
export PRE_GLOBAL_ROUTE_TCL = $(FASTROUTE_TCL)
