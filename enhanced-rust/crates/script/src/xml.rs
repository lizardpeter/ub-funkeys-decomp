//! `XML` and `XMLNode`.
use crate::{
    LoadKind, Vm,
    globals::keep,
    heap::{HIDDEN, Kind},
    run::Res,
    value::{Obj, Text, Value},
};

#[derive(Default)]
pub struct Node {
    /// 1 for an element, 3 for text.
    pub kind: u8,
    pub name: Option<Text>,
    pub value: Option<Text>,
    /// The object with the attributes, made when first asked for.
    pub attributes: Option<Obj>,
    pub children: Vec<Obj>,
    pub parent: Option<Obj>,
    /// The array of children that scripts have seen last, until something changes.
    pub list: Option<Obj>,
}

fn escape(t: &str) -> String {
    let mut out = String::with_capacity(t.len());
    for c in t.chars() {
        match c {
            '&' => out.push_str("&amp;"),
            '<' => out.push_str("&lt;"),
            '>' => out.push_str("&gt;"),
            '"' => out.push_str("&quot;"),
            '\'' => out.push_str("&apos;"),
            c => out.push(c),
        }
    }
    out
}

fn unescape(t: &str) -> String {
    if !t.contains('&') {
        return t.to_string();
    }
    let mut out = String::with_capacity(t.len());
    let mut rest = t;
    while let Some(at) = rest.find('&') {
        out.push_str(&rest[..at]);
        rest = &rest[at..];
        let end = rest.find(';').filter(|e| *e < 12);
        let c = end.and_then(|e| match &rest[1..e] {
            "amp" => Some('&'),
            "lt" => Some('<'),
            "gt" => Some('>'),
            "quot" => Some('"'),
            "apos" => Some('\''),
            "nbsp" => Some('\u{a0}'),
            n => {
                let n = n.strip_prefix('#')?;
                let n = n.strip_prefix(['x', 'X']).map_or_else(|| n.parse().ok(), |h| u32::from_str_radix(h, 16).ok());
                char::from_u32(n?)
            }
        });
        match (c, end) {
            (Some(c), Some(e)) => {
                out.push(c);
                rest = &rest[e + 1..];
            }
            _ => {
                out.push('&');
                rest = &rest[1..];
            }
        }
    }
    out.push_str(rest);
    out
}

impl Vm {
    fn node(&self, o: Obj) -> Option<&Node> {
        if let Kind::Xml(n) = &self.heap[o].kind { Some(n) } else { None }
    }

    fn node_mut(&mut self, o: Obj) -> Option<&mut Node> {
        if let Kind::Xml(n) = &mut self.heap[o].kind { Some(n) } else { None }
    }

    fn new_node(&mut self, kind: u8, name: Option<Text>, value: Option<Text>) -> Obj {
        let proto = self.protos.xml_node;
        self.instance(proto, Kind::Xml(Box::new(Node { kind, name, value, ..Node::default() })))
    }

    fn attributes(&mut self, o: Obj) -> Obj {
        if let Some(a) = self.node(o).and_then(|n| n.attributes) {
            return a;
        }
        // It inherits nothing, so that every name is free.
        let a = self.heap.add(crate::heap::Object::new(None, Kind::Plain));
        if let Some(n) = self.node_mut(o) {
            n.attributes = Some(a);
        }
        a
    }

