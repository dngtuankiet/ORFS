# Higher-Fmax routing policy: signals on M2-M9, clocks on M4-M9.
#
# The baseline flow opens M8 and leaves M9 free. This push config also opens
# M9 so timing-critical nets have one more upper layer for low-R detours.
set_global_routing_layer_adjustment M2-M3 0.15
set_global_routing_layer_adjustment M4    0.15
set_global_routing_layer_adjustment M5-M6 0.40
set_global_routing_layer_adjustment M7-M9 0.20

set_routing_layers -signal M2-M9
set_routing_layers -clock  M4-M9
