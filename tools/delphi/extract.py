#!/usr/bin/env python3
"""Read class, method and unit names out of a Delphi or C++Builder executable.

    python3 tools/delphi/extract.py <build-id>

Every class with a virtual method table carries its name, parent, published methods (event handlers) and usually its
unit. Writes analysis/<build>/delphi/:
  classes.tsv    class table address, name, parent, unit, instance size
  functions.tsv  address, name, unit, kind (published = original name; virtual = class known, method name not)
  units.txt      units linked into the program, from its PACKAGEINFO resource
  unit_ends.tsv  where the code of each unit ends, in address order: its initialization and finalization code come last.
                 The unit's name if a class in it tells; others are in records/units.tsv (Delphi only)
Layout: 32-bit Delphi 3 to 2007 and the C++Builder versions sharing it.
"""
import struct
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from fetch_originals import build_path  # noqa: E402
from model import ROOT  # noqa: E402

SELF, TYPEINFO, FIELDS, METHODS, DYNAMIC, NAME, SIZE, PARENT = -76, -60, -56, -52, -48, -44, -40, -36
STANDARD = {-32: "SafeCallException", -28: "AfterConstruction", -24: "BeforeDestruction", -20: "Dispatch",
            -16: "DefaultHandler", -12: "NewInstance", -8: "FreeInstance", -4: "Destroy"}


class Image:
    def __init__(self, data):
        self.d = data
        at = struct.unpack_from("<I", data, 0x3C)[0]
        count, opt = struct.unpack_from("<H", data, at + 6)[0], struct.unpack_from("<H", data, at + 20)[0]
        self.base = struct.unpack_from("<I", data, at + 24 + 28)[0]
        self.resources = struct.unpack_from("<I", data, at + 24 + 96 + 16)[0]
        self.sections = []
        for i in range(count):
            s = at + 24 + opt + 40 * i
            vs, rva, raw, off = struct.unpack_from("<IIII", data, s + 8)
            flags = struct.unpack_from("<I", data, s + 36)[0]
            self.sections.append((self.base + rva, min(raw, vs or raw), off, bool(flags & 0x20000020)))

    def off(self, va, code=False):
        for start, size, off, ex in self.sections:
            if start <= va < start + size and (ex or not code):
                return off + va - start
        return None

    def u32(self, va):
        o = self.off(va)
        return None if o is None or o + 4 > len(self.d) else struct.unpack_from("<I", self.d, o)[0]

    def u16(self, va):
        o = self.off(va)
        return None if o is None or o + 2 > len(self.d) else struct.unpack_from("<H", self.d, o)[0]

    def name(self, va):
        """A Pascal short string holding an identifier, or None."""
        o = self.off(va) if va else None
        if o is None:
            return None
        s = self.d[o + 1:o + 1 + self.d[o]]
        ok = s and len(s) == self.d[o] and all(c == 0x5F or c in b".:<>,@$%" or chr(c).isalnum() and c < 128 for c in s)
        return s.decode() if ok and not s[:1].isdigit() else None


def unit_of(im, info):
    if not info or im.off(info) is None or im.d[im.off(info)] != 7:  # 7 = class
        return ""
    after = info + 2 + im.d[im.off(info) + 1]
    return im.name(after + 10) or ""


def find_classes(im):
    out = {}
    for start, size, off, _ in im.sections:
        for i in range(0, size - 80, 4):
            va = start + i
            if struct.unpack_from("<I", im.d, off + i)[0] != va - SELF:
                continue
            vmt = va - SELF
            name, inst = im.name(im.u32(vmt + NAME)), im.u32(vmt + SIZE)
            if name and inst and inst < 1 << 20 and im.off(im.u32(vmt - 4) or 0, code=True) is not None:
                parent = im.u32(vmt + PARENT)
                out[vmt] = [name, (im.u32(parent) or 0) if parent else 0, unit_of(im, im.u32(vmt + TYPEINFO)), inst]
    return out


def slots(im, vmt):
    """Virtual methods end where the first of the class's own tables (or its name) begins."""
    ends = [p for f in (-72, -68, -64, TYPEINFO, FIELDS, METHODS, DYNAMIC, NAME) if (p := im.u32(vmt + f)) and p >= vmt]
    end = min(ends, default=vmt)
    return [(o, im.u32(vmt + o)) for o in list(STANDARD) + list(range(0, min(end - vmt, 4096), 4))]


def published(im, vmt):
    table = im.u32(vmt + METHODS)
    count = im.u16(table) if table else 0
    at = (table or 0) + 2
    for _ in range(count or 0):
        size, code, name = im.u16(at), im.u32(at + 2), im.name(at + 6)
        if not size or not name or im.off(code or 0, code=True) is None:
            return
        yield code, name
        at += size


