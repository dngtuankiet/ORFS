# ==============================================================================
# Design inputs
# ==============================================================================
export PLATFORM        = sky130hs
export DESIGN_NICKNAME = sc_ntt
export DESIGN_NAME     = OptimizedSCRadix2NTT

export VERILOG_FILES = $(sort $(wildcard $(DESIGN_HOME)/src/sc_ntt/*.v))
export SDC_FILE      = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/constraint.sdc

# ==============================================================================
# Synthesis
# ==============================================================================
# Keep the implementation netlist flat. Use report_hierarchy.py for a separate
# hierarchical resource estimate without changing the physical design flow.
export SYNTH_HIERARCHICAL = 0
export SWAP_ARITH_OPERATORS = 
export SYNTH_WRAPPED_OPERATORS = 1

# Default depth used by the companion hierarchical resource report.
export HIERARCHY_REPORT_DEPTH ?= 2

# ==============================================================================
# Floorplan and I/O placement
# ==============================================================================
export CORE_UTILIZATION = 25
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
export PLACE_DENSITY = 0.35

# ==============================================================================
# Clock tree synthesis
# ==============================================================================
export CTS_CLUSTER_SIZE     = 16
export CTS_CLUSTER_DIAMETER = 50
export CTS_BUF_DISTANCE     = 300

# ==============================================================================
# Timing repair and routing
# ==============================================================================
# Keep the synthesis buffer tree and let ORFS repair high-fanout control nets
# during floorplan. Limit timing-repair effort so this large block converges
# without spending excessive time on low-priority endpoints.
export SETUP_SLACK_MARGIN = 0.5
export TNS_END_PERCENT    = 100

# Reserve met4 and met5 for the power grid. The PDN still uses met1 follow-pin
# rails and met1-to-met4 vias, so retain routing margin on the signal layers.
# The platform config is loaded after this file and provides met1-met5 defaults.
# Mark these design-specific limits as overrides so the reserved PDN layers stay
# unavailable to signal and clock routing.
override export MIN_ROUTING_LAYER     = met1
override export MIN_CLK_ROUTING_LAYER = met2
override export MAX_ROUTING_LAYER     = met3
export FASTROUTE_TCL = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/fastroute.tcl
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
