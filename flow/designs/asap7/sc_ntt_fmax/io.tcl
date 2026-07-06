# ==============================================================================
# Pin-to-side assignment
# ==============================================================================
# Explicitly pin specific ports (or glob patterns) to one side of the chip.
# Patterns are matched against the port name with [string match], in listed
# order; the first match wins. Ports that match nothing fall back to
# round-robin placement across all four sides, same as before.
#
# Sides use compass directions: N(orth)=top, S(outh)=bottom, E(ast)=right,
# W(est)=left, matching the die's max-Y/min-Y/max-X/min-X edges. Bus bits
# (e.g. io_in_data[3]) can be matched with a trailing "*"; to match a literal
# "[" or "]" in a pattern, escape it as "\[" / "\]" (Tcl glob syntax).
set pin_side_assignments {
  {clock        N}
  {reset        N}
  {io_in_valid  W}
  {io_in_data*  W}
  {io_out_valid E}
  {io_out_data* E}
}

array set compass_to_side {N top S bottom E right W left}

set sides {left right top bottom}
foreach side $sides {
  set side_pins($side) {}
}

# Assign explicitly mapped ports first.
set assigned {}
foreach port [get_ports *] {
  set pin_name [get_name $port]
  foreach mapping $pin_side_assignments {
    lassign $mapping pattern compass
    if {[string match $pattern $pin_name]} {
      lappend side_pins($compass_to_side($compass)) $pin_name
      lappend assigned $pin_name
      break
    }
  }
}

# Round-robin the remaining, unmatched ports across all four sides.
set index 0
foreach port [get_ports *] {
  set pin_name [get_name $port]
  if {[lsearch -exact $assigned $pin_name] != -1} {
    continue
  }
  set side [lindex $sides [expr {$index % [llength $sides]}]]
  lappend side_pins($side) $pin_name
  incr index
}

set die_area [[ord::get_db_block] getDieArea]
set x_min [ord::dbu_to_microns [$die_area xMin]]
set y_min [ord::dbu_to_microns [$die_area yMin]]
set x_max [ord::dbu_to_microns [$die_area xMax]]
set y_max [ord::dbu_to_microns [$die_area yMax]]
set edge_margin $::env(IO_EDGE_MARGIN)
set slot_window_ratio $::env(IO_SLOT_WINDOW_RATIO)

foreach side $sides {
  set pin_count [llength $side_pins($side)]
  if {$pin_count > 0} {
    if {$side == "left" || $side == "right"} {
      set edge_min $y_min
      set edge_max $y_max
    } else {
      set edge_min $x_min
      set edge_max $x_max
    }

    set usable_min [expr {$edge_min + $edge_margin}]
    set usable_max [expr {$edge_max - $edge_margin}]
    set pitch [expr {($usable_max - $usable_min) / double($pin_count)}]
    set half_window [expr {$pitch * $slot_window_ratio}]

    set index 0
    foreach pin $side_pins($side) {
      set center [expr {$usable_min + ($index + 0.5) * $pitch}]
      set begin [format %.3f [expr {$center - $half_window}]]
      set end [format %.3f [expr {$center + $half_window}]]
      set_io_pin_constraint \
        -region ${side}:${begin}-${end} \
        -pin_names $pin
      incr index
    }

    puts "Assigned $pin_count pins evenly across the $side edge with pitch [format %.3f $pitch] um."
  }
}
