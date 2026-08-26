# Fmax routing policy: signals on met1-met5, clocks on met2-met4.
#
# met1: heavy adjustment for pin access congestion and PDN follow-pin rails.
# met2-met3: light adjustment for detail-routing detour margin.
# met4: moderate adjustment — PDN stripes (vertical) share this layer.
# met5: higher adjustment — PDN stripes (horizontal) are denser here.
#
# Keeping met4-met5 available to signals gives the router low-resistance
# detour paths for timing-critical nets without adding cell congestion.
set_global_routing_layer_adjustment met1      0.30
set_global_routing_layer_adjustment met2-met3 0.15
set_global_routing_layer_adjustment met4      0.35
set_global_routing_layer_adjustment met5      0.45

set_routing_layers -signal met1-met5
set_routing_layers -clock  met2-met4
