# SC NTT Hierarchical Template - Sky130HS

This is a separate hierarchical physical implementation flow for the
`OptimizedSCRadix2NTT` RTL in `flow/designs/src/sc_ntt`. It keeps the existing
`sky130hs/sc_ntt` flat flow intact.

## Hierarchy

The top-level NTT pipeline instantiates 16 direct children. This template
initially hardens the 13 substantial children and places the resulting
abstracts as macros in `OptimizedSCRadix2NTT`:

- `SCScheduledTapCommutator` and `SCScheduledTapCommutator_1` through
  `SCScheduledTapCommutator_4`
- `SCCTButterflyPE` and `SCCTButterflyPE_1` through `SCCTButterflyPE_7`

The tail commutators `SCScheduledTapCommutator_5` through
`SCScheduledTapCommutator_7` stay as standard-cell logic in the parent. They
are intentionally below the initial hardening threshold because separate
abstracts, power rings, and routing channels would dominate their useful area.

The top-level configuration enables ORFS hierarchy with:

```make
export SYNTH_HIERARCHICAL = 1
export BLOCKS = <the 13 selected child module names>
```

`BLOCKS` is the user-facing module selector. Each entry must be the name of an
RTL module instantiated below the top module. ORFS invokes the root `block.mk`
wrapper once for each listed module and injects:

```make
DESIGN_NAME     = <module>
DESIGN_NICKNAME = sc_ntt-hier-template_<module>
```

The wrapper loads `hardened_macro/block.mk`, so the initial exploration flow is
shared across all 13 macros. Add `<module>/config.mk` only when a macro needs
module-specific floorplan, timing, or routing tuning.

## Routing Policy

The shared child flow caps ordinary signal routing at `met3` and exports
`met4` power stripes as macro pins. The parent creates a `met4` ring around
each hardened macro and connects those pins to the top-level `met5` mesh.
After PDN generation, `macro_routing_blockages.tcl` adds `met4` and `met5`
routing obstructions over macro bodies so parent signal routing stays away
from macro internals.

| Net type | Parent layers | Hardened macro layers |
|---|---|---|
| Signals | `met1-met5` | `met1-met3` |
| Clocks | `met2-met4` | `met2-met3` |
| PDN | `met1`, `met4-met5` | `met1`, exported `met4` |

## Macro Placement Strategy

The datapath is a linear alternating pipeline:

```text
inputPerm -> stages_0 -> commutators_0 -> stages_1 -> ... ->
commutators_4 -> stages_5 -> [small parent logic] -> stages_6 ->
[small parent logic] -> stages_7
```

Start with automatic RTLMP placement. After `build_macros`, inspect the LEF
dimensions and the first top-level floorplan. If the macros are scattered or
the routing channels pinch, add `macro_placement.tcl` and enable the commented
`MACRO_PLACEMENT_TCL` line in `config.mk`.

Use a two-row serpentine arrangement that preserves pipeline adjacency:

```text
Row 1, left to right:
  inputPerm, stages_0, commutators_0, stages_1, commutators_1, stages_2,
  commutators_2

Row 2, right to left:
  stages_3, commutators_3, stages_4, commutators_4, stages_5, stages_6,
  stages_7
```

Place only enough anchors to preserve this order. ORFS sources
`MACRO_PLACEMENT_TCL` before `rtl_macro_placer`, so macros omitted from the
script remain available for automatic placement. Keep at least the configured
`40 40` micron channel halo between neighboring abstracts because the parent
adds `met4` rings around them.

Example syntax after coordinates have been measured:

```tcl
place_macro -macro_name {inputPerm} -location {<x> <y>} -orientation R0
place_macro -macro_name {stages_0}  -location {<x> <y>} -orientation R0
```

## Run

From `flow/`, build the macro abstracts and run the top-level flow:

```sh
make DESIGN_CONFIG=./designs/sky130hs/sc_ntt-hier-template/config.mk build_macros
make DESIGN_CONFIG=./designs/sky130hs/sc_ntt-hier-template/config.mk
```

The top-level command also discovers `BLOCKS` and builds missing macro
abstracts automatically:

```sh
make DESIGN_CONFIG=./designs/sky130hs/sc_ntt-hier-template/config.mk
```

To run one selected module directly with the shared block configuration:

```sh
make DESIGN_CONFIG=./designs/sky130hs/sc_ntt-hier-template/block.mk \
  DESIGN_NAME=SCCTButterflyPE \
  DESIGN_NICKNAME=sc_ntt-hier-template_SCCTButterflyPE
```

## Rebuild After Block Policy Changes

`build_macros` reuses existing block artifacts. After changing shared block
PDN, routing, or floorplan settings, clean each affected macro before
rebuilding it. For example:

```sh
make DESIGN_CONFIG=./designs/sky130hs/sc_ntt-hier-template/block.mk \
  DESIGN_NAME=SCCTButterflyPE \
  DESIGN_NICKNAME=sc_ntt-hier-template_SCCTButterflyPE \
  clean_all
```
