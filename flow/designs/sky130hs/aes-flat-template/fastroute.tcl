# Keep met4 and met5 available for the PDN. Reduce met1 capacity more heavily
# because standard-cell pins, follow-pin rails, and met1-to-met4 PDN via stacks
# make access harder there. Retain a smaller margin on met2 and met3 for
# detailed-routing detours.
set_global_routing_layer_adjustment met1 0.30
set_global_routing_layer_adjustment met2-met3 0.15

set_routing_layers \
  -signal $::env(MIN_ROUTING_LAYER)-$::env(MAX_ROUTING_LAYER)

set_routing_layers \
  -clock $::env(MIN_CLK_ROUTING_LAYER)-$::env(MAX_ROUTING_LAYER)
