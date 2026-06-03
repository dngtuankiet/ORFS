export DESIGN_NICKNAME = 1d_cnn
include designs/sky130hs/1d_cnn/config_common.mk

# Sky130HS hybrid memory build: only 64-bit logical memories use SRAM macros.
# The 64-bit instruction memory tiles four 64x256 1RW1R macros; 16-bit
# weight, bias, ping, and pong banks synthesize as logic to limit macro count.
export DIE_AREA  = 0 0 16000 12000
export CORE_AREA = 100 100 15900 11900
export PLACE_DENSITY = 0.25
export MACRO_PLACE_HALO = 40 40

export ABC_AREA = 1
export GPL_TIMING_DRIVEN = 1
export GPL_ROUTABILITY_DRIVEN = 1
export TNS_END_PERCENT = 100
export SETUP_SLACK_MARGIN = 1.0
export HOLD_SLACK_MARGIN = 0.5
