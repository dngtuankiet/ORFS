current_design OptimizedSCRadix2NTT

# Higher-Fmax experiment for asap7/sc_ntt_fmax.
#
# ASAP7 liberty declares time_unit "1ps", so 1000 ps is a 1.0 GHz target.
# This is intentionally aggressive relative to the baseline 2000 ps config;
# use it as a push run and relax/tighten by binary search from the resulting WNS.
set clk_name clock
set clk_port_name clock
set clk_period 1000
set clk_io_pct 0.10

set clk_port [get_ports $clk_port_name]

create_clock -name $clk_name -period $clk_period $clk_port

set non_clock_inputs [all_inputs -no_clocks]

set_input_delay [expr $clk_period * $clk_io_pct] -clock $clk_name $non_clock_inputs
set_output_delay [expr $clk_period * $clk_io_pct] -clock $clk_name [all_outputs]
