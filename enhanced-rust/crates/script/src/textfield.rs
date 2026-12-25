//! Text fields and `TextFormat`.
use crate::{
    Vm,
    clip::color,
    heap::{HIDDEN, Kind},
    run::Res,
    value::{Obj, Value},
};
use funkeys_movie::{Align, AutoSize, Field, Id, Style};

fn rgb(c: [u8; 4]) -> Value {
    f64::from(u32::from_be_bytes([0, c[0], c[1], c[2]])).into()
}

/// The changes that a `TextFormat` asks for. None leaves a thing as it is.
#[derive(Default)]
struct Format {
    font: Option<String>,
    size: Option<f32>,
    color: Option<[u8; 4]>,
    bold: Option<bool>,
    italic: Option<bool>,
    underline: Option<bool>,
    align: Option<Align>,
    left_margin: Option<f32>,
    right_margin: Option<f32>,
    indent: Option<f32>,
    leading: Option<f32>,
}

impl Format {
    fn apply(&self, s: &mut Style) {
        if let Some(font) = &self.font {
            s.face.clone_from(font);
        }
        s.size = self.size.unwrap_or(s.size);
        s.color = self.color.map_or(s.color, |c| [c[0], c[1], c[2], s.color[3]]);
        s.bold = self.bold.unwrap_or(s.bold);
        s.italic = self.italic.unwrap_or(s.italic);
        s.underline = self.underline.unwrap_or(s.underline);
        s.align = self.align.unwrap_or(s.align);
        s.left_margin = self.left_margin.unwrap_or(s.left_margin);
        s.right_margin = self.right_margin.unwrap_or(s.right_margin);
        s.indent = self.indent.unwrap_or(s.indent);
        s.leading = self.leading.unwrap_or(s.leading);
    }
}

fn align_name(a: Align) -> &'static str {
    match a {
        Align::Left => "left",
        Align::Right => "right",
        Align::Center => "center",
        Align::Justify => "justify",
    }
}

fn align(name: &str) -> Align {
    match name {
        "right" => Align::Right,
        "center" => Align::Center,
        "justify" => Align::Justify,
        _ => Align::Left,
    }
}

impl Vm {
    fn read_format(&mut self, v: &Value) -> Res<Format> {
        let mut out = Format::default();
        let mut get = |name: &str| -> Res<Option<Value>> { Ok(Some(self.get(v, name)?).filter(|v| !v.is_nothing())) };
        let mut found = Vec::new();
        for name in
            ["font", "size", "color", "bold", "italic", "underline", "align", "leftMargin", "rightMargin", "indent", "leading"]
        {
            if let Some(v) = get(name)? {
                found.push((name, v));
            }
        }
        for (name, v) in found {
            match name {
                "font" => out.font = Some(self.text(&v)?.to_string()),
                "color" => out.color = Some(color(self.number(&v)?, 100.0)),
                "bold" => out.bold = Some(self.truth(&v)),
                "italic" => out.italic = Some(self.truth(&v)),
                "underline" => out.underline = Some(self.truth(&v)),
                "align" => out.align = Some(align(&*self.text(&v)?)),
                _ => {
                    let n = Some(self.number(&v)? as f32).filter(|n| n.is_finite());
                    match name {
                        "size" => out.size = n,
                        "leftMargin" => out.left_margin = n,
                        "rightMargin" => out.right_margin = n,
                        "indent" => out.indent = n,
                        _ => out.leading = n,
                    }
                }
            }
        }
        Ok(out)
    }

    fn make_format(&mut self, s: &Style, own_font: &str) -> Obj {
        let o = self.instance(self.protos.text_format, Kind::Plain);
        let font = if s.face.is_empty() { own_font } else { &s.face };
        let list: [(&str, Value); 11] = [
            ("font", font.into()),
            ("size", s.size.into()),
            ("color", rgb(s.color)),
            ("bold", s.bold.into()),
            ("italic", s.italic.into()),
            ("underline", s.underline.into()),
            ("align", align_name(s.align).into()),
            ("leftMargin", s.left_margin.into()),
            ("rightMargin", s.right_margin.into()),
            ("indent", s.indent.into()),
            ("leading", s.leading.into()),
        ];
        for (name, v) in list {
            self.define(o, name, v, 0);
        }
        o
    }

