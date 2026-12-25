#!/usr/bin/env python3
"""Compare the reconstructed reading of the USB hub with the original machine code of MegaByte.exe."""
import random
import struct
import subprocess
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from original import ROOT, Original  # noqa: E402
from model import read_tsv  # noqa: E402

COVERED = {"0040448C", "0040455C", "0040477C"}
BUILD = ROOT / "build" / "native"
FIGURE_ID, LAST_ID = 0x004A72F4, 0x0049F020
LOW = [7820, 23460, 42780, 69460, 108100, 154100, 227700, 338100, 522100, 844100]
HIGH = [19180, 37540, 60220, 91540, 136900, 190900, 277300, 406900, 642900, 1035900]


def report(values, zero):
    high = sum((v >> 8) << 2 * i for i, v in enumerate(values))
    return bytes(v & 255 for v in values) + bytes([high]) + struct.pack("<H", zero) + b"\0"


def measured(digit, zero, r):
    """A measurement that the hub would give for a digit."""
    good = [v for v in range(zero, 1023) if LOW[digit] <= (v - zero) * 100000 // (1023 - v) <= HIGH[digit]]
    return r.choice(good)


def reports():
    r = random.Random(3)
    out = []
    for number in range(1000):  # every figure there can be, with the right check digit
        digits = [number % 10, number // 10 % 10, number // 100]
        zero = r.choice([10, 12, 20, 30])
        out.append((number, report([measured(d, zero, r) for d in (*digits, sum(digits) % 10)], zero)))
    out += [(None, report([r.randrange(1024) for _ in range(4)], r.choice([0, 9, 10, 11, 50, 700, 1023, 65535])))
            for _ in range(6000)]
    out += [(None, report([v] * 4, zero)) for v in range(1024) for zero in (0, *range(10, 40))]
    out += [(None, r.randbytes(8)) for _ in range(3000)]
    return out


class Hub(Original):
    def __init__(self):
        super().__init__("MegaByte_v5")
        o = self
        # Showing the text in the program's own window: the AnsiString for it, its end, and the label
        o.replace(0x00496574, lambda string, *_: string)
        o.replace(0x004965E8, lambda *_: 0)
        o.replace(0x0043AB3C, lambda *_: 0)
        self.sent = []
        application = o.alloc(bytes(0x100))  # the message names the program's window, which does not exist here
        o.uc.mem_write(o.u32(0x004A6BA0), struct.pack("<I", application))
        form = o.alloc(bytes(0x400))
        o.uc.mem_write(o.u32(0x004A6B9C), struct.pack("<I", form))
        o.call(0x0040448C)
        self.free = self.top

    def w_FindWindowA(self, kind, title):
        return 0x1234

    def w_SendMessageA(self, window, message, sender, data):
        kind, size, text = struct.unpack("<III", self.read(data, 12))
        assert (window, message, kind) == (0x1234, 0x4A, 0x0E321AB2)
        raw = self.read(text, size)
        assert raw.endswith(b"\0")
        self.sent.append(raw[:-1].decode())
        return 0

    def figure(self, data):
        self.uc.mem_write(LAST_ID, bytes(4))
        self.top = self.free  # nothing from the report before is needed again
        result = self.call(0x0040455C, 0, 0, 0, self.alloc(data))
        return f"{result} {self.u32(FIGURE_ID)} {self.u32(LAST_ID)}"

    def texts(self):
        self.sent = []
        for message in range(1, 6):
            self.call(0x0040477C, 0, 0, 0, message)
        return " ".join(self.sent)


def main():
    claimed = {r["va"] for r in read_tsv(ROOT / "records" / "functions.tsv")
               if r["build"] == "MegaByte_v5" and r["status"] in ("matches", "integrated")}
    if claimed - COVERED:
        sys.exit(f"records claim more than the tests show: {sorted(claimed - COVERED)}")
    BUILD.mkdir(parents=True, exist_ok=True)
    source = ROOT / "src/native/megabyte"
    subprocess.run(["g++", "-O2", "-Wall", "-Wextra", f"-I{source}", "-o", str(BUILD / "hub"), str(ROOT / "tests/native/hub.cpp"),
                    str(source / "Calcid.cpp"), str(source / "Sendmsg.cpp")], check=True)
    tests = reports()
    ours = subprocess.run([str(BUILD / "hub")], input=b"".join(d for _, d in tests), capture_output=True,
                          check=True).stdout.decode().splitlines()
    hub, bad, known, texts = Hub(), 0, 0, {}
    for (number, data), line in zip(tests, ours, strict=True):
        theirs = hub.figure(data)
        found = theirs.split()[1]
        if found not in texts:
            texts[found] = hub.texts()
        theirs += " " + texts[found]
        known += number is not None and theirs.startswith(f"1 {number} ")
        if theirs != line:
            bad += 1
            if bad <= 10:
                print(f"DIFFERENT {data.hex()}: original {theirs}, ours {line}")
    print(f"{len(tests) - bad} of {len(tests)} reports identical; the original recognised {known} of 1000 figures")
    sys.exit(bad > 0 or known < 1000)


if __name__ == "__main__":
    main()
