foreach prefix {"" flow/} {
  set f ${prefix}designs/src/mock-array/util.tcl
  if { [file exists $f] } {
    source $f
    break
  }
}

# Assign signal pins round-robin so each edge receives a balanced pin count.
# Give each pin its own interval so pins are spread evenly over the full edge
# instead of being packed together as one group.
set sides {left right top bottom}
foreach side $sides {
  set side_pins($side) {}
}

set input_pins [match_pins .* input 0]
set output_pins [match_pins .* output 0]
set all_pins [concat $input_pins $output_pins]

set index 0
foreach pin $all_pins {
  set side [lindex $sides [expr {$index % [llength $sides]}]]
  lappend side_pins($side) $pin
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

    puts "Assigned $pin_count signal pins evenly across the $side edge with pitch [format %.3f $pitch] um."
  }
}
