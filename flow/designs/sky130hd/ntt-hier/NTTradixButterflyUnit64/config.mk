export PLATFORM        = sky130hd
export DESIGN_NAME     = NTTradixButterflyUnit64
export DESIGN_NICKNAME = ntt-hier_NTTradixButterflyUnit64

export VERILOG_FILES = $(sort $(wildcard $(DESIGN_HOME)/src/ntt/*.v))
export SDC_FILE      = $(DESIGN_HOME)/$(PLATFORM)/ntt-hier/NTTradixButterflyUnit64/constraint.sdc

# Disable adder mapping — NTT arithmetic logic conflicts with adder mapping
export ADDER_MAP_FILE :=

# Floorplan
export CORE_UTILIZATION  = 35
export CORE_ASPECT_RATIO = 1
export CORE_MARGIN       = 2

# Placement
export PLACE_DENSITY = 0.50

# PDN — expose met4 pins for top-level met5 power connection
export PDN_TCL = $(DESIGN_HOME)/$(PLATFORM)/ntt-hier/block_pdn.tcl

# Routing — cap at met4; met5 is reserved for top-level signal/power routing
export MAX_ROUTING_LAYER = met4
