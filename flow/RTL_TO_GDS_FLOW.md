# RTL-to-GDS Flow — OpenROAD-flow-scripts

## Overview

The flow transforms a hardware design written in RTL (Verilog/SystemVerilog) into a final GDSII file ready for silicon fabrication. It is orchestrated by `flow/Makefile` and runs in seven sequential stages, each producing a database that feeds the next. Verification and testing checkpoints are embedded throughout the flow — not only at the end.

```
RTL (Verilog)
     │
     ├──► [T0] RTL Simulation (functional verification)
     │
     ▼
[1] Synthesis          (Yosys)
     │  1_synth.v / 1_synth.sdc
     │
     ├──► [T1] Gate-Level Simulation (post-synth functional check)
     ├──► [T1] Formal Equivalence Check (RTL ↔ netlist)
     ├──► [T1] Static Timing Analysis — ideal clocks
     │
     ▼
[2] Floorplan          (OpenROAD)
     │  2_floorplan.odb
     ▼
[3] Placement          (OpenROAD)
     │  3_place.odb
     │
     ├──► [T2] Static Timing Analysis — placement estimates
     │
     ▼
[4] Clock Tree Synthesis (OpenROAD)
     │  4_cts.odb
     │
     ├──► [T3] Static Timing Analysis — real clock skew
     │
     ▼
[5a] Global Routing    (OpenROAD / FastRoute)
     │  5_1_grt.odb
     │
     ├──► [T4] Congestion check — zero overflow required
     │
     ▼
[5b] Detailed Routing  (OpenROAD / TritonRoute)
     │  5_route.odb
     │
     ├──► [T5] DRC sign-off — zero violations required
     │
     ▼
[6] Finishing          (OpenROAD + KLayout)
     │  6_final.gds / 6_final.odb
     │
     ├──► [T6] LVS — layout matches schematic
     ├──► [T6] Final STA with extracted parasitics (SPEF)
     ├──► [T6] Gate-Level Simulation with SDF back-annotation
     │
     ▼
GDSII (tape-out ready)
     │
     ▼
[Foundry fabrication]
     │
     ├──► [T7] Structural test — scan chain / ATPG
     ├──► [T7] Functional test — silicon vs. reference model
     └──► [T7] AC/DC characterization — real Fmax measurement
```

All output files are written to `flow/results/PLATFORM/DESIGN/VARIANT/`.  
All logs are written to `flow/logs/PLATFORM/DESIGN/VARIANT/`.  
All reports are written to `flow/reports/PLATFORM/DESIGN/VARIANT/`.

---

## [T0] Pre-Synthesis — RTL Simulation

**When:** Before running the flow, on the raw Verilog source  
**Tool:** Icarus Verilog (`iverilog`), ModelSim, or Verilator  
**Purpose:** Validate functional correctness of the RTL before committing to synthesis

### What to test
- Apply stimulus vectors (e.g. NTT input polynomials) and verify outputs match a software reference model (Python/C)
- Check reset behavior, pipeline latency, valid/ready handshaking
- Cover edge cases: zero inputs, max-value inputs, back-to-back transactions

### Why it matters
Bugs found at RTL cost minutes to fix. The same bug found after routing can cost days of re-spin. This is the cheapest verification checkpoint.

```bash
# Example with Icarus Verilog
iverilog -o sim_out tb_NTT.v designs/src/ntt/NTT.v
vvp sim_out
```

---

## Stage 1 — Synthesis (`make synth`)

**Tool:** Yosys + ABC  
**Script:** `flow/scripts/synth.tcl`  
**Log:** `logs/.../1_2_yosys.log`

### Inputs
| File | Purpose |
|---|---|
| `VERILOG_FILES` | RTL source files (`.v` / `.sv`) |
| `SDC_FILE` | Timing constraints (clock period, I/O delays) |
| Platform `.lib` files | Standard cell library timing models |
| Platform `.lef` files | Physical cell abstracts |

### What it does
1. **Elaboration** — Parses RTL, resolves hierarchy, checks syntax
2. **Technology mapping** — Maps generic RTL operators (adders, muxes, registers) to specific standard cells from the PDK library (e.g. `sky130_fd_sc_hd__xor2_1`, `sky130_fd_sc_hd__dfxtp_1`)
3. **Logic optimization** — ABC performs multi-level logic minimization to reduce area and improve timing
4. **Netlist writing** — Outputs a gate-level netlist

