# Sky130HS MDC NTT v1 ASIC flow

This design implements `MdcNttTop` from the generated RTL in
`designs/src/mdc_ntt_v1` using the `sky130hs` standard-cell library.

The default flow is a single-block, flat physical implementation. It is tuned
as a realistic first full-route candidate rather than as a minimum-period stress
test:

- `constraint.sdc` uses an 8 ns clock period for bring-up.
- `SYNTH_WRAPPED_OPERATORS=1` keeps arithmetic architecture choices available.
- `SYNTH_HIERARCHICAL=0` gives placement and timing repair full flat-netlist
  freedom for the default run.
- `SYNTH_MEMORY_MAX_BITS=8192` allows the small twiddle-selection tables that
  Yosys infers from `case` logic while still flagging truly large memories.
- `CORE_UTILIZATION=25` and `PLACE_DENSITY=0.35` balance routing whitespace
  against wire length for the register-heavy commutator stages.
- `SETUP_SLACK_MARGIN=0.2` and `TNS_END_PERCENT=50` avoid spending final-Fmax
  effort on every failing endpoint during initial exploration.

The `io.tcl` file places the wide streaming input busses on the left edge and
the wide streaming output busses on the right edge. Clock and reset are placed
on the top edge, with any unmatched pins assigned to the bottom edge. This
matches the natural MDC pipeline direction through the eight NTT stages.

Signal routing is allowed on `met1-met5`, with clock routing on `met2-met4`.
The companion `fastroute.tcl` applies capacity reductions on the upper layers
to account for PDN stripe congestion while still letting timing-critical nets
use longer detours when needed.

## Run the implementation

From the repository root, enter the Docker shell with the `flow` directory
mounted as the ORFS workspace:

```sh
cd flow
util/docker_shell
```

Then run the MDC flow inside the container:

```sh
make DESIGN_CONFIG=designs/sky130hs/mdc_ntt_v1/config.mk
```

## Suggested sweeps

After the default route completes, compare these small sweeps before declaring
an Fmax target:

- `CORE_UTILIZATION`: `20`, `25`, `30`
- `PLACE_DENSITY`: `0.30`, `0.35`, `0.40`
- `SYNTH_HIERARCHICAL`: `0`, `1`
- `clk_period`: tighten from `8.0` toward the achieved routed min period
- final candidate only: `TNS_END_PERCENT=100`

## Report hierarchical resources

For architecture inspection, run the generic synthesis hierarchy report inside
the same Docker shell:

```sh
make DESIGN_CONFIG=designs/sky130hs/mdc_ntt_v1/config.mk hierarchy-report
```

The report is written to
`reports/sky130hs/mdc_ntt_v1/base/hierarchy_resources.rpt`. The default
reporting depth is 2. Override `HIERARCHY_REPORT_DEPTH` to inspect more or less
of the RTL instance tree.
