set die_area [[ord::get_db_block] getDieArea]
set x_min [ord::dbu_to_microns [$die_area xMin]]
set y_min [ord::dbu_to_microns [$die_area yMin]]
set x_max [ord::dbu_to_microns [$die_area xMax]]
set y_max [ord::dbu_to_microns [$die_area yMax]]
set edge_margin $::env(IO_EDGE_MARGIN)
set slot_window_ratio $::env(IO_SLOT_WINDOW_RATIO)

proc matching_ports {patterns} {
  set pins {}
  foreach pattern $patterns {
    foreach port [get_ports $pattern] {
      set pin [get_name $port]
      if {[lsearch -exact $pins $pin] < 0} {
        lappend pins $pin
      }
    }
  }
  return [lsort -dictionary $pins]
}

set sides {left right top bottom}

# Keep the wide streaming input and output busses on opposite sides so the
# pipeline can place naturally from stage 0 toward stage 7.
set side_pins(left) [matching_ports {
  io_in_valid
  io_in_start
  io_in_data_0*
  io_in_data_1*
}]
set side_pins(right) [matching_ports {
  io_out_valid
  io_out_start
  io_out_data_0*
  io_out_data_1*
  io_busy
}]
set side_pins(top) [matching_ports {
  clock
  reset
}]
set side_pins(bottom) {}

foreach side $sides {
  foreach pin $side_pins($side) {
    set assigned_pins($pin) 1
  }
}

# Put any generated or renamed port that was not covered above on the bottom
# edge so no top-level pin is left unconstrained.
foreach port [get_ports *] {
  set pin [get_name $port]
  if {![info exists assigned_pins($pin)]} {
    lappend side_pins(bottom) $pin
  }
}
set side_pins(bottom) [lsort -dictionary $side_pins(bottom)]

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
