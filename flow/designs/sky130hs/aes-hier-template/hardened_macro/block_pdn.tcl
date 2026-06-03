####################################
# global connections
####################################
add_global_connection -net {VDD} -inst_pattern {.*} -pin_pattern {^VDD$} -power
add_global_connection -net {VDD} -inst_pattern {.*} -pin_pattern {VPWR}
add_global_connection -net {VDD} -inst_pattern {.*} -pin_pattern {VPB}
add_global_connection -net {VSS} -inst_pattern {.*} -pin_pattern {^VSS$} -ground
add_global_connection -net {VSS} -inst_pattern {.*} -pin_pattern {VGND}
add_global_connection -net {VSS} -inst_pattern {.*} -pin_pattern {VNB}
global_connect
####################################
# voltage domains
####################################
set_voltage_domain -name {CORE} -power {VDD} -ground {VSS}
####################################
# block grid - export met4 power stripes for the parent-level power interface
####################################
define_pdn_grid -name {block} -voltage_domains {CORE} -pins {met4}
add_pdn_stripe -grid {block} -layer {met1} -width {0.48}  -pitch {6.66}   -offset {0}      -followpins
add_pdn_stripe -grid {block} -layer {met4} -width {1.600} -pitch {27.140} -offset {13.570} \
  -extend_to_boundary
add_pdn_connect -grid {block} -layers {met1 met4}
