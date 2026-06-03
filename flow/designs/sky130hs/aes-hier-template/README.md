# AES Hierarchical Template - Sky130HS

This is a separate hierarchical synthesis template for the existing AES RTL in
`flow/designs/src/aes`. It keeps the original `sky130hs/aes` flat flow intact.

## Hierarchy

| Level | Module | Purpose |
|---|---|---|
| Top | `aes_cipher_top` | AES cipher integration |
| Hardened block | `aes_key_expand_128` | Key schedule macro instantiated once by the top level |

The top-level configuration enables ORFS hierarchy with:

```make
export SYNTH_HIERARCHICAL = 1
export BLOCKS = aes_key_expand_128
```

`BLOCKS` is the user-facing module selector. Each entry must be the name of an
RTL module instantiated below the top module. To harden more modules, list them:

```make
export BLOCKS = module_a module_b
```

ORFS invokes the root `block.mk` wrapper once for each listed module. The
wrapper loads `hardened_macro/block.mk`, and ORFS injects:

```make
DESIGN_NAME     = <module>
DESIGN_NICKNAME = <parent_nickname>_<module>
```

This makes `hardened_macro/block.mk` reusable without hard-coding a module
name. The shared `hardened_macro/block.sdc` also selects the injected module
name with:

```tcl
current_design $::env(DESIGN_NAME)
```

The shared block flow caps ordinary signal routing at `met3`. Its PDN exports
`met4` power stripes as macro pins. The parent creates a `met4` ring outside
each instantiated macro and connects the exported child pins to the top-level
`met5` mesh before blocking later upper-layer signal routing over the macro body. It uses
`override export MAX_ROUTING_LAYER = met3` because the `sky130hs` platform
configuration otherwise resets that variable to `met5`.

## Routing Policy

The parent-level flow allows upper-layer detours while preserving capacity for
the PDN:

| Net type | Allowed layers | Preferred layers |
|---|---|---|
| Parent signals | `met1-met5` | `met1-met3` |
| Parent clocks | `met2-met4` | `met2-met3` |
| Parent PDN | `met1` rails and `met4-met5` stripes | `met4-met5` |

The hardened blocks use a stricter policy:

| Net type | Allowed layers | Preferred layers |
|---|---|---|
| Block signals | `met1-met3` | `met1-met3` |
| Block clocks | `met2-met3` | `met2-met3` |
| Block PDN | `met1` rails and exported `met4` stripes | `met4` |

The parent custom `pdn.tcl` creates a `met4` ring around each hardened macro
and hooks the ring and the child macro's exported `met4` power pins to the
top-level `met5` mesh.
After PDN generation, `macro_routing_blockages.tcl` adds met4/met5 routing
obstructions over the macro body. This keeps later parent-level signal routing
away from the macro internals while leaving the outside power ring accessible.
Macro signal and clock pins remain accessible on `met1-met3`.

## I/O Placement

The shared `io.tcl` script applies to both the parent design and hardened
blocks. It discovers ports dynamically, assigns them round-robin to the left,
right, top, and bottom edges, and gives each pin an evenly spaced placement
interval.

`IO_EDGE_MARGIN` reserves corner clearance in microns and defaults to `5`.
`IO_SLOT_WINDOW_RATIO` controls the allowed placement window around each ideal
pin position and defaults to `0.45`. The wider window leaves enough legal
routing tracks for grid snapping while remaining below `0.5`, so adjacent pin
windows do not overlap.

## Optional Per-Module Overrides

The shared `hardened_macro/block.mk` is intended as the default exploration
configuration. If one macro later needs different utilization, constraints, or
routing settings, create `<module>/config.mk`. ORFS automatically prefers that
file over the root `block.mk` wrapper.

For example:

```text
aes-hier-template/
├── block.mk
├── hardened_macro/
│   ├── block.mk
│   ├── block.sdc
│   ├── block_fastroute.tcl
│   └── block_pdn.tcl
└── large_datapath/
    ├── config.mk
    └── constraint.sdc
```

## Run

From `flow/`, generate the macro abstracts and run the top-level flow:

```bash
make DESIGN_CONFIG=./designs/sky130hs/aes-hier-template/config.mk build_macros
make DESIGN_CONFIG=./designs/sky130hs/aes-hier-template/config.mk
```

To run a selected module directly with the shared block configuration:

```bash
make DESIGN_CONFIG=./designs/sky130hs/aes-hier-template/block.mk \
  DESIGN_NAME=aes_key_expand_128 \
  DESIGN_NICKNAME=aes-hier-template_aes_key_expand_128
```

The top-level one-shot command also discovers `BLOCKS` and builds the macro as
needed:

```bash
make DESIGN_CONFIG=./designs/sky130hs/aes-hier-template/config.mk
```

## Rebuild After Block Policy Changes

`build_macros` reuses existing block artifacts when they are present. After
changing the block PDN, routing layers, or floorplan settings, clean the shared
block configuration before rebuilding:

```bash
make DESIGN_CONFIG=./designs/sky130hs/aes-hier-template/block.mk \
  DESIGN_NAME=aes_key_expand_128 \
  DESIGN_NICKNAME=aes-hier-template_aes_key_expand_128 \
  clean_all

make DESIGN_CONFIG=./designs/sky130hs/aes-hier-template/config.mk \
  clean_all

make DESIGN_CONFIG=./designs/sky130hs/aes-hier-template/config.mk
```
