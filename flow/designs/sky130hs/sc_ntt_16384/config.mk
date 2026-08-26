# ==============================================================================
# Design inputs
# ==============================================================================
export PLATFORM        = sky130hs
export DESIGN_NICKNAME = sc_ntt_16384
export DESIGN_NAME     = OptimizedSCRadix2NTT

export VERILOG_FILES = $(firstword \
	$(wildcard $(DESIGN_HOME)/src/sc_ntt_16384/OptimizedSCRadix2NTT.sv) \
	$(wildcard $(DESIGN_HOME)/src/sc_ntt_16384/OptimizedSCRadix2NTT.v))
export SDC_FILE      = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/constraint.sdc

# ==============================================================================
# Synthesis
# ==============================================================================
# Preserve RTL hierarchy so post-synthesis reports can attribute hardware cost
# to individual modules.
export SYNTH_HIERARCHICAL = 1
export SYNTH_MINIMUM_KEEP_SIZE = 0
export SYNTH_MEMORY_MAX_BITS = 1073741824
export SWAP_ARITH_OPERATORS =
export SYNTH_WRAPPED_OPERATORS = 1

# Default depth used by the companion hierarchical resource report.
export HIERARCHY_REPORT_DEPTH ?= 2

# ==============================================================================
# Floorplan and I/O placement
# ==============================================================================
# Lower utilization gives the router more wiring space and eases timing repair.
export CORE_UTILIZATION = 20
export CORE_ASPECT_RATIO = 1
export CORE_MARGIN       = 10

# Distribute signal pins evenly over left, right, top, and bottom edges.
export IO_CONSTRAINTS = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/io.tcl
export IO_EDGE_MARGIN ?= 5
export IO_SLOT_WINDOW_RATIO ?= 0.28
export PLACE_PINS_ARGS = -min_distance 4 -min_distance_in_tracks

# ==============================================================================
# Global and detailed placement
# ==============================================================================
# Lower density reduces local congestion and leaves room for timing-repair buffers.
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
# Small clusters keep skew low; a larger buffer distance suits the bigger die
# that results from the lower utilization target.
export CTS_CLUSTER_SIZE     = 16
export CTS_CLUSTER_DIAMETER = 50
export CTS_BUF_DISTANCE     = 400

# ==============================================================================
# Timing repair and routing
# ==============================================================================
# Repair all failing endpoints to exactly meet the clock constraint.
# A zero margin lets the placer and router finish work that a positive margin
# would leave undone, squeezing out the last nanoseconds of slack.
export SETUP_SLACK_MARGIN = 0.0
export TNS_END_PERCENT    = 100

# Open met1-met5 for signal routing and met2-met4 for clocks. The fastroute.tcl
# script assigns explicit capacity adjustments to account for PDN stripe
# congestion on met4-met5. Using more layers gives the router detour options on
# long timing-critical paths without increasing cell congestion.
override export MIN_ROUTING_LAYER     = met1
override export MIN_CLK_ROUTING_LAYER = met2
override export MAX_ROUTING_LAYER     = met5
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
