# NTT Hierarchical Design Flow — Sky130HD

## Overview

| Field | Value |
|---|---|
| Top module | `NTT` |
| Platform | `sky130hd` |
| Flow type | Hierarchical (ORFS `BLOCKS` + `SYNTH_HIERARCHICAL`) |
| Hardened blocks | `NTTradixButterflyUnit64`, `DoubleLbuffer` |
| Target clock | 50 MHz (20 ns period) |

---

## Why Hierarchical?

The flat `ntt` flow synthesizes and places all ~6000 lines of NTT as a single monolithic block.
The hierarchical approach splits the design into independently hardened macros:

| Block | Role | Instances | Benefit |
|---|---|---|---|
| `NTTradixButterflyUnit64` | Radix-64 butterfly — the dominant arithmetic block | 1 | Isolated placement & timing closure |
| `DoubleLbuffer` | Double line buffer (register array) | 8 | Hardened once, reused as an abstract 8× |

Hardening `DoubleLbuffer` once and placing 8 identical abstracts avoids re-running full P&R for each instance, significantly reducing top-level congestion.

---

## Directory Structure

```
ntt-hier/
├── config.mk                       Top-level NTT configuration
├── constraint.sdc                  Top-level SDC (20 ns clock on port: clock)
├── fastroute.tcl                   Top-level global routing overrides
├── BLOCKS_pdn.tcl                  Top-level PDN + macro grid (block met4 → top met5)
├── block_pdn.tcl                   Shared block PDN (internal grid, pins on met4)
├── NTTradixButterflyUnit64/
│   ├── config.mk                   Block config (util 35%, met4 max layer)
│   └── constraint.sdc              Block SDC (20 ns clock on port: clock)
└── DoubleLbuffer/
    ├── config.mk                   Block config (util 40%, met4 max layer)
    └── constraint.sdc              Block SDC (20 ns clock on port: clock)
```

---

## Routing Layer Strategy

| Level | Signal layers | Clock layers | Power pins |
|---|---|---|---|
| Blocks | met1–met4 | met3–met4 | met4 (exposed as macro pins) |
| Top level | met1–met5 | met3–met5 | met5 stripes connect to block met4 |

Blocks are capped at `met4` so that `met5` is free for top-level signal routing and power delivery. The `BLOCKS_pdn.tcl` macro grid connects block `met4` power pins up to top-level `met5` rails.

---

## Running the Flow

All commands are run from `flow/`.

### Step 1 — Harden the blocks

Each block must complete the full RTL-to-GDS flow independently before the top level can use it.

```bash
cd flow/

# Harden NTTradixButterflyUnit64
make DESIGN_CONFIG=./designs/sky130hd/ntt-hier/NTTradixButterflyUnit64/config.mk synth
make DESIGN_CONFIG=./designs/sky130hd/ntt-hier/NTTradixButterflyUnit64/config.mk floorplan
make DESIGN_CONFIG=./designs/sky130hd/ntt-hier/NTTradixButterflyUnit64/config.mk place
make DESIGN_CONFIG=./designs/sky130hd/ntt-hier/NTTradixButterflyUnit64/config.mk cts
make DESIGN_CONFIG=./designs/sky130hd/ntt-hier/NTTradixButterflyUnit64/config.mk route
make DESIGN_CONFIG=./designs/sky130hd/ntt-hier/NTTradixButterflyUnit64/config.mk finish

# Harden DoubleLbuffer
make DESIGN_CONFIG=./designs/sky130hd/ntt-hier/DoubleLbuffer/config.mk synth
make DESIGN_CONFIG=./designs/sky130hd/ntt-hier/DoubleLbuffer/config.mk floorplan
make DESIGN_CONFIG=./designs/sky130hd/ntt-hier/DoubleLbuffer/config.mk place
make DESIGN_CONFIG=./designs/sky130hd/ntt-hier/DoubleLbuffer/config.mk cts
make DESIGN_CONFIG=./designs/sky130hd/ntt-hier/DoubleLbuffer/config.mk route
make DESIGN_CONFIG=./designs/sky130hd/ntt-hier/DoubleLbuffer/config.mk finish
```

### Step 2 — Generate block abstracts (LEF + LIB)

```bash
make DESIGN_CONFIG=./designs/sky130hd/ntt-hier/config.mk build_macros
```

This extracts timing (`.lib`) and physical (`.lef`) abstracts from the hardened blocks so the top-level flow can treat them as black-box macros.

### Step 3 — Run the top-level flow

```bash
make DESIGN_CONFIG=./designs/sky130hd/ntt-hier/config.mk synth
make DESIGN_CONFIG=./designs/sky130hd/ntt-hier/config.mk floorplan
make DESIGN_CONFIG=./designs/sky130hd/ntt-hier/config.mk place
make DESIGN_CONFIG=./designs/sky130hd/ntt-hier/config.mk cts
make DESIGN_CONFIG=./designs/sky130hd/ntt-hier/config.mk route
make DESIGN_CONFIG=./designs/sky130hd/ntt-hier/config.mk finish
```

### One-shot shortcut (runs all steps automatically)

```bash
make DESIGN_CONFIG=./designs/sky130hd/ntt-hier/config.mk
```

ORFS will automatically detect `BLOCKS` and call `build_macros` before the top-level flow.

---

## Key Logs to Watch

| Stage | Log path | What to check |
|---|---|---|
| Block synth | `logs/sky130hd/ntt-hier_<BLOCK>/base/1_1_yosys.log` | Synthesis errors, unresolved modules |
| Block place | `logs/sky130hd/ntt-hier_<BLOCK>/base/3_1_place.log` | Placement overflow |
| Block route | `logs/sky130hd/ntt-hier_<BLOCK>/base/5_route.log` | DRC violations |
| Top floorplan | `logs/sky130hd/ntt-hier/base/2_1_floorplan.log` | Macro placement failures |
| Top place | `logs/sky130hd/ntt-hier/base/3_1_place.log` | Density violations around macros |
| Top route | `logs/sky130hd/ntt-hier/base/5_1_grt.log` | Routing overflow near macro halos |
| Final report | `reports/sky130hd/ntt-hier/base/metadata.json` | WNS, TNS, area, DRC count |

---

## Output Artifacts

```
results/sky130hd/ntt-hier_NTTradixButterflyUnit64/base/6_final.gds
results/sky130hd/ntt-hier_DoubleLbuffer/base/6_final.gds
results/sky130hd/ntt-hier/base/6_final.gds    ← full chip GDS
```

---

## Fallback Tuning

| Failure | Action |
|---|---|
| Block placement overflow | Lower block `CORE_UTILIZATION` by 5% |
| Top placement overflow around macros | Increase `MACRO_PLACE_HALO` to `60 60` |
| Top routing congestion near macros | Lower `fastroute.tcl` layer adjustment to `0.15` |
| Block timing not closing | Reduce `TNS_END_PERCENT` to `0` in block config |
| Top CTS not converging | Increase `SETUP_SLACK_MARGIN` to `0.3` in top config |

---

## Comparison with Flat Flow (ntt)

| Parameter | Flat (`ntt`) | Hierarchical (`ntt-hier`) |
|---|---|---|
| `CORE_UTILIZATION` | 20% | 20% |
| `PLACE_DENSITY` | 0.4 | 0.35 (lower — macro halos consume area) |
| Synthesis | Full flat netlist | Hierarchical (`SYNTH_HIERARCHICAL=1`) |
| Placement | All cells together | Blocks placed as fixed macros |
| Timing closure | Single pass | Per-block, then top-level |
| Runtime | Longer (single large pass) | Shorter top-level (blocks are pre-hardened) |
