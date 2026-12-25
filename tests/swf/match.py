#!/usr/bin/env python3
"""Compile the ActionScript 2 sources and compare them byte for byte with every movie they appear in.

    FFDEC=/path/to/ffdec.jar python3 tests/swf/match.py check      sources that records/scripts.tsv calls `matches`
    FFDEC=/path/to/ffdec.jar python3 tests/swf/match.py promote    try the decompiled text of all the others too, move
                                                                   what matches to src/actionscript/ and record it

A script counts as matching only if all its copies, in all movies, come out identical. The decompiler and the compiler
are both FFDec's; the comparison (Recompile.java) reads the byte code itself.
"""
import csv
import os
import shutil
import subprocess
import sys
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
SWF, SOURCE, RECORDS = ROOT / "analysis/swf/v5", ROOT / "src/actionscript", ROOT / "records/scripts.tsv"
MODIFIED = "trunk/popup_trunk.swf"  # changed by a fan (docs/builds.md): never a source
WORK = ROOT / "build/swf"


def rows(path):
    with open(path, newline="") as f:
        return list(csv.DictReader(f, delimiter="\t", quoting=csv.QUOTE_NONE))


def main():
    promote = sys.argv[1] == "promote"
    kinds = {r["path"]: r["identified_as"] for r in rows(ROOT / "analysis/inventory/v5.tsv")}
    copies = defaultdict(list)
    for r in rows(SWF / "index.tsv"):
        if not r["library"] and "AVM1" in kinds["RadicaGame/" + r["movie"]]:
            copies[r["stored_as"]].append((r["movie"], r["script"]))
    records = {r["swf"] + "/" + r["script"]: r for r in rows(RECORDS)}
    claimed = {k for k, r in records.items() if r["status"] in ("matches", "integrated")}
    jobs = []
    for stored, places in copies.items():
        if stored in claimed:
            source = ROOT / records[stored]["src"]
        elif promote and not stored.startswith(MODIFIED):
            source = SWF / "actionscript" / stored
        else:
            continue
        jobs += [f"{movie}\t{script}\t{source}\n" for movie, script in places]
    if claimed - set(copies):
        sys.exit(f"records name unknown scripts: {sorted(claimed - set(copies))[:5]}")
    WORK.mkdir(parents=True, exist_ok=True)
    (WORK / "jobs").write_text("".join(sorted(jobs)))
    subprocess.run(["java", "-Djava.awt.headless=true", "-Xmx6g", "-cp",
                    str(Path(os.environ["FFDEC"]).parent / "lib/ffdec_lib.jar"), str(ROOT / "tests/swf/Recompile.java"),
                    str(ROOT / "originals/v5/RadicaGame"), str(WORK / "jobs"), str(WORK / "results.tsv")], check=True)
    owner = {place: stored for stored, places in copies.items() for place in places}
    results = defaultdict(set)
    detail = {}
    for line in (WORK / "results.tsv").read_text(errors="replace").rstrip("\n").split("\n"):
        movie, script, result, why = line.split("\t", 3)
        results[owner[movie, script]].add(result)
        if result != "bytes":
            detail[owner[movie, script]] = f"{movie}: {why[:200]}"
    good = {s for s, r in results.items() if r == {"bytes"}}
    print(f"{len(good)} of {len(results)} scripts tested match in all their copies ({len(jobs)} compiled)")
    print(Counter("+".join(sorted(r)) for r in results.values()))
    broken = sorted(claimed - good)
    for s in broken[:20]:
        print(f"NO LONGER MATCHES {s}: {detail.get(s, 'not tested')}")
    if promote:
        for stored in sorted(good - claimed):
            target = SOURCE / stored
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(SWF / "actionscript" / stored, target)
            movie = copies[stored][0][0]
            records[stored] = {"swf": movie, "script": stored[len(movie) + 1:], "status": "matches",
                               "src": target.relative_to(ROOT).as_posix(), "note": ""}
        with open(RECORDS, "w") as f:
            f.write("swf\tscript\tstatus\tsrc\tnote\n")
            f.writelines("\t".join(r[k] for k in ("swf", "script", "status", "src", "note")) + "\n"
                         for _, r in sorted(records.items()))
        lines = {s: len((SWF / "actionscript" / s).read_text(errors="replace").splitlines()) for s in copies}
        print(f"matching: {len(good)} of {len(copies)} scripts, {sum(lines[s] for s in good):,} of {sum(lines.values()):,} lines")
    sys.exit(bool(broken))


if __name__ == "__main__":
    main()
