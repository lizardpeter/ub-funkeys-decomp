#!/usr/bin/env python3
"""Compare the reconstructed units around the game's messages and files with the original machine code.

Both sides get the same files and the same messages. XML, timers and Flash Player are stand-ins on both sides
(docs/verification.md); everything else in the original runs as it is.
"""
import base64
import random
import shutil
import struct
import subprocess
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from original import ROOT, Original, Raised, path  # noqa: E402
import fakexml  # noqa: E402
from model import read_tsv  # noqa: E402

sys.path.insert(0, str(ROOT / "tools" / "formats"))
import rdf  # noqa: E402

COVERED = {"004869D4", "004869A0", "00486B50", "00486AF0", "00486CB4", "00486C54", "00486DB0", "00486EC4", "00486F80",
           "0048716C", "0048734C", "00487444", "004BFB44", "004BFCB0", "004C0300", "004C0960", "004C081C", "004C04FC",
           "004C0688", "004C09DC", "004C0C5C", "004C0CFC", "0049944C", "0049959C", "004994E8", "004994B8", "004BC90C",
           "004C00B8", "004C4B20", "004C4D10", "004C5860", "004C4D98", "004C58C4", "004C58EC", "004C58F4", "004C5914",
           "004C592C", "004C5988", "004875A8", "0048772C", "004877D0", "004C2E7C", "004C3280", "004C372C", "004C394C",
           "004C3C50", "004C3FC4", "004C1C30", "004BFE64", "004BFF78"}
BUILD = ROOT / "build" / "native"
(CRC, SAVE_LIST, LOAD_LIST, REPLACE, PERCENT, URL, BASE64_URL, SAVE_BASE64, LOAD_BASE64, TAGS, SETTINGS, SESSION, LIST, OS,
 XML) = range(15)
PROLOG = '<?xml version="1.0" encoding="UTF-8"?>'
HOME = "C:\\Game"
APP_PATH, EXE_BUILD, FILES_BUILD, FLASH_LOG = 0x004CDCD4, 0x004CDCDC, 0x004CDCE0, 0x004CE098

wide = lambda s: s.encode("utf-16-le", "surrogatepass")


def folders(*names):
    return [n.encode() for n in names]


def commands(text):
    return b"R" + wide(f"{PROLOG}<commands>{text}</commands>")