def units(im):
    """PACKAGEINFO: flags, required packages, then (flags byte, hash byte, zero-terminated name) per unit."""
    if not im.resources:
        return []
    root = im.off(im.base + im.resources)

    def entries(o):
        named, ids = struct.unpack_from("<HH", im.d, o + 12)
        for i in range(named + ids):
            key, to = struct.unpack_from("<II", im.d, o + 16 + 8 * i)
            if key >> 31:
                n = root + (key & 0x7FFFFFFF)
                key = im.d[n + 2:n + 2 + 2 * struct.unpack_from("<H", im.d, n)[0]].decode("utf-16-le")
            yield key, root + (to & 0x7FFFFFFF)

    for kind, o in entries(root):
        if kind != 10:  # RCDATA
            continue
        for name, o2 in entries(o):
            if name != "PACKAGEINFO":
                continue
            leaf = next(entries(o2))[1]
            rva, size = struct.unpack_from("<II", im.d, leaf)
            at = im.off(im.base + rva)
            end, p = at + size, at + 8
            for _ in range(struct.unpack_from("<I", im.d, at + 4)[0]):  # required packages: hash byte + name
                p = im.d.index(0, p + 1) + 1
            out = []
            for _ in range(struct.unpack_from("<I", im.d, p)[0] if p + 4 <= end else 0):
                p = p + 4 if not out else p
                z = im.d.index(0, p + 2)
                out.append(im.d[p + 2:z].decode("latin-1"))
                p = z + 1
            return out
    return []


def unit_ends(im, data):
    """The table of units the startup code goes through: count, address of (initialization, finalization) pairs."""
    at = struct.unpack_from("<I", data, 0x3C)[0]
    entry = im.base + struct.unpack_from("<I", data, at + 40)[0]
    code = im.off(entry)
    for i in range(code, code + 0x40):  # mov eax, table
        table = struct.unpack_from("<I", data, i + 1)[0] if data[i] == 0xB8 else 0
        count, pairs = (im.u32(table), im.u32(table + 4)) if im.off(table) else (None, None)
        if count and count < 4096 and im.off(pairs or 0):
            rows = [(im.u32(pairs + 8 * n) or 0, im.u32(pairs + 8 * n + 4) or 0) for n in range(count)]
            return sorted({max(r) for r in rows if any(r) and all(not p or im.off(p, code=True) for p in r)})
    return []


def main():
    build = sys.argv[1]
    data = build_path(build).read_bytes()
    im = Image(data)
    classes = find_classes(im)
    names = units(im)
    for c in classes.values():  # some classes carry no unit; this program names units after classes (TLogger: uLogger)
        if not c[2] and "u" + c[0][1:] in names:
            c[2] = "u" + c[0][1:]
    out = ROOT / "analysis" / build / "delphi"
    out.mkdir(parents=True, exist_ok=True)
    fns = {}
    for vmt, (name, parent, unit, _) in classes.items():
        for code, method in published(im, vmt):
            fns[code] = (f"{name}.{method}", unit, "published")
    inherited = {vmt: dict(slots(im, vmt)) for vmt in classes}

    def depth(vmt):
        n = 0
        while vmt in classes and n < 64:
            vmt, n = classes[vmt][1], n + 1
        return n

    for vmt in sorted(classes, key=lambda v: (depth(v), v)):  # parents first: the class introducing the code names it
        name, parent, unit, _ = classes[vmt]
        for o, code in inherited[vmt].items():
            if not code or im.off(code, code=True) is None or code in fns:
                continue
            fns[code] = (f"{name}.{STANDARD.get(o) or f'virtual_{o:02X}'}", unit, "virtual")
    with open(out / "classes.tsv", "w") as f:
        f.write("va\tname\tparent\tunit\tinstance_size\n")
        for vmt, (name, parent, unit, inst) in sorted(classes.items()):
            f.write(f"{vmt:08X}\t{name}\t{classes.get(parent, [''])[0]}\t{unit}\t{inst}\n")
    with open(out / "functions.tsv", "w") as f:
        f.write("va\tname\tunit\tkind\n")
        for va, row in sorted(fns.items()):
            f.write(f"{va:08X}\t" + "\t".join(row) + "\n")
    ends = unit_ends(im, data)
    with open(out / "unit_ends.tsv", "w") as f:
        f.write("end\tunit\n")
        for before, end in zip([0, *ends], ends):
            inside = {r[1] for va, r in fns.items() if before < va <= end and r[1]}
            f.write(f"{end:08X}\t{inside.pop() if len(inside) == 1 else ''}\n")
    (out / "units.txt").write_text("".join(n + "\n" for n in names))
    kinds = [r[2] for r in fns.values()]
    print(f"{build}: {len(classes)} classes, {kinds.count('published')} published and {kinds.count('virtual')} virtual "
          f"methods, {len(names)} units")


if __name__ == "__main__":
    main()
