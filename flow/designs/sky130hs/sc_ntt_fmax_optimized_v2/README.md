# Sky130HS SC NTT flat ASIC flow

This design is a single-block, flat physical implementation flow for the
`OptimizedSCRadix2NTT` module using the `sky130hs` library. It reuses the
generated RTL in `designs/src/sc_ntt`.

The settings in `config.mk` are grouped by flow stage. The initial timing
constraint uses a conservative 10 ns clock period for flow bring-up; tune that
value in `constraint.sdc` when the implementation target is defined.

This large design keeps the synthesis buffer tree and enables bounded
floorplan timing repair. `SETUP_SLACK_MARGIN=0.2` and `TNS_END_PERCENT=5`
prevent high-fanout control nets from dominating the early timing estimate
without spending excessive runtime on low-priority endpoints.

The `io.tcl` script balances signal pins over the four edges of the design area
using round-robin assignment, then spaces pins evenly along each edge.
`IO_EDGE_MARGIN` reserves corner clearance in microns and defaults to `5`.
`IO_SLOT_WINDOW_RATIO` controls the allowed placement window around each ideal
pin location and defaults to `0.28`.

The routing policy reserves `met4` and `met5` for the power grid:

- Signal routing: `met1-met3`
- Clock routing: `met2-met3`
- Power routing: `met1` follow-pin rails plus `met4-met5` PDN stripes

The companion `fastroute.tcl` script reduces the nominal global-routing
capacity by 30% on `met1` and 15% on `met2-met3`. This keeps margin for pin
access, PDN via stacks, and detailed-routing detours.

## Run the flat implementation

From the repository root, enter the Docker shell with the `flow` directory
mounted as the ORFS workspace:

```sh
cd flow
util/docker_shell
```

Then run the flat flow inside the container:

```sh
make DESIGN_CONFIG=designs/sky130hs/sc_ntt/config.mk
```

## Report hierarchical resources

The implementation flow is intentionally flat. For architecture inspection,
run the separate generic synthesis report inside the same Docker shell:

```sh
make DESIGN_CONFIG=designs/sky130hs/sc_ntt/config.mk hierarchy-report
```

The report is written to
`reports/sky130hs/sc_ntt/base/hierarchy_resources.rpt`. The default reporting
depth is 2. Override `HIERARCHY_REPORT_DEPTH` to inspect more or less of the RTL
instance tree.
