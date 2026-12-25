#!/usr/bin/env python3
"""List the files of 5.0 that are known to be original, for the enhanced build, which loads nothing else.

    python3 tools/trusted.py

Known means: in the update server's own list (`listed`, `listed-crc`), on a version 1 disc (`v1`), or named by the original's
data files (`referenced`). The changed `popup_trunk.swf` and files that nobody can account for are left out (docs/builds.md).
"""
from model import ROOT, read_tsv

KINDS = {"swf", "jpg", "png", "gif", "mp3", "rdf"}
OUT = ROOT / "enhanced-rust" / "crates" / "game" / "src" / "originals.tsv"


def main():
    known = {r["path"] for r in read_tsv(ROOT / "analysis/inventory/v5_verified.tsv")
             if r["result"] in ("listed", "listed-crc", "v1", "referenced")}
    prefix = "RadicaGame/"
    files = {r["path"].removeprefix(prefix): r["sha256"] for r in read_tsv(ROOT / "analysis/inventory/v5.tsv")
             if r["path"].startswith(prefix)}
    rows = sorted((p, files[p]) for p in known & set(files) if p.rpartition(".")[2].lower() in KINDS)
    OUT.write_text("".join(f"{p}\t{sha}\n" for p, sha in rows), encoding="utf-8", newline="\n")
    print(f"{len(rows)} files")


if __name__ == "__main__":
    main()
