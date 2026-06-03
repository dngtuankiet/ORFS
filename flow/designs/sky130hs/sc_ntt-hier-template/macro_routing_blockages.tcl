# Protect hardened macro interiors from later parent-level signal routing.
#
# This script runs after PDNGen so the parent-owned met4/met5 macro rings and
# their power hookups are created before the routing obstructions are added.
set block [ord::get_db_block]
set tech [ord::get_db_tech]

set blockage_layers {}
foreach layer_name {met4 met5} {
  set layer [$tech findLayer $layer_name]
  if {$layer == "NULL"} {
    utl::error FLW 1 "Unable to find routing layer $layer_name"
  }
  lappend blockage_layers $layer
}

set count 0
foreach inst [$block getInsts] {
  if {[[$inst getMaster] getType] != "BLOCK"} {
    continue
  }

  set bbox [$inst getBBox]
  foreach layer $blockage_layers {
    odb::dbObstruction_create $block $layer \
      [$bbox xMin] [$bbox yMin] [$bbox xMax] [$bbox yMax]
  }
  incr count
}

puts "Created met4/met5 routing blockages over $count hardened macros"
