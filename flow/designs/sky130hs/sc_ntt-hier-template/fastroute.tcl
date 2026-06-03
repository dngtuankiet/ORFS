# Parent-level routing policy:
# - Signals may use met1-met5, with met1-met3 preferred.
# - Clocks may use met2-met4, with met2-met3 preferred.
# - met4-met5 retain extra capacity for the PDN and macro connections.
#
# Adjustments reduce the routing capacity visible to the global router. They
# guide layer selection without making the upper signal layers unavailable.
set_global_routing_layer_adjustment met1      0.30
set_global_routing_layer_adjustment met2-met3 0.15
set_global_routing_layer_adjustment met4      0.50
set_global_routing_layer_adjustment met5      0.60

set_routing_layers -signal met1-met5
set_routing_layers -clock  met2-met4