    pub fn xml_get(&mut self, o: Obj, name: &str) -> Option<Value> {
        let n = self.node(o)?;
        let text = |t: &Option<Text>| t.clone().map_or(Value::Null, Value::Text);
        let object = |o: Option<Obj>| o.map_or(Value::Null, Value::Object);
        let beside = |by: isize| {
            let family = &self.node(n.parent?)?.children;
            let at = family.iter().position(|c| *c == o)?.checked_add_signed(by)?;
            family.get(at).copied()
        };
        Some(match name {
            "nodeName" => text(&n.name),
            "nodeValue" => text(&n.value),
            "nodeType" => i32::from(n.kind).into(),
            "firstChild" => object(n.children.first().copied()),
            "lastChild" => object(n.children.last().copied()),
            "parentNode" => object(n.parent),
            "nextSibling" => object(beside(1)),
            "previousSibling" => object(beside(-1)),
            "attributes" => self.attributes(o).into(),
            "childNodes" => match n.list {
                Some(l) => l.into(),
                None => {
                    let list = n.children.iter().map(|c| Value::Object(*c)).collect();
                    let list = self.array(list);
                    self.node_mut(o)?.list = Some(list);
                    list.into()
                }
            },
            "prefix" | "localName" | "namespaceURI" => {
                let full = n.name.clone()?;
                let (prefix, local) = full.split_once(':').unwrap_or(("", &full));
                if name == "localName" { local } else { prefix }.into()
            }
            _ => return None,
        })
    }

    pub fn xml_set(&mut self, o: Obj, name: &str, value: &Value) -> Res<bool> {
        if !matches!(name, "nodeName" | "nodeValue" | "attributes") {
            let fixed = [
                "firstChild",
                "lastChild",
                "parentNode",
                "nextSibling",
                "previousSibling",
                "childNodes",
                "nodeType",
                "prefix",
                "localName",
                "namespaceURI",
            ];
            return Ok(fixed.contains(&name));
        }
        let text = if value.is_nothing() { None } else { Some(self.text(value)?) };
        if let Some(n) = self.node_mut(o) {
            match name {
                "nodeName" => n.name = text,
                "nodeValue" => n.value = text,
                _ => n.attributes = value.object().or(n.attributes),
            }
        }
        Ok(true)
    }

    fn unlink(&mut self, child: Obj) {
        let Some(parent) = self.node_mut(child).and_then(|n| n.parent.take()) else { return };
        if let Some(p) = self.node_mut(parent) {
            p.children.retain(|c| *c != child);
            p.list = None;
        }
    }

    fn link(&mut self, parent: Obj, child: Obj, before: Option<Obj>) {
        // nothing goes into itself
        let mut at = Some(parent);
        while let Some(o) = at {
            if o == child {
                return;
            }
            at = self.node(o).and_then(|n| n.parent);
        }
        self.unlink(child);
        if let Some(p) = self.node_mut(parent) {
            let at = before.and_then(|b| p.children.iter().position(|c| *c == b)).unwrap_or(p.children.len());
            p.children.insert(at, child);
            p.list = None;
        }
        if let Some(c) = self.node_mut(child) {
            c.parent = Some(parent);
        }
    }

    fn clone_node(&mut self, o: Obj, deep: bool) -> Obj {
        let Some(n) = self.node(o) else { return self.plain() };
        let (kind, name, value, attributes) = (n.kind, n.name.clone(), n.value.clone(), n.attributes);
        let children = if deep { n.children.clone() } else { Vec::new() };
        let new = self.new_node(kind, name, value);
        if let Some(a) = attributes {
            let props = self.heap[a].props.clone();
            let own = self.attributes(new);
            self.heap[own].props = props;
        }
        for c in children {
            let c = self.clone_node(c, true);
            self.link(new, c, None);
        }
        new
    }

    fn write_node(&mut self, o: Obj, out: &mut String) -> Res<()> {
        let Some(n) = self.node(o) else { return Ok(()) };
        if n.kind == 3 {
            out.push_str(&escape(n.value.as_deref().unwrap_or_default()));
            return Ok(());
        }
        let (name, attributes, children) = (n.name.clone(), n.attributes, n.children.clone());
        if let Some(name) = &name {
            out.push('<');
            out.push_str(name);
            let list: Vec<_> = match attributes {
                Some(a) => self.heap[a].props.keys().cloned().collect(),
                None => Vec::new(),
            };
            for key in list {
                let v = self.get(&attributes.unwrap_or(o).into(), &key)?;
                let v = self.text(&v)?;
                out.push_str(&format!(" {key}=\"{}\"", escape(&v)));
            }
            if children.is_empty() {
                out.push_str(" />");
                return Ok(());
            }
            out.push('>');
        }
        for c in children {
            self.write_node(c, out)?;
        }
        if let Some(name) = name {
            out.push_str(&format!("</{name}>"));
        }
        Ok(())
    }

