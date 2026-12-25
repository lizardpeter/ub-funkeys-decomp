#!/usr/bin/env python3
"""Turn raw Ghidra exports into the committed analysis/<build>/ layout.

    python3 tools/ghidra/publish.py <build-id> <raw-dir>

<raw-dir> holds what ExportAll.java and Decompile.java wrote:
  functions.tsv callgraph.tsv symbols.tsv strings.tsv types.h disasm.jsonl decomp-*.jsonl

Pseudocode and disassembly are grouped by original unit: from analysis/<build>/delphi/unit_ends.tsv, with names from there
and from records/units.tsv. Without unit ends (C++Builder), a function joins a unit when its nearest named neighbours on
both sides are in that unit (the linker keeps units together). The rest are grouped by 64 KB address block.

Generated output only: never hand-edit what this writes.
"""
import csv
import json
import re
import shutil
import sys
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
csv.field_size_limit(1 << 30)


def read_tsv(path):
    if not path.exists():
        return []
    with open(path, newline="") as f:
        return list(csv.DictReader(f, delimiter="\t", quoting=csv.QUOTE_NONE))


def safe(part: str) -> str:
    part = part.replace("<external>", "_external").replace("<", "_").replace(">", "_")
    return re.sub(r"[^A-Za-z0-9._+\-/ ]", "_", part).strip("/ ") or "_unnamed"


def units_of(vas, names, ends, ours):
    """Unit per address: from the ends of the units where known, else known ones and gaps enclosed by the same unit, and what
    lies between two ends in records/units.tsv."""
    if ends:
        out, i = {}, 0
        for va in sorted(vas):
            while i < len(ends) and va > ends[i][0]:
                i += 1
            if i < len(ends) and ends[i][1]:
                out[va] = ends[i][1]
        return out
    out, last, gap = {}, None, []
    for va in sorted(vas):
        unit = names.get(va, {}).get("unit")
        if not unit:
            gap.append(va)
            continue
        out[va] = unit
        if unit == last:
            out.update(dict.fromkeys(gap, unit))
        last, gap = unit, []
    known = sorted(ours.items())
    for (before, _), (end, unit) in zip(known, known[1:]):
        out.update({va: unit for va in vas if before < va <= end})
    return out


def main():
    build, raw = sys.argv[1], Path(sys.argv[2])
    out = ROOT / "analysis" / build
    names = {r["va"]: r for r in read_tsv(out / "delphi" / "functions.tsv")}

    gdir = out / "ghidra"
    gdir.mkdir(parents=True, exist_ok=True)
    for name in ("functions.tsv", "callgraph.tsv", "symbols.tsv", "strings.tsv", "types.h"):
        if (raw / name).exists():
            shutil.copyfile(raw / name, gdir / name)
    for log in raw.glob("*.log"):
        (out / "logs").mkdir(parents=True, exist_ok=True)
        shutil.copyfile(log, out / "logs" / log.name)

    ghidra = read_tsv(raw / "functions.tsv")
    decomp = {}
    for shard in sorted(raw.glob("decomp-*.jsonl")):
        for line in open(shard):
            o = json.loads(line)
            decomp[o["va"]] = o
    disasm = {}
    if (raw / "disasm.jsonl").exists():
        for line in open(raw / "disasm.jsonl"):
            o = json.loads(line)
            disasm[o["va"]] = o["asm"]

    groups = defaultdict(list)
    joined = []
    ours = {r["end"]: r["unit"] for r in read_tsv(ROOT / "records" / "units.tsv") if r["build"] == build}
    ends = [(r["end"], r["unit"] or ours.get(r["end"], "")) for r in read_tsv(out / "delphi" / "unit_ends.tsv")]
    units = units_of([g["va"] for g in ghidra], names, ends, ours)
    for g in ghidra:
        va = g["va"]
        unit = units.get(va, "")
        groups[safe(unit) if unit else f"_unattributed/{va[:4]}0000"].append((va, g))
        d = decomp.get(va)
        joined.append([
            va, g["size"], g["name"], names.get(va, {}).get("name", ""), unit, g["thunk"], g["instructions"],
            g["bytes_sha256"], "ok" if d and "c" in d else ("failed" if d else ("thunk" if g["thunk"] else "none")),
        ])

    # Only replace what this run actually produced: a missing stage must never wipe earlier results.
    if not decomp:
        print(f"{build}: no decompiler output in {raw}; keeping existing pseudocode/")
    for sub, have in (("pseudocode", bool(decomp)), ("disasm", bool(disasm))):
        if have:
            shutil.rmtree(out / sub, ignore_errors=True)
    for grp, items in groups.items():
        items.sort(key=lambda t: t[0])
        c_parts, a_parts = [], []
        for va, g in items:
            label = names.get(va, {}).get("name") or g["name"]
            head = f"// {va}  {label}\n"
            d = decomp.get(va)
            if d is not None:
                c_parts.append(head + (d.get("c") or f"// decompile failed: {d.get('error', '')}\n"))
            if va in disasm:
                a_parts.append(f"; {va}  {label}\n" + disasm[va])
        for sub, parts, ext in (("pseudocode", c_parts, ".c"), ("disasm", a_parts, ".asm")):
            if parts and (decomp if sub == "pseudocode" else disasm):
                path = out / sub / (grp + ext)
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_text(f"// GENERATED by tools/ghidra/publish.py from build {build}. Do not edit.\n\n"
                                + "\n".join(parts))

    with open(out / "functions.tsv", "w", newline="\n") as f:
        f.write("va\tsize\tghidra_name\toriginal_name\tunit\tthunk_of\tinstructions\tbytes_sha256\tdecompile\n")
        for r in sorted(joined):
            f.write("\t".join(str(x) for x in r) + "\n")

    ok = sum(1 for r in joined if r[-1] == "ok")
    print(f"{build}: {len(joined)} functions, {len(groups)} source groups, {ok} decompiled")


if __name__ == "__main__":
    main()
