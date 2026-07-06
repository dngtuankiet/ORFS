# Fmax routing policy: signals on M2-M8, clocks on M4-M8.
#
# The platform default PDN grid (grid_strategy-M1-M2-M5-M6.tcl) places
# follow-pin rails on M1-M2 and stripes on M5-M6, leaving M7-M9 untouched.
#
# M2-M3: light adjustment for pin access and detail-routing detour margin.
# M4: clock layer, light adjustment.
# M5-M6: heavier adjustment — shared with PDN stripes.
# M7-M8: light adjustment — unused by the default PDN, opened here for extra
#   timing-critical detour capacity.
set_global_routing_layer_adjustment M2-M3 0.15
set_global_routing_layer_adjustment M4    0.15
set_global_routing_layer_adjustment M5-M6 0.40
set_global_routing_layer_adjustment M7-M8 0.20

set_routing_layers -signal M2-M8
set_routing_layers -clock  M4-M8
