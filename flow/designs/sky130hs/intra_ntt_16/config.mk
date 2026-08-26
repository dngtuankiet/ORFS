# ==============================================================================
# Design inputs
# ==============================================================================
export PLATFORM        = sky130hs
export DESIGN_NICKNAME = intra_ntt_16
export DESIGN_NAME     = IntraRadix2NTT

export VERILOG_FILES = $(DESIGN_HOME)/src/intra_ntt_16/IntraRadix2NTT.v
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
export CORE_UTILIZATION = 20
export CORE_ASPECT_RATIO = 1
export CORE_MARGIN       = 10

export IO_CONSTRAINTS = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/io.tcl
export IO_EDGE_MARGIN ?= 5
export IO_SLOT_WINDOW_RATIO ?= 0.28
export PLACE_PINS_ARGS = -min_distance 4 -min_distance_in_tracks

# ==============================================================================
# Global and detailed placement
# ==============================================================================
export PLACE_DENSITY = 0.30
export GPL_TIMING_DRIVEN      = 1
export GPL_ROUTABILITY_DRIVEN = 1
export CELL_PAD_IN_SITES_GLOBAL_PLACEMENT = 1

# ==============================================================================
# Clock tree synthesis
# ==============================================================================
export CTS_CLUSTER_SIZE     = 16
export CTS_CLUSTER_DIAMETER = 50
export CTS_BUF_DISTANCE     = 400

# ==============================================================================
# Timing repair and routing
# ==============================================================================
export SETUP_SLACK_MARGIN = 0.0
export TNS_END_PERCENT    = 100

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
