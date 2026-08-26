# ==============================================================================
# Design inputs
# ==============================================================================
export PLATFORM        = sky130hs
export DESIGN_NICKNAME = mdc_ntt_v2
export DESIGN_NAME     = MdcNttAsicTop

export VERILOG_FILES = $(sort $(wildcard $(DESIGN_HOME)/src/mdc_ntt_v2/*.v))
export SDC_FILE      = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/constraint.sdc

# ==============================================================================
# Synthesis
# ==============================================================================
# Use flat implementation for the default bring-up run. The MDC pipeline has
# repeated stage boundaries, but keeping the physical netlist flat gives timing
# repair and placement the most freedom for the first full-route candidate.
export SYNTH_HIERARCHICAL = 0
export SWAP_ARITH_OPERATORS =
export SYNTH_WRAPPED_OPERATORS = 1
export ABC_AREA = 0

# Yosys infers small ROM-like tables from the twiddle-selection case logic.
# The largest observed table is 128 x 62 bits, so keep the memory guard tight
# while allowing these tables to synthesize into standard-cell logic.
export SYNTH_MEMORY_MAX_BITS = 8192

# Default depth used by the companion hierarchical resource report.
export HIERARCHY_REPORT_DEPTH ?= 2

# ==============================================================================
# Floorplan and I/O placement
# ==============================================================================
# Moderate utilization keeps wire lengths shorter than the very sparse Fmax
# template while still leaving room for the commutator delay-line registers.
export CORE_UTILIZATION = 25
export CORE_ASPECT_RATIO = 1
export CORE_MARGIN       = 10

# Place streaming inputs on the left, streaming outputs on the right, and clock
# or reset pins on the top. This follows the MdcNttTop stage-to-stage dataflow.
export IO_CONSTRAINTS = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/io.tcl
export IO_EDGE_MARGIN ?= 5
export IO_SLOT_WINDOW_RATIO ?= 0.28
export PLACE_PINS_ARGS = -min_distance 4 -min_distance_in_tracks

# ==============================================================================
# Global and detailed placement
# ==============================================================================
# Keep some whitespace for repair buffers without over-expanding the die.
export PLACE_DENSITY = 0.35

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
# Small clusters keep skew low; the buffer distance is matched to the less
# sparse default floorplan.
export CTS_CLUSTER_SIZE     = 16
export CTS_CLUSTER_DIAMETER = 50
export CTS_BUF_DISTANCE     = 300

# ==============================================================================
# Timing repair and routing
# ==============================================================================
# Repair a meaningful slice of the failing endpoints during default runs. Full
# TNS repair is expensive and should be reserved for final Fmax sweeps.
export SETUP_SLACK_MARGIN = 0.2
export TNS_END_PERCENT    = 50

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