def cases():
    r = random.Random(2)
    out = [("crc empty", CRC, [b""]), ("crc abc", CRC, [b"abc"]), ("crc random", CRC, [r.randbytes(5000)])]
    for n in (*range(0, 40), 100, 1000, 0xC000 - 8, 0xC000, 60000):
        text = "".join(chr(r.randrange(33, 127)) for _ in range(n)).encode()
        out.append((f"save list {n}", SAVE_LIST, [text]))
    out += [(f"load list {n}", LOAD_LIST, [b"\0" + r.randbytes(n)]) for n in (0, 7, 8, 9, 16, 24, 64, 800, 0xC000, 0xC008)]
    words = ["", "a", "<level_data>", "<level_data><![CDATA[", "x<level_data>y<level_data>", "caf\u00e9 \u4e2d", "aa"]
    out += [(f"replace {a!r} {b!r} {c!r}", REPLACE, [wide(a), wide(b), wide(c)]) for a in words for b in words
            for c in ("", "NEW")]
    numbers = [(0, 100), (1, 3), (2, 3), (1, 8), (50, 100), (100, 100), (150, 100), (5, 0), (0, 0), (1, 1000000),
               (0xFFFFFFFF, 0xFFFFFFFF), (0xFFFFFFFF, 1), (1, 0xFFFFFFFF), (1, 200), (3, 200), (1, 20000), (3, 20000)]
    numbers += [(r.randrange(10 ** r.randrange(1, 10)), r.randrange(1, 10 ** r.randrange(1, 10))) for _ in range(150)]
    out += [(f"percent {a}/{b} {d}", PERCENT, [str(a).encode(), str(b).encode(), str(d).encode(), b"."])
            for a, b in numbers for d in (0, 1, 2, 3)]
    out += [("url all", URL, [bytes(range(1, 256))]), ("url empty", URL, [b""]), ("url", URL, [b"/usergames/a b/top 10%"])]
    for n in (*range(0, 12), 300):
        data = r.randbytes(n)
        out += [(f"base64 url {n}", BASE64_URL, [data]), (f"load base64 {n}", LOAD_BASE64, [data, b"f"]),
                (f"save base64 {n}", SAVE_BASE64, [base64.b64encode(data), b"f"])]
    out += [("load base64 missing", LOAD_BASE64, [b"x", b"none"]), ("save base64 nowhere", SAVE_BASE64, [b"YWJj", b"none\\f"])]
    for text in ("<a/>", '<a b="1" C="x &amp; &quot;y&quot;"/>', "<a>text &lt; more</a>", "<a><b/>mixed<c d='1'/></a>",
                 '<level id="7" tnurl="http://x/y.jpg"><level_data>abc</level_data></level>', "<a><![CDATA[<x>]]></a>"):
        for attribute, value in (("", ""), ("tnurl", "misc/x.jpg"), ("c", "new"), ("B", "2")):
            out += [(f"tags {text} {attribute} {f}", TAGS, [wide(text), f, attribute.encode(), wide(value)])
                    for f in (b"0", b"1")]
    out += [(f"os {n}", OS, [str(n).encode()]) for n in range(9)]
    out += [(f"list {a} {b}", LIST, [a, b"Store.xml", b]) for a in (b"", b"update", b"update\\") for b in (b"", b"http://a", b"http://a/")]
    configs = [(ROOT / f"originals/v5/RadicaGame/data/system/config.rdf").read_bytes(), rdf.encode(b"<config/>"), b"damaged",
               rdf.encode(b"<config><host value='a'/><host/><store value='late'/></config>"), rdf.encode(b"not xml"),
               rdf.encode(b"<c><store value='s'/><trunkstore value='t'/><host1 value='h'/><Host value='no'/></c>")]
    for i, c in enumerate(configs):
        out.append((f"settings {i}", SETTINGS, [*folders("data\\", "data\\system\\"), b"data\\system\\config.rdf", c, b""]))
    out += [("settings none", SETTINGS, [b""])]
    out += sessions(r)
    out += [(f"xml {t[:40]!r}", XML, [wide(t)]) for t in xml_texts(r)]
    return out


