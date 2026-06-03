export DESIGN_NICKNAME = 1d_cnn_both
SDC_FILE = $(DESIGN_HOME)/sky130hs/1d_cnn/constraint.sdc
include designs/sky130hs/1d_cnn/config_common.mk

# Balanced area/timing run.
export DIE_AREA  = 0 0 16000 12000
export CORE_AREA = 100 100 15900 11900
export PLACE_DENSITY = 0.25
export PLACE_DENSITY_LB_ADDON = 0.0
export MACRO_PLACE_HALO = 40 40

export ABC_AREA = 1
export GPL_TIMING_DRIVEN = 1
export GPL_ROUTABILITY_DRIVEN = 1
export SETUP_SLACK_MARGIN = 1.0
export HOLD_SLACK_MARGIN = 0.5
