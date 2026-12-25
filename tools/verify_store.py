#!/usr/bin/env python3
"""Check a game copy against Store.xml, the update server's file list (size, CRC-32 and MD5 of each file).

    python3 tools/verify_store.py <disc-id>

Writes analysis/inventory/<disc>_verified.tsv: every file under RadicaGame/ with one of
  listed       matches its entry
  listed-crc   size and CRC-32 match, but the entry's MD5 is not a whole MD5
  MODIFIED     differs from its entry
  v1           not in the list, identical to the same file on the v1_us disc
  referenced   not in the list, named by the game's own data files (the Funkey Trunk has a separate update server)
  unlisted     none of these
"""
import hashlib
import sys
import xml.etree.ElementTree as ET
import zlib
from collections import Counter

sys.path.insert(0, str(__import__("pathlib").Path(__file__).resolve().parent / "formats"))
import rdf  # noqa: E402
from fetch_originals import fetch  # noqa: E402
from model import ROOT, config  # noqa: E402


def md5(data):
    """As the list writes it: each byte in hex without its leading zero."""
    return "".join(f"{b:X}" for b in hashlib.md5(data).digest())


def main():
    discs = {d["id"]: d for d in config()["disc"]}
    game, first = (fetch(discs[i]) / "RadicaGame" for i in (sys.argv[1], "v1_us"))
    tree = lambda top: {p.relative_to(top).as_posix().lower(): p for p in top.rglob("*") if p.is_file()}
    files, old = tree(game), tree(first)
    listed = {f.get("path").replace("\\", "/").lower(): f for f in ET.parse(game / "Store.xml").getroot()}
    names = b"\n".join(rdf.decode(p.read_bytes()).lower() for k, p in files.items() if k.endswith(".rdf"))
    rows = []
    for key, path in sorted(files.items()):
        data, entry = path.read_bytes(), listed.get(key)
        if entry is not None:
            crc = len(data) == int(entry.get("size")) and zlib.crc32(data) == int(entry.get("crc")) & 0xFFFFFFFF
            result = "MODIFIED" if not crc else "listed" if md5(data) == entry.get("hash") else \
                "listed-crc" if len(entry.get("hash")) < 16 else "MODIFIED"
        elif key in old and old[key].read_bytes() == data:
            result = "v1"
        else:
            result = "referenced" if path.name.lower().encode() in names else "unlisted"
        rows.append((path.relative_to(game).as_posix(), result))
    out = ROOT / "analysis" / "inventory" / f"{sys.argv[1]}_verified.tsv"
    out.write_text("path\tresult\n" + "".join("\t".join(r) + "\n" for r in rows))
    print(dict(Counter(r[1] for r in rows)), "missing from the copy:", sorted(set(listed) - set(files)))
    print("\n".join(f"{r[1]:10} {r[0]}" for r in rows if r[1] in ("MODIFIED", "unlisted")))


if __name__ == "__main__":
    main()