def sessions(r):
    loaded, ready = commands("<loaded/>"), b"Y"
    users = rdf.encode(b"<users><user name='Ann'/></users>")
    tree = [*folders("data\\", "data\\system\\", "data\\Ann\\"), b"data\\system\\users.rdf", users, b"data\\Ann\\save.rdf",
            rdf.encode(b"<save level='3'><crib>x &amp; y</crib></save>"), b"data\\Ann\\bad.rdf", rdf.encode(b"<save"),
            b"data\\Ann\\marked.rdf", rdf.encode(b"\xEF\xBB\xBF<?xml version='1.0'?><save/>"), b"level.xml", b"<l/>", b""]
    one = {
        "load": '<load section="users" name="system"/>', "load player": '<load name="Ann" section="save" extra="1"/>',
        "load missing": '<load section="none" name="system"/>', "load damaged": '<load section="bad" name="Ann"/>',
        "load marked": '<load section="marked" name="Ann"/>', "load no name": '<load section="users"/>',
        "load no section": '<load name="Ann"/>', "load empty": '<load section="" name=""/>',
        "save": '<save section="save" name="Ann"><save level="4"><crib>&lt;x&gt; "q"</crib></save></save>',
        "save new folder": '<save section="a" name="Bob/cribs"><x/></save>', "save nothing": '<save section="save" name="Ann"/>',
        "save text": '<save section="t" name="Ann">only text</save>', "save no name": '<save section="t"><x/></save>',
        "save accents": '<save section="t" name="Ann"><x y="caf\u00e9 \u4e2d"/></save>',
        "delete": '<del_file path="data/Ann/save.rdf"/>', "delete missing": '<del_file path="data/none"/>',
        "delete no path": "<del_file/>", "rename": '<rename_file url="level.xml" name="new.xml"/>',
        "rename deep": '<rename_file url="data/Ann/save.rdf" name="old.rdf"/>',
        "rename missing": '<rename_file url="none.xml" name="x"/>', "rename taken": '<rename_file url="level.xml" name="data"/>',
        "create": '<createuser name="Cid" pass="1"/>', "create taken": '<createuser name="Ann"/>',
        "create deep": '<createuser name="a/b/c"/>', "create no name": "<createuser/>",
        "unknown": "<dance/>", "two": '<createuser name="Dee"/><load section="users" name="system"/>',
        "error, then good": '<load/><createuser name="Eve"/>', "none": "", "text": "hello", "comment": "<!-- x -->",
        "capitals": '<CREATEUSER name="Fay"/>', "own method": "<Execute/>",
    }
    out = [(f"session {k}", SESSION, [*tree, loaded, commands(v), ready, b"T", ready]) for k, v in one.items()]
    hub = lambda s: b"R" + wide("ID:" + s)
    flows = {
        "start": [b"T", b"T"], "loaded": [loaded, b"T", ready, b"T"], "loaded twice": [loaded, loaded, b"T", ready],
        "hub early": [hub("FFFFFFF000000047"), loaded, b"T", ready, b"T", ready],
        "hub": [loaded, hub("FFFFFFF000000047"), hub("FFFFFFF00000004A"), b"T", ready, ready, ready, ready],
        "hub long": [loaded, hub("0123456789ABCDEF0123"), hub(""), hub("1")],
        "early": [commands('<createuser name="Gus"/>')] * 3 + [loaded], "too many": [hub(str(i)) for i in range(60)] + [loaded],
        "silent movie": [loaded, hub("1"), b"T", b"T", b"A", b"A", b"T"], "empty": [b"R", loaded, b"R"],
        "not xml": [loaded, b"R" + wide("hello"), b"R" + wide("<a>")], "no prolog": [loaded, b"R" + wide("<commands/>")],
        "other root": [loaded, b"R" + wide(PROLOG + "<other/>")],
        "net busy": [loaded, b"N", b"R" + wide(PROLOG + '<netcommands h="1"><get_top gn="x"/><b/></netcommands>'),
                     b"R" + wide(PROLOG + "<netcommands/>")],
        "ready early": [ready, ready, loaded, ready, b"T"],
    }
    out += [(f"flow {k}", SESSION, [*tree, *v]) for k, v in flows.items()]
    for i in range(60):
        events = [r.choice([loaded, ready, b"T", b"A", hub(f"{r.randrange(1 << 64):016X}"), commands("".join(
            r.choice(list(one.values())) for _ in range(r.randrange(4))))]) for _ in range(r.randrange(2, 14))]
        out.append((f"random session {i}", SESSION, [*tree, *events]))
    return out


def xml_texts(r):
    good = ["<a/>", PROLOG + "<a/>", "<a b='1' c=\"2\"/>", "<a>x<b/>y</a>", "<a>\r\n  <b/>\r\n</a>", "<a>&#65;&#x42;&amp;</a>",
            "<a><!-- c --><![CDATA[&<]]></a>", "<!-- c --><a/><!-- d -->", "<a.b-c:d/>", "<a b='x\ny'/>", "<a\n b='1'\n/>",
            "<a>&#x1F600;</a>", "<\u00e9/>"]
    bad = ["", " ", "x", "<a>", "</a>", "<a/><b/>", "<a b=1/>", "<a b='1' b='2'/>", "<a>&none;</a>", "<a>&</a>", "<a", "<a></b>",
           "<a b='<'/>", "<!-- x", "<1/>", "<a b='1'c='2'/>", "x<a/>", "<a/>x", "<a>&#0;</a>", "<![CDATA[x]]><a/>"]
    out = good + bad
    for _ in range(400):
        s = list(r.choice(good))
        for _ in range(r.randrange(1, 4)):
            i = r.randrange(len(s) + 1)
            s[i:i + r.randrange(2)] = r.choice(["", "<", ">", "/", "&", "'", '"', "=", " ", "a", ";", "!", "?", "-", "]"])
        out.append("".join(s))
    return out