    pub fn field_get(&mut self, o: Obj, id: Id, name: &str) -> Option<Value> {
        let f = self.stage.field(id)?;
        Some(match name {
            "text" => f.text().replace('\n', "\r").into(),
            "htmlText" => if f.html { html(f) } else { f.text() }.into(),
            "length" => f.text().encode_utf16().count().into(),
            "html" => f.html.into(),
            "multiline" => f.multiline.into(),
            "wordWrap" => f.wraps.into(),
            "password" => f.password.into(),
            "selectable" => f.selectable.into(),
            "embedFonts" => true.into(),
            "type" => if f.editable { "input" } else { "dynamic" }.into(),
            "textColor" => rgb(f.style.color),
            "border" => f.border.is_some().into(),
            "background" => f.background.is_some().into(),
            "borderColor" => rgb(f.border.unwrap_or([0, 0, 0, 255])),
            "backgroundColor" => rgb(f.background.unwrap_or([255; 4])),
            "autoSize" => match f.auto_size {
                AutoSize::None => "none",
                AutoSize::Left => "left",
                AutoSize::Center => "center",
                AutoSize::Right => "right",
            }
            .into(),
            "maxChars" => f.max_length.map_or(Value::Null, Value::from),
            "variable" => {
                if f.variable.is_empty() {
                    Value::Null
                } else {
                    f.variable.as_str().into()
                }
            }
            "scroll" => (f.scroll + 1).into(),
            "hscroll" => f.side_scroll.into(),
            "maxhscroll" => {
                let l = self.stage.layout(id)?;
                (l.width - l.bounds.width() + 4.0).max(0.0).into()
            }
            "maxscroll" => (self.stage.layout(id)?.last_scroll + 1).into(),
            "bottomScroll" => {
                let l = self.stage.layout(id)?;
                let bottom = l.bounds.max[1] + 0.5;
                l.lines.iter().rposition(|l| l.top + l.height <= bottom).map_or(1, |i| i + 1).into()
            }
            "textWidth" => {
                let width = self.stage.layout(id)?.width;
                width.into()
            }
            "textHeight" => {
                let height = self.stage.layout(id)?.height;
                height.into()
            }
            _ => {
                let _ = o;
                return None;
            }
        })
    }

    pub fn field_set(&mut self, _: Obj, id: Id, name: &str, v: &Value) -> Res<bool> {
        let known = [
            "text",
            "htmlText",
            "html",
            "multiline",
            "wordWrap",
            "password",
            "selectable",
            "embedFonts",
            "type",
            "textColor",
            "border",
            "background",
            "borderColor",
            "backgroundColor",
            "autoSize",
            "maxChars",
            "variable",
            "scroll",
            "hscroll",
            "length",
            "maxhscroll",
            "maxscroll",
            "bottomScroll",
            "textWidth",
            "textHeight",
        ];
        if !known.contains(&name) {
            return Ok(false);
        }
        let (text, truth, nothing) = (self.text(v)?, self.truth(v), v.is_nothing());
        let number = if matches!(v, Value::Object(_)) { f64::NAN } else { self.number(v)? };
        let last = if name == "scroll" { self.stage.layout(id).map_or(0, |l| l.last_scroll) } else { 0 };
        let version = self.version;
        let Some(f) = self.stage.field_mut(id) else { return Ok(true) };
        match name {
            "text" => {
                f.set_text(if nothing && version < 7 { "" } else { &text });
                f.scroll = 0;
            }
            "htmlText" => {
                if f.html {
                    f.set_html(&text);
                } else {
                    f.set_text(&text);
                }
                f.scroll = 0;
            }
            "html" => f.html = truth,
            "multiline" => f.multiline = truth,
            "wordWrap" => f.wraps = truth,
            "password" => f.password = truth,
            "selectable" => f.selectable = truth,
            "type" => f.editable = text.eq_ignore_ascii_case("input"),
            "textColor" => {
                let c = color(number, 100.0);
                f.style.color = c;
                f.restyle(0, usize::MAX, |s| s.color = c);
            }
            "border" => f.border = truth.then_some(f.border.unwrap_or([0, 0, 0, 255])),
            "background" => f.background = truth.then_some(f.background.unwrap_or([255; 4])),
            "borderColor" => f.border = f.border.map(|_| color(number, 100.0)),
            "backgroundColor" => f.background = f.background.map(|_| color(number, 100.0)),
            "autoSize" => {
                f.auto_size = match (v, &*text.to_lowercase()) {
                    (Value::Bool(true), _) | (_, "left") => AutoSize::Left,
                    (_, "center") => AutoSize::Center,
                    (_, "right") => AutoSize::Right,
                    _ => AutoSize::None,
                };
            }
            "maxChars" => f.max_length = (number > 0.0).then_some(number as usize),
            "variable" => f.variable = if nothing { String::new() } else { text.to_string() },
            "scroll" => f.scroll = (number.max(1.0) as usize - 1).min(last),
            "hscroll" => f.side_scroll = number.max(0.0) as f32,
            _ => {}
        }
        f.changed();
        Ok(true)
    }

