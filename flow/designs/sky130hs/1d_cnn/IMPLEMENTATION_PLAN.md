# 1D CNN sky130hs Implementation Plan

## 1. RTL Readiness

- Use `CNN_1D_Core` as the top module.
- Keep `RST` active-low in constraints, testbenches, and any wrapper logic.
- Re-run lint after every RTL change:
  `verilator --lint-only --top-module CNN_1D_Core flow/designs/src/1d_cnn/*.v`
- Add a small smoke-test program that loads instruction, weight, bias, and ping/pong feature-map memories through the AXI-like write interface, starts the core, waits for `complete`, and reads back output feature maps.

## 2. OpenROAD Bring-Up

- Run a conservative macro-based pass from the repository root:
  `make -C flow DESIGN_CONFIG=designs/sky130hs/1d_cnn/config.mk`
- Use explicit run variants when comparing PPA:
  area: `make -C flow DESIGN_CONFIG=designs/sky130hs/1d_cnn/config_area.mk`
  Fmax: `make -C flow DESIGN_CONFIG=designs/sky130hs/1d_cnn/config_fmax.mk`
  balanced: `make -C flow DESIGN_CONFIG=designs/sky130hs/1d_cnn/config_both.mk`
- Start with the provided 100 ns clock period and large floorplan to prioritize a complete clean flow.
- Review these reports after synthesis and floorplan:
  `flow/reports/sky130hs/1d_cnn/base/synth_stat.txt`
  `flow/reports/sky130hs/1d_cnn/base/2_floorplan_final.rpt`
  `flow/reports/sky130hs/1d_cnn/base/6_final.rpt`

## 2.1 IO Placement

- `io.tcl` distributes non-clock top-level input/output pins across all four sides.
- The constraint groups pins in round-robin order over left, right, top, and bottom.
- The config enables `PLACE_PINS_ARGS = -annealing` so OpenROAD can improve pin positions while respecting side constraints.

## 3. Memory Strategy

- The sky130hs flow uses `flow/designs/src/1d_cnn_sky130hd/Dual_Port_BRAM_sram.v`.
- This wrapper maps only memories with `DWIDTH >= 64` to `sky130_sram_1rw1r_64x256_8`; narrower memories synthesize as logic.
- The design has these logical memories:
  instruction memory: 1 x 1024 x 64
  weight memory: 4 x 1024 x 16
  bias memory: 4 x 1024 x 16
  ping feature-map memory: 4 x 1024 x 16
  pong feature-map memory: 4 x 1024 x 16
- The 64-bit instruction memory maps exactly to four 64x256 macros.
- The 16-bit weight, bias, ping, and pong banks remain logic memories to avoid a 68-macro floorplan.
- `SYNTH_MEMORY_MAX_BITS = 16384` allows each 1024x16 inferred logic memory through synthesis.
- Total SRAM count is 4 macros.
- Confirm with simulation that no same-cycle conflicting accesses are issued to a logical memory, because the hard wrapper multiplexes the existing two-port RTL abstraction onto a 1RW1R macro.

## 4. Physical Implementation

- Once synthesis is clean, inspect macro placement. If RTLMP produces congestion, add an explicit `MACRO_PLACEMENT_TCL`.
- The config already adds `ADDITIONAL_LIBS`, `ADDITIONAL_LEFS`, and `ADDITIONAL_GDS` for `sky130_sram_1rw1r_64x256_8`.
- The config uses a custom `pdn.tcl` that connects SRAM `vdd/gnd` pins and uses a coarser mesh to reduce memory use in PDN insertion.
- If routing congestion is high, lower `PLACE_DENSITY`, increase `MACRO_PLACE_HALO`, or expand the floorplan before tightening timing.
- Area run intent:
  tighter 14000 x 10000 die, denser placement, 150 ns clock, ABC area script.
- Fmax run intent:
  larger 20000 x 15000 die, lower placement density, 20 ns clock, ABC speed script.
- Balanced run intent:
  default 16000 x 12000 die, moderate density, 100 ns clock.
- Tighten the clock gradually only after macro mapping and placement are stable.
- Track utilization, congestion, setup slack, hold slack, and max transition/capacitance after each step.

## 5. Signoff Checks

- Run final timing, DRC, antenna, LVS, and generated netlist simulation.
- Compare post-synthesis or post-route simulation against the RTL smoke test.
- Freeze the memory map and host programming sequence in a short integration note before using the block from a larger SoC wrapper.