class Runner:
    """The original program with stand-ins for its surroundings."""

    def __init__(self):
        self.o = o = Original("UBFunkeys_v5")
        for unit in (0x00418580, 0x00483348):  # what the program does first in Variants and IdCoderMIME
            o.call(unit)
        self.xml = fakexml.FakeXml(o)
        self.log, self.out, self.timers = "", [], {}
        o.replace(0x004835E0, self.write_log)
        o.replace(0x004879A0, lambda *_: 0)  # the debug window
        o.replace(0x00433488, self.new_timer)
        o.replace(0x00433610, lambda t, on, _: self.timers[t].update(on=on & 0xFF))
        o.replace(0x00433620, lambda *_: 0)
        o.replace(0x00433630, lambda t, _, __, owner, code: self.timers[t].update(call=(code, owner)), 2)
        o.replace(0x004193F0, lambda *_: 0, 1)  # CoInitialize
        o.replace(0x004193F8, lambda *_: 0)
        o.replace(0x0046452C, lambda f, _, name: self.out.append(wide("movie " + o.read_widestring(name))))
        o.replace(0x00467D9C, lambda *_: 0)
        o.replace(0x00463784, lambda *_: 0)
        o.replace(0x00467E3C, self.set_variable)
        self.set_string(APP_PATH, HOME + "\\")
        o.uc.mem_write(EXE_BUILD, struct.pack("<I", 95))
        self.set_string(FILES_BUILD, "2009-08-20_5.0")
        o.uc.mem_write(FLASH_LOG, struct.pack("<I", o.alloc(bytes(0x100))))
        self.ready = o.snapshot()

    def set_string(self, slot, text):
        self.o.uc.mem_write(slot, struct.pack("<I", self.o.ansistring(text)))

    def write_log(self, logger, text, _):
        self.log += self.o.read_widestring(text) + "\r\n"

    def new_timer(self, *_):
        t = self.o.alloc(bytes(64))
        self.timers[t] = {"on": 1}
        return t

    def set_variable(self, flash, name, value):
        self.out += [wide("set " + self.o.read_widestring(name)), wide(self.o.read_widestring(value))]

    def tick(self, timer):
        code, owner = self.timers[timer]["call"]
        self.o.call(code, owner, timer)

    # texts
    def ansi(self, data):
        return self.o.alloc(struct.pack("<iI", -1, len(data)) + data) + 8 if data else 0

    def wide(self, data):
        return self.o.alloc(struct.pack("<I", len(data)) + data + b"\0\0") + 4 if data else 0

    def slot(self, value=0):
        return self.o.alloc(struct.pack("<I", value))

    def get_ansi(self, slot):
        va = self.o.u32(slot)
        return self.o.read(va, self.o.u32(va - 4)) if va else b""

    def get_wide(self, slot):
        va = self.o.u32(slot)
        return self.o.read(va, self.o.u32(va - 4)) if va else b""

    def put_files(self, texts):
        self.o.folders = {HOME}
        i = 0
        while texts[i]:
            name = path(HOME + "\\" + texts[i].decode())
            if texts[i].endswith(b"\\"):
                self.o.folders.add(name)
                i += 1
            else:
                self.o.files[name] = bytearray(texts[i + 1])
                i += 2
        return i + 1

    def list_files(self):
        """Folder by folder, sorted by name, a folder's name with a backslash, as program.pas does."""
        def walk(folder, shown):
            names = [n[len(folder) + 1:] for n in (*self.o.files, *(f + "\\" for f in self.o.folders))
                     if n.startswith(folder + "\\") and "\\" not in n[len(folder) + 1:-1] and len(n) > len(folder) + 1]
            for n in sorted(names):
                self.out.append(b"file " + (shown + n).encode("cp1252"))
                if n.endswith("\\"):
                    walk(folder + "\\" + n[:-1], shown + n)
                else:
                    self.out.append(bytes(self.o.files[folder + "\\" + n]))
        walk(HOME, "")

    def run(self, op, texts):
        o = self.o
        o.restore(self.ready)
        o.folders = {HOME}
        self.log, self.out, self.timers = "", [], {}
        self.xml.objects, self.xml.va = {}, {}
        f, file = path(HOME + "\\f"), o.ansistring(HOME + "\\f")
        flag = lambda v: b"01"[v & 1:(v & 1) + 1]
        out = self.out
        if op == CRC:
            o.files[f], crc = bytearray(texts[0]), self.slot()
            out += [flag(o.call(0x004869D4, file, crc)), str(o.u32(crc)).encode()]
        elif op == SAVE_LIST:
            text = self.slot(self.ansi(texts[0]))
            o.call(0x0048734C, text, file)
            out += [self.get_ansi(text), bytes(o.files[f])]
        elif op == LOAD_LIST:
            o.files[f], text = bytearray(texts[0]), self.slot()
            out += [flag(o.call(0x00487444, text, file)), self.get_ansi(text)]
        elif op == REPLACE:
            text = self.slot(self.wide(texts[0]))
            out += [flag(o.call(0x004BFB44, text, self.wide(texts[1]), self.wide(texts[2]))), self.get_wide(text)]
        elif op == PERCENT:
            text = self.slot()
            o.call(0x004BFCB0, int(texts[0]), int(texts[1]), int(texts[2]), texts[3][0], text)
            out.append(self.get_ansi(text))
        elif op in (URL, BASE64_URL):
            text = self.slot()
            o.call(0x004C0300 if op == URL else 0x004C0960, self.ansi(texts[0]), text)
            out.append(self.get_ansi(text))
        elif op == SAVE_BASE64:
            out.append(flag(o.call(0x004C04FC, self.ansi(texts[0]), o.ansistring(HOME + "\\" + texts[1].decode()))))
            out.append(wide(self.log))
            self.list_files()
        elif op == LOAD_BASE64:
            o.files[f], text = bytearray(texts[0]), self.slot()
            out += [flag(o.call(0x004C0688, o.ansistring(HOME + "\\" + texts[1].decode()), text)), self.get_ansi(text),
                    wide(self.log)]
        elif op == TAGS:
            slot, text = self.slot(), self.slot()
            root = fakexml.parse(texts[0].decode("utf-16-le")).children[0]
            self.xml.give(slot, root)
            o.call(0x004C09DC, o.u32(slot), texts[1] == b"1", self.ansi(texts[2]), self.wide(texts[3]), text)
            out.append(self.get_wide(text))
            o.call(0x004C0C5C, o.u32(slot), texts[1] == b"1", text)
            out.append(self.get_wide(text))
            o.call(0x004C0CFC, o.u32(slot), text)
            out.append(self.get_wide(text))
        elif op == SETTINGS:
            self.put_files(texts)
            settings = o.call(0x0049944C, 0x00499370, 1)
            out += [self.get_ansi(settings + n) for n in (8, 0xC, 0x10, 0x14)]
            o.call(0x004994B8, settings, 1)
            out.append(wide(self.log))
        elif op == SESSION:
            self.session(texts)
        elif op == LIST:
            u = o.call(0x004BC90C, 0x004BC898, 1, self.ansi(texts[0]), self.ansi(texts[2]), self.ansi(texts[1]))
            out += [self.get_ansi(u + 0x10), self.get_ansi(u + 0x18), self.get_ansi(u + 0x14)]
        elif op == OS:
            text = self.slot()
            o.call(0x004C00B8, o.alloc(bytes([int(texts[0])])), text)
            out.append(self.get_ansi(text))
        elif op == XML:
            try:
                out.append(wide(fakexml.parse(texts[0].decode("utf-16-le")).xml))
            except fakexml.DelphiError:
                out.append(wide("error"))
        return out

    def session(self, texts):
        o = self.o
        events = texts[self.put_files(texts):]
        manager = o.call(0x004C4B20, 0x004C4AD0, 1, o.alloc(bytes(0x400)))
        send, answer = o.u32(manager + 4), o.u32(manager + 8)
        for e in events:
            if e[:1] == b"R":
                o.call(0x004C4D98, manager, self.wide(e[1:]))
            elif e == b"Y":
                o.call(0x004C58F4, manager)
            elif e == b"N":
                o.uc.mem_write(manager + 0xF4, struct.pack("<I", 1))
            elif self.timers[send if e == b"T" else answer]["on"]:
                self.tick(send if e == b"T" else answer)
        while self.timers[send]["on"] or self.timers[answer]["on"]:
            self.tick(send if self.timers[send]["on"] else answer)
        self.out.append(wide(self.log))
        self.list_files()


