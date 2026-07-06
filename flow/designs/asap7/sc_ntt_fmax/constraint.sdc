current_design OptimizedSCRadix2NTT

# asap7 liberty declares time_unit "1ps" (vs. "1ns" for sky130hs), so this
# value is in picoseconds. 2000 ps = 500 MHz is a conservative first-pass
# target for this design/library pairing, which has no prior asap7 run
# history. Tighten via binary search once a clean run establishes a baseline
# WNS, following the same process used to tune the sky130hs sc_ntt_fmax flow.
set clk_name clock
set clk_port_name clock
set clk_period 2000
set clk_io_pct 0.15

set clk_port [get_ports $clk_port_name]

create_clock -name $clk_name -period $clk_period $clk_port

set non_clock_inputs [all_inputs -no_clocks]

set_input_delay [expr $clk_period * $clk_io_pct] -clock $clk_name $non_clock_inputs
set_output_delay [expr $clk_period * $clk_io_pct] -clock $clk_name [all_outputs]
