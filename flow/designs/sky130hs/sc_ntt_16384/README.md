# Sky130HS SC NTT N=16384 ASIC flow

This design runs the `OptimizedSCRadix2NTT` top module generated in
`designs/src/sc_ntt_16384` through a hierarchical Sky130HS flow derived from
`sc_ntt_fmax_optimized_v3`. Hierarchy is preserved with
`SYNTH_HIERARCHICAL=1` and `SYNTH_MINIMUM_KEEP_SIZE=0` so module-level hardware
cost can be inspected after synthesis.

From the `flow` directory, run:

```sh
make DESIGN_CONFIG=designs/sky130hs/sc_ntt_16384/config.mk
```

The companion hierarchy resource report target is also available:

```sh
make DESIGN_CONFIG=designs/sky130hs/sc_ntt_16384/config.mk hierarchy-report
```