    /// Fields that show a variable follow it.
    pub fn follow_variables(&mut self) {
        // rare: found when a movie is read, so nothing is looked at that has none
        let list: Vec<(Id, String)> = self
            .stage
            .tags()
            .filter_map(|t| {
                let Kind::Clip(id, _) = self.heap[Obj(t)].kind else { return None };
                let f = self.stage.field(id).filter(|f| !f.variable.is_empty())?;
                Some((id, f.variable.clone()))
            })
            .collect();
        for (id, name) in list {
            let Some(parent) = self.stage.get(id).and_then(|o| o.parent) else { continue };
            let from = self.clip_object(parent);
            let (path, name) = name.rsplit_once(['.', ':']).unwrap_or(("", &name));
            let name = name.to_string();
            let path = path.to_string();
            self.guard("a field's variable", |vm| {
                let Some(holder) = vm.resolve_clip(from, &path)? else { return Ok(Value::Undefined) };
                if vm.own(holder, &name).is_some() {
                    let v = vm.get(&holder.into(), &name)?;
                    let text = vm.text(&v)?;
                    if let Some(f) = vm.stage.field_mut(id)
                        && f.text() != *text
                    {
                        if f.html { f.set_html(&text) } else { f.set_text(&text) }
                    }
                } else if let Some(text) = vm.stage.field(id).map(Field::text).filter(|t| !t.is_empty()) {
                    vm.set(&holder.into(), &name, text.into())?;
                }
                Ok(Value::Undefined)
            });
        }
    }

