#!/usr/bin/env python3
"""Compile the ActionScript 2 sources and compare them byte for byte with every movie they appear in.

    FFDEC=/path/to/ffdec.jar python3 tests/swf/match.py check      sources that records/scripts.tsv calls `matches`
    FFDEC=/path/to/ffdec.jar python3 tests/swf/match.py promote    also decompile all the others, move what matches to
                                                                   src/actionscript/ and record it

A script counts as matching only if all its copies, in all movies, come out identical. FFDec only takes the byte code out
of the movies (Extract.java); decompiler and compiler are ours (tools/swf/as2d.py, tools/swf/as2c.py; docs/as2c.md).
"""
import csv
import os
import subprocess
import sys
import threading
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "tools/swf"))
from as2c import compile_script  # noqa: E402
from as2d import decompile  # noqa: E402

SWF, SOURCE, RECORDS = ROOT / "analysis/swf/v5", ROOT / "src/actionscript", ROOT / "records/scripts.tsv"
MODIFIED = "trunk/popup_trunk.swf"  # changed by a fan (docs/builds.md): never a source
WORK = ROOT / "build/swf"


def rows(path):
    with open(path, newline="") as f:
        return list(csv.DictReader(f, delimiter="\t", quoting=csv.QUOTE_NONE))


def originals():
    """Byte code of every ActionScript 1 and 2 script: (movie, script) -> (Flash version, bytes)."""
    WORK.mkdir(parents=True, exist_ok=True)
    movies = sorted(r["path"].removeprefix("RadicaGame/") for r in rows(ROOT / "analysis/inventory/v5.tsv")
                    if "AVM1" in r["identified_as"])
    (WORK / "movies").write_text("".join(m + "\n" for m in movies))
    subprocess.run(["java", "-Djava.awt.headless=true", "-Xmx6g", "-cp",
                    str(Path(os.environ["FFDEC"]).parent / "lib/ffdec_lib.jar"), str(ROOT / "tests/swf/Extract.java"),
                    str(ROOT / "originals/v5/RadicaGame"), str(WORK / "movies"), str(WORK / "original.tsv")], check=True)
    out = {}
    with open(WORK / "original.tsv") as f:
        for line in f:
            movie, script, version, code = line.rstrip("\n").split("\t")
            out[movie, script] = int(version), bytes.fromhex(code)
    return out


def problem(source, places, code):
    """Why the source does not give the byte code of all these places, or None."""
    compiled = {}
    for place in places:
        if place not in code:
            return f"{place}: no byte code"
        version, original = code[place]
        if version not in compiled:
            try:
                compiled[version] = compile_script(source, version)
            except Exception as e:  # any failure is a mismatch, and is reported
                return f"{place}: {type(e).__name__}: {e}"
        # The end marker is not a part of the code: some scripts have none
        if original not in (compiled[version], compiled[version][:-1]):
            return f"{place}: different code"
    return None


def main():
    promote = sys.argv[1] == "promote"
    code = originals()
    copies = defaultdict(list)
    for r in rows(SWF / "index.tsv"):
        if not r["library"] and (r["movie"], r["script"]) in code:
            copies[r["stored_as"]].append((r["movie"], r["script"]))
    records = {r["swf"] + "/" + r["script"]: r for r in rows(RECORDS)}
    claimed = {k for k, r in records.items() if r["status"] in ("matches", "integrated")}
    if claimed - set(copies):
        sys.exit(f"records name unknown scripts: {sorted(claimed - set(copies))[:5]}")
    good, why = set(), {}
    for stored, places in copies.items():
        if stored in claimed:
            why[stored] = problem((ROOT / records[stored]["src"]).read_text(errors="surrogateescape"), places, code)
        elif promote and not stored.startswith(MODIFIED):
            version, original = code[places[0]]
            try:
                source = decompile(original, version)
            except Exception as e:
                why[stored] = f"{places[0]}: decompiler: {type(e).__name__}: {e}"
                continue
            why[stored] = problem(source, places, code)
            if why[stored] is None:
                target = SOURCE / stored
                target.parent.mkdir(parents=True, exist_ok=True)
                target.write_text(source, errors="surrogateescape")
                movie = places[0][0]
                records[stored] = {"swf": movie, "script": stored[len(movie) + 1:], "status": "matches",
                                   "src": target.relative_to(ROOT).as_posix(), "note": ""}
        else:
            continue
        if why[stored] is None:
            good.add(stored)
    tested = sum(len(copies[s]) for s in why)
    print(f"{len(good):,} of {len(why):,} scripts tested match in all their copies ({tested:,} copies compared)")
    for s in sorted(set(why) - good - claimed):
        print(f"does not match yet: {s}: {why[s][:200]}")
    broken = sorted(claimed - good)
    for s in broken[:20]:
        print(f"NO LONGER MATCHES {s}: {why[s][:200]}")
    if promote:
        with open(RECORDS, "w") as f:
            f.write("swf\tscript\tstatus\tsrc\tnote\n")
            f.writelines("\t".join(r[k] for k in ("swf", "script", "status", "src", "note")) + "\n"
                         for _, r in sorted(records.items()))
    global result
    result = bool(broken)


if __name__ == "__main__":
    # Long chains of + and else-if are deeply nested
    result = True
    sys.setrecursionlimit(100000)
    threading.stack_size(1 << 29)
    t = threading.Thread(target=main)
    t.start()
    t.join()
    sys.exit(result)