> **NTT example:** Synthesis produced **1,562,622 cells** with a total chip area of **~11.6 mm²**. The design is dominated by combinational arithmetic cells (xnor2, xor2, maj3, nand2) making up ~80% of the area, and **113,673 flip-flops** (19.57%) for pipeline registers.

### Outputs
| File | Description |
|---|---|
| `results/.../1_synth.v` | Gate-level Verilog netlist |
| `results/.../1_synth.sdc` | Propagated timing constraints |
| `reports/.../synth_stat.txt` | Cell count, area breakdown by cell type |

---

## [T1] Post-Synthesis Verification

**When:** After `make synth`, before floorplan

### T1a — Gate-Level Simulation

Simulate the synthesized gate-level netlist (`1_synth.v`) with the same testbench used at T0. This confirms synthesis did not change the design's behavior.

```bash
iverilog -o sim_gl tb_NTT.v results/sky130hd/ntt/base/1_synth.v \
  -I path/to/sky130hd/cells/
vvp sim_gl
```

**What it catches:** Synthesis bugs (incorrect cell mapping, optimized-away logic, unintended constant folding), X-propagation from uninitialized registers.

### T1b — Formal Equivalence Check

Prove mathematically that the gate-level netlist is logically identical to the RTL — no simulation vectors needed.

```bash
# Using Yosys built-in equivalence checker
yosys -p "
  read_verilog designs/src/ntt/NTT.v
  synth -top NTT -flatten
  read_verilog results/sky130hd/ntt/base/1_synth.v
  equiv_check
"
```

**What it catches:** Any functional discrepancy between RTL and netlist, including corner cases no testbench would cover.

### T1c — Static Timing Analysis (Ideal Clocks)

Check timing with ideal (zero-skew) clocks to get a baseline before physical design adds real delays.

```bash
make DESIGN_CONFIG=./designs/sky130hd/ntt/config.mk synth
# Timing report is generated automatically in reports/.../synth_stat.txt
```

**Key metric:** Synthesized WNS — should be ≥ 0 ns with ideal clocks. If negative at this stage, the clock period is too tight for the technology.

---

## Stage 2 — Floorplan (`make floorplan`)

**Tool:** OpenROAD  
**Scripts:** `flow/scripts/floorplan.tcl`, `flow/scripts/io_placement.tcl`, `flow/scripts/tapcell.tcl`, `flow/scripts/pdn.tcl`  
**Log:** `logs/.../2_1_floorplan.log`

### Inputs
| File | Purpose |
|---|---|
| `results/.../1_synth.odb` | Gate-level netlist database |
| `results/.../1_synth.sdc` | Timing constraints |
| Platform `.lef` files | Cell and technology layer definitions |
| `CORE_UTILIZATION`, `CORE_ASPECT_RATIO`, `CORE_MARGIN` | Die/core area parameters |

### What it does
1. **Die and core area creation** — Defines the die boundary and the inner core area where logic is placed, based on `CORE_UTILIZATION` and `CORE_ASPECT_RATIO`
2. **Macro placement** — Places large blocks (SRAMs, IP macros) if present
3. **I/O pin placement** — Assigns locations for all top-level input/output pins around the die perimeter (`PLACE_PINS_ARGS`)
4. **Tap cell insertion** — Inserts well-tap and end-cap cells at regular intervals to satisfy design rule requirements for N-well connections
5. **Power Delivery Network (PDN) generation** — Creates the power/ground grid (metal stripes and rings) connecting VDD/GND across the entire chip
6. **Initial timing repair** — Fixes setup/hold violations introduced by the floorplan using buffer insertion

> **Key parameters:** `CORE_UTILIZATION` (30 for NTT) controls how densely cells will be packed. Lower values leave more room for routing. `CORE_MARGIN` sets the keepout distance from the die edge.

### Outputs
| File | Description |
|---|---|
| `results/.../2_floorplan.odb` | Database with die/core area, pin locations, PDN |
| `reports/.../2_floorplan_final.rpt` | Post-floorplan timing report |

---

## Stage 3 — Placement (`make place`)