def normal(texts):
    """Delphi and Free Pascal word their error messages differently."""
    out = []
    for t in texts:
        if "exception".encode("utf-16-le") in t.lower():
            lines = t.decode("utf-16-le", "surrogatepass").split("\r\n")
            t = wide("\r\n".join(x.partition(":")[0] if "exception" in x[:24].lower() else x for x in lines))
        out.append(t)
    return out


def recon_results(tests):
    BUILD.mkdir(parents=True, exist_ok=True)
    subprocess.run(["fpc", "-v0", "-l-", "-O2", f"-FU{BUILD}", f"-Fu{ROOT / 'src/native'}", f"-Fu{ROOT / 'src/native/lib'}",
                    f"-Fu{ROOT / 'tests/native'}", f"-Fi{ROOT / 'src/native/lib'}", f"-o{BUILD / 'program'}",
                    str(ROOT / "tests/native/program.pas")], check=True)
    raw = b""
    for _, op, texts in tests:
        raw += struct.pack("<BI", op, len(texts)) + b"".join(struct.pack("<I", len(t)) + t for t in texts)
    (BUILD / "program.cases").write_bytes(raw)
    folder = BUILD / "game"
    shutil.rmtree(folder, ignore_errors=True)
    folder.mkdir()
    subprocess.run([str(BUILD / "program"), *(str(BUILD / f"program.{x}") for x in ("cases", "results")), str(folder)], check=True)
    raw, at = (BUILD / "program.results").read_bytes(), 0
    while at < len(raw):
        n, at = struct.unpack_from("<I", raw, at)[0], at + 4
        texts = []
        for _ in range(n):
            size = struct.unpack_from("<I", raw, at)[0]
            texts.append(raw[at + 4:at + 4 + size])
            at += 4 + size
        yield texts


