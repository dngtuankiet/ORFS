# ==============================================================================
# Design inputs
# ==============================================================================
export PLATFORM        = asap7
export DESIGN_NICKNAME = sc_ntt_fmax
export DESIGN_NAME     = OptimizedSCRadix2NTT

export VERILOG_FILES = $(sort $(wildcard $(DESIGN_HOME)/src/sc_ntt/*.v))
export SDC_FILE      = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/constraint.sdc

# ==============================================================================
# Synthesis
# ==============================================================================
# Flat netlist with wrapped-operator synthesis and the GIA speed ABC script,
# same strategy used by the sky130hs sc_ntt_fmax flow this design is ported
# from. Clear ADDER_MAP_FILE: the platform default conflicts with wrapped
# full-adder extraction for this RTL, matching the precedent set by the
# existing asap7/ntt-hier design for the same RTL family.
export SYNTH_HIERARCHICAL = 0
export SWAP_ARITH_OPERATORS =
export SYNTH_WRAPPED_OPERATORS = 1
export ADDER_MAP_FILE :=

# Default depth used by the companion hierarchical resource report.
export HIERARCHY_REPORT_DEPTH ?= 2

# ==============================================================================
# Floorplan and I/O placement
# ==============================================================================
# Lower utilization gives the router more wiring space and eases timing repair.
export CORE_UTILIZATION = 20
export CORE_ASPECT_RATIO = 1
export CORE_MARGIN       = 5

# Distribute signal pins evenly over left, right, top, and bottom edges.
export IO_CONSTRAINTS = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/io.tcl
export IO_EDGE_MARGIN ?= 5
export IO_SLOT_WINDOW_RATIO ?= 0.28
export PLACE_PINS_ARGS = -min_distance 4 -min_distance_in_tracks

# ==============================================================================
# Global and detailed placement
# ==============================================================================
# Lower density (vs. the platform default of 0.60) reduces local congestion
# and leaves room for timing-repair buffers.
export PLACE_DENSITY = 0.30

# Timing-driven and routability-driven placement push the placer to spread
# timing-critical cells and avoid congested regions.
export GPL_TIMING_DRIVEN      = 1
export GPL_ROUTABILITY_DRIVEN = 1

# One site of padding around each cell during global placement provides space
# for buffer and resizing insertions during post-placement timing repair.
export CELL_PAD_IN_SITES_GLOBAL_PLACEMENT = 1

# ==============================================================================
# Clock tree synthesis
# ==============================================================================
# Sink-clustering count only; leave the distance/diameter knobs at TritonCTS's
# own defaults since the die size for this design on asap7 is not yet known
# and those settings are micron-scale, unlike the count-based cluster size.
export CTS_CLUSTER_SIZE = 16

# ==============================================================================
# Timing repair and routing
# ==============================================================================
# Repair all failing endpoints to exactly meet the clock constraint. A zero
# margin lets the placer and router finish work that a positive margin would
# leave undone.
export SETUP_SLACK_MARGIN = 0.0
export TNS_END_PERCENT    = 100

# The platform default PDN grid (grid_strategy-M1-M2-M5-M6.tcl) uses M1/M2
# follow-pin rails plus M5/M6 stripes, and leaves M7-M9 untouched. Open
# routing one layer past the platform default (M7 -> M8) for extra timing
# headroom while leaving M9 free. fastroute.tcl assigns explicit capacity
# adjustments to account for the M5/M6 PDN stripes.
override export MIN_ROUTING_LAYER     = M2
override export MIN_CLK_ROUTING_LAYER = M4
override export MAX_ROUTING_LAYER     = M8
export FASTROUTE_TCL        = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/fastroute.tcl
export PRE_GLOBAL_ROUTE_TCL = $(FASTROUTE_TCL)

# ==============================================================================
# Template helper target
# ==============================================================================
.PHONY: hierarchy-report
hierarchy-report:
	$(PYTHON_EXE) $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/report_hierarchy.py \
		--yosys $(YOSYS_EXE) \
		--top $(DESIGN_NAME) \
		--depth $(HIERARCHY_REPORT_DEPTH) \
		--output $(REPORTS_DIR)/hierarchy_resources.rpt \
		$(VERILOG_FILES)
