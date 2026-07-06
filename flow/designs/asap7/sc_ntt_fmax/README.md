# ASAP7 SC NTT Fmax flow

This is a flat, Fmax-tuned physical implementation flow for the
`OptimizedSCRadix2NTT` module on the `asap7` predictive 7 nm library. It
reuses the same generated RTL in `designs/src/sc_ntt` as the sky130hs
`sc_ntt` / `sc_ntt_fmax` flows, and ports the sky130hs Fmax tuning strategy
(lower density, timing/routability-driven placement, zero setup margin,
extra routing layers) to asap7's layer names and PDN layout.

## Why a separate flow

This design/library pairing has no prior asap7 run history, unlike the
sky130hs flows which were already bring-up tested before being tuned for
Fmax. `constraint.sdc` therefore starts at a deliberately conservative
2000 ps (500 MHz) clock period — asap7 liberty cells declare `time_unit
"1ps"`, not `"1ns"` like sky130hs. Once a clean run establishes a baseline
WNS, tighten `clk_period` via binary search the same way the sky130hs
`sc_ntt_fmax` clock was tuned down from 8.0 ns to 5.0 ns.

## Settings ported from sky130hs sc_ntt_fmax

- `SYNTH_WRAPPED_OPERATORS = 1` — wrapped-operator synthesis with the GIA
  speed ABC script. `ADDER_MAP_FILE` is cleared because the platform default
  conflicts with wrapped full-adder extraction for this RTL, matching the
  precedent set by the existing `asap7/ntt-hier` design for the same RTL
  family.
- `CORE_UTILIZATION = 20`, `PLACE_DENSITY = 0.30` — both lower than asap7
  platform defaults (utilization is otherwise unconstrained; density
  defaults to 0.60) to leave routing and buffering headroom.
- `GPL_TIMING_DRIVEN = 1`, `GPL_ROUTABILITY_DRIVEN = 1`,
  `CELL_PAD_IN_SITES_GLOBAL_PLACEMENT = 1` — timing/routability-aware global
  placement with padding for post-placement buffer insertion.
- `SETUP_SLACK_MARGIN = 0.0`, `TNS_END_PERCENT = 100` — repair every failing
  endpoint to exactly meet the clock constraint, rather than stopping at a
  positive-slack guard band.

## Routing policy

The platform default PDN grid
(`platforms/asap7/openRoad/pdn/grid_strategy-M1-M2-M5-M6.tcl`) places
follow-pin rails on M1-M2 and stripes on M5-M6, leaving M7-M9 untouched. The
platform default routing range is `M2-M7` for signals and `M4-M7` for
clocks. This flow opens one extra layer past that default:

- Signal routing: `M2-M8`
- Clock routing: `M4-M8`
- PDN: `M1-M2` follow-pin rails + `M5-M6` stripes (platform default; M9 left
  free)

`fastroute.tcl` applies lighter capacity adjustments on `M2-M4` and `M7-M8`
(unused by the default PDN) and a heavier adjustment on `M5-M6` to account
for PDN stripe congestion.

`io.tcl` and `report_hierarchy.py` are unchanged copies of the sky130hs
`sc_ntt_fmax` versions — both are platform-agnostic OpenROAD Tcl / generic
Yosys synthesis and need no porting.

## Run the flow

From the repository root, enter the Docker shell with the `flow` directory
mounted as the ORFS workspace:

```sh
cd flow
util/docker_shell
```

Then run the flow inside the container:

```sh
make DESIGN_CONFIG=designs/asap7/sc_ntt_fmax/config.mk
```

## Report hierarchical resources

```sh
make DESIGN_CONFIG=designs/asap7/sc_ntt_fmax/config.mk hierarchy-report
```

The report is written to
`reports/asap7/sc_ntt_fmax/base/hierarchy_resources.rpt`. Override
`HIERARCHY_REPORT_DEPTH` to inspect more or less of the RTL instance tree.
