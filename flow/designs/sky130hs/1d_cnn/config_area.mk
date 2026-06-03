export DESIGN_NICKNAME = 1d_cnn_area
SDC_FILE = $(DESIGN_HOME)/sky130hs/1d_cnn/constraint_area.sdc
include designs/sky130hs/1d_cnn/config_common.mk

# Area-oriented run: smaller floorplan, denser placement, relaxed timing.
export DIE_AREA  = 0 0 14000 10000
export CORE_AREA = 100 100 13900 9900
export PLACE_DENSITY = 0.35
export PLACE_DENSITY_LB_ADDON = 0.05
export MACRO_PLACE_HALO = 20 20

export ABC_AREA = 1
export SETUP_SLACK_MARGIN = 0.5
export HOLD_SLACK_MARGIN = 0.3
