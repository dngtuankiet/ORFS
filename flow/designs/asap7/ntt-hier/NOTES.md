# NTT Hierarchical Design Flow — ASAP7 (Phase 1: Conservative First-Pass)

## Overview

| Field | Value |
|---|---|
| Top module | `NTT` |
| Platform | `asap7` (7nm) |
| Flow type | Hierarchical (ORFS `BLOCKS` + `SYNTH_HIERARCHICAL`) |
| Hardened blocks | `NTTradixButterflyUnit64`, `DoubleLbuffer` |
| Target clock | 100 MHz (100 ps period) — **Phase 1 conservative** |
| Phase 2 target | 50 MHz (50 ps) → finally 20 ps (50 GHz) after optimization |

---

## Phase 1: Conservative First-Pass Strategy

**Goal**: Achieve first complete RTL-to-GDS pass prioritizing convergence over performance.

**Why Conservative?** 
The original 20ps (50 GHz) clock is **25× faster** than the proven asap7/riscv32i baseline (1000ps) and **22× faster** than asap7/aes-block (450ps). To ensure convergence:
- **Phase 1 (THIS)**: 100ps clock, 100% TNS end, simpler CTS, generic PDN
- **Phase 2 (FUTURE)**: Incrementally tighten: 100ps → 80ps → 60ps → 50ps → 20ps

---

## Phase 1 Parameters (Option A - Conservative)

| Parameter | Phase 1 | Original | Rationale |
|---|---|---|---|
| **Clock period** | 100 ps | 20 ps | 10 GHz is ambitious yet proven. Reduces timing closure iterations. |
| **TNS_END_PERCENT** | 100% | 2% | Fix all violations, not worst 2%. Simpler convergence logic. |
| **CORE_UTILIZATION** | 30% | 25% | Slightly higher; more headroom for CTS/buffers. |
| **PLACE_DENSITY** | 0.50 | 0.45 | Slight increase toward aes-block (0.53); still conservative. |
| **MACRO_PLACE_HALO** | 8×8 | 10×10 | Balances block protection with area efficiency. |
| **CTS_CLUSTER_SIZE** | 15 | 25 | More conservative tree. |
| **CTS_CLUSTER_DIAMETER** | 60 | 80 | Closer to riscv32i (50); less aggressive. |
| **SETUP_SLACK_MARGIN** | *removed* | 0.15 | Let standard CTS converge. |
| **CTS_BUF_DISTANCE** | *removed* | 300 | Use platform default. |
| **Block MAX_ROUTING_LAYER** | M6 | M5 | Allows blocks M6 access; less constraint. |
| **PDN_TCL** | Platform default | Custom | Use proven `BLOCKS_grid_strategy.tcl`. |
| **FASTROUTE_TCL** | Design-local (0.30 adj) | Custom | Design's fastroute.tcl; 0.30 vs platform 0.25 for macro-heavy top. |

---

## Block Configurations (Phase 1)

> **Note**: CORE_UTILIZATION and PLACE_DENSITY values in config.mk were reduced from the original targets
> documented here to address GRT congestion (GRT-0116). Values below reflect the current config.mk.

### NTTradixButterflyUnit64
- **CORE_UTILIZATION**: 18% (oversized die; butterfly crossings require 715k+ net routing headroom)
- **PLACE_DENSITY**: 0.38
- **CORE_MARGIN**: 4
- **Clock period**: 100 ps
- **CTS_CLUSTER_SIZE / DIAMETER**: 12 / 50
- **MAX_ROUTING_LAYER**: M7 (all 7 layers; needed for butterfly crossing capacity)
- **FASTROUTE_TCL**: Block-local with 0.10 layer adjustment (vs platform 0.25)
- **PDN**: Platform default BLOCK_grid_strategy.tcl (pins on M5)

