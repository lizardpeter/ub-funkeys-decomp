#!/usr/bin/env python3
"""List every file of an unpacked game folder with its size, sha256 and what it really is (from its bytes).

    python3 tools/inventory.py <game-folder> [--targets]

Writes analysis/inventory/files.tsv. --targets prints target.toml entries for the executables and movies instead.
Reads files only; nothing is executed.
"""
import hashlib
import re
import struct
import sys
import zlib
from collections import Counter
from datetime import datetime, timezone
from pathlib import Path

from model import ROOT

MACHINE = {0x14C: "x86", 0x8664: "x64", 0x1C0: "ARM", 0xAA64: "ARM64"}
MAGIC = [(b"PK\x03\x04", "zip"), (b"MSCF", "cabinet"), (b"ISc(", "InstallShield cabinet"),
         (b"\xD0\xCF\x11\xE0\xA1\xB1\x1A\xE1", "OLE compound (MSI or similar)"), (b"Rar!", "rar"),
         (b"7z\xBC\xAF\x27\x1C", "7z"), (b"\x89PNG", "png"), (b"\xFF\xD8\xFF", "jpeg"), (b"GIF8", "gif"),
         (b"BM", "bmp"), (b"FLV\x01", "flv"), (b"ID3", "mp3"), (b"OggS", "ogg"), (b"SQLite format 3", "sqlite")]


def pe(b):
    at = struct.unpack_from("<I", b, 0x3C)[0]
    if b[at:at + 4] != b"PE\0\0":
        return None
    machine, nsec, stamp, _, _, opt, flags = struct.unpack_from("<HHIIIHH", b, at + 4)
    o = at + 24
    wide = struct.unpack_from("<H", b, o)[0] == 0x20B
    linker = f"{b[o + 2]}.{b[o + 3]}"
    dirs = o + (112 if wide else 96)
    count = struct.unpack_from("<I", b, dirs - 4)[0]
    rva = lambda i: struct.unpack_from("<I", b, dirs + 8 * i)[0] if i < count else 0
    names = [b[o + opt + 40 * i:][:8].rstrip(b"\0").decode("latin-1") for i in range(nsec)]
    parts = ["PE dll" if flags & 0x2000 else "PE exe", MACHINE.get(machine, hex(machine)),
             ".NET" if rva(14) else "native", f"linker {linker}",
             f"built {datetime.fromtimestamp(stamp, timezone.utc):%Y-%m-%d}", "sections " + " ".join(names)]
    pdb = re.search(rb"RSDS.{20}([^\0]{1,260})\0|NB10.{12}([^\0]{1,260})\0", b, re.S)
    if pdb:  # file name only: the folder can name a person
        parts.append("pdb " + re.split(r"[\\/]", (pdb[1] or pdb[2]).decode("latin-1"))[-1])
    return ", ".join(parts)


def swf(b):
    """Flash movie: version, and which virtual machine its code needs."""
    if b[:3] == b"CWS":
        body = zlib.decompress(b[8:])
    elif b[:3] == b"FWS":
        body = b[8:]
    else:
        return f"swf v{b[3]}, LZMA"
    p = (5 + 4 * (body[0] >> 3) + 7) // 8
    fps, frames = body[p + 1] + body[p] / 256, struct.unpack_from("<H", body, p + 2)[0]
    p += 4
    as2 = as3 = 0
    while p + 2 <= len(body):
        head = struct.unpack_from("<H", body, p)[0]
        code, n, p = head >> 6, head & 63, p + 2
        if n == 63:
            n, p = struct.unpack_from("<I", body, p)[0], p + 4
        as2 += code in (12, 59) or code == 39 and b"\x96" in body[p:p + n]
        as3 += code in (72, 82)
        p += n
        if code == 0:
            break
    vm = "AVM2" if as3 else "AVM1" if as2 else "no code"
    return f"swf v{b[3]}, {vm}, {frames} frames, {fps:g} fps"


def identify(b):
    try:
        if b[:2] == b"MZ" and len(b) > 0x40:
            return pe(b) or "DOS exe"
        if b[:3] in (b"FWS", b"CWS", b"ZWS"):
            return swf(b)
    except (struct.error, zlib.error, IndexError, ValueError, OverflowError) as e:
        return f"damaged {b[:3]!r}: {e}"
    if b[:4] == b"RIFF":
        return "riff " + b[8:12].decode("latin-1").strip().lower()
    for magic, name in MAGIC:
        if b.startswith(magic):
            return name
    head = b[:4096]
    if not head:
        return "empty"
    if b"\0" not in head and sum(c < 9 for c in head) == 0 and sum(c > 126 for c in head) < len(head) / 4:
        return "xml" if head.lstrip(b"\xEF\xBB\xBF \r\n\t").startswith(b"<") else "text"
    return "data " + b[:8].hex()


def main():
    top = Path(sys.argv[1]).resolve()
    rows = []
    for f in sorted(top.rglob("*")):
        if f.is_symlink() or not f.is_file():
            continue
        b = f.read_bytes()
        rows.append((f.relative_to(top).as_posix(), len(b), hashlib.sha256(b).hexdigest(), identify(b)))
    if "--targets" in sys.argv:
        for path, size, sha, what in rows:
            table = "build" if what.startswith("PE") else "swf" if what.startswith("swf") and "no code" not in what else ""
            if table:
                ident = re.sub(r"\W+", "_", path.rsplit(".", 1)[0]).strip("_")
                kind = 'kind = "retail"\n' if table == "build" else ""
                print(f'# {what}\n[[{table}]]\nid = "{ident}"\n{kind}analyze = false\nkey = "{path}"\n'
                      f'size = {size}\nsha256 = "{sha}"\n')
        return
    out = ROOT / "analysis" / "inventory" / "files.tsv"
    out.parent.mkdir(parents=True, exist_ok=True)
    clean = lambda s: str(s).replace("\t", " ").replace("\n", " ")
    out.write_text("path\tsize\tsha256\tidentified_as\n" + "".join("\t".join(map(clean, r)) + "\n" for r in rows))
    for what, n in Counter(r[3].split(",")[0].split(" ")[0] for r in rows).most_common():
        print(f"{n:6} {what}")


if __name__ == "__main__":
    main()
