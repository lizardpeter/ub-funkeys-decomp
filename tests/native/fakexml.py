"""Stands in for Delphi's XMLDoc unit and the Windows XML parser when functions of the original run in the emulator.

Same behaviour as src/native/lib/XmlNodes.pas, which our code uses; test_program.py compares the two. The numbers in the
tables are positions in the original's interface tables.
"""
import struct

from original import DelphiError, path

LOAD, LOAD_ANSI, NEW = 0x004729E4, 0x00472A1C, 0x00472A54


def escape(s, quotes=False):
    s = s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
    return s.replace('"', "&quot;") if quotes else s


class Node:
    def __init__(self, kind, name, value=""):
        self.kind, self.name, self.value, self.parent, self.attributes, self.children = kind, name, value, None, [], []

    def append(self, node):
        if node.parent:
            node.parent.children = [c for c in node.parent.children if c is not node]
        node.parent = self
        self.children.append(node)

    def attribute(self, name):
        return next((a for a in self.attributes if a.name == name), None)

    def set(self, name, value):
        if self.attribute(name):
            self.attribute(name).value = value
        else:
            self.attributes.append(Node("attribute", name, value))

    @property
    def is_text(self):
        return self.kind == "element" and len(self.children) == 1 and self.children[0].kind in ("text", "cdata")

    @property
    def node_value(self):
        return self.children[0].value if self.is_text else None if self.kind in ("document", "element") else self.value

    @property
    def text(self):
        if self.kind == "element" and self.children and not self.is_text:
            raise DelphiError(f'Element "{self.name}" does not contain a single text node')
        return self.inner

    @property
    def inner(self):
        return "".join(c.inner for c in self.children if c.kind != "other") if self.children else self.value

    @property
    def xml(self):
        if self.kind == "document":
            return "".join(c.xml + "\r\n" for c in self.children)
        if self.kind == "element":
            start = " ".join([f"<{self.name}", *(a.xml for a in self.attributes)])
            return f"{start}>{''.join(c.xml for c in self.children)}</{self.name}>" if self.children else start + "/>"
        return {"attribute": f'{self.name}="{escape(self.value, True)}"', "text": escape(self.value),
                "cdata": f"<![CDATA[{self.value}]]>", "other": self.value}[self.kind]


def parse(text):
    p, node, roots = 0, Node("document", "#document"), 0
    document = node

    def fail():
        raise DelphiError(f"XML error at character {p + 1}")

    def until(stop):
        nonlocal p
        n = text.find(stop, p)
        if n < 0:
            fail()
        out, p = text[p:n], n + len(stop)
        return out

    def blank():
        nonlocal p
        while p < len(text) and text[p] <= " ":
            p += 1

    def name():
        nonlocal p
        start = p
        while p < len(text) and (text[p] > "\x7f" or text[p].isalpha() or text[p] in "_:" or
                                 p > start and (text[p].isdigit() or text[p] in "-.")):
            p += 1
        if p == start:
            fail()
        return text[start:p]

    def unescape(s, attribute=False):
        out, i = "", 0
        s = s.replace("\r\n", "\n").replace("\r", "\n")
        while i < len(s):
            if s[i] == "<":
                fail()
            if s[i] != "&":
                out += " " if attribute and s[i] < " " else s[i]
                i += 1
                continue
            n = s.find(";", i)
            if n < 0:
                fail()
            entity = s[i + 1:n]
            known = {"amp": "&", "lt": "<", "gt": ">", "quot": '"', "apos": "'"}
            if entity in known:
                out += known[entity]
            elif entity[:1] == "#":
                try:
                    code = int(entity[2:], 16) if entity[1:2] == "x" else int(entity[1:])
                except ValueError:
                    code = 0
                if code <= 0:
                    fail()
                out += chr(code) if code < 0x10000 else chr(code).encode("utf-16-le").decode("utf-16-le", "surrogatepass")
            else:
                fail()
            i = n + 1
        return out

    while p < len(text):
        if text.startswith("<!--", p):
            p += 4
            node.append(Node("other", "#comment", f"<!--{until('-->')}-->"))
        elif text.startswith("<![CDATA[", p):
            if node is document:
                fail()
            p += 9
            node.append(Node("cdata", "#cdata-section", until("]]>")))
        elif text.startswith("<?", p):
            p += 2
            s = until("?>")
            node.append(Node("other", s.split(" ")[0], f"<?{s}?>"))
        elif text.startswith("</", p):
            p += 2
            n = name()
            blank()
            if not text.startswith(">", p) or node is document or node.name != n:
                fail()
            p += 1
            node = node.parent
        elif text.startswith("<", p):
            p += 1
            roots += node is document
            if roots > 1:
                fail()
            child = Node("element", name())
            node.append(child)
            node = child
            while True:
                blank()
                if text.startswith((">", "/>"), p):
                    break
                n = name()
                blank()
                if not text.startswith("=", p):
                    fail()
                p += 1
                blank()
                quote = text[p:p + 1]
                if quote not in ('"', "'") or node.attribute(n):
                    fail()
                p += 1
                node.set(n, unescape(until(quote), True))
                if not text.startswith((" ", ">", "/>", "\t", "\n", "\r"), p):
                    fail()
            if text.startswith("/>", p):
                node = node.parent
                p += 1
            p += 1
        else:
            n = text.find("<", p)
            s, p = (text[p:], len(text)) if n < 0 else (text[p:n], n)
            if not s.strip("".join(map(chr, range(33)))):
                continue
            if node is document:
                fail()
            node.append(Node("text", "#text", unescape(s)))
    if node is not document or not roots:
        fail()
    return document


