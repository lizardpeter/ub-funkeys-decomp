#!/usr/bin/env python3
"""Compare the reconstructed units around the game's messages and files with the original machine code.

Both sides get the same files and the same messages. XML, timers and Flash Player are stand-ins on both sides
(docs/verification.md); everything else in the original runs as it is.
"""
import base64
import hashlib
import random
import shutil
import struct
import subprocess
import sys
import zlib
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from original import DelphiError, ROOT, Original, Raised, path  # noqa: E402
import fakexml  # noqa: E402
from model import read_tsv  # noqa: E402

sys.path.insert(0, str(ROOT / "tools" / "formats"))
import rdf  # noqa: E402

COVERED = {"00483418", "004835A0", "004835E0", "004837D4", "004838D8", "004869A0", "004869D4", "00486AF0", "00486B50",
           "00486C54", "00486CB4", "00486DB0", "00486EC4", "00486F80", "0048716C", "0048734C", "00487444", "004875A8",
           "0048772C", "004877D0", "004879A0", "0049944C", "004994B8", "004994E8", "0049959C", "004B6528", "004B6598",
           "004B6608", "004B66CC", "004B6AB8", "004B6CA0", "004B6DB8", "004B6E50", "004B6E88", "004B6FD0", "004B72A8",
           "004B74AC", "004B7A94", "004B7FD8", "004B80E4", "004B8218", "004B8290", "004B83A8", "004B84EC", "004B8510",
           "004B8594", "004B85B8", "004B863C", "004B89CC", "004B8B64", "004B8E9C", "004BAFD0", "004BAFEC", "004BB150",
           "004BB250", "004BB390", "004BB850", "004BBB18", "004BBF84", "004BC4EC", "004BC6FC", "004BC90C", "004BCA68",
           "004BCA9C", "004BCAA4", "004BCAAC", "004BCAB8", "004BCACC", "004BCAFC", "004BCBE8", "004BCD54", "004BCDEC",
           "004BD29C", "004BD710", "004BE008", "004BE2F8", "004BE960", "004BEB8C", "004BF0E8", "004BF284", "004BF300",
           "004BF308", "004BF310", "004BF3A8", "004BF928", "004BFB04", "004BFB1C", "004BFB44", "004BFCB0", "004BFE64",
           "004BFEFC", "004BFF78", "004C0020", "004C00B8", "004C0300", "004C04FC", "004C0688", "004C081C", "004C0960",
           "004C09DC", "004C0C5C", "004C0CFC", "004C0F40", "004C10E8", "004C1128", "004C11CC", "004C123C", "004C1524",
           "004C1A28", "004C1C30", "004C1D50", "004C1E4C", "004C2240", "004C2438", "004C256C", "004C2794", "004C2818",
           "004C2850", "004C288C", "004C2C58", "004C2E7C", "004C3280", "004C372C", "004C394C", "004C3C50", "004C3FC4",
           "004C40A8", "004C40DC", "004C4110", "004C41AC", "004C4214", "004C4250", "004C428C", "004C4300", "004C4398",
           "004C44C8", "004C4504", "004C4658", "004C47C0", "004C4918", "004C4B20", "004C4D10", "004C4D98", "004C57FC",
           "004C5860", "004C58C4", "004C58EC", "004C58F4", "004C5914", "004C592C", "004C5988", "004C5E04", "004C61B0",
           "004C62B0", "004C631C", "004C6460", "004C6494", "004C6544", "004C6680", "004C69F8", "004C6BF4", "004C6DDC",
           "004C6EC8", "004C6F88", "004C7058", "004C70CC", "004C70D4"}
BUILD = ROOT / "build" / "native"
(CRC, SAVE_LIST, LOAD_LIST, REPLACE, PERCENT, URL, BASE64_URL, SAVE_BASE64, LOAD_BASE64, TAGS, SETTINGS, SESSION, LIST, OS,
 XML, START, UTF8, LOG, GET_OS, ONLY) = range(20)
NO_FILE = "Unable to open file"  # Free Pascal; in the original the text is empty here, as Windows has no texts for it
PROLOG = '<?xml version="1.0" encoding="UTF-8"?>'
HOME = "C:\\Game"
APP_PATH, EXE_NAME, NEW_EXE, OS_NUMBER, ADMIN = 0x004CDCD4, 0x004CDCD8, 0x004CDCE4, 0x004CDCE8, 0x004C92A0
IDLE_KEYS, PAGE_WAIT, UPDATES, CURRENT = 0x004CDCC8, 0x004CDCD0, 0x004CDCEC, 0x004CDDFC
FLASH_LOG, UPDATE_LOG, NET_LOG, DEBUG_WINDOW, MAIN_FORM = 0x004CE098, 0x004CE09C, 0x004CE0A0, 0x004CE0D4, 0x004CE214

wide = lambda s: s.encode("utf-16-le", "surrogatepass")


def folders(*names):
    return [n.encode() for n in names]


def commands(text):
    return b"R" + wide(f"{PROLOG}<commands>{text}</commands>")