    pub fn field_class(&mut self) {
        let (g, p, t) = (self.global, self.protos.field, self.protos.text_format);
        self.class(g, "TextField", p, |_, _, _| Ok(Value::Undefined), |_, _, _| Ok(Value::Undefined));
        self.class(
            g,
            "TextFormat",
            t,
            |_, _, _| Ok(Value::Undefined),
            |vm, this, args| {
                let names = [
                    "font",
                    "size",
                    "color",
                    "bold",
                    "italic",
                    "underline",
                    "url",
                    "target",
                    "align",
                    "leftMargin",
                    "rightMargin",
                    "indent",
                    "leading",
                ];
                if let Some(o) = this.object() {
                    for (i, name) in names.into_iter().enumerate() {
                        let v = args.get(i).filter(|v| !v.is_nothing()).cloned().unwrap_or(Value::Null);
                        vm.define(o, name, v, 0);
                    }
                }
                Ok(Value::Undefined)
            },
        );
        self.method(t, "getTextExtent", |vm, this, args| {
            let text = vm.arg_text(args, 0)?;
            let format = vm.read_format(this)?;
            let mut f = Field::new(funkeys_movie::Rect::new(0.0, 0.0, 0.0, 0.0));
            format.apply(&mut f.style);
            f.auto_size = AutoSize::Left;
            f.set_text(&text);
            let base = vm.base;
            let movie = vm.live(base).and_then(|id| vm.stage.get(id)).map(|o| o.movie.clone());
            let layout = f.layout(&|s| vm.stage.font(movie.as_ref()?, s, None));
            let list = [
                ("width", layout.width),
                ("height", layout.height),
                ("textFieldWidth", layout.width + 4.0),
                ("textFieldHeight", layout.height + 4.0),
            ];
            let o = vm.plain();
            for (name, v) in list {
                vm.define(o, name, v, 0);
            }
            Ok(o.into())
        });
        for (name, new) in [("getTextFormat", false), ("getNewTextFormat", true)] {
            let f: crate::Native = if new {
                |vm, this, args| get_format(vm, this, args, true)
            } else {
                |vm, this, args| get_format(vm, this, args, false)
            };
            self.method(p, name, f);
        }
        self.method(p, "setTextFormat", |vm, this, args| {
            let Some(id) = vm.this_any(this) else { return Ok(Value::Undefined) };
            let format = vm.read_format(args.last().unwrap_or(&Value::Undefined))?;
            let (from, to) = match args.len() {
                0 | 1 => (0, usize::MAX),
                2 => (vm.arg_int(args, 0)?.max(0) as usize, vm.arg_int(args, 0)?.max(0) as usize + 1),
                _ => (vm.arg_int(args, 0)?.max(0) as usize, vm.arg_int(args, 1)?.max(0) as usize),
            };
            if let Some(f) = vm.stage.field_mut(id) {
                f.restyle(from, to, |s| format.apply(s));
            }
            Ok(Value::Undefined)
        });
        self.method(p, "setNewTextFormat", |vm, this, args| {
            let Some(id) = vm.this_any(this) else { return Ok(Value::Undefined) };
            let format = vm.read_format(args.first().unwrap_or(&Value::Undefined))?;
            if let Some(f) = vm.stage.field_mut(id) {
                format.apply(&mut f.style);
            }
            Ok(Value::Undefined)
        });
        self.method(p, "replaceText", |vm, this, args| {
            let Some(id) = vm.this_any(this) else { return Ok(Value::Undefined) };
            let (from, to) = (vm.arg_int(args, 0)?.max(0) as usize, vm.arg_int(args, 1)?.max(0) as usize);
            let text = vm.arg_text(args, 2)?;
            if let Some(f) = vm.stage.field_mut(id) {
                f.replace(from, to, &text);
            }
            Ok(Value::Undefined)
        });
        self.method(p, "replaceSel", |vm, this, args| {
            let text = vm.arg_text(args, 0)?;
            let Some(id) = vm.this_any(this) else { return Ok(Value::Undefined) };
            if let Some(f) = vm.stage.field_mut(id) {
                let at = f.caret.unwrap_or(usize::MAX);
                f.replace(at, at, &text);
            }
            Ok(Value::Undefined)
        });
        self.broadcaster(p);
        self.define(p, "tabEnabled", true, HIDDEN);
    }
}

fn get_format(vm: &mut Vm, this: &Value, args: &[Value], new: bool) -> Res {
    let Some(id) = vm.this_any(this) else { return Ok(Value::Undefined) };
    let at = if args.is_empty() { 0 } else { vm.arg_int(args, 0)?.max(0) as usize };
    let Some(f) = vm.stage.field(id) else { return Ok(Value::Undefined) };
    let mut seen = 0;
    let there = f.pieces.iter().find(|(_, t)| {
        seen += t.encode_utf16().count();
        at < seen
    });
    let style = if new { &f.style } else { there.map_or(&f.style, |(s, _)| s) }.clone();
    let own = f.font.as_ref().map(|f| f.name.clone()).unwrap_or_default();
    Ok(vm.make_format(&style, &own).into())
}

/// A field's text as HTML.
fn html(f: &Field) -> String {
    let mut out = String::new();
    let mut open = false;
    let own = f.font.as_ref().map_or("", |f| &f.name);
    for (s, text) in &f.pieces {
        for (i, line) in text.split('\n').enumerate() {
            if i > 0 && std::mem::take(&mut open) {
                out.push_str("</P>");
            }
            if !open {
                out.push_str(&format!("<P ALIGN=\"{}\">", align_name(s.align).to_uppercase()));
                open = true;
            }
            if line.is_empty() {
                continue;
            }
            let face = if s.face.is_empty() { own } else { &s.face };
            let [r, g, b, _] = s.color;
            let line = line.replace('&', "&amp;").replace('<', "&lt;").replace('>', "&gt;");
            let (b1, b2) = if s.bold { ("<B>", "</B>") } else { ("", "") };
            let size = crate::value::number_text(s.size.into());
            out.push_str(&format!(
                "<FONT FACE=\"{face}\" SIZE=\"{size}\" COLOR=\"#{r:02X}{g:02X}{b:02X}\">{b1}{line}{b2}</FONT>"
            ));
        }
    }
    if open {
        out.push_str("</P>");
    }
    out
}