**Tool:** OpenROAD (RePlAce global placer + OpenDP detailed placer)  
**Scripts:** `flow/scripts/global_place.tcl`, `flow/scripts/detail_place.tcl`, `flow/scripts/repair_timing_post_place.tcl`  
**Log:** `logs/.../3_1_place.log`

### Inputs
| File | Purpose |
|---|---|
| `results/.../2_floorplan.odb` | Floorplanned database |
| `PLACE_DENSITY` | Target cell density (0.0–1.0) |

### What it does
1. **Global placement** — Determines approximate (x, y) coordinates for every standard cell to minimize wirelength while respecting density constraints (`PLACE_DENSITY`). Cells may overlap at this stage
2. **Legalization** — Snaps cells to the placement grid and resolves overlaps, ensuring all cells sit on legal rows aligned to the PDN rails
3. **Detailed placement** — Local cell swapping and shifting to further minimize wirelength and improve timing
4. **Post-placement timing repair** — Inserts buffers and resizes cells to fix setup/hold violations revealed after placement (`TNS_END_PERCENT` controls how many endpoints are targeted)

> **Key parameters:** `PLACE_DENSITY` (0.4 for NTT) directly controls how spread out or packed the cells are. Too high → routing congestion and timing repair failures. Too low → wasted area.

### Outputs
| File | Description |
|---|---|
| `results/.../3_place.odb` | Database with all cells legally placed |
| `reports/.../3_place_final.rpt` | Post-placement timing report |

---

## [T2] Post-Placement Timing Check

**When:** After `make place`

OpenROAD automatically generates a timing report using estimated wire delays (based on placement, before actual routing). Check:

```
reports/.../3_place_final.rpt
```

| What to check | Target |
|---|---|
| WNS (worst negative slack) | ≥ 0 ns, or small negative (< 0.5 ns) recoverable by routing |
| TNS (total negative slack) | Should be trending toward 0 |
| Density violations | Zero — placement must be legal |

If WNS is severely negative (< −2 ns) at this stage, routing cannot recover it. Return to `config.mk` and increase clock period or lower `CORE_UTILIZATION`.

---

## Stage 4 — Clock Tree Synthesis (`make cts`)

**Tool:** OpenROAD (TritonCTS)  
**Script:** `flow/scripts/cts.tcl`  
**Log:** `logs/.../4_1_cts.log`

### Inputs
| File | Purpose |
|---|---|
| `results/.../3_place.odb` | Placed netlist database |
| `CTS_CLUSTER_SIZE`, `CTS_CLUSTER_DIAMETER` | Clock tree clustering parameters |
| `CTS_BUF_DISTANCE` | Maximum buffer spacing |
| `TNS_END_PERCENT`, `SETUP_SLACK_MARGIN` | Timing repair aggressiveness |

### What it does
1. **Clock tree construction** — Builds a balanced H-tree or mesh distribution network that delivers the clock signal from the source to every flip-flop with minimal skew (difference in arrival time)
2. **Buffer insertion** — Inserts clock buffers (`clkbuf`) at each tree level to drive the large capacitive load of thousands of flip-flops
3. **Skew optimization** — Adjusts buffer sizes and positions so all flip-flops see the clock within the target skew window
4. **Post-CTS timing repair** — Re-runs setup and hold repair now that real clock delays are known; hold violations are particularly common after CTS

> **Why CTS matters:** Before CTS, the tools assume an ideal zero-skew clock. CTS introduces real wire delays on the clock network, which shifts timing slack values significantly — timing that appeared clean after placement may violate after CTS.

> **Key parameters:** `CTS_CLUSTER_SIZE` (30 for NTT) and `CTS_CLUSTER_DIAMETER` (100 µm) control how many sinks are grouped per buffer. Larger clusters = fewer buffers = faster CTS runtime but potentially higher skew.

### Outputs
| File | Description |
|---|---|
| `results/.../4_cts.odb` | Database with clock tree inserted |
| `reports/.../4_cts_final.rpt` | Post-CTS timing report with real clock skew |

---

## [T3] Post-CTS Timing Check

**When:** After `make cts`

This is the most important timing checkpoint before routing. The clock tree is now real — timing results here are close to final.

```
reports/.../4_cts_final.rpt
```

