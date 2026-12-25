#!/usr/bin/env python3
"""Turn the interpreter's test program into byte code with our own compiler, or check that this was done.

    python3 enhanced-rust/tests/language.py [check]
"""
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "tools" / "swf"))
from as2c import compile_script  # noqa: E402

HERE = ROOT / "enhanced-rust" / "crates" / "script" / "tests"


def main():
    code = compile_script((HERE / "language.as").read_text(encoding="utf-8"), 8)
    out = HERE / "language.bin"
    if sys.argv[1:] == ["check"]:
        return 0 if out.read_bytes() == code else "language.bin is out of date"
    out.write_bytes(code)
    print(f"{len(code)} bytes")


if __name__ == "__main__":
    sys.exit(main())
