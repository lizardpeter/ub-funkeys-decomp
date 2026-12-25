#!/usr/bin/env python3
"""Decompile the code of every Flash movie of one disc with FFDec into analysis/swf/<disc>/.

    FFDEC=/path/to/ffdec.jar python3 tools/swf/export.py <disc-id>

  index.tsv        every script of every movie: movie, script, sha256 of its text, the file holding that text, library
  actionscript/    each distinct script once. The movies share most classes, so copies are only listed in the index.
Classes under mx/ are Macromedia's components: listed in the index, text not stored.
"""
import hashlib
import os
import shutil
import subprocess
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from fetch_originals import fetch  # noqa: E402
from model import ROOT, config  # noqa: E402

LIBRARIES = {"mx": "Macromedia components", "org/as2lib": "as2lib"}


def main():
    disc = sys.argv[1]
    game = fetch(next(d for d in config()["disc"] if d["id"] == disc)) / "RadicaGame"
    out, work = ROOT / "analysis" / "swf" / disc, ROOT / ".work" / "swf" / disc
    shutil.rmtree(work, ignore_errors=True)
    movies = sorted(p.relative_to(game).as_posix() for p in game.rglob("*.swf"))
    exported = {}
    for folder in sorted({str(Path(m).parent) for m in movies}):
        # One flat folder per run: FFDec does not look into subfolders
        dest, inside = work / folder / "_out", sorted(m for m in movies if str(Path(m).parent) == folder)
        dest.mkdir(parents=True)
        run = subprocess.run(["java", "-Djava.awt.headless=true", "-Xmx4g", "-jar", os.environ["FFDEC"], "-format",
                              "script:as", "-export", "script", str(dest), str(game / folder)],
                             capture_output=True, text=True)
        if run.returncode or "Export finished" not in run.stdout:
            sys.exit(f"FFDec failed on {folder}\n{run.stdout[-2000:]}{run.stderr[-2000:]}")
        for m in inside:
            exported[m] = dest / Path(m).name
    lost = {p for p in work.rglob("*.as")} - {p for b in exported.values() for p in b.rglob("*.as")}
    if lost:
        sys.exit(f"{len(lost)} exported scripts belong to no movie, for example {min(lost)}")
    shutil.rmtree(out, ignore_errors=True)
    rows, stored = [], {}
    for movie, base in exported.items():
        for path in sorted(base.rglob("*.as")):
            script = path.relative_to(base).as_posix().removeprefix("scripts/")
            text = path.read_bytes().replace(b"\r\n", b"\n")
            sha = hashlib.sha256(text).hexdigest()
            cls = script.removeprefix("__Packages/")
            library = next((n for p, n in LIBRARIES.items() if cls.startswith(p + "/")), "")
            if sha not in stored:
                stored[sha] = "" if cls.startswith("mx/") else f"{movie}/{script}"
                if stored[sha]:
                    target = out / "actionscript" / stored[sha]
                    target.parent.mkdir(parents=True, exist_ok=True)
                    target.write_bytes(text)
            rows.append((movie, script, sha, stored[sha], library))
    with open(out / "index.tsv", "w") as f:
        f.write("movie\tscript\tsha256\tstored_as\tlibrary\n")
        f.writelines("\t".join(r) + "\n" for r in rows)
    print(f"{len(movies)} movies, {len({r[0] for r in rows})} with code, {len(rows)} scripts, {len(stored)} distinct")


if __name__ == "__main__":
    main()