| What to check | Target |
|---|---|
| WNS (setup) | ≥ 0 ns |
| WNS (hold) | ≥ 0 ns — hold violations are common post-CTS |
| Clock skew | Should be < 20% of clock period |
| Clock tree buffers inserted | Listed in log — sanity check for abnormal counts |

Hold violations that remain after `make cts` will be fixed by the router. Setup violations must be fixed now — routing cannot improve setup slack.

---

## Stage 5a — Global Routing (`make grt`)

**Tool:** OpenROAD (FastRoute)  
**Script:** `flow/scripts/global_route.tcl`  
**Log:** `logs/.../5_1_grt.log`

### Inputs
| File | Purpose |
|---|---|
| `results/.../4_cts.odb` | CTS database |
| `FASTROUTE_TCL` | Custom layer/congestion overrides |
| Layer adjustment in `fastroute.tcl` | Routing resource reduction factor |

### What it does
1. **Routing grid creation** — Divides the chip into a coarse grid (G-cells) and assigns routing capacity to each edge based on available metal tracks
2. **Layer assignment** — Assigns each net a routing layer (metal 1–5 for sky130hd) based on signal type (clock on met3–met5, signal on met1–met5)
3. **Congestion-driven routing** — Routes all nets through the grid using a global path, avoiding overloaded areas; produces a routing guide (not physical wires yet)
4. **Congestion reporting** — Reports overflow — grid edges where more nets are assigned than available tracks. Target is **zero overflow** before proceeding

> **Critical parameter:** The layer adjustment in `fastroute.tcl` (0.2 for NTT) artificially reduces the routing capacity seen by FastRoute, forcing it to spread wires across more layers and areas. This prevents the detailed router from getting stuck later. Too high (0.4+) on a congested design causes global routing to fail.

### Outputs
| File | Description |
|---|---|
| `results/.../5_1_grt.odb` | Database with global routing guides |
| `reports/.../5_1_grt.log` | Congestion overflow summary |

---

## [T4] Global Routing Congestion Check

**When:** After `make grt`

```bash
grep -i "overflow\|congestion" flow/logs/sky130hd/ntt/base/5_1_grt.log
```

| What to check | Target |
|---|---|
| Total overflow | **0** — any positive value means the router could not find uncongested paths |
| Worst overflow G-cell | 0 |

If overflow > 0, do not proceed to detailed routing — it will fail or produce DRC violations. Fix by lowering the layer adjustment in `fastroute.tcl` to 0.15, or reducing `PLACE_DENSITY`/`CORE_UTILIZATION`.

---

## Stage 5b — Detailed Routing (`make route`)

**Tool:** OpenROAD (TritonRoute)  
**Script:** `flow/scripts/detail_route.tcl`  
**Log:** `logs/.../5_route.log`

### Inputs
| File | Purpose |
|---|---|
| `results/.../5_1_grt.odb` | Database with global routing guides |
| Platform DRC rules | Design rule constraints (min width, spacing, via rules) |

### What it does
1. **Track assignment** — Assigns each net to specific metal tracks within the global routing guides
2. **Via insertion** — Creates vias wherever a net changes metal layers
3. **Design Rule Check (DRC) fixing** — Iteratively reroutes nets that violate spacing, width, or via rules; may require many passes for complex designs
4. **Antenna fixing** — Inserts diodes or re-routes to protect gate oxides from charge buildup on long unconnected metal segments during fabrication

> **This is the most compute-intensive stage**, often taking hours for large designs. All 1.56M cells of the NTT module must be fully connected with legal physical wires satisfying all PDK design rules simultaneously.

### Outputs
| File | Description |
|---|---|
| `results/.../5_route.odb` | Fully routed database with physical wires |
| `reports/.../5_route_drc.rpt` | DRC violations remaining (target: 0) |

---

## [T5] Post-Route DRC Check

**When:** After `make route`

```bash
grep -i "violation\|DRC" flow/reports/sky130hd/ntt/base/5_route_drc.rpt
```

| What to check | Target |
|---|---|
| Total DRC violations | **0** — foundries will reject GDS with DRC errors |
| Unrouted nets | 0 — all nets must be connected |
| Antenna violations | 0 |

If DRC violations remain, TritonRoute will attempt to fix them automatically in subsequent passes. Persistent violations require routing constraint adjustments or design changes.

---

## Stage 6 — Finishing (`make finish`)

