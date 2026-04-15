export PLATFORM        = sky130hd
export DESIGN_NAME     = DoubleLbuffer
export DESIGN_NICKNAME = ntt-hier_DoubleLbuffer

export VERILOG_FILES = $(sort $(wildcard $(DESIGN_HOME)/src/ntt/*.v))
export SDC_FILE      = $(DESIGN_HOME)/$(PLATFORM)/ntt-hier/DoubleLbuffer/constraint.sdc

# Disable adder mapping
export ADDER_MAP_FILE :=

# Floorplan — DoubleLbuffer is register-heavy (line buffers); higher utilization is safe
export CORE_UTILIZATION  = 40
export CORE_ASPECT_RATIO = 1
export CORE_MARGIN       = 2

# Placement
export PLACE_DENSITY = 0.55

# PDN — expose met4 pins for top-level met5 power connection
export PDN_TCL = $(DESIGN_HOME)/$(PLATFORM)/ntt-hier/block_pdn.tcl

# Routing — cap at met4; met5 is reserved for top-level signal/power routing
export MAX_ROUTING_LAYER = met4
