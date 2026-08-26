#!/usr/bin/env python3
"""Report generic synthesized resources while preserving RTL hierarchy."""

from __future__ import annotations

import argparse
import json
import os
import subprocess
import tempfile
from collections import Counter
from pathlib import Path


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser()
    parser.add_argument("--top", required=True, help="Top-level Verilog module")
    parser.add_argument("--depth", type=int, default=2, help="Maximum instance depth")
    parser.add_argument("--output", type=Path, help="Optional report output file")
    parser.add_argument(
        "--yosys",
        default=os.environ.get("YOSYS_EXE", "yosys"),
        help="Yosys executable; defaults to YOSYS_EXE or yosys on PATH",
    )
    parser.add_argument("verilog_files", nargs="+", type=Path)
    args = parser.parse_args()
    if args.depth < 0:
        parser.error("--depth must be non-negative")
    return args


def yosys_quote(value: str) -> str:
    return '"' + value.replace("\\", "\\\\").replace('"', '\\"') + '"'


def synthesize_to_json(args: argparse.Namespace, json_path: Path) -> None:
    files = " ".join(yosys_quote(str(path)) for path in args.verilog_files)
    script = "; ".join(
        [
            f"read_verilog -sv {files}",
            f"hierarchy -check -top {args.top}",
            "proc",
            "opt",
            "memory",
            "opt",
            f"write_json {yosys_quote(str(json_path))}",
        ]
    )
    try:
        subprocess.run([args.yosys, "-q", "-p", script], check=True)
    except FileNotFoundError as error:
        raise SystemExit(
            f"Yosys executable not found: {args.yosys}. "
            "Source env.sh, build the ORFS tools, or pass --yosys."
        ) from error


def summarize_primitives(modules: dict, module_name: str) -> Counter:
    total: Counter = Counter()
    for cell in modules[module_name].get("cells", {}).values():
        cell_type = cell["type"]
        if cell_type in modules:
            total.update(summarize_primitives(modules, cell_type))
        else:
            total[cell_type] += 1
    return total


def format_counter(counter: Counter) -> str:
    if not counter:
        return "-"
    return ", ".join(f"{name}={count}" for name, count in sorted(counter.items()))


def walk_instances(
    modules: dict, module_name: str, path: str, depth: int, max_depth: int
) -> list[str]:
    primitives = summarize_primitives(modules, module_name)
    lines = [
        f"{depth:>2}  {path:<48} module={module_name:<24} "
        f"leaf_cells={sum(primitives.values()):>6}  {format_counter(primitives)}"
    ]
    if depth >= max_depth:
        return lines
    for instance_name, cell in sorted(modules[module_name].get("cells", {}).items()):
        if cell["type"] in modules:
            child_path = f"{path}/{instance_name}"
            lines.extend(
                walk_instances(modules, cell["type"], child_path, depth + 1, max_depth)
            )
    return lines


def main() -> None:
    args = parse_args()
    with tempfile.TemporaryDirectory(prefix="orfs-hierarchy-report-") as temp_dir:
        json_path = Path(temp_dir) / "hierarchy.json"
        synthesize_to_json(args, json_path)
        modules = json.loads(json_path.read_text())["modules"]

    lines = [
        "# Generic synthesized hierarchy resource report",
        f"# top={args.top} max_depth={args.depth}",
        "# depth  instance_path                                    module"
        "                    resources",
        *walk_instances(modules, args.top, args.top, 0, args.depth),
        "",
    ]
    report = "\n".join(lines)
    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        args.output.write_text(report)
    print(report, end="")


if __name__ == "__main__":
    main()