### DoubleLbuffer
- **CORE_UTILIZATION**: 45% (register-heavy; higher util safe)
- **PLACE_DENSITY**: 0.60
- **Clock period**: 100 ps
- **CTS_CLUSTER_SIZE / DIAMETER**: 12 / 50
- **MAX_ROUTING_LAYER**: M6
- **PDN**: Platform default BLOCK_grid_strategy.tcl (pins on M5)

---

## Running the Flow (Phase 1)

All commands are run from `flow/`.

### Step 1 — Harden the blocks

```bash
cd flow/

# Harden NTTradixButterflyUnit64
make DESIGN_CONFIG=./designs/asap7/ntt-hier/NTTradixButterflyUnit64/config.mk finish

# Harden DoubleLbuffer
make DESIGN_CONFIG=./designs/asap7/ntt-hier/DoubleLbuffer/config.mk finish
```

**Watch logs for**:
- Synthesis errors
- Placement overflow
- Routing DRC

### Step 2 — Generate block abstracts

```bash
make DESIGN_CONFIG=./designs/asap7/ntt-hier/config.mk build_macros
```

### Step 3 — Run the top-level flow

```bash
make DESIGN_CONFIG=./designs/asap7/ntt-hier/config.mk finish
```

### One-shot shortcut (runs all steps automatically)

```bash
make DESIGN_CONFIG=./designs/asap7/ntt-hier/config.mk
```

---

## Success Criteria (Phase 1)

| Stage | Criterion | Location |
|---|---|---|
| **Synthesis** | No errors | `logs/asap7/ntt-hier/base/1_1_yosys.log` |
| **Placement** | No overflow | `logs/asap7/ntt-hier/base/3_1_place.log` |
| **Global Route** | Overflow = 0 | `logs/asap7/ntt-hier/base/5_1_grt.log` |
| **Route** | No DRC violations | `logs/asap7/ntt-hier/base/5_route.log` |
| **Timing** | WNS > -0.5 ns | `reports/asap7/ntt-hier/base/openroad.rpt` |

---

## Fallback Tuning (If Phase 1 Fails)

| Failure Mode | Action |
|---|---|
| Block placement overflow | Lower block `CORE_UTILIZATION` by 3% (e.g., 18 → 15) |
| Block GRT-0116 congestion | Lower `PLACE_DENSITY` by 0.05 AND lower `fastroute.tcl` adjustment toward 0.05 |
| Block GRT-0116 persists | Lower `CORE_UTILIZATION` to 15%, `PLACE_DENSITY` to 0.32 as last resort |
| Top placement overflow | Lower top `PLACE_DENSITY` to 0.48 or reduce `CORE_UTILIZATION` to 28% |
| Top GRT congestion | Lower top `fastroute.tcl` adjustment from 0.30 to 0.15 |
| CTS not converging | Lower `CTS_CLUSTER_SIZE` to 10 |
| Timing margin tight | Relax clock to **120 ps** as last resort |

---

## Phase 2: Optimization Path (Future)

Once Phase 1 succeeds, incrementally tighten:

```
Phase 1:     100 ps, 100% TNS, 30% util, 0.50 density ✓ (CURRENT)
   ↓ 
Phase 2a:     80 ps, 100% TNS, 30% util, 0.50 density
   ↓
Phase 2b:     60 ps,  50% TNS, 29% util, 0.49 density  
   ↓
Phase 2c:     50 ps,  50% TNS, 28% util, 0.48 density
   ↓
Phase 3:      20 ps,   2% TNS, 28% util, 0.48 density + re-enable custom PDN
```

---

## Key Logs

| Report | Path |
|---|---|
| Synthesis | `logs/asap7/ntt-hier/base/1_1_yosys.log` |
| Placement | `logs/asap7/ntt-hier/base/3_1_place.log` |
| Global Route | `logs/asap7/ntt-hier/base/5_1_grt.log` |
| Detailed Route | `logs/asap7/ntt-hier/base/5_route.log` |
| Timing | `reports/asap7/ntt-hier/base/openroad.rpt` |
| Final | `reports/asap7/ntt-hier/base/metadata.json` |

