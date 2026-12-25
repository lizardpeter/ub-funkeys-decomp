#!/usr/bin/env python3
"""Compare the reconstructed uCrypt and LbCipher with the original machine code, on real game files and made-up input."""
import random
import struct
import subprocess
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from original import ROOT, Original, Raised, path  # noqa: E402
from model import read_tsv  # noqa: E402

sys.path.insert(0, str(ROOT / "tools" / "formats"))
import rdf  # noqa: E402

# Functions these cases run; records/functions.tsv may call only these `matches`
COVERED = {"00406A88", "004069DC", "00483E08", "00483EE4", "0048508C", "00485544", "00486670", "0048685C"}
BUILD = ROOT / "build" / "native"
ENCRYPT, DECRYPT, LOAD, SAVE = range(4)


def cases():
    r = random.Random(1)
    key = bytes.fromhex("2D200104060205160F33702B41012D01")
    out = [("game key", op, key + block) for op in (0, 1) for block in (bytes(8), b"\xFF" * 8, b"<users/>")]
    out += [(f"random key {i}", i & 1, r.randbytes(24)) for i in range(12)]
    for folder in ("originals/v5/RadicaGame/data/system", ".work/originals/v1_us/files/RadicaGame/data/system"):
        for p in sorted((ROOT / folder).glob("*.rdf")):
            raw = p.read_bytes()
            text = rdf.decode(raw).decode("utf-8-sig", "replace")
            out += [(f"load {folder[:12]} {p.name}", LOAD, raw), (f"save {p.name}", SAVE, text.encode("utf-16-le"))]
    texts = ["", "a", "1234567", "12345678", "a\rb\nc\r\nd\n\ne\r\n", "\r\n", "a\vb\fc", "a\u2028b\u2029c", "caf\u00e9 \u20ac",
             "smile \U0001F600", "end\0hidden", "\ufeffmark"]
    for t in texts:
        wide = t.encode("utf-16-le")
        out += [(f"save {t!r}", SAVE, wide), (f"load {t!r}", LOAD, rdf.encode(t.encode())),
                (f"load mark {t!r}", LOAD, rdf.encode(b"\xEF\xBB\xBF" + t.encode())),
                (f"load v1 {t!r}", LOAD, rdf.encode(t.encode(), 1) + b"\r\n")]
    out += [(f"save random {n}", SAVE, r.randbytes(2 * n)) for n in range(1, 40)]
    bad = [b"\xC3", b"\xE2\x82", b"\xE2x\x80", b"\x80", b"ok\xFF\x80\x80", b"\xF0\x9F\x98\x80"]
    out += [(f"load damaged {b.hex()}", LOAD, rdf.encode(b, v) + (b"\r\n" if v == 1 else b"")) for b in bad for v in (1, 2)]
    whole = rdf.encode(b"<a>" + b"x" * 40 + b"</a>")
    out += [(f"load cut to {n}", LOAD, whole[:n]) for n in range(5, len(whole))]
    return out


def last_block_is_wild(op, data):
    """The final byte says how much of the block to keep. Above 8 the original writes out its own stack: no fixed answer."""
    if op != LOAD:
        return False
    if data.startswith(rdf.MAGIC):
        n = len(data) // 8  # the original counts blocks from the size of the whole file, header included
        last = data[5 + 8 * n - 8:5 + 8 * n] if n else b""
    else:
        raw = rdf.base64.b64decode(data[:-2])
        last = raw[-8:]
    return len(last) == 8 and last[7] ^ rdf.KEY[7] > 8


def original_results(tests):
    o = Original("UBFunkeys_v5")
    crypt = o.call(0x004864EC, 0x004864BC, 1, 0)
    ready = o.snapshot()
    for _, op, data in tests:
        o.restore(ready)
        o.folders = {path(".").rpartition("\\")[0]}
        try:
            if op in (ENCRYPT, DECRYPT):
                context, block = o.alloc(bytes(0x1048)), o.alloc(data[16:])
                o.call(0x00483E08, o.alloc(data[:16]), context)
                o.call(0x00483EE4, context, block, 1 - op)
                yield 1, o.read(context, 0x1048) + o.read(block, 8)
            elif op == LOAD:
                o.files[path("f")] = bytearray(data)
                slot = o.alloc(bytes(4))
                ok = o.call(0x00486670, crypt, o.widestring("f"), slot) & 0xFF
                yield ok, o.read_widestring(o.u32(slot)).encode("utf-16-le", "surrogatepass")
            else:
                text = o.alloc(struct.pack("<I", len(data)) + data + b"\0\0") + 4 if data else 0
                ok = o.call(0x0048685C, crypt, o.widestring("f"), text) & 0xFF
                yield ok, bytes(o.files[path("f")])
        except Raised:  # both methods catch every exception and return False
            yield 0, b""


def recon_results(tests):
    BUILD.mkdir(parents=True, exist_ok=True)
    subprocess.run(["fpc", "-B", "-v0", "-l-", "-O2", f"-FU{BUILD}", f"-Fu{ROOT / 'src/native'}", f"-Fu{ROOT / 'src/native/lib'}",
                    f"-Fi{ROOT / 'src/native/lib'}", f"-o{BUILD / 'recon'}", str(ROOT / "tests/native/recon.pas")], check=True)
    (BUILD / "cases").write_bytes(b"".join(struct.pack("<BI", op, len(d)) + d for _, op, d in tests))
    subprocess.run([str(BUILD / "recon"), str(BUILD / "cases"), str(BUILD / "results")], check=True)
    raw, at = (BUILD / "results").read_bytes(), 0
    while at < len(raw):
        ok, n = struct.unpack_from("<BI", raw, at)
        yield ok, raw[at + 5:at + 5 + n]
        at += 5 + n


def main():
    claimed = {r["va"] for r in read_tsv(ROOT / "records" / "functions.tsv")
               if r["status"] in ("matches", "integrated") and "test_program" not in r["note"] and r["build"] == "UBFunkeys_v5"}
    if claimed - COVERED:
        sys.exit(f"records claim more than the tests show: {sorted(claimed - COVERED)}")
    everything = cases()
    tests = [t for t in everything if not last_block_is_wild(t[1], t[2])]
    bad = 0
    for (name, _, _), a, b in zip(tests, original_results(tests), recon_results(tests), strict=True):
        if a[0] != b[0] or a[0] and a[1] != b[1]:
            bad += 1
            print(f"DIFFERENT {name}: original {a[0]} {a[1][:60]!r}, ours {b[0]} {b[1][:60]!r}")
    print(f"{len(tests) - bad} of {len(tests)} cases identical, {len(everything) - len(tests)} skipped (no fixed answer)")
    sys.exit(bad > 0)


if __name__ == "__main__":
    main()