**Tool:** OpenROAD + KLayout  
**Scripts:** `flow/scripts/final_report.tcl`, `flow/scripts/fillcell.tcl`, `flow/scripts/density_fill.tcl`, `flow/scripts/klayout.tcl`  
**Log:** `logs/.../6_1_fill.log`, `logs/.../6_final.log`

### Inputs
| File | Purpose |
|---|---|
| `results/.../5_route.odb` | Fully routed database |
| Platform fill rules | Metal density and filler cell rules |

### What it does
1. **Filler cell insertion** — Fills gaps between standard cells with non-functional filler cells (`fill_1`, `fill_2`, etc.) to satisfy well-continuity design rules and achieve uniform N-well implantation
2. **Metal density fill** — Adds floating metal shapes (`decap`, `fill`) to meet minimum metal density requirements per layer across all chip regions (required by the foundry)
3. **Final timing and power analysis** — Generates comprehensive reports: worst negative slack (WNS), total negative slack (TNS), power consumption, and cell area breakdown
4. **GDS export** — OpenROAD writes the final `.odb` then KLayout merges it with platform PDK cell GDS files to produce the final GDSII
5. **DRC/LVS** — KLayout optionally runs a final design rule check and layout-vs-schematic comparison

> **GDSII** is the industry-standard file format for photomask data sent to the silicon foundry. It contains the exact polygon geometries on every metal and diffusion layer that define the physical chip.

### Outputs
| File | Description |
|---|---|
| `results/.../6_final.odb` | Final OpenROAD database (with fill) |
| `results/.../6_final.gds` | **Final GDSII — tape-out ready** |
| `results/.../6_final.v` | Final gate-level Verilog (for LVS) |
| `reports/.../6_final_report.log` | Timing, power, area summary |
| `reports/.../metadata.json` | Machine-readable QoR metrics |

---

## [T6] Pre-Tape-Out Sign-Off

**When:** After `make finish` — mandatory before sending GDS to foundry

### T6a — LVS (Layout vs. Schematic)

Verifies that the connectivity in the GDS matches the final gate-level netlist — no shorts, no opens, no missing nets introduced during fill or GDS export.

**Tool:** KLayout + netgen  
**Output:** `reports/.../6_lvs.log`

```bash
# LVS is run automatically as part of make finish in ORFS
# Check result:
grep -i "mismatch\|PASS\|FAIL" flow/reports/sky130hd/ntt/base/6_lvs.log
```

### T6b — Final STA with Parasitic Extraction (SPEF)

Extract real RC parasitics from the routed GDS and back-annotate into STA. This is the highest-accuracy timing analysis in the flow.

```bash
make DESIGN_CONFIG=./designs/sky130hd/ntt/config.mk final_report
# SPEF written to results/.../6_final.spef
# STA reads SPEF and reports in reports/.../6_final_report.log
```

| What to check | Target |
|---|---|
| WNS (setup, all corners) | ≥ 0 ns |
| TNS | 0 ps |
| Hold WNS | ≥ 0 ns |

### T6c — Gate-Level Simulation with SDF Back-Annotation

Simulate the final gate-level netlist using real wire delays from the SDF file (generated from SPEF). This is the most realistic pre-silicon functional check.

```bash
# Generate SDF from SPEF
openroad -no_init -exit scripts/write_sdf.tcl

# Simulate with real delays
iverilog -o sim_final tb_NTT.v results/sky130hd/ntt/base/6_final.v
vvp sim_final +sdf_file=results/sky130hd/ntt/base/6_final.sdf
```

**What it catches:** Hold violations under real delays, glitches on combinational paths, functional bugs exposed only at post-route timing.

---

## [T7] Post-Silicon Testing

After the chip is fabricated and returned from the foundry:

### T7a — Structural Test (Scan Chain / ATPG)

If DFT (Design for Testability) scan chains were inserted during synthesis, a test pattern is shifted in through the scan chain, the chip is clocked once, and the captured output is shifted out and compared to expected values.

| Detects | Method |
|---|---|
| Stuck-at faults | Cell output permanently stuck at 0 or 1 |
| Bridging faults | Unintended shorts between signals |
| Open interconnects | Broken metal lines from manufacturing |

> **Note:** The current NTT RTL does not include scan insertion. To enable structural testing, add DFT commands to the synthesis script before tape-out.