    /// Reads a document into `root`. Says Flash's number for what is wrong with it, 0 for nothing.
    fn parse(&mut self, root: Obj, text: &str, ignore_white: bool) -> i32 {
        let old = self.node(root).map(|n| n.children.clone()).unwrap_or_default();
        old.into_iter().for_each(|c| self.unlink(c));
        let mut at = root;
        let mut names: Vec<Text> = Vec::new();
        let mut rest = text;
        while !rest.is_empty() {
            let Some(tag) = rest.strip_prefix('<') else {
                let end = rest.find('<').unwrap_or(rest.len());
                let (words, after) = rest.split_at(end);
                rest = after;
                if !(ignore_white && words.trim_matches([' ', '\t', '\r', '\n']).is_empty()) {
                    let node = self.new_node(3, None, Some(unescape(words).into()));
                    self.link(at, node, None);
                }
                continue;
            };
            let mut skip = |start: &str, end: &str| {
                let body = tag.strip_prefix(start)?;
                let to = body.find(end)?;
                rest = &body[to + end.len()..];
                Some(&body[..to])
            };
            if let Some(words) = skip("![CDATA[", "]]>") {
                let node = self.new_node(3, None, Some(words.into()));
                self.link(at, node, None);
                continue;
            }
            if let Some(declaration) = skip("?", "?>") {
                if declaration.starts_with("xml") {
                    let whole = format!("<?{declaration}?>");
                    self.define(root, "xmlDecl", whole, 0);
                }
                continue;
            }
            if skip("!--", "-->").is_some() || skip("!", ">").is_some() {
                continue;
            }
            if let Some(name) = skip("/", ">") {
                match names.pop() {
                    Some(open) if *open == *name.trim() => {}
                    Some(_) => return -9,
                    None => return -10,
                }
                at = self.node(at).and_then(|n| n.parent).unwrap_or(root);
                continue;
            }
            let end = tag.find(|c: char| c.is_whitespace() || c == '>' || c == '/').unwrap_or(tag.len());
            let name: Text = tag[..end].into();
            if name.is_empty() {
                return -6;
            }
            let node = self.new_node(1, Some(name.clone()), None);
            self.link(at, node, None);
            let mut list = tag[end..].trim_start();
            loop {
                if let Some(after) = list.strip_prefix("/>") {
                    rest = after;
                    break;
                }
                if let Some(after) = list.strip_prefix('>') {
                    (rest, at) = (after, node);
                    names.push(name.clone());
                    break;
                }
                let Some((key, after)) = list.split_once('=') else { return -6 };
                let after = after.trim_start();
                let Some(quote) = after.chars().next().filter(|c| matches!(c, '"' | '\'')) else { return -8 };
                let Some((value, after)) = after[1..].split_once(quote) else { return -8 };
                let attributes = self.attributes(node);
                // the first of two alike counts
                if !self.heap[attributes].props.contains_key(key.trim()) {
                    self.define(attributes, key.trim(), unescape(value), 0);
                }
                list = after.trim_start();
            }
        }
        if names.is_empty() { 0 } else { -9 }
    }

