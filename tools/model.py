"""Single place that turns analysis/ + records/ into the function table everything else reads.

Status ladder (see AGENTS.md):
    located -> named -> typed -> decompiled -> compiles -> matches -> integrated

The first two come from analysis/ automatically. The rest come only from records/functions.tsv.
"""
import csv
import tomllib
from dataclasses import dataclass
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
LADDER = ["located", "named", "typed", "decompiled", "compiles", "matches", "integrated"]
csv.field_size_limit(1 << 30)


def read_tsv(path: Path):
    if not path.exists():
        return []
    with open(path, newline="") as f:
        return list(csv.DictReader(f, delimiter="\t", quoting=csv.QUOTE_NONE))


@dataclass
class Fn:
    build: str
    va: str
    size: int = 0
    name: str = ""     # original name (Delphi class.method), else Ghidra's when it is a real name
    unit: str = ""     # original source unit when known
    status: str = "located"
    src: str = ""      # authored reconstruction file, once one exists
    note: str = ""


def config():
    return tomllib.loads((ROOT / "target.toml").read_text())


def load(build: str) -> dict[str, Fn]:
    fns: dict[str, Fn] = {}
    for r in read_tsv(ROOT / "analysis" / build / "functions.tsv"):
        real = r["original_name"] or ("" if r["ghidra_name"].startswith(("FUN_", "thunk_FUN_")) else r["ghidra_name"])
        named = bool(real) and ".virtual_" not in real
        fns[r["va"]] = Fn(build, r["va"], int(r["size"] or 0), real, r["unit"], "named" if named else "located")
    for r in read_tsv(ROOT / "records" / "functions.tsv"):
        if r["build"] != build:
            continue
        if r["va"] not in fns:
            raise SystemExit(f"records/functions.tsv: {build} has no function at {r['va']}")
        f = fns[r["va"]]
        if LADDER.index(r["status"]) > LADDER.index(f.status):
            f.status = r["status"]
        f.src, f.note = r.get("src", ""), r.get("note", "")
    return fns
