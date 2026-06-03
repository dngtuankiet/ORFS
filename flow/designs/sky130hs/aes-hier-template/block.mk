# ORFS requires this sibling file next to config.mk. Keep it as a stable entry
# point while the reusable hardened-macro implementation lives in one folder.
export PLATFORM = sky130hs
include $(dir $(lastword $(MAKEFILE_LIST)))hardened_macro/block.mk