### T7b — Functional Test

Apply real NTT input vectors to the chip and verify outputs match a software reference:

```
Test board → clock + reset + io_in[0..63] → NTT chip → io_out[0..63]
                                                              ↓
                                              compare vs. Python/C NTT reference
```

Test cases should include:
- Known NTT transforms with verified outputs
- Boundary inputs (all zeros, all max values)
- Back-to-back transactions testing pipeline flushing
- Random polynomial inputs compared against software

### T7c — AC/DC Characterization

| Test | What is measured | Expected |
|---|---|---|
| DC supply current | IDD at nominal VDD (1.8 V for sky130hd) | Per power report estimate |
| Leakage current | IDD with clock stopped | Per leakage report |
| Maximum frequency (Fmax) | Sweep clock period until first failure | ≥ 50 MHz (constraint target) |
| Setup/hold margin | Time domain measurements at I/O pins | Match SDC constraints |
| Voltage scaling | Fmax vs. VDD curve | Characterize operating range |

---

## Verification Checkpoint Summary

| Checkpoint | Stage | Tool | Pass Criteria |
|---|---|---|---|
| T0 — RTL simulation | Pre-synthesis | iverilog / Verilator | Outputs match reference model |
| T1a — Gate-level simulation | Post-synth | iverilog | Same outputs as T0 |
| T1b — Formal equivalence | Post-synth | Yosys equiv_check | PASS — no counterexample |
| T1c — STA ideal clocks | Post-synth | OpenSTA | WNS ≥ 0 ns |
| T2 — Placement timing | Post-place | OpenROAD | WNS recoverable (> −0.5 ns) |
| T3 — Post-CTS timing | Post-CTS | OpenROAD | WNS ≥ 0 ns, hold clean |
| T4 — Congestion | Post-GRT | FastRoute | Overflow = 0 |
| T5 — DRC | Post-route | TritonRoute | Violations = 0 |
| T6a — LVS | Post-finish | KLayout/netgen | PASS |
| T6b — Final STA (SPEF) | Post-finish | OpenSTA | WNS ≥ 0 ns all corners |
| T6c — GLS + SDF | Post-finish | iverilog | Outputs match reference |
| T7a — Scan test | Post-silicon | ATE | Fault coverage ≥ 95% |
| T7b — Functional test | Post-silicon | Test board | All vectors pass |
| T7c — Characterization | Post-silicon | Oscilloscope/ATE | Fmax ≥ 50 MHz |

---

## File Naming Convention

Output files are numbered to reflect the stage that produced them:

| Prefix | Stage |
|---|---|
| `1_*` | Synthesis |
| `2_*` | Floorplan |
| `3_*` | Placement |
| `4_*` | CTS |
| `5_1_*` | Global Routing |
| `5_*` | Detailed Routing |
| `6_*` | Finishing |

---

## Running the Flow

```bash
cd flow/

# Run a single stage
make DESIGN_CONFIG=./designs/sky130hd/ntt/config.mk synth
make DESIGN_CONFIG=./designs/sky130hd/ntt/config.mk floorplan
make DESIGN_CONFIG=./designs/sky130hd/ntt/config.mk place
make DESIGN_CONFIG=./designs/sky130hd/ntt/config.mk cts
make DESIGN_CONFIG=./designs/sky130hd/ntt/config.mk grt
make DESIGN_CONFIG=./designs/sky130hd/ntt/config.mk route
make DESIGN_CONFIG=./designs/sky130hd/ntt/config.mk finish

# Run full flow in one command
make DESIGN_CONFIG=./designs/sky130hd/ntt/config.mk

# Clean all outputs
make DESIGN_CONFIG=./designs/sky130hd/ntt/config.mk clean_all
```

---

## Key Quality Metrics

After finishing, check `reports/.../metadata.json` for:

| Metric | Description | Target |
|---|---|---|
| `WNS` | Worst Negative Slack — largest timing violation | ≥ 0 ns |
| `TNS` | Total Negative Slack — sum of all violations | 0 ps |
| `DRC` | Design Rule Check violation count | 0 |
| `cell_area` | Total standard cell area (µm²) | minimize |
| `core_util` | Achieved core utilization | ≤ target |
| `power` | Estimated dynamic + leakage power | minimize |