def encrypted(text):
    """What SaveEncrypted writes (XXTEA); test_program checks both sides' own version with SAVE_LIST and LOAD_LIST."""
    text += b" " * (-len(text) % 8)
    v, key, mask = list(struct.unpack(f"<{len(text) // 4}I", text)), (0x048FE1A7, 0x01936C46, 0x02D9BA88, 0xD80), 0xFFFFFFFF
    n, z, total = len(v), v[-1], 0
    for _ in range(6 + 52 // n):
        total = total + 0x9E3779B9 & mask
        for p in range(n):
            y = v[(p + 1) % n]
            mix = ((z >> 5 ^ y << 2 & mask) + (y >> 3 ^ z << 4 & mask)) ^ ((total ^ y) + (key[p & 3 ^ total >> 2 & 3] ^ z))
            z = v[p] = v[p] + mix & mask
    return b"\0" + struct.pack(f"<{n}I", *v)


def cases():
    r = random.Random(2)
    out = [("crc empty", CRC, [b""]), ("crc abc", CRC, [b"abc"]), ("crc random", CRC, [r.randbytes(5000)])]
    for n in (*range(1, 40), 100, 1000, 0xC000 - 8, 0xC000, 60000):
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
    out += sessions(r) + starts()
    entries = [wide(t) for t in ("hello", "<a><b/>x</a>", "<a", "caf\u00e9 \u4e2d\nline", " <a/>", "[x]")]
    out += [(f"log {p}", LOG, [p.encode(), *entries, b"", b"", *entries[:2]]) for p in ("-debug", "-DEBUG", "debug", "")]
    out += [("log nothing", LOG, [b"-debug", b""])]
    out += [(f"os {v}", GET_OS, [str(x).encode() for x in v]) for v in [(f, a, b, s) for f in (0, 1, 2, 3, 9) for a in (3, 4, 5, 6, 10)
                                                                       for b in (0, 1, 2, 10, 90) for s in ("", " A ", "A", " B")]]
    out += [("only", ONLY, [b"!nohub", b""]), ("not the only", ONLY, [b""])]
    out += [(f"xml {t[:40]!r}", XML, [wide(t)]) for t in xml_texts(r)]
    first = [*range(0x7F, 0x100, 5), 0x80, 0xBF, 0xC0, 0xC1, 0xC2, 0xDF, 0xE0, 0xE1, 0xEC, 0xED, 0xEE, 0xEF, 0xF0, 0xF1, 0xF3, 0xF4, 0xF5]
    for n in range(600):
        text = bytes([r.choice(first)]) + bytes(r.choice([0x7F, 0x80, 0x8F, 0x90, 0x9F, 0xA0, 0xBF, 0xC0]) for _ in range(r.randrange(5)))
        out.append((f"utf-8 {n} {text.hex()}", UTF8, [b"a" * r.randrange(3) + text + b"b" * r.randrange(4)]))
    out += [(f"utf-8 {n}", UTF8, [t]) for n, t in enumerate((b"", b"abc", b"\xEF\xBB\xBF", b"\xEF\xBB\xBFa", b"\xEF\xBB", b"\xEE\xBB\xBF",
            b"a" * 0x4000 + b"\xC3\xA9bc", b"a" * 0x3FFE + b"\xC3\xA9bc", b"a" * 0x3FFC + b"\xC3\xA9bc"))]
    return out


CONFIG = rdf.encode(b"<config><host value='http://game/'/><host1 value='http://levels'/><store value='http://s'/><trunkstore value='http://t/'/></config>")
HUB = b"[Common]\r\nClientType=Hub\r\n[Hub]\r\nClassName=TfMain\r\nWindowName=MegaByte\r\nExePath=MegaByte\\MegaByte.exe\r\n"


def starts():
    """The start of the program (PrepareStart): with nothing to do, and after an update."""
    needed = [x for n in ("Main.swf", "data\\system\\guide.rdf", "data\\system\\options.rdf", "data\\system\\config.rdf",
                          "misc\\MainMenu.swf") for x in (n.encode(), b"x")]
    base = [*folders("data\\", "data\\system\\", "misc\\", "update\\"), *needed, b"UBFunkeys.exe", b"old"]
    guid = lambda n: f"{{0000000{n}-0000-0000-0000-000000000000}}"
    listed = lambda items: b"<filelist>\r\n" + b"".join(
        f'  <file path="{p}" crc="1" guid="{g}" size="3" />\r\n'.encode() for p, g in items) + b"</filelist>"
    update = [b"!updating", *base, b"UBFunkeys_Update.exe", b"new", b"update\\Store.xml", b"<files/>"]
    files = [("crib/a.swf", guid(1)), ("New/Deep/b.swf", guid(2)), ("main.swf", guid(3)), ("ubfunkeys.exe", guid(4)),
             ("gone.swf", guid(5))]
    stored = [x for n in range(1, 5) for x in (b"update\\" + guid(n).encode(), b"file %d" % n)]
    loaded = lambda text: [b"update\\Loaded.enc", encrypted(text)]
    own_list = [*update, b"Store.xml", b"<old/>"]
    tree = [*folders("update\\misc\\", "update\\misc\\deep\\", "update\\empty\\"), b"update\\a.swf", b"A",
            b"update\\misc\\MainMenu.swf", b"B", b"update\\misc\\deep\\c.swf", b"C", b"update\\{half}", b"D"]
    screen = [b"misc\\update_screen.swf", b"s"]
    out = {"plain": base, "missing file": base[:-4], "leftover": [*base, b"UBFunkeys_Update.exe", b"x"],
           "no flash": [b"!noflash", *base], "update": [*update, *stored, *loaded(listed(files))],
           "update with window": [*update, *screen, *stored, *loaded(listed(files))], "update no list": [*update, *tree],
           "update with broken window": [b"!badscreen", *update, *screen, *stored, *loaded(listed(files))],
           "update no list with window": [*update, *screen, *tree], "update old list": [*own_list, *loaded(b"<filelist/>")], "update empty list": [*update, *loaded(b"<filelist/>")],
           "update other list": [*update, *stored, *loaded(b"<x/>")], "update damaged list": [*update, *stored, *loaded(b"<x")],
           "update other nodes": [*update, *stored, *loaded(b"<filelist><FILE Path=' a.swf ' GUID='" + guid(1).encode() +
                                                            b"'/><x/><file/><!-- c --></filelist>")],
           "update no exe": [x for x in update if x not in (b"UBFunkeys.exe", b"old")]}
    return [(f"start {k}", START, [*v, b""]) for k, v in out.items()]


def games(tree):
    """Games in ActionScript 3 and the main window."""
    loaded, ready = commands("<loaded/>"), b"Y"
    tree = [b"!debug", *tree[:-1], b"g1.swf", b"1", *folders("games\\"), b"games\\g2.swf", b"2", b"games\\bad.swf", b"3", b""]
    load = lambda i, name="g1.swf": commands(f'<as3_load id="{i}" path="{name}"/>')
    call = lambda n, name, *arguments: b"C%d" % n + wide(
        f'<invoke name="{name}" returntype="xml"><arguments>{"".join(f"<string>{a}</string>" for a in arguments)}</arguments></invoke>')
    done = lambda n: call(n, "as3_loaded")
    send = lambda n, text: b"F%dSendMsg\0" % n + commands(text)[1:]
    close = lambda i, show: commands(f'<as3_close closeid="{i}" showid="{show}"/>')
    current = lambda i: commands(f'<as3_setcurrentid id="{i}"/>')
    transit = lambda to, xml: commands(f'<as3_transit idto="{to}" xml="{xml}"/>')
    three = [loaded, load(1), done(2), load(2, "games/g2.swf"), done(3), load(3), done(4)]
    jpeg = lambda name, data="YWJj", i=1: send(2, f'<save_jpeg idfrom="{i}" str="{data}" name="{name}"/>')
    flows = {
        "load": [loaded, load(1), ready, b"T", done(2), ready], "load folder": [loaded, load(7, "games/g2.swf"), done(2)],
        "load missing": [loaded, load(1, "none.swf"), load(1)], "load twice": [loaded, load(1), done(2), load(1)],
        "load early": [loaded, load(1), load(2)], "load bad": [loaded, load(1, "games/bad.swf"), load(1), done(2), done(3)],
        "load bad later": [loaded, load(1), done(2), load(2, "games/bad.swf"), current(1), current(2)],
        "time out": [loaded, load(1), b"W", b"W", load(2), done(2)],
        "close loading, loaded one stays": [loaded, load(1), done(2), load(2), close(1, 2), b"W"], "loaded twice": [loaded, load(1), done(2), done(2), b"W"],
        "load no id": [loaded, commands('<as3_load path="g1.swf"/>'), commands('<as3_load id="x" path="g1.swf"/>')],
        "close": [loaded, load(1), done(2), close(1, 0)], "close early": [loaded, load(1), close(1, 0), b"W", load(2)],
        "close unknown": [loaded, close(1, 0), load(1), close(2, 1)], "close last of three": [*three, close(3, 1), current(2)],
        "close show unknown": [*three, close(3, 9)], "close show main": [*three, close(3, 0)],
        "current": [*three, current(1), current(0), current(2), current(8)],
        "transit": [*three, transit(1, "&lt;a/&gt;"), transit(9, "x"), transit(2, "boom")],
        "call transit": [*three, call(2, "as3_transit", 1, 0, "hello"), call(2, "as3_transit", 1, 3, "&lt;x/&gt;"),
                         call(2, "as3_transit", 9, 0, "x"), call(2, "as3_transit", 1, 9, "x"), call(2, "as3_transit", 1),
                         call(2, "other", 1), call(2, "as3_transit", "a", "b", "c")],
        "call bad": [loaded, load(1), b"C2" + wide("<a"), b"C2" + wide("<other/>"), b"C2" + wide(PROLOG + "<invoke/>")],
        "command transit": [*three, send(2, '<as3_transit idfrom="1" xml="q"/>'), send(3, '<as3_transit idfrom="2" xml="q"/>'), send(3, '<as3_transit idfrom="9" xml="q"/>'),
                            send(3, "<as3_transit/>"), send(3, "<other/>"), send(3, ""), b"F2Other\0" + wide("x"),
                            b"F2SendMsg\0" + wide(PROLOG + "<x/>"), b"F2SendMsg\0" + wide("<commands/>")],
        "save jpeg": [loaded, load(1), done(2), jpeg("data/a.jpg"), jpeg("no/a.jpg"), jpeg("b.jpg", ""),
                      jpeg("c.jpg", i=5)],
        "main command": [loaded, b"F1SendMsg\0" + commands('<load section="users" name="system"/>')[1:], b"F1Other\0" + wide("x")],
        "hub": [loaded, b"HFFFFFFF000000047", b"HFFFFFFF000000047", b"HFFFFFFF00000004A", b"hFFFFFFF000000047", b"H"],
        "close window": [loaded, b"Q", b"T"], "quit": [loaded, commands("<radicaclose/>")], "restart": [commands("<x/>"), loaded,
                                                                                      commands("<radicarestart/>")],
        "full screen": [loaded, commands('<fullscreen state="1"/>'), commands('<fullscreen state="1"/>'),
                        commands('<fullscreen state="0"/>'), commands('<fullscreen state="0"/>'), commands("<fullscreen/>")],
        "quit full screen": [loaded, commands('<fullscreen state="1"/>'), commands("<radicaclose/>")],
        "open url": [loaded, commands('<openurl url="http://x/" id="shop" w="10" h="20"/>'), commands('<openurl url="u"/>')],
        "open url twice": [loaded, b"I1", commands('<openurl url="http://x/" id="shop" w="10" h="20"/>')],
        "ready": [loaded, commands("<readytoreceive/>"), b"T", commands("<readytoreceive/>")],
        "messages": [loaded, *(b"M" + "\0".join(map(str, m)).encode() for m in (
            (0x100, 0x5D, 1, 0, 0), (0x100, 0, 0, 0, 0), (0x100, 0, 1, 0, 0), (0x100, 65, 0, 0, 0), (0x200, 0, 0, 7, 8),
            (0x204, 0, 0, 300, 200), (0x204, 0, 0, 1, 2), (0x205, 0, 0, 0, 0), (0x206, 0, 0, 0, 0), (0xA4, 0, 0, 0, 0),
            (0xA5, 0, 0, 0, 0), (0xA6, 0, 0, 0, 0), (0xA7, 0, 0, 0, 0), (0x201, 0, 0, 0, 0), (0x203, 0, 0, 0, 0)))],
        "messages with page": [loaded, b"I1", b"M513", b"M516"], "messages with other page": [loaded, b"I0", b"M513"],
    }
    # With three games open, closing the first damages the list (B0017): the second stands there twice
    flows["close first of three"] = [*three, close(1, 2), current(2), current(3), close(2, 0), close(2, 0)]
    flows["close first of two"] = [*three[:5], close(1, 2), current(2)]
    flows["close middle of three"] = [*three, close(2, 3), current(1), current(3)]
    out = [(f"game {k}", SESSION, [*tree, *v]) for k, v in flows.items()]
    hub = lambda text: [b"!debug", *(text if x == HUB else x for x in tree)]
    no_hub = [b"!debug", b"!nohub", b"!admin", b"!noversion", *(x for x in tree[1:] if x not in (b"..\\Config.ini", HUB))]
    out += [("window no config", SESSION, [*no_hub, loaded, commands("<radicaclose/>")]),
            ("window empty config", SESSION, hub(b"x")), ("window half config", SESSION, hub(HUB.replace(b"ExePath", b"x"))),
            ("window no program", SESSION, hub(HUB.replace(b"MegaByte.exe", b"missing.exe"))),
            ("window no version", SESSION, [*(x for x in tree if x not in (b"Store.xml", STORE))])]
    return out


def store(files, date="2009_08_20", version="560", more='extversion="5.0" extname="Series 5"'):
    return (f'<files date="{date}" version="{version}" {more}>' + "".join(
        "<file" + "".join(f' {k}="{v}"' for k, v in f.items()) + "/>" for f in files) + "</files>").encode()


STORE = store([], "2009_07_16", "544")


def updates(r, tree):
    """Looking for updates and downloading them."""
    loaded, ready = commands("<loaded/>"), b"Y"
    crc = lambda data: str(zlib.crc32(data))
    file = lambda name, data, **more: {"path": name, "hash": "%X" * 16 % tuple(hashlib.md5(data).digest()), "crc": crc(data),
                                       "size": len(data), **more}
    without = lambda f, *names: {k: v for k, v in f.items() if k not in names}
    one, two = r.randbytes(3000), b"second file"
    big, exe = r.randbytes(20000), b"a new program"
    same, changed = file("level.xml", b"<l/>"), file("crib/a.swf", one)
    new = file("New/b c.swf", two)
    page = lambda name, data, status=b"200 ": [b"http://s/" + name.encode(), status + data]
    lists = lambda *files, **more: page("Store.xml", store(files, **more))
    pages = [*page("crib/a.swf", one), *page("New/b c.swf", two), *page("big.swf", big), *page("UBFunkeys.exe", exe)]
    fast, full = commands('<checkupdate type="fast"/>'), commands('<checkupdate type="full"/>')
    get, trunk = commands("<loadupdate/>"), commands("<checktrunkupdate/>")
    stop, stop_check = commands("<terminateload/>"), commands("<terminatecheck/>")
    program = file("UBFunkeys.exe", exe)
    guid = lambda n: b"{%08d-0000-0000-0000-000000000000}" % n
    listed = lambda *files: encrypted(b"<filelist>\r\n" + b"".join(
        b'  <file path="%s" crc="%s" guid="%s" size="%d" />\r\n' % f for f in files) + b"</filelist>")
    old = [*folders("update\\"), b"update\\" + guid(90), one, b"update\\" + guid(91), b"broken",
           b"update\\Loaded.enc", listed((b"crib/a.swf", crc(one).encode(), guid(90), len(one)),
                                          (b"new/b c.swf", crc(two).encode(), guid(91), len(two)),
                                          (b"other.swf", b"5", guid(92), 5))]
    run = {
        # which files count as new
        "check same": [lists(same), [full, b"X"]], "check changed": [lists(same, changed, new), [full, b"X", b"P2", b"P1"]],
        "check no crc": [lists(without(same, "crc"), without(changed, "crc"), without(file("level.xml", b"no"), "crc")), [full, b"X"]],
        "check own exe": [lists({"path": "UBFunkeys.exe", "hash": "96", "size": 1}), [b"!own", full, b"X"]],
        "check own exe older": [lists({"path": "UBFunkeys.exe", "hash": "100", "size": 1}), [b"!own", full, b"X"]],
        "check attributes": [lists({"Path": " a.swf ", "SIZE": " 7 ", "x": 1}, {"size": 3}, {}), [full, b"X"]],
        "check bad size": [lists(changed, {"path": "x", "size": "big"}, new), [full, b"X"]],
        "check folder": [lists({"path": "data", "crc": 1, "size": 1}, same), [full, b"X"]],
        "check locked": [lists(changed, {"path": "locked.swf", "crc": 1, "size": 1}, new), [full, b"X"]],
        "check locked no crc": [lists(changed, {"path": "locked.swf", "size": 1}, new), [full, b"X"]],
        "check no names": [lists(changed, more=""), [full, b"X"]], "check bad list": [page("Store.xml", b"<files"), [full, b"X", full, b"X"]],
        "check bare list": [page("Store.xml", b"<files><file/></files>"), [full, b"X", fast, b"X"]],
        "check prolog": [page("Store.xml", b"<?xml version='1.0'?><files date='1' version='2'/>"), [full, b"X", b"P2"]],
        "fast same": [lists(date="2009_07_16", version="544"), [fast, b"X"]], "fast version": [lists(changed), [fast, b"X", b"P2"]],
        "fast same files": [lists(same), [fast, b"X"]], "fast version only": [lists(changed, date="2009_07_16"), [fast, b"X"]],
        "check no type": [lists(changed), [commands("<checkupdate/>"), full, b"X"]],
        "fast date only": [lists(changed, version="544"), [fast, b"X"]], "fast other extversion": [
            lists(date="2009_07_16", version="544", more='extversion="6"'), [fast, b"X"]],
        # the internet
        "offline": [[b"!offline"], [fast, b"X", get, b"X", b"U", trunk, b"X"]], "no web": [[b"!noweb"], [fast, b"X", get, b"X"]],
        "no page": [[], [fast, b"X"]], "no server": [page("Store.xml", b"", b"none"), [full, b"X"]],
        "no status": [page("Store.xml", b"", b"huh "), [full, b"X"]], "odd status": [page("Store.xml", b"", b"abcd"), [full, b"X"]],
        "cut list": [page("Store.xml", store([changed]) + bytes(3000), b"cut "), [full, b"X"]],
        "old list": [[*lists(changed), *folders("update\\"), b"update\\Store.xml", b"old", b"update\\Store.xml.bak", b"older"],
                     [full, b"X"]],
        "old list, no server": [[*folders("update\\"), b"update\\Store.xml", b"old"], [full, b"X"]],
        "no folder": [[b"update", b"a file"], [full, b"X"]],
        # downloading
        "load": [lists(changed, new), [full, b"X", b"P2", get, b"P2", b"X\0" + b"2", b"P2", b"P3", b"T", ready]],
        "load nothing": [[], [get, b"X", b"P2"]],
        "load and close": [lists(changed), [full, b"X", get, b"X", commands("<radicaclose/>")]],
        "load and close, leftover": [[*lists(changed), b"UBFunkeys_Update.exe", b"old"],
                                     [full, b"X", get, b"X", commands("<radicaclose/>")]],
        "load exe and close, leftover": [[*lists(program), b"UBFunkeys_Update.exe", b"old"],
                                         [full, b"X", get, b"X", commands("<radicaclose/>")]], "load exe": [lists(program, changed), [full, b"X", get, b"X", commands("<radicaclose/>")]],
        "load big": [lists(file("big.swf", big), new), [full, b"X", get, b"X0\0" + b"9"]],
        "load missing": [lists(changed, file("none.swf", b"x")), [full, b"X", get, b"X"]],
        "load retry": [[*lists(changed, new), *page("New/b c.swf", b"half", b"cut "), *page("New/b c.swf", b"", b"500 ")],
                       [full, b"X", get, b"X"]],
        "load resume": [[*lists(changed, new, program), *old], [full, b"X", get, b"X", commands("<radicaclose/>")]],
        "load resume exe": [[*lists(program), *folders("update\\"), b"update\\" + guid(93), exe, b"update\\Loaded.enc",
                             listed((b"ubfunkeys.exe", crc(exe).encode(), guid(93), len(exe)))],
                            [full, b"X", get, b"X", commands("<radicaclose/>")]],
        "load resume bad": [[*lists(changed), *folders("update\\"), b"update\\Loaded.enc", encrypted(b"<x")], [full, b"X", get, b"X"]],
        "load resume all": [[*lists(changed), *old], [full, b"X", get, b"X"]],
        "load stopped": [lists(changed, new, program), [full, b"X", get, b"X2", b"U", get, b"X"]],
        "load stopped at bad file": [lists(file("none.swf", b"x"), new), [full, b"X", get, b"X3"]],
        "load stopped in broken file": [[*lists(new), *page("New/b c.swf", b"half", b"cut ")], [full, b"X", get, b"X2"]],
        "load wrong data": [lists({**changed, "size": 99}, {**new, "crc": 5}), [full, b"X", get, b"X", b"P2"]],
        # who may run when
        "twice": [lists(changed), [full, full, b"X", b"X"]], "stop check": [lists(changed), [full, stop_check, full, get, b"X", b"U", b"X"]],
        "stop nothing": [[], [stop, stop_check, b"U"]], "stop checks": [lists(changed), [full, stop_check, full, b"X", b"U"]], "queue": [lists(changed), [full, get, trunk, b"X", b"U", b"X", b"U", b"X", b"U"]],
        "queue stopped": [lists(changed), [full, get, stop, b"X", b"U", b"X"]],
        "queue check": [lists(changed), [get, fast, b"X", b"U", b"X"]], "queue check stopped": [[], [get, fast, stop_check, b"X", b"U", b"X"]],
        "stop load": [lists(changed), [full, b"X", get, stop, get, full, b"X", b"U", b"X"]],
        "close while busy": [lists(changed), [full, get, commands("<radicaclose/>"), b"X"]],
    }
    toys = [b"http://t/Trunk.xml", b"200 " + store([file("trunk/one.swf", one), file("trunk/two.swf", two)]),
            b"http://t/trunk/one.swf", b"200 " + one, b"http://t/trunk/two.swf", b"200 " + two]
    run |= {
        "trunk": [toys, [trunk, b"X", b"P2", b"U", b"X\0" + b"3", b"U"]], "trunk nothing": [[b"http://t/Trunk.xml", b"200 " + store([])],
                                                                                 [trunk, b"X", b"U", trunk, b"X"]],
        "trunk no page": [[], [trunk, b"X", b"U"]], "trunk no file": [toys[:4], [trunk, b"X", b"U", b"X", b"U"]],
        "trunk stopped": [[*lists(changed), *toys], [trunk, full, b"X", b"U", b"X", b"U", b"U", b"X", b"U", b"X"]],
        "trunk load stopped": [[*lists(same), *toys], [trunk, b"X", b"U", fast, b"X", b"U", b"X", b"U", b"X", b"U", b"X"]],
        "trunk after update": [[*lists(changed), *toys], [full, b"X", get, b"X", trunk, b"X", b"U"]],
        "trunk twice": [toys, [trunk, trunk, full, trunk, b"X", b"U", b"X"]],
        "trunk over file": [[*toys, *folders("trunk\\"), b"trunk\\one.swf", b"old"], [trunk, b"X", b"U", b"X"]],
        "trunk stopped in list": [toys, [trunk, b"X1", b"U", b"X"]],
    }
    out = []
    for name, (server, events) in run.items():
        flags = [e for e in events if e == b"!own"]
        extra = [b"UBFunkeys.exe", b"program"] if flags or "close" in name else []
        extra += [b"locked.swf", b""] if "locked" in name else []
        out.append((f"update {name}", SESSION, [*tree[:-1], *extra, *server, *pages, b"", loaded, *(e for e in events if e not in flags)]))
    out.append(("update without own list", SESSION, [*(x for x in tree[:-1] if x not in (b"Store.xml", STORE)), *lists(changed), b"",
                                                     loaded, fast, b"X"]))
    choices = [fast, full, get, trunk, stop, stop_check, b"X", b"X", b"X", b"X1", b"X2", b"X0\0" + b"3", b"U", b"U", b"T", ready, b"Q",
               b"A", loaded]
    for i in range(150):
        files = r.sample([same, changed, new, program, file("none.swf", b"x"), without(new, "crc"), {"path": "data", "crc": 1}],
                         r.randrange(1, 5))
        server = [*lists(*files, version=r.choice(["544", "560"]), date="2009_07_16"), *toys[:r.choice([0, 4, 6])],
                  *(old if r.random() < .3 else [])]
        out.append((f"random update {i}", SESSION, [*tree[:-1], *server, *pages, b"", loaded,
                                                    *(r.choice(choices) for _ in range(r.randrange(3, 16)))]))
    return out


def requests(r, tree):
    """Requests to the servers for the game (h is not 1) and for levels made by players."""
    loaded, ready = commands("<loaded/>"), b"Y"
    packet = lambda text, more='h="1" userid="7" name="Ann" confirm="1" installationid="I" pass="p"': b"R" + wide(
        f"{PROLOG}<netcommands {more}>{text}</netcommands>")
    page = lambda path, text, status=b"200 ": [b"http://levels" + path, status + (text if isinstance(text, bytes) else text.encode())]
    answer = lambda text: PROLOG + text
    b64 = lambda s: base64.b64encode(s.encode()).decode().replace("/", "@")
    levels = lambda name, r=0: answer(f'<{name} r="{r}" total="2"><level n="One" tnurl="http://levels/1.jpg" a="&amp;"><x/></level>'
                                      f'<other/><level n="Two" tnurl="http://levels/2.jpg"/></{name}>')
    shared = page(b"/usergames/" + b64("Rock").encode() + b"?userid=7", levels("get_sh_levels"))
    info = page(b"/usergames/info?levelid=5", levels("get_level_info"))
    pictures = [*page(b"/1.jpg", b"JPG1"), *page(b"/2.jpg", b"JPG2")]
    listed = '<get_sh_levels gn="Rock" uid="7" tnpath="{}" save="{}"/>'
    ok = answer("<{0} r='0'><a b='1'/></{0}>")
    level = '<save_level id="{}" uid="7" tnurl="{}"><name>N</name><level_data><a b="1"/></level_data></save_level>'
    main = [b"http://game/", b"200 " + answer("<netcommands><loadcrib/></netcommands>").encode()]
    good = page(b"/usergames/5", answer("<get_level r='0'><level_data><![CDATA[<l/>]]></level_data></get_level>"))
    run = {
        "game": [main, [packet("<loadcrib/>", 'userid="1"')]], "game accents": [main, [packet("<x a='caf\u00e9 \u4e2d'/>", "")]],
        "game lines": [[b"http://game/", b"200 \xEF\xBB\xBFa\nb\r\nc"], [packet("<x/>", "")]],
        "game utf-8": [[b"http://game/", "200 <a>caf\u00e9 cr\u00e8me</a>".encode()], [packet("<x/>", "")]],
        "game ansi": [[b"http://game/", b"200 <a>caf\xe9 cr\xe8me</a>"], [packet("<x/>", "")]],
        "game empty answer": [[b"http://game/", b"200 "], [packet("<x/>", "")]], "game no server": [[], [packet("<x/><y/>", "")]],
        "game no confirm": [[], [packet("<x/>", 'confirm="0"')]], "game confirmed": [main, [packet("<x/>", 'confirm="0"')]],
        "game time out": [[b"http://game/", b"cut "], [packet("<x/>", ""), packet("<z/>", "")]],
        "offline": [[b"!offline"], [packet("<x/>", "")]], "offline levels": [[b"!offline"], [packet("<get_coins uid='7'/>")]],
        "twice": [main, [packet("<x/>", ""), packet("<y/>", ""), b"X", packet("<z/>", "")]],
        "nothing": [main, [packet("")]], "nothing, answered": [page(b"", ok.format("a")), [packet("")]],
        "levels none": [page(b"/usergames/" + b64("Rock").encode() + b"?userid=7", answer("<get_sh_levels r='0'/>")),
                        [packet(listed.format("tn/", 1))]],
        "picture again": [[*pictures, *folders("tn\\"), b"tn\\p.jpg", b"old"],
                          [packet('<load_tn n="p.jpg" tnpath="tn" tnurl="http://levels/1.jpg"/>')]], "h 2": [main, [packet("<get_coins uid='7'/>", 'h="2"')]],
        "early": [main, [b"-", packet("<x/>", ""), loaded]],
        # levels
        "add level": [page(f"/usergames/{b64('Rock')}/{b64('a?>')}".encode(), ok.format("add_level")), [packet('<add_level gn="Rock" n="a?&gt;"/>')]],
        "save level": [page(b"/usergames/save?levelid=0&userid=7", ok.format("save_level")), [packet(level.format("", "pic/a.jpg"))]],
        "save level again": [page(b"/usergames/save?levelid=12&userid=7", ok.format("save_level")), [packet(level.format(12, "pic/a.jpg"))]],
        "save level no picture": [[], [packet(level.format(12, "pic/none.jpg"))]],
        "save level empty": [page(b"/usergames/save?levelid=1&userid=7", ok.format("save_level")), [packet(
            '<save_level id="1" uid="7" tnurl="pic/a.jpg"/>')]],
        "levels": [[*shared, *pictures], [packet(listed.format("tn/new", 1))]], "levels no save": [shared, [packet(listed.format("tn/", 0))]],
        "levels save anyway": [[*shared, *pictures], [packet(listed.format("tn/", ""))]],
        "levels no picture": [[*shared, *pictures[:2]], [packet(listed.format("tn/", 1))]],
        "levels refused": [page(b"/usergames/" + b64("Rock").encode() + b"?userid=7", levels("get_sh_levels", 3)),
                           [packet(listed.format("tn/", 1))]],
        "levels wrong answer": [page(b"/usergames/" + b64("Rock").encode() + b"?userid=7", levels("other")), [packet(listed.format("tn/", 1))]],
        "levels bad answer": [page(b"/usergames/" + b64("Rock").encode() + b"?userid=7", "<a"), [packet(listed.format("tn/", 1))]],
        "levels no prolog": [page(b"/usergames/" + b64("Rock").encode() + b"?userid=7", levels("get_sh_levels")[len(PROLOG):]),
                             [packet(listed.format("tn/", 1))]],
        "levels bad folder": [[*shared, *pictures], [packet(listed.format("level.xml/x", 1))]],
        "levels no folder": [[*shared, *pictures], [packet(listed.format("", 1))]],
        "levels name taken": [[*shared, *pictures, *folders("tn\\", "tn\\One.jpg\\")], [packet(listed.format("tn", 1))]],
        "top": [page(f"/usergames/{b64('Rock')}/new/10".encode(), ok.format("get_top")), [packet('<get_top gn="Rock" t="new" c="10"/>')]],
        "search": [page(f"/usergames/{b64('Rock')}/search/name?word={b64('a b')}&size=5&page=2".encode(), ok.format("search")),
                   [packet('<search gn="Rock" t="name" w="a b" ps="5" pn="2"/>')]],
        "level": [good, [packet('<get_level id="5"/>')]], "level odd": [page(b"/usergames/5%20%3c", "x"), [packet('<get_level id="5 &lt;"/>')]],
        "info": [[*info, *pictures], [packet('<GET_LEVEL_INFO id="5" tnpath="tn" save="1"/>')]],
        "info no save": [info, [packet('<get_level_info id="5" tnpath="tn" save="0"/>')]],
        "delete": [page(b"/usergames/delete?levelid=5", ok.format("del_level")), [packet('<del_level id="5"/>')]],
        "end": [page(b"/usergames/5/endlevel?userid=7&rating=3&endlevel=1", ok.format("end_level")),
                [packet('<end_level id="5" uid="7" rat="3" end="1"/>')]],
        "coins": [page(b"/usergames/getcoins?userid=7", ok.format("get_coins")), [packet('<get_coins uid="7"/><get_level id="5"/>')]],
        "coins no server": [[], [packet('<get_coins uid="7"/>')]], "coins no user": [[], [packet("<get_coins/>")]],
        "coins time out": [page(b"/usergames/getcoins?userid=7", b"", b"cut "), [packet('<get_coins uid="7"/>')]],
        "coins no confirm": [[], [packet('<get_coins uid="7"/>', 'H="1" Confirm=" 0 "')]],
        "picture": [pictures, [packet('<load_tn n="p.jpg" tnpath="tn/a" tnurl="http://levels/1.jpg"/>')]],
        "picture missing": [[], [packet('<load_tn n="p.jpg" tnpath="tn/a" tnurl="http://levels/1.jpg"/>')]],
        "picture retry": [[*page(b"/1.jpg", b"half", b"cut "), *page(b"/1.jpg", b"", b"500 "), *pictures],
                          [packet('<load_tn n="p.jpg" tnpath="tn/a" tnurl="http://levels/1.jpg"/>')]],
        "unknown": [[], [packet("<dance/>")]], "text": [[], [packet("hello")]],
    }
    pic = [*folders("pic\\"), b"pic\\a.jpg", b"picture"]
    out = []
    for name, (server, events) in run.items():
        start = [] if events[0] == b"-" else [loaded]
        steps = [s for e in events if e != b"-" for s in ((e, b"X") if e[:1] == b"R" else (e,))]
        out.append((f"request {name}", SESSION, [b"!debug", *tree[:-1], *pic, *server, b"", *start, *steps]))
    no_host = [rdf.encode(b"<config><host value='http://game/'/></config>") if x == CONFIG else x for x in tree[:-1]]
    out += [("request no address", SESSION, [*no_host, *pic, b"", loaded, packet('<get_coins uid="7"/>'), b"X", packet(
        '<load_tn n="p" tnpath="tn" tnurl="http://levels/1.jpg"/>'), b"X"])]
    everything = [x for server, _ in run.values() for x in server if not x.startswith(b"!")]
    texts = [e for _, events in run.values() for e in events if e[:1] == b"R"]
    for i in range(60):
        steps = [r.choice([*r.choices(texts, k=4), b"X", b"X", ready, b"T"]) for _ in range(r.randrange(2, 12))]
        out.append((f"random request {i}", SESSION, [*tree[:-1], *pic, *everything, b"", loaded, *steps]))
    return out


def sessions(r):
    loaded, ready = commands("<loaded/>"), b"Y"
    users = rdf.encode(b"<users><user name='Ann'/></users>")
    tree = [b"..\\Config.ini", HUB, b"Store.xml", STORE, *folders("data\\", "data\\system\\", "data\\Ann\\"),
            b"data\\system\\config.rdf", CONFIG, b"data\\system\\users.rdf", users, b"data\\Ann\\save.rdf",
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
    return out + games(tree) + updates(r, tree) + requests(r, tree)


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
    """The original program with stand-ins for its surroundings. program.pas has the same ones."""

    def __init__(self, real_log=False):
        self.o = o = Original("UBFunkeys_v5")
        # what the program does first in SysUtils (its handlers for errors), VarUtils, Variants and IdCoderMIME
        for unit in (0x0040EA08, 0x00410940, 0x00418580, 0x00483348):
            o.call(unit)
        o.uc.mem_write(0x004CD68D, b"/")  # separators for dates and times from the settings of Windows
        o.uc.mem_write(0x004CD698, b":")
        self.xml = fakexml.FakeXml(o)
        self.clear()
        nothing = lambda *_: 0
        if not real_log:
            o.replace(0x004835E0, self.write_log)
            self.logging = Runner(True)
        o.replace(0x00472864, lambda text, result, _: self.xml.wide(result, fakexml.parse(o.read_widestring(text)).xml))
        o.replace(0x00487A04, lambda window, text, kind, source: self.debug(text, kind, source), 1)
        # timers
        o.replace(0x00433488, self.new_timer)
        o.replace(0x00433610, lambda t, on, _: self.timers[t].update(on=on & 0xFF))
        o.replace(0x00433620, lambda t, ms, _: self.timers[t].update(interval=ms))
        o.replace(0x00433630, lambda t, _, __, owner, code: self.timers[t].update(call=(code, owner)), 2)
        for va in (0x004193F0, 0x004193F8):  # CoInitialize, CoUninitialize
            o.replace(va, nothing, va == 0x004193F0)
        # threads: Create only notes whether they start suspended, Synchronize calls the method at once
        o.uc.mem_write(0x00423360, bytes.fromhex("88480CC3"))
        o.uc.mem_write(0x004236A0, bytes.fromhex("8B4424088B4C2404FFD1C20800"))
        o.replace(0x004236C8, self.start_thread)
        # windows
        note = lambda word: lambda w, value, _: self.set_part(w, word, value)
        for va, word in ((0x0043DF04, "Left"), (0x0043DF28, "Top"), (0x0043DF50, "Width"), (0x0043DF74, "Height"),
                         (0x004575AC, "ClientWidth"), (0x004575DC, "ClientHeight")):
            o.replace(va, note(word))
        o.replace(0x0043E6A4, lambda w, on, _: self.set_part(w, "Visible", on & 0xFF))
        o.replace(0x0045AB20, lambda w, *_: self.set_part(w, "Visible", 1))
        o.replace(0x0043E198, lambda w, *_: o.u32(w + 0x48) - 6)
        o.replace(0x0043E1DC, lambda w, *_: o.u32(w + 0x4C) - 28)
        o.replace(0x00444FA4, lambda w, *_: w)
        for va in (0x00457F8C, 0x00407BB8, 0x00426BF0, 0x00458244, 0x00427A90):  # border, color, canvas
            o.replace(va, nothing)
        o.replace(0x004567C8, lambda *_: self.new_window("window"))
        o.replace(0x00462BC4, lambda *_: self.new_window("flash"))
        o.replace(0x004B5E4C, lambda *_: self.new_window("page"))
        o.replace(0x004B5970, lambda page, name, url: self.say(f"page {o.read_ansistring(name)} {o.read_ansistring(url)}"))
        # the Flash Player control
        o.replace(0x0046452C, self.load_movie)
        o.replace(0x00467D9C, lambda f, *_: self.say(f"{self.windows[f]} play"))
        o.replace(0x00463784, nothing)
        o.replace(0x00467E3C, self.set_variable)
        o.replace(0x00467F18, self.call_function)
        # the application and the screen
        o.replace(0x00432608, lambda text, *_: self.say("message " + o.read_ansistring(text)))
        o.replace(0x00432510, lambda text, *_: self.say("message " + o.read_ansistring(text)), 1)
        o.replace(0x0045E1A4, lambda *_: self.say("terminate"))
        o.replace(0x0045DF0C, lambda *_: self.say("update"))
        o.replace(0x0045E6C8, lambda app, slot, _: self.set_string(slot, HOME + "\\" + o.read_ansistring(o.u32(EXE_NAME))))
        o.replace(0x004C1D90, lambda *_: "noflash" not in self.flags)  # looks into the registry
        for va, part in ((0x0045BB80, lambda: self.screen[0]), (0x0045BB74, lambda: self.screen[1]),
                         (0x0045BBB0, lambda: self.screen[0] + 1), (0x0045BBA4, lambda: self.screen[1])):
            o.replace(va, lambda *_, part=part: part())
        self.windows_functions()
        o.replace(0x00496BE0, lambda *_: self.new_window("http"))
        o.replace(0x004984AC, lambda http, *_: http + 0x200)
        self.close_connection = o.stub(self.fail)
        window = lambda **m: o.alloc(b"".join(struct.pack("<I", m.get(f"m{4 * i - 0x20:X}", 0)) for i in range(0x40))) + 0x20
        free = o.stub(lambda w, *_: self.free_window(w))
        self.tables = window(**{"m-4": free, "m-10": o.stub(nothing), "m40": o.stub(self.origin), "m68": o.stub(self.set_parent),
                                "m84": o.stub(self.set_bounds, 2), "mA8": o.stub(self.do_request, 2), "mC4": o.stub(lambda w, *_: self.say(f"{self.windows[w]} front"))})
        self.set_string(APP_PATH, HOME + "\\")
        self.set_string(EXE_NAME, "UBFunkeys.exe")
        for i, slot in enumerate((FLASH_LOG, UPDATE_LOG, NET_LOG)):
            self.set_word(slot, o.alloc(bytes(0x100)))
        self.ready = o.snapshot()

    def clear(self):
        self.logs, self.out, self.timers, self.windows, self.threads, self.flashes = {}, [], {}, {}, [], []
        self.flags, self.web, self.screen, self.guids = set(), [], [1280, 1024, 32], 0
        self.running = self.opened = self.reads = self.stop_at = self.tick_at = 0

    def say(self, text):
        self.out.append(text.encode("cp1252", "replace"))

    def set_word(self, slot, value):
        self.o.uc.mem_write(slot, struct.pack("<I", value))

    def set_string(self, slot, text):
        self.set_word(slot, self.o.ansistring(text))

    def write_log(self, logger, text, _):
        self.logs[logger] = self.logs.get(logger, "") + self.o.read_widestring(text) + "\r\n"

    def put_log(self, slot):
        self.out.append(wide(self.logs.get(self.o.u32(slot), "")))

    def debug(self, text, kind, source):
        self.say(f"debug {kind & 0xFF} {source & 0xFF}")
        self.out.append(wide(self.o.read_widestring(text)))

    # timers and threads
    def new_timer(self, *_):
        t = self.o.alloc(struct.pack("<I", self.tables) + bytes(60))
        self.timers[t], self.windows[t] = {"on": 1}, None
        return t

    def tick(self, timer):
        if self.timers[timer]["on"]:
            self.force(timer)

    def force(self, timer):
        code, owner = self.timers[timer]["call"]
        self.o.call(code, owner, timer)

    def start_thread(self, thread, *_):
        self.say("thread")
        self.threads.append(thread)

    # windows: Left, Top, Width and Height at 0040, the size inside the borders is 6 and 28 smaller
    def new_window(self, kind):
        w = self.o.alloc(struct.pack("<I", self.tables) + bytes(0x3FC))
        if kind == "flash":
            self.flashes.append(w)
            kind = f"flash {len(self.flashes)}"
        elif kind == "window":
            self.say("window new")
        elif kind == "http":
            self.say("http new")
        self.windows[w] = kind
        return w

    def free_window(self, w):
        if self.windows[w]:
            self.say(f"{self.windows[w]} free")
            if w in self.flashes:
                self.flashes[self.flashes.index(w)] = 0

    def set_part(self, w, word, value):
        name = self.windows[w]
        self.say(f"{name} {word} {value - ((value >> 31) << 32)}")
        at, extra = {"Left": (0x40, 0), "Top": (0x44, 0), "Width": (0x48, 0), "Height": (0x4C, 0), "ClientWidth": (0x48, 6),
                     "ClientHeight": (0x4C, 28), "Visible": (0x50, 0)}[word]
        self.set_word(w + at, value + extra & 0xFFFFFFFF)

    def set_parent(self, w, parent, _):
        self.say(f"{self.windows[w]} in {self.windows[parent]}")

    def set_bounds(self, w, left, top, width, height):
        self.o.uc.mem_write(w + 0x40, struct.pack("<4I", left, top, width, height))
        self.say(f"{self.windows[w]} bounds " + " ".join(str(v - ((v >> 31) << 32)) for v in (left, top, width, height)))

    def origin(self, w, point, _):
        self.o.uc.mem_write(point, struct.pack("<2I", self.o.u32(w + 0x40) + 3 & 0xFFFFFFFF, self.o.u32(w + 0x44) + 25 & 0xFFFFFFFF))

    # Flash Player
    def load_movie(self, flash, _, name):
        name = self.o.read_widestring(name)
        self.out.append(wide("movie " + name))
        if "bad" in name or "badscreen" in self.flags:
            raise DelphiError("no such movie")

    def set_variable(self, flash, name, value):
        self.out += [wide("set " + self.o.read_widestring(name)), wide(self.o.read_widestring(value))]

    def call_function(self, flash, request, _):
        request = self.o.read_widestring(request)
        self.say(f"{self.windows[flash]} call")
        self.out.append(wide(request))
        if "boom" in request:
            raise DelphiError("the game does not answer")

    # Windows
    def windows_functions(self):
        o, text = self.o, self.o.text

        def quit_window(window, message, wide_parameter, long_parameter):
            self.say(f"quit {text(self.hub[0])} {text(self.hub[1])}" if message == 0x12 else f"message {message:X}")
            return 1

        def find_window(cls, name):
            self.hub = cls, name
            return 0 if "nohub" in self.flags else 0x500

        def start_program(a, command, b, c, d, e, f, g, h, i):
            self.say("start " + text(command))
            return "missing" not in text(command)

        def shell_execute(window, verb, name, parameters, folder, show):
            assert (text(verb), show, parameters) == ("open", 0, 0)
            self.say(f"open {text(name)} in {text(folder)}")
            return 42

        def display_mode(mode, flags):
            bits, width, height = struct.unpack("<3I", o.read(mode + 104, 12))
            assert o.u32(mode + 40) == 0x1C0000 and flags == 4
            self.screen = [width, height, bits]
            self.say(f"mode {width} {height} {bits}")

        def position(window, after, left, top, width, height, flags):
            assert (after, flags) == (0xFFFFFFFF, 0x40)
            self.say(f"top {left} {top} {width} {height}")
            return 1

        def guid(target):
            self.guids += 1
            o.uc.mem_write(target, bytes.fromhex(f"{self.guids:08d}")[::-1] + bytes(12))
            return 0

        def version(name, handle, size, target):
            o.uc.mem_write(target, struct.pack("<4I", 0xFEEF04BD, 0x10000, 1 << 16, 7 << 16 | 95))
            return 1

        def query(data, name, target, size):
            self.set_word(target, data)
            return 1

        # the internet
        def start(agent, *_):
            self.agent = text(agent)
            return "noweb" not in self.flags

        def option(handle, number, value, size):
            if number == 2:  # the time for connecting; the other two get the same
                self.say(f"web {self.agent} {o.u32(value)}")
            return 1

        def open_url(handle, url, *_):
            url = text(url)
            self.say("get " + url)
            self.opened += 1
            if self.opened == self.stop_at and self.running:
                o.uc.mem_write(self.running + 0xD, b"\1")
            self.find_page(url)
            return self.kind != b"none"

        def status(request, what, target, size, index):
            if self.kind == b"huh ":
                return 0
            o.uc.mem_write(target, {b"cut ": b"200"}.get(self.kind, self.kind.strip()) + b"\0")
            return 1

        def read(request, target, size, done):
            part, self.data = self.data[:size], self.data[size:]
            o.uc.mem_write(target, part)
            self.set_word(done, len(part))
            self.reads += 1
            timer = self.load_timer()
            if self.reads == self.tick_at and timer and self.timers[timer]["on"]:
                code, owner = self.timers[timer]["call"]
                o.interrupt = code, owner, timer
            return bool(part) or self.kind != b"cut "

        for name, function in dict(
                FindWindowA=find_window, PostMessageA=quit_window, CreateProcessA=start_program, ShellExecuteA=shell_execute,
                ChangeDisplaySettingsA=display_mode, SetWindowPos=position, CoCreateGuid=guid,
                GetFileVersionInfoSizeA=lambda name, handle: 0 if "noversion" in self.flags else 64, GetFileVersionInfoA=version,
                VerQueryValueA=query, GetCursorPos=lambda point: 1, GetDC=lambda window: 1, ReleaseDC=lambda window, dc: 1,
                GetDeviceCaps=lambda dc, what: self.screen[{8: 0, 10: 1, 12: 2}[what]],
                InternetGetConnectedState=lambda flags, reserved: "offline" not in self.flags,
                InternetOpenA=lambda agent, kind, proxy, bypass, flags: start(agent), InternetSetOptionA=option,
                InternetOpenUrlA=lambda handle, url, headers, size, flags, context: open_url(handle, url),
                HttpQueryInfoA=status, InternetReadFile=read, InternetCloseHandle=lambda handle: 1).items():
            o.windows[name] = function

    def find_page(self, url):
        pages = [p for p in self.web if p[0] == url]
        page = pages[0][1] if pages else b"404 "
        if len(pages) > 1:
            self.web.remove(pages[0])
        self.kind, self.data = page[:4], page[4:]

    def do_request(self, http, method, url, source, response):
        o = self.o
        url = o.read_ansistring(url)
        self.say(f"http {method & 0xFF} {url}")
        field = lambda at: o.read_ansistring(o.u32(http + 0x200 + at))
        self.say(f"{o.read(http + 0x27C, 1)[0]} {field(0x74)} {field(0x68)} {field(0x24)}")
        self.out.append(o.read(o.u32(source + 4), o.u32(source + 8)))
        self.find_page(url)
        if self.kind == b"cut ":  # takes too long: the timer of the thread goes off
            code, owner = self.timers[o.u32(self.running + 0x58)]["call"]
            o.interrupt = code, owner, 0, self.close_connection
        elif self.kind != b"200 ":
            self.fail()
        elif self.data:  # into the fields of the TMemoryStream
            o.uc.mem_write(response + 4, struct.pack("<4I", o.alloc(self.data), *[len(self.data)] * 3))

    @staticmethod
    def fail(*_):
        raise DelphiError("HTTP error")

    def load_timer(self):
        """The progress timer of the running thread, if that is a TLoadUpdate."""
        timer = self.running and self.o.u32(self.running + 0x48)
        return timer if timer in self.timers else 0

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
            if texts[i][:1] == b"!":
                self.flags.add(texts[i][1:].decode())
                i += 1
            elif texts[i].startswith(b"http:"):
                self.web.append((texts[i].decode(), texts[i + 1]))
                i += 2
            elif texts[i].endswith(b"\\"):
                self.o.folders.add(name)
                i += 1
            else:
                self.o.files[name] = bytearray(b"" if b"locked" in texts[i] else texts[i + 1])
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
        self.clear()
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
            self.put_log(FLASH_LOG)
            self.list_files()
        elif op == LOAD_BASE64:
            o.files[f], text = bytearray(texts[0]), self.slot()
            out += [flag(o.call(0x004C0688, o.ansistring(HOME + "\\" + texts[1].decode()), text)), self.get_ansi(text)]
            self.put_log(FLASH_LOG)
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
            self.put_log(FLASH_LOG)
        elif op == SESSION:
            self.session(texts)
        elif op == LIST:
            u = o.call(0x004BC90C, 0x004BC898, 1, self.ansi(texts[0]), self.ansi(texts[2]), self.ansi(texts[1]))
            out += [self.get_ansi(u + 0x10), self.get_ansi(u + 0x18), self.get_ansi(u + 0x14)]
        elif op == OS:
            text = self.slot()
            o.call(0x004C00B8, o.alloc(bytes([int(texts[0])])), text)
            out.append(self.get_ansi(text))
        elif op == START:
            self.put_files(texts)
            if "updating" in self.flags:
                self.set_string(EXE_NAME, "UBFunkeys_Update.exe")
            out.append(flag(o.call(0x004C11CC)))
            result = flag(o.call(0x004C1E4C))
            out.append(result)
            self.list_files()
        elif op == LOG:
            self.out = self.logging.run_log(texts)
            return self.out
        elif op == GET_OS:
            family, major, minor = map(int, texts[:3])
            o.windows["GetVersionExA"] = lambda info: o.uc.mem_write(info + 4, struct.pack("<4I", major, minor, 0, family) + texts[3] +
                                                                     b"\0") or family != 9
            out.append(str(o.call(0x004C0020) & 0xFF).encode())
        elif op == ONLY:
            self.put_files(texts)
            o.windows["SetForegroundWindow"] = lambda window: self.say(f"show {o.text(self.hub[0])} {o.text(self.hub[1])}")
            out.append(flag(o.call(0x004C1D50)))
        elif op == UTF8:
            stream = struct.pack("<5I", o.u32(0x0041A720), o.alloc(texts[0]), len(texts[0]), 0, len(texts[0]))
            out.append(flag(o.call(0x0047BDE0, o.alloc(stream))))
        elif op == XML:
            try:
                out.append(wide(fakexml.parse(texts[0].decode("utf-16-le")).xml))
            except fakexml.DelphiError:
                out.append(wide("error"))
        return out

    def run_log(self, texts):
        o = self.o
        o.restore(self.ready)
        o.folders = {HOME}
        self.clear()
        command = o.alloc(b"UBFunkeys.exe " + texts[0] + b"\0")
        o.windows["GetCommandLineA"] = lambda: command
        o.windows["GetLocalTime"] = lambda target: o.uc.mem_write(target, struct.pack("<8H", 2009, 8, 4, 20, 9, 5, 7, 42))
        for _ in range(2):
            log = o.call(0x00483418, 0x004833EC, 1, o.ansistring("test.log"))
            timer = o.u32(log + 8)
            self.say(f"timer {self.timers[timer]['on'] & 1} {self.timers[timer]['interval']}")
            for t in texts[1:]:
                if t:
                    o.call(0x004835E0, log, self.wide(t))
                else:
                    self.tick(timer)
            o.call(0x004835A0, log, 1)
        self.list_files()
        return self.out

    def session(self, texts):
        o = self.o
        events = texts[self.put_files(texts):]
        o.uc.mem_write(OS_NUMBER, b"\7")
        o.uc.mem_write(ADMIN, bytes(["admin" in self.flags]))
        self.set_word(IDLE_KEYS, 5)
        self.set_word(PAGE_WAIT, 6)
        if "debug" in self.flags:
            self.set_word(DEBUG_WINDOW, window := self.new_window("debug"))
        form = self.new_window("form")
        o.uc.mem_write(form + 0x40, struct.pack("<2I", 100, 50))
        self.set_word(MAIN_FORM, form)
        o.call(0x004C5E04, form)
        manager, games = o.u32(form + 0x330), o.u32(form + 0x334)
        send, answer, wait, update = o.u32(manager + 4), o.u32(manager + 8), o.u32(games + 8), o.u32(o.u32(manager + 0xF0) + 4)
        number = lambda parts, i: int(parts[i] or b"0") if i < len(parts) else 0
        for e in events:
            kind, rest = e[:1], e[1:]
            parts = rest.split(b"\0")
            if kind == b"R":
                o.call(0x004C4D98, manager, self.wide(rest))
            elif kind in b"TAWU":
                self.tick({b"T": send, b"A": answer, b"W": wait, b"U": update}[kind])
            elif kind == b"Y":
                o.call(0x004C58F4, manager)
            elif kind == b"N":
                self.set_word(manager + 0xF4, 1)
            elif kind in b"CF":
                i = rest[0] - 49
                flash = self.flashes[i] if i < len(self.flashes) else 0
                if flash and kind == b"C":
                    o.call(o.u32(flash + 0x280), o.u32(flash + 0x284), flash, self.wide(rest[1:]))
                elif flash:
                    command, _, data = rest[1:].partition(b"\0")
                    o.call(o.u32(flash + 0x278), o.u32(flash + 0x27C), flash, self.wide(wide(command.decode())), self.wide(data))
            elif kind in b"Hh":
                data = struct.pack("<3I", 0x0E321AB2 if kind == b"H" else 1, len(rest), o.alloc(rest + b"\0"))
                o.call(0x004C6544, form, o.alloc(struct.pack("<4I", 0x4A, 0, o.alloc(data), 0)))
            elif kind == b"Q":
                action = o.alloc(b"\2")
                o.call(0x004C6494, form, form, action)
                self.say(f"action {o.read(action, 1)[0]}")
            elif kind == b"M":
                message = [number(parts, i) for i in range(5)]
                handled = o.alloc(b"\0")
                o.call(0x004C69F8, form, o.alloc(struct.pack("<7I", 0, *message[:3], 0, *message[3:])), handled)
                self.say(f"handled {o.read(handled, 1)[0]} {o.u32(IDLE_KEYS)} {o.u32(PAGE_WAIT)}")
            elif kind == b"I":
                page = self.new_window("page")
                self.set_word(page + 0x30, inner := o.alloc(bytes(0x200)))
                o.uc.mem_write(inner + 0x1A6, bytes([rest == b"1"]))
                self.set_word(form + 0x2FC, page)
            elif kind == b"X" and self.threads:
                self.running = self.threads.pop(0)
                self.stop_at, self.tick_at = number(parts, 0) + self.opened, number(parts, 1) + self.reads
                o.call(o.u32(o.u32(self.running) + 4), self.running)
            elif kind == b"P" and self.running and o.u32(self.running) != 0x4B836C:
                self.set_word(CURRENT, 1)
                self.set_word(UPDATES + 0x40, number(parts, 0))
                self.force(self.load_timer() or o.u32(self.running + 0x5C))
                self.set_word(CURRENT, 0)
                self.set_word(UPDATES + 0x40, 0)
        while self.timers[send]["on"] or self.timers[answer]["on"]:
            self.tick(send if self.timers[send]["on"] else answer)
        for i in range(4):
            slot = UPDATES + 0x44 * i
            text = o.read(slot + 0x2A, 21)
            self.out.append(text[1:text[0] + 1] + f" {o.u32(slot + 0x40)}".encode())
        self.out.append(str(o.u32(CURRENT)).encode() + b" " + self.get_ansi(NEW_EXE))
        for t in (send, answer, wait, update):
            self.say(f"timer {self.timers[t]['on'] & 1} {self.timers[t]['interval']}")
        if self.running:
            t = next(self.timers[o.u32(self.running + at)] for at in (0x48, 0x5C, 0x58) if o.u32(self.running + at) in self.timers)
            self.say(f"timer {t['on'] & 1} {t['interval']}")
        o.call(0x004C62B0, form)
        self.put_log(FLASH_LOG)
        self.put_log(UPDATE_LOG)
        self.put_log(NET_LOG)
        self.list_files()


def normal(texts):
    """Delphi and Free Pascal word their error messages differently."""
    out = []
    for t in texts:
        if "exception".encode("utf-16-le") in t.lower() or wide(NO_FILE) in t:
            lines = t.decode("utf-16-le", "surrogatepass").split("\r\n")
            t = wide("\r\n".join(x.partition(":")[0] if "exception" in x[:24].lower() else x.partition(NO_FILE)[0] for x in lines))
        out.append(t)
    return out


def recon_results(tests):
    BUILD.mkdir(parents=True, exist_ok=True)
    subprocess.run(["fpc", "-B", "-v0", "-l-", "-O2", f"-FU{BUILD}", f"-Fu{ROOT / 'src/native'}", f"-Fu{ROOT / 'src/native/lib'}",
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
        except Exception as e:
            e.add_note(f"in case {name}")
            raise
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
