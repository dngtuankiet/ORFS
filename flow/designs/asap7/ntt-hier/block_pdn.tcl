####################################
# global connections
####################################
add_global_connection -net {VDD} -inst_pattern {.*} -pin_pattern {^VDD$} -power
add_global_connection -net {VSS} -inst_pattern {.*} -pin_pattern {^VSS$} -ground

####################################
# voltage domains
####################################
set_voltage_domain -name {CORE} -power {VDD} -ground {VSS}

####################################
# block grid — pins exposed on M5 for top-level M6 connection
####################################
define_pdn_grid -name {block} -voltage_domains {CORE} -pins {M5}
add_pdn_stripe -grid {block} -layer {M1} -width {0.018} -pitch {0.54} -offset {0} -followpins
add_pdn_stripe -grid {block} -layer {M2} -width {0.018} -pitch {0.54} -offset {0} -followpins
add_pdn_stripe -grid {block} -layer {M5} -width {0.12} -spacing {0.072} -pitch {2.16} -offset {0.300}
add_pdn_connect -grid {block} -layers {M1 M2}
add_pdn_connect -grid {block} -layers {M2 M5}
