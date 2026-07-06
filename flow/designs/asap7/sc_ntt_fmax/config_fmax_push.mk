# ==============================================================================
# Higher-Fmax push configuration
# ==============================================================================
# This config reuses the baseline asap7/sc_ntt_fmax flow and changes only the
# knobs that should help an aggressive timing run. Results are written under
# sc_ntt_fmax_push so the baseline run remains intact.

include $(dir $(lastword $(MAKEFILE_LIST)))config.mk

export DESIGN_NICKNAME = sc_ntt_fmax_push

# Keep shared support files in the baseline sc_ntt_fmax directory.
export SDC_FILE       = $(DESIGN_HOME)/$(PLATFORM)/sc_ntt_fmax/constraint_fmax_push.sdc
export IO_CONSTRAINTS = $(DESIGN_HOME)/$(PLATFORM)/sc_ntt_fmax/io.tcl

# More aggressive clock target and timing-repair room.
export CORE_UTILIZATION = 15
export PLACE_DENSITY   = 0.24

# Give timing repair more legal sites for buffering/resizing after placement.
export CELL_PAD_IN_SITES_GLOBAL_PLACEMENT = 2
export CELL_PAD_IN_SITES_DETAIL_PLACEMENT = 1

# Smaller clock sink clusters generally reduce local clock load at the cost of
# more CTS buffering, which is appropriate for this Fmax-focused experiment.
export CTS_CLUSTER_SIZE     = 8
export CTS_CLUSTER_DIAMETER = 30

# Repair all failing endpoints against the tighter SDC.
export SETUP_SLACK_MARGIN = 0.0
export HOLD_SLACK_MARGIN  = 0.0
export TNS_END_PERCENT    = 100

# Open M9 in addition to the baseline M2-M8 signal / M4-M8 clock routing range.
override export MIN_ROUTING_LAYER     = M2
override export MIN_CLK_ROUTING_LAYER = M4
override export MAX_ROUTING_LAYER     = M9
export FASTROUTE_TCL        = $(DESIGN_HOME)/$(PLATFORM)/sc_ntt_fmax/fastroute_fmax_push.tcl
export PRE_GLOBAL_ROUTE_TCL = $(FASTROUTE_TCL)