def main():
    claimed = {r["va"] for r in read_tsv(ROOT / "records" / "functions.tsv")
               if r["status"] in ("matches", "integrated") and "test_program" in r["note"] and r["build"] == "UBFunkeys_v5"}
    if claimed - COVERED:
        sys.exit(f"records claim more than the tests show: {sorted(claimed - COVERED)}")
    tests = cases()
    if len(sys.argv) > 1:
        tests = [t for t in tests if sys.argv[1] in t[0]]
    runner, bad = Runner(), 0
    for (name, op, texts), ours in zip(tests, recon_results(tests), strict=True):
        try:
            theirs = runner.run(op, texts)
        except Raised as e:
            theirs = [str(e).encode()]
        if normal(theirs) != normal(ours):
            bad += 1
            if bad <= 12:
                a, b = normal(theirs), normal(ours)
                i = next((i for i, (x, y) in enumerate(zip(a, b)) if x != y), min(len(a), len(b)))
                show = lambda t: repr((t[i][:600].replace(b"\0", b"") if i < len(t) else "nothing"))
                print(f"DIFFERENT {name}, text {i}:\n  original {show(a)}\n  ours     {show(b)}")
    print(f"{len(tests) - bad} of {len(tests)} cases identical")
    sys.exit(bad > 0)


if __name__ == "__main__":
    main()
