# Hardened-block routing policy:
# - Signals use met1-met3.
# - Clocks use met2-met3.
# - met4 is used by the block PDN; met5 stays free for the parent-level ring.
set_global_routing_layer_adjustment met1      0.30
set_global_routing_layer_adjustment met2-met3 0.15

set_routing_layers -signal met1-met3
set_routing_layers -clock  met2-met3