class FakeXml:
    def __init__(self, original):
        self.o = o = original
        self.objects, self.va = {}, {}
        o.replace(LOAD, lambda text, result, _: self.give(result, parse(o.read_widestring(text))))
        o.replace(LOAD_ANSI, lambda text, result, _: self.give(result, parse(o.read_ansistring(text))))
        o.replace(NEW, self.new)
        node = {0x0C: self.get_attribute, 0x10: lambda n, r, _: self.give(r, (n, "attributes")),
                0x14: lambda n, r, _: self.give(r, (n, "children")),
                0x18: lambda n, r, _: self.give(r, next((c for c in n.children if c.kind == "element"), None)),
                0x24: lambda n, *_: bool(n.children),
                0x28: lambda n, *_: n.is_text, 0x34: lambda n, r, _: self.wide(r, n.name),
                0x3C: lambda n, r, _: self.variant(r, n.node_value), 0x50: lambda n, r, _: self.wide(r, n.text),
                0x54: lambda n, r, _: self.wide(r, n.xml),
                0x58: lambda n, name, value: n.set(o.read_widestring(name), self.read_variant(value)),
                0x6C: (self.add_child, 1), 0x88: lambda n, name, _: bool(n.attribute(o.read_widestring(name))),
                0x94: self.load_file,
                0xB8: lambda n, r, _: self.wide(r, n.xml)}
        nodes = {0x0C: lambda l, *_: len(self.items(l)), 0x10: self.get_node, 0x18: self.add,
                 0x34: lambda l, r, _: self.give(r, self.items(l)[0] if self.items(l) else None),
                 0x38: lambda l, name, r: self.give(r, self.find(l, o.read_widestring(name))),
                 0x48: lambda l, i, r: self.give(r, self.at(l, i))}
        self.tables = {Node: self.table(node), tuple: self.table(nodes)}

    def table(self, methods):
        raw = [0, self.o.stub(lambda *_: 1, 1), self.o.stub(lambda *_: 1, 1)]
        for i in range(3, 0x30):
            if 4 * i in methods:
                m = methods[4 * i]
                f, stack = m if isinstance(m, tuple) else (m, 0)
                raw.append(self.o.stub(lambda self_, edx, ecx, *more, f=f: f(self.objects[self_], edx, ecx, *more), stack))
            else:
                raw.append(self.o.stub(lambda *_, i=i: self.missing(4 * i)))
        return self.o.alloc(struct.pack(f"<{len(raw)}I", *raw))

    @staticmethod
    def missing(at):
        raise NotImplementedError(f"XML method {at:X}")

    # values
    def give(self, slot, thing):
        va = 0
        if thing is not None:
            key = id(thing) if isinstance(thing, Node) else (id(thing[0]), thing[1])
            va = self.va.get(key)
            if va is None:
                va = self.va[key] = self.o.alloc(struct.pack("<I", self.tables[type(thing)]))
                self.objects[va] = thing
        self.o.uc.mem_write(slot, struct.pack("<I", va))

    def wide(self, slot, text):
        self.o.uc.mem_write(slot, struct.pack("<I", self.o.widestring(text)))

    def variant(self, slot, value):
        self.o.uc.mem_write(slot, struct.pack("<IIII", 1, 0, 0, 0) if value is None else
                            struct.pack("<IIII", 8, 0, self.o.widestring(value), 0))

    def read_variant(self, va):
        kind, value = self.o.u32(va) & 0xFFFF, self.o.u32(va + 8)
        if kind == 8:
            return self.o.read_widestring(value)
        if kind == 0x100:
            return self.o.read_ansistring(value)
        if kind in (2, 3, 16, 17, 18, 19):
            return value
        raise NotImplementedError(f"variant type {kind}")

    # methods
    def new(self, version, result, _):
        d = Node("document", "#document")
        if version:
            d.append(Node("other", "xml", f'<?xml version="{self.o.read_widestring(version)}"?>'))
        self.give(result, d)

    def load_file(self, n, name, _):
        raw = self.o.files.get(path(self.o.read_widestring(name)))
        if raw is None:
            raise DelphiError("no such file")
        n.children = []
        for child in parse(raw.decode("utf-8-sig", "replace")).children[:]:
            child.parent = None
            n.append(child)

    def get_attribute(self, n, name, result):
        a = n.attribute(self.o.read_widestring(name))
        self.variant(result, a.value if a else None)

    def add_child(self, n, name, index, result):
        child = Node("element", self.o.read_widestring(name))
        n.append(child)
        self.give(result, child)

    @staticmethod
    def items(l):
        return getattr(*l)

    def at(self, l, i):
        if not 0 <= i < len(self.items(l)):
            raise DelphiError(f"List index out of bounds ({i})")
        return self.items(l)[i]

    def find(self, l, name):
        return next((n for n in self.items(l) if n.name == name), None)

    def get_node(self, l, which, result):
        which = self.read_variant(which)
        n = self.at(l, which) if isinstance(which, int) else self.find(l, which)
        if n is None:
            raise DelphiError("Node not found")
        self.give(result, n)

    def add(self, l, node, _):
        l[0].append(self.objects[node])
        return len(l[0].children) - 1
