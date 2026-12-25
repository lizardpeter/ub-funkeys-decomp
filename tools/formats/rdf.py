#!/usr/bin/env python3
"""Read and write the game's .rdf data files (docs/rdf.md).

    python3 tools/formats/rdf.py decode <in.rdf> [<out.xml>]
    python3 tools/formats/rdf.py encode <in.xml> <out.rdf> [--v1]
    python3 tools/formats/rdf.py check <folder>       every .rdf below it must survive decode + encode unchanged
"""
import base64
import sys
from pathlib import Path

KEY = bytes.fromhex("797F9544326CE588")
MAGIC = bytes.fromhex("FF00FFACEB")  # starts a version 2 file; version 1 is Base64 text


def xor(data):
    return bytes(c ^ KEY[i % 8] for i, c in enumerate(data))


def decode(contents):
    """.rdf file contents, either version, to XML bytes."""
    raw = contents[5:] if contents.startswith(MAGIC) else base64.b64decode(contents)
    if not raw or len(raw) % 8:
        raise ValueError(f"length {len(raw)} is not a multiple of 8")
    plain = xor(raw)
    used = plain[-1]  # bytes of the last block that are data
    if used > 7 or any(plain[len(plain) - 8 + used:-1]):
        raise ValueError("bad last block")
    return plain[:len(plain) - 8 + used]


def encode(xml, version=2):
    """XML bytes to .rdf file contents."""
    used = len(xml) % 8
    raw = xor(xml + bytes(7 - used) + bytes([used]))
    return MAGIC + raw if version == 2 else base64.b64encode(raw)


def main():
    mode, source = sys.argv[1], Path(sys.argv[2])
    if mode == "check":
        files = sorted(source.rglob("*.rdf"))
        bad = 0
        for f in files:
            original = f.read_bytes()
            try:
                xml = decode(original)
                version = 2 if original.startswith(MAGIC) else 1
                ok = encode(xml, version) == (original if version == 2 else b"".join(original.split()))
            except ValueError as e:
                xml, ok = b"", False
                print(f"{f}: {e}")
            bad += not ok
            print(f"{'ok ' if ok else 'BAD'} {len(xml):8} {f.name}")
        sys.exit(1 if bad or not files else 0)
    data = decode(source.read_bytes()) if mode == "decode" else \
        encode(source.read_bytes(), 1 if "--v1" in sys.argv else 2)
    if len(sys.argv) > 3:
        Path(sys.argv[3]).write_bytes(data)
    else:
        sys.stdout.buffer.write(data)


if __name__ == "__main__":
    main()
