# NTT Design — Sky130HD Flow Notes

## Design Overview

| Field | Value |
|---|---|
| Top module | `NTT` |
| Platform | `sky130hd` |
| Target | RTL-to-GDS first-pass success, then optimization |
| Complexity | Large (wide butterfly datapaths, modular arithmetic) |

---

## Findings — Reference Design Analysis

To set first-pass parameters, all sky130hd designs were surveyed. Key reference:

| Design | Complexity | Core Util. | Place Density | Layer Adj. | CTS Size/Diam. | Notes |
|---|---|---|---|---|---|---|
| gcd | Tiny | 40% | 0.6 | 0.2 | default | Baseline |
| aes / aes-custom | Small | 40% | 0.6 | 0.4 | 20 / 50 | Arithmetic-heavy |
| riscv32i | Small | 45% | 0.6 | 0.2 | default | |
| ibex | Medium | 45% | 0.6 | 0.2 | 20 / 50 | `ADDER_MAP_FILE :=` to avoid synth issues |
| jpeg | Medium | 50% | 0.6 | 0.3 | default | `PLACE_DENSITY_LB_ADDON = 0.15` |
| **microwatt** | **Large** | custom | **0.3** | **0.15** | **10 / 50** | Most relevant; `SETUP_SLACK_MARGIN=0.2`, `CTS_BUF_DISTANCE=600` |

**Key insight:** Microwatt (the largest sky130hd design) uses significantly reduced placement density (0.3), conservative routing layer adjustment (0.15), and explicit timing slack margin to guarantee first-pass convergence.

### Platform Defaults (sky130hd)
- Routing layers: met1–met5 (signal), met3–met5 (clock)
- Default layer adjustment: 0.2
- Default placement density: 0.6

---

## Modifications Made

### `config.mk`

| Parameter | Before | After | Rationale |
|---|---|---|---|
| `CORE_UTILIZATION` | 40 | **30** | More routing headroom on a large die |
| `CORE_MARGIN` | 2 | **10** | Larger periphery buffer for routing at die edges |
| `PLACE_DENSITY` | 0.6 | **0.4** | Reduced placement pressure; prevents congestion failures |
| `TNS_END_PERCENT` | 100 | **5** | Fix only worst 5% of timing violations; dramatically cuts timing repair runtime |
| `CTS_CLUSTER_SIZE` | 20 | **30** | Larger clusters reduce CTS runtime on big die |
| `CTS_CLUSTER_DIAMETER` | 50 | **100** | Wider clusters match large die geometry |
| `CTS_BUF_DISTANCE` | — | **600** | Explicit clock buffer distance for large die (microwatt pattern) |
| `SETUP_SLACK_MARGIN` | — | **0.2** | Built-in timing margin; helps timing repair converge without over-running |
| `ADDER_MAP_FILE :=` | — | **added** | Disables adder mapping; avoids synthesis failures on arithmetic-heavy NTT logic |
| `REMOVE_ABC_BUFFERS` | 1 | **removed** | Deprecated flag; replaced by `SETUP_SLACK_MARGIN` |
| `SWAP_ARITH_OPERATORS` | 1 | **removed** | Skipped for first pass to reduce synthesis complexity |

### `constraint.sdc`

| Parameter | Before | After | Rationale |
|---|---|---|---|
| `clk_period` | 10.0 ns (100 MHz) | **20.0 ns (50 MHz)** | Conservative target ensures timing closure on first pass |

### `fastroute.tcl`

| Parameter | Before | After | Rationale |
|---|---|---|---|
| Layer adjustment | 0.4 | **0.2** | Matches microwatt; 0.4 is too aggressive for a large congested design |

---

## Running the Flow (Stage-by-Stage)

Run stage-by-stage to catch failures early rather than running the full flow at once:

```bash
cd flow/
make DESIGN_CONFIG=./designs/sky130hd/ntt/config.mk synth
make DESIGN_CONFIG=./designs/sky130hd/ntt/config.mk floorplan
make DESIGN_CONFIG=./designs/sky130hd/ntt/config.mk place
make DESIGN_CONFIG=./designs/sky130hd/ntt/config.mk cts
make DESIGN_CONFIG=./designs/sky130hd/ntt/config.mk grt
make DESIGN_CONFIG=./designs/sky130hd/ntt/config.mk route
make DESIGN_CONFIG=./designs/sky130hd/ntt/config.mk finish
```

Key logs to watch:

| Stage | Log | What to check |
|---|---|---|
| Floorplan | `logs/.../2_1_floorplan.log` | Cell overflow, pin placement errors |
| Place | `logs/.../3_1_place.log` | Density violations, placement failures |
| Global Route | `logs/.../5_1_grt.log` | Overflow congestion count (target: 0) |
| Report | `reports/.../metadata.json` | Final WNS, TNS, area, DRC count |

---

## Fallback Tuning (if stages fail)

| Failure | Action |
|---|---|
| Placement overflow | Lower `PLACE_DENSITY` to **0.3** or `CORE_UTILIZATION` to **25** |
| Global routing congestion | Lower layer adjustment in `fastroute.tcl` to **0.15** |
| CTS timing not converging | Increase `SETUP_SLACK_MARGIN` to **0.3** or reduce `TNS_END_PERCENT` to **0** |
| Synthesis timeout | Set `SYNTH_HDL_FRONTEND = slang` for better large-design handling |

---

## Optimization Roadmap (Post First-Pass)

Once RTL-to-GDS completes successfully, tighten parameters in this order:

### Step 1 — Timing (Frequency)
- Reduce `clk_period` in `constraint.sdc` incrementally (20 → 15 → 12 → 10 ns)
- Re-enable `SWAP_ARITH_OPERATORS = 1` to improve arithmetic timing
- Increase `TNS_END_PERCENT` to **100** to fix all timing violations

### Step 2 — Area / Density
- Increase `CORE_UTILIZATION` from 30 → **40–45%** to shrink die area
- Increase `PLACE_DENSITY` from 0.4 → **0.55–0.6** once routing is proven clean

### Step 3 — Routing Quality
- Add `PLACE_DENSITY_LB_ADDON = 0.1` for fine-grained placement control
- Tune `CTS_CLUSTER_SIZE` / `CTS_CLUSTER_DIAMETER` for clock skew improvement
- Reduce `SETUP_SLACK_MARGIN` back toward **0.0** once timing closure is stable

### Step 4 — Power
- Profile switching activity and add `set_switching_activity` in SDC
- Consider `ABC_AREA = 1` to reduce cell count after timing is closed
