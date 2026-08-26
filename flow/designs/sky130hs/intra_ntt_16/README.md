# Sky130HS Intra NTT X=16 ASIC flow

This design runs the `IntraRadix2NTT` top module generated in
`designs/src/intra_ntt_16` through a hierarchical Sky130HS flow derived from the
SC NTT Fmax-oriented setup. Hierarchy is preserved with
`SYNTH_HIERARCHICAL=1` and `SYNTH_MINIMUM_KEEP_SIZE=0` so module-level hardware
cost can be inspected after synthesis.

From the `flow` directory, run:

```sh
make DESIGN_CONFIG=designs/sky130hs/intra_ntt_16/config.mk
```

The companion hierarchy resource report target is also available:

```sh
make DESIGN_CONFIG=designs/sky130hs/intra_ntt_16/config.mk hierarchy-report
```
