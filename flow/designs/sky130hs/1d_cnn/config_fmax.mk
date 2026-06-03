export DESIGN_NICKNAME = 1d_cnn_fmax
SDC_FILE = $(DESIGN_HOME)/sky130hs/1d_cnn/constraint_fmax.sdc
include designs/sky130hs/1d_cnn/config_common.mk

# Fmax-oriented run: larger floorplan, low density, aggressive timing.
export DIE_AREA  = 0 0 20000 15000
export CORE_AREA = 100 100 19900 14900
export PLACE_DENSITY = 0.15
export PLACE_DENSITY_LB_ADDON = -0.08
export MACRO_PLACE_HALO = 60 60

export ABC_AREA = 0
export SETUP_SLACK_MARGIN = 3.0
export HOLD_SLACK_MARGIN = 0.8
export GPL_TIMING_DRIVEN = 1
export GPL_ROUTABILITY_DRIVEN = 1
export TNS_END_PERCENT = 100
export SETUP_REPAIR_SEQUENCE = unbuffer,sizeup,swap,buffer,clone,split,vt_swap
export CTS_CLUSTER_SIZE = 16
export CTS_CLUSTER_DIAMETER = 50
export CTS_BUF_DISTANCE = 300