    pub fn xml_class(&mut self) {
        let (g, p, x) = (self.global, self.protos.xml_node, self.protos.xml);
        self.class(
            g,
            "XMLNode",
            p,
            |_, _, _| Ok(Value::Undefined),
            |vm, this, args| {
                let kind = vm.arg_int(args, 0)? as u8;
                let text = Some(vm.arg_text(args, 1)?);
                let (name, value) = if kind == 1 { (text, None) } else { (None, text) };
                keep(vm, this, Kind::Xml(Box::new(Node { kind, name, value, ..Node::default() })))
            },
        );
        self.class(
            g,
            "XML",
            x,
            |_, _, _| Ok(Value::Undefined),
            |vm, this, args| {
                keep(vm, this, Kind::Xml(Box::new(Node { kind: 1, ..Node::default() })))?;
                if args.first().is_some_and(|v| !v.is_nothing()) {
                    parse_xml(vm, this, args)?;
                }
                Ok(Value::Undefined)
            },
        );
        self.method(p, "appendChild", |vm, this, args| {
            if let (Some(p), Some(c)) = (this.object(), args.first().and_then(Value::object)) {
                vm.link(p, c, None);
            }
            Ok(Value::Undefined)
        });
        self.method(p, "insertBefore", |vm, this, args| {
            if let (Some(p), Some(c)) = (this.object(), args.first().and_then(Value::object)) {
                vm.link(p, c, args.get(1).and_then(Value::object));
            }
            Ok(Value::Undefined)
        });
        self.method(p, "removeNode", |vm, this, _| {
            this.object().into_iter().for_each(|o| vm.unlink(o));
            Ok(Value::Undefined)
        });
        self.method(p, "cloneNode", |vm, this, args| {
            let deep = args.first().is_some_and(|v| vm.truth(v));
            Ok(this.object().map_or(Value::Undefined, |o| vm.clone_node(o, deep).into()))
        });
        self.method(p, "hasChildNodes", |vm, this, _| {
            Ok(this.object().and_then(|o| vm.node(o)).is_some_and(|n| !n.children.is_empty()).into())
        });
        self.method(p, "toString", |vm, this, _| {
            let mut out = String::new();
            if let Some(o) = this.object() {
                if let Some(crate::heap::Prop { slot: crate::heap::Slot::Value(Value::Text(d)), .. }) = vm.own(o, "xmlDecl") {
                    out.push_str(d);
                }
                vm.write_node(o, &mut out)?;
            }
            Ok(out.into())
        });
        self.method(x, "createElement", |vm, _, args| {
            let name = vm.arg_text(args, 0)?;
            Ok(vm.new_node(1, Some(name), None).into())
        });
        self.method(x, "createTextNode", |vm, _, args| {
            let text = vm.arg_text(args, 0)?;
            Ok(vm.new_node(3, None, Some(text)).into())
        });
        self.method(x, "parseXML", parse_xml);
        self.method(x, "load", |vm, this, args| {
            let url = vm.arg_text(args, 0)?;
            if let Some(o) = this.object() {
                vm.load(o, LoadKind::Xml, &url, None);
            }
            Ok(true.into())
        });
        self.method(x, "onData", |vm, this, args| {
            let text = args.first().cloned().unwrap_or_default();
            let good = !text.is_nothing();
            if good {
                parse_xml(vm, this, &[text])?;
                vm.set(this, "loaded", true.into())?;
            }
            vm.call_method(this, "onLoad", &[good.into()])
        });
        for name in ["send", "sendAndLoad"] {
            self.method(x, name, |vm, _, args| {
                let url = vm.arg_text(args, 0)?;
                vm.trace(&format!("asked to send XML to {url}"));
                Ok(false.into())
            });
        }
        for name in ["getBytesLoaded", "getBytesTotal"] {
            self.method(x, name, |_, _, _| Ok(Value::Undefined));
        }
        self.define(x, "ignoreWhite", false, HIDDEN);
        self.define(x, "status", 0, HIDDEN);
    }
}

fn parse_xml(vm: &mut Vm, this: &Value, args: &[Value]) -> Res {
    let Some(o) = this.object() else { return Ok(Value::Undefined) };
    let text = vm.arg_text(args, 0)?;
    let white = vm.get(this, "ignoreWhite")?;
    let white = vm.truth(&white);
    let status = vm.parse(o, &text, white);
    vm.define(o, "status", status, HIDDEN);
    Ok(Value::Undefined)
}
