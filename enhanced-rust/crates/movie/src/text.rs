//! Letters: fonts inside a movie, text laid out by the editor, and text fields, which are laid out here.
use crate::{Cap, Contour, Drawing, Fill, Join, Matrix, Node, Paint, Rect, Segment, Stroke, Tint};
use std::{
    collections::HashMap,
    sync::{Arc, OnceLock},
};

pub struct Glyph {
    pub code: u16,
    /// To the next letter, for a font 1 pixel high.
    pub advance: f32,
    pub drawing: Arc<Drawing>,
}

pub struct Font {
    pub name: String,
    pub bold: bool,
    pub italic: bool,
    /// From the height of a letter in pixels to the scale of its drawing.
    pub unit: f32,
    /// Both for a font 1 pixel high.
    pub ascent: f32,
    pub descent: f32,
    pub leading: f32,
    pub glyphs: Vec<Glyph>,
    codes: HashMap<u16, usize>,
    kerning: HashMap<(u16, u16), f32>,
}

impl Font {
    pub(crate) fn read(f: &swf::Font, name: String) -> Font {
        // Newer fonts are stored 20 times as fine.
        let em = if f.version >= 3 { 20480.0 } else { 1024.0 };
        let none = HashMap::new();
        let glyphs: Vec<_> = (f.glyphs.iter())
            .map(|g| Glyph {
                code: g.code,
                advance: f32::from(g.advance) / em,
                drawing: Arc::new(Drawing::read(&[swf::FillStyle::Color(swf::Color::WHITE)], &[], &g.shape_records, &none)),
            })
            .collect();
        let layout = f.layout.as_ref();
        Font {
            bold: f.flags.contains(swf::FontFlag::IS_BOLD),
            italic: f.flags.contains(swf::FontFlag::IS_ITALIC),
            ascent: layout.map_or(0.9, |l| f32::from(l.ascent) / em),
            descent: layout.map_or(0.2, |l| f32::from(l.descent) / em),
            leading: layout.map_or(0.0, |l| f32::from(l.leading) / em),
            kerning: (layout.iter().flat_map(|l| &l.kerning))
                .map(|k| ((k.left_code, k.right_code), k.adjustment.get() as f32 / em))
                .collect(),
            ..Font::new(name, 20.0 / em, glyphs)
        }
    }

    pub fn new(name: String, unit: f32, glyphs: Vec<Glyph>) -> Font {
        let codes = glyphs.iter().enumerate().rev().map(|(i, g)| (g.code, i)).collect();
        let (bold, italic) = (false, false);
        Font { name, bold, italic, unit, ascent: 0.9, descent: 0.2, leading: 0.0, glyphs, codes, kerning: HashMap::new() }
    }

    pub fn glyph(&self, code: u16) -> Option<&Glyph> {
        self.codes.get(&code).map(|i| &self.glyphs[*i])
    }

    fn kern(&self, left: u16, right: u16) -> f32 {
        self.kerning.get(&(left, right)).copied().unwrap_or(0.0)
    }
}

/// A letter in its place. Its drawing is white; `color` colours it.
#[derive(Clone)]
pub struct Letter {
    pub drawing: Arc<Drawing>,
    pub matrix: Matrix,
    pub color: [u8; 4],
}

impl Letter {
    pub fn node(&self, matrix: &Matrix, tint: &Tint) -> Node {
        Node::Draw { drawing: self.drawing.clone(), matrix: self.matrix.then(matrix), tint: Tint::color(self.color).then(tint) }
    }
}

/// Text whose letters the editor has put in their places.
pub struct Label {
    pub bounds: Rect,
    pub letters: Vec<Letter>,
}

impl Label {
    pub(crate) fn read(t: &swf::Text, fonts: impl Fn(u16) -> Option<Arc<Font>>) -> Label {
        let whole = Matrix::from(&t.matrix);
        let (mut font, mut color, mut height) = (None, [0, 0, 0, 255], 12.0);
        let (mut x, mut y) = (0.0, 0.0);
        let mut letters = Vec::new();
        for r in &t.records {
            if let Some(id) = r.font_id {
                font = fonts(id);
            }
            if let Some(c) = &r.color {
                color = [c.r, c.g, c.b, c.a];
            }
            height = r.height.map_or(height, |v| v.to_pixels() as f32);
            x = r.x_offset.map_or(x, |v| v.to_pixels() as f32);
            y = r.y_offset.map_or(y, |v| v.to_pixels() as f32);
            for g in &r.glyphs {
                if let Some(font) = &font
                    && let Some(glyph) = font.glyphs.get(g.index as usize)
                {
                    let size = height * font.unit;
                    let matrix = Matrix([size, 0.0, 0.0, size, x, y]).then(&whole);
                    letters.push(Letter { drawing: glyph.drawing.clone(), matrix, color });
                }
                x += g.advance as f32 / 20.0;
            }
        }
        Label { bounds: Rect::from(&t.bounds).through(&whole), letters }
    }
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Align {
    Left,
    Right,
    Center,
    Justify,
}

/// How a piece of text looks.
#[derive(Clone, Debug, PartialEq)]
pub struct Style {
    /// Empty for the field's own font.
    pub face: String,
    pub bold: bool,
    pub italic: bool,
    pub underline: bool,
    pub size: f32,
    pub color: [u8; 4],
    pub align: Align,
    pub left_margin: f32,
    pub right_margin: f32,
    pub indent: f32,
    pub leading: f32,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum AutoSize {
    None,
    Left,
    Center,
    Right,
}

/// A text field, as the editor made it or as scripts have changed it.
#[derive(Clone)]
pub struct Field {
    /// Where it is without growing by itself.
    pub bounds: Rect,
    pub font: Option<Arc<Font>>,
    /// For text that is put in later.
    pub style: Style,
    /// The text in styled pieces, with a line feed at the end of each paragraph but the last.
    pub pieces: Vec<(Style, String)>,
    pub variable: String,
    pub html: bool,
    pub multiline: bool,
    pub wraps: bool,
    pub password: bool,
    pub editable: bool,
    pub selectable: bool,
    pub border: Option<[u8; 4]>,
    pub background: Option<[u8; 4]>,
    pub auto_size: AutoSize,
    pub max_length: Option<usize>,
    /// The first line that shows, from 0.
    pub scroll: usize,
    /// How far it has moved sideways, in pixels.
    pub side_scroll: f32,
    /// Before which letter the cursor blinks, counted in UTF-16, while the field is typed into.
    pub caret: Option<usize>,
    made: OnceLock<Layout>,
}

/// A text field's letters in their places.
#[derive(Clone, Default)]
pub struct Layout {
    /// Only what shows.
    pub letters: Vec<Letter>,
    pub lines: Vec<Line>,
    /// The field with what it has grown.
    pub bounds: Rect,
    /// Of the text alone.
    pub width: f32,
    pub height: f32,
    /// How far it can scroll.
    pub last_scroll: usize,
    /// Border, background, underlines and cursor.
    pub back: Option<Arc<Drawing>>,
    pub front: Option<Arc<Drawing>>,
}

#[derive(Clone, Debug)]
pub struct Line {
    /// Of its first letter in the whole text, in UTF-16.
    pub start: usize,
    pub end: usize,
    pub top: f32,
    pub height: f32,
    /// Where each letter begins, and where the last one ends.
    pub stops: Vec<f32>,
}

pub(crate) fn block(r: Rect, color: [u8; 4], stroke: Option<Stroke>) -> Paint {
    let ([x, y], [right, bottom]) = (r.min, r.max);
    let segments = [[right, y], [right, bottom], [x, bottom], [x, y]].map(Segment::Line).to_vec();
    Paint { fill: Fill::Color(color), stroke, contours: vec![Contour { start: r.min, segments }] }
}

impl Field {
    /// A field that a script makes.
    pub fn new(bounds: Rect) -> Field {
        let style = Style {
            face: "Times New Roman".into(),
            bold: false,
            italic: false,
            underline: false,
            size: 12.0,
            color: [0, 0, 0, 255],
            align: Align::Left,
            left_margin: 0.0,
            right_margin: 0.0,
            indent: 0.0,
            leading: 0.0,
        };
        Field {
            bounds,
            font: None,
            style,
            pieces: Vec::new(),
            variable: String::new(),
            html: false,
            multiline: false,
            wraps: false,
            password: false,
            editable: false,
            selectable: true,
            border: None,
            background: None,
            auto_size: AutoSize::None,
            max_length: None,
            scroll: 0,
            side_scroll: 0.0,
            caret: None,
            made: OnceLock::new(),
        }
    }

    pub(crate) fn read(t: &swf::EditText, font: Option<Arc<Font>>, encoding: &'static swf::Encoding) -> Field {
        let layout = t.layout().cloned().unwrap_or_default();
        let px = |t: swf::Twips| t.to_pixels() as f32;
        let style = Style {
            face: String::new(),
            bold: font.as_ref().is_some_and(|f| f.bold),
            italic: font.as_ref().is_some_and(|f| f.italic),
            underline: false,
            size: t.height().map_or(12.0, px),
            color: t.color().map_or([0, 0, 0, 255], |c| [c.r, c.g, c.b, c.a]),
            align: match layout.align {
                swf::TextAlign::Left => Align::Left,
                swf::TextAlign::Right => Align::Right,
                swf::TextAlign::Center => Align::Center,
                swf::TextAlign::Justify => Align::Justify,
            },
            left_margin: px(layout.left_margin),
            right_margin: px(layout.right_margin),
            indent: px(layout.indent),
            leading: px(layout.leading),
        };
        let mut out = Field {
            font,
            variable: t.variable_name().to_string_lossy(encoding),
            html: t.is_html(),
            multiline: t.is_multiline(),
            wraps: t.is_word_wrap(),
            password: t.is_password(),
            editable: !t.is_read_only(),
            selectable: t.is_selectable(),
            border: t.has_border().then_some([0, 0, 0, 255]),
            background: t.has_border().then_some([255; 4]),
            auto_size: if t.is_auto_size() { AutoSize::Left } else { AutoSize::None },
            max_length: t.max_length().map(usize::from),
            style,
            ..Field::new(Rect::from(t.bounds()))
        };
        let text = t.initial_text().map(|s| s.to_string_lossy(encoding)).unwrap_or_default();
        if out.html {
            out.set_html(&text);
        } else {
            out.set_text(&text);
        }
        out
    }

    pub fn text(&self) -> String {
        self.pieces.iter().map(|(_, t)| t.as_str()).collect()
    }

    /// Must follow every change that shows.
    pub fn changed(&mut self) {
        self.made = OnceLock::new();
    }

    pub fn set_text(&mut self, text: &str) {
        let text = text.replace("\r\n", "\n").replace('\r', "\n");
        self.pieces = if text.is_empty() { Vec::new() } else { vec![(self.style.clone(), text)] };
        self.changed();
    }

    pub fn set_html(&mut self, html: &str) {
        self.pieces = pieces(html, &self.style, self.multiline);
        self.changed();
    }

    /// Changes how letters `from` to `to` look, counted in UTF-16.
    pub fn restyle(&mut self, from: usize, to: usize, change: impl Fn(&mut Style)) {
        let mut out: Vec<(Style, String)> = Vec::new();
        let mut at = 0;
        for (style, text) in std::mem::take(&mut self.pieces) {
            for c in text.chars() {
                let mut style = style.clone();
                if (from..to).contains(&at) {
                    change(&mut style);
                }
                at += c.len_utf16();
                match out.last_mut() {
                    Some((s, t)) if *s == style => t.push(c),
                    _ => out.push((style, c.to_string())),
                }
            }
        }
        self.pieces = out;
        self.changed();
    }

    /// Puts `new` in place of letters `from` to `to`, in the look of what was there.
    pub fn replace(&mut self, from: usize, to: usize, new: &str) {
        let mut at = 0;
        let mut put = false;
        let mut out: Vec<(Style, String)> = Vec::new();
        for (style, text) in std::mem::take(&mut self.pieces) {
            let mut left = String::new();
            for c in text.chars() {
                if at >= from && !put {
                    left.push_str(new);
                    put = true;
                }
                if !(from..to).contains(&at) {
                    left.push(c);
                }
                at += c.len_utf16();
            }
            if at >= from && !put {
                left.push_str(new);
                put = true;
            }
            out.push((style, left));
        }
        if !put {
            out.push((self.style.clone(), new.to_string()));
        }
        out.retain(|(_, t)| !t.is_empty());
        self.pieces = out;
        self.changed();
    }

    /// `fonts` finds the font for a style that names one, or one to stand in for a font whose letters are not in the movie.
    pub fn layout(&self, fonts: &dyn Fn(&Style) -> Option<Arc<Font>>) -> &Layout {
        self.made.get_or_init(|| self.lay_out(fonts))
    }

    fn lay_out(&self, fonts: &dyn Fn(&Style) -> Option<Arc<Font>>) -> Layout {
        // Flash keeps 2 pixels free on every side.
        const GUTTER: f32 = 2.0;
        struct Item<'a> {
            code: u16,
            style: &'a Style,
            font: Arc<Font>,
            advance: f32,
        }
        let find = |style: &Style| {
            let own = self.font.clone().filter(|f| style.face.is_empty() && f.bold == style.bold && f.italic == style.italic);
            own.filter(|f| !f.glyphs.is_empty()).or_else(|| fonts(style))
        };
        let mut items = Vec::new();
        for (style, text) in &self.pieces {
            let Some(font) = find(style) else { continue };
            for code in text.encode_utf16() {
                let code = if self.password && code != 10 { u16::from(b'*') } else { code };
                let advance = font.glyph(code).map_or(0.0, |g| g.advance) * style.size;
                items.push(Item { code, style, font: font.clone(), advance });
            }
        }
        struct Row {
            start: usize,
            end: usize,
            ended: bool,
            width: f32,
            solid: usize,
            indent: f32,
            ascent: f32,
            height: f32,
        }
        let inner = self.bounds.width() - 2.0 * GUTTER;
        let kern = |i: usize, end: usize| match (items.get(i), items.get(i + 1)) {
            (Some(a), Some(b)) if i + 1 < end => a.font.kern(a.code, b.code) * a.style.size,
            _ => 0.0,
        };
        let mut rows = Vec::new();
        let (mut start, mut first) = (0, true);
        // a line feed at the end opens one more, empty line
        while start < items.len() || (start > 0 && items[start - 1].code == 10) {
            let style = items.get(start).map_or_else(|| items[start - 1].style, |i| i.style);
            let indent = style.left_margin + if first { style.indent } else { 0.0 };
            let room = inner - indent - style.right_margin;
            // how much fits: up to the paragraph's end, or back to the last space
            let (mut end, mut width, mut space) = (start, 0.0, None);
            let mut ended = false;
            while let Some(item) = items.get(end) {
                if item.code == 10 {
                    ended = true;
                    break;
                }
                if item.code == 32 {
                    space = Some(end);
                } else if self.wraps && width + item.advance > room + 0.01 && end > start {
                    end = space.map_or(end, |s| s + 1);
                    break;
                }
                width += item.advance + kern(end, items.len());
                end += 1;
            }
            // spaces at the end don't count
            let solid = items[start..end].iter().rposition(|i| i.code != 32).map_or(start, |i| start + i + 1);
            let width = (start..solid).map(|i| items[i].advance + kern(i, solid)).sum();
            let last = if start == end { &items[start.min(items.len() - 1)..][..1] } else { &items[start..end] };
            let measure = |of: fn(&Font) -> f32| last.iter().map(|i| of(&i.font) * i.style.size).fold(0.0, f32::max);
            let (ascent, descent) = (measure(|f| f.ascent), measure(|f| f.descent));
            rows.push(Row { start, end, ended, width, solid, indent, ascent, height: ascent + descent + style.leading });
            first = ended;
            start = end + usize::from(ended);
            if start >= items.len() && !ended {
                break;
            }
        }

        let mut out = Layout { bounds: self.bounds, ..Layout::default() };
        out.width = rows.iter().map(|r| r.width + r.indent).fold(0.0, f32::max);
        out.height = rows.iter().map(|r| r.height).sum();
        if self.auto_size != AutoSize::None {
            if !self.wraps {
                let wide = out.width + 2.0 * GUTTER;
                let spare = self.bounds.width() - wide;
                out.bounds.min[0] += match self.auto_size {
                    AutoSize::Right => spare,
                    AutoSize::Center => spare / 2.0,
                    _ => 0.0,
                };
                out.bounds.max[0] = out.bounds.min[0] + wide;
            }
            out.bounds.max[1] = out.bounds.min[1] + out.height + 2.0 * GUTTER;
        }
        let visible = out.bounds.height() - 2.0 * GUTTER + 0.5;
        let mut below = 0.0;
        out.last_scroll = rows.len().saturating_sub(1);
        for (i, row) in rows.iter().enumerate().rev() {
            below += row.height;
            if below > visible {
                break;
            }
            out.last_scroll = i;
        }
        let from = self.scroll.min(out.last_scroll);
        let mut y = out.bounds.min[1] + GUTTER - rows[..from.min(rows.len())].iter().map(|r| r.height).sum::<f32>();
        let mut under = Vec::new();
        for (n, row) in rows.iter().enumerate() {
            let style = items.get(row.start).or(items.last()).map(|i| i.style);
            let Some(style) = style else { continue };
            let spare = out.bounds.width() - 2.0 * GUTTER - row.indent - style.right_margin - row.width;
            let gaps = items[row.start..row.solid].iter().filter(|i| i.code == 32).count();
            let mut x = out.bounds.min[0] + GUTTER + row.indent - self.side_scroll;
            let mut stretch = 0.0;
            match style.align {
                Align::Right => x += spare,
                Align::Center => x += spare / 2.0,
                Align::Justify if !row.ended && n + 1 < rows.len() && gaps > 0 => stretch = spare / gaps as f32,
                Align::Left | Align::Justify => {}
            }
            let shows = n >= from && (y + row.height <= out.bounds.max[1] + 0.5 || n == from);
            let mut stops = Vec::with_capacity(row.end - row.start + 1);
            for (i, item) in items.iter().enumerate().take(row.end).skip(row.start) {
                stops.push(x);
                let size = item.style.size * item.font.unit;
                let advance = item.advance + kern(i, row.end) + if item.code == 32 { stretch } else { 0.0 };
                // letters past the sides are cut off whole, unless they only touch the edge
                let inside = x + advance * 0.5 > out.bounds.min[0] && x + advance * 0.5 < out.bounds.max[0];
                if shows && inside {
                    if let Some(glyph) = item.font.glyph(item.code).filter(|g| !g.drawing.paints.is_empty()) {
                        let matrix = Matrix([size, 0.0, 0.0, size, x, y + row.ascent]);
                        out.letters.push(Letter { drawing: glyph.drawing.clone(), matrix, color: item.style.color });
                    }
                    if item.style.underline {
                        let thick = (item.style.size / 16.0).max(1.0);
                        let line = Rect::new(x, y + row.ascent + thick, advance, thick);
                        under.push(block(line, item.style.color, None));
                    }
                }
                x += advance;
            }
            stops.push(x);
            if shows && let Some(caret) = self.caret.filter(|c| (row.start..=row.end).contains(c)) {
                let x = stops[caret - row.start];
                under.push(block(Rect::new(x, y, 1.0, row.height), style.color, None));
            }
            out.lines.push(Line { start: row.start, end: row.end, top: y, height: row.height, stops });
            y += row.height;
        }
        if rows.is_empty() && self.caret.is_some() {
            let caret = Rect::new(out.bounds.min[0] + GUTTER, out.bounds.min[1] + GUTTER, 1.0, self.style.size * 1.2);
            under.push(block(caret, self.style.color, None));
        }
        let line = Stroke { width: 0.0, scales: false, start: Cap::Square, end: Cap::Square, join: Join::Miter(3.0) };
        let back = self.background.map(|c| block(out.bounds, c, None)).into_iter();
        let back: Vec<_> = back.chain(self.border.map(|c| block(out.bounds, c, Some(line)))).collect();
        out.back = (!back.is_empty()).then(|| Arc::new(Drawing::new(back)));
        out.front = (!under.is_empty()).then(|| Arc::new(Drawing::new(under)));
        out
    }
}

fn entity(name: &str) -> Option<char> {
    Some(match name {
        "lt" => '<',
        "gt" => '>',
        "amp" => '&',
        "quot" => '"',
        "apos" => '\'',
        "nbsp" => '\u{a0}',
        _ => {
            let n = name.strip_prefix('#')?;
            let n = n.strip_prefix(['x', 'X']).map_or_else(|| n.parse().ok(), |hex| u32::from_str_radix(hex, 16).ok())?;
            char::from_u32(n)?
        }
    })
}

/// Flash's small part of HTML.
fn pieces(html: &str, base: &Style, multiline: bool) -> Vec<(Style, String)> {
    let mut out: Vec<(Style, String)> = Vec::new();
    let mut open: Vec<(String, Style)> = Vec::new();
    let mut style = base.clone();
    let mut rest = html;
    let mut push = |style: &Style, text: &str| match out.last_mut() {
        Some((s, t)) if s == style => t.push_str(text),
        _ => out.push((style.clone(), text.to_string())),
    };
    while let Some(c) = rest.chars().next() {
        if c == '<'
            && let Some(end) = rest.find('>')
        {
            let tag = &rest[1..end];
            rest = &rest[end + 1..];
            if let Some(name) = tag.strip_prefix('/') {
                let name = name.trim().to_ascii_lowercase();
                if (name == "p" || name == "li") && multiline {
                    push(&style, "\n");
                }
                if let Some(at) = open.iter().rposition(|(n, _)| *n == name) {
                    style = open[at].1.clone();
                    open.truncate(at);
                }
                continue;
            }
            let (name, attributes) = tag.split_once(char::is_whitespace).unwrap_or((tag, ""));
            let name = name.trim_end_matches('/').to_ascii_lowercase();
            if name == "br" || name == "sbr" {
                push(&style, "\n");
                continue;
            }
            if !tag.ends_with('/') {
                open.push((name.clone(), style.clone()));
            }
            match name.as_str() {
                "b" => style.bold = true,
                "i" => style.italic = true,
                "u" => style.underline = true,
                _ => {}
            }
            for (key, value) in attribute_list(attributes) {
                let number = value.trim().parse::<f32>().ok();
                match (name.as_str(), key.as_str()) {
                    ("p", "align") => {
                        style.align = match value.to_ascii_lowercase().as_str() {
                            "right" => Align::Right,
                            "center" => Align::Center,
                            "justify" => Align::Justify,
                            _ => Align::Left,
                        }
                    }
                    ("font", "face") => style.face = value,
                    ("font", "size") => {
                        let step = value.starts_with(['+', '-']);
                        style.size = number.map_or(style.size, |n| if step { style.size + n } else { n });
                    }
                    ("font", "color") => {
                        if let Ok(v) = u32::from_str_radix(value.trim_start_matches('#'), 16) {
                            let [_, r, g, b] = v.to_be_bytes();
                            style.color = [r, g, b, style.color[3]];
                        }
                    }
                    ("textformat", "leftmargin") => style.left_margin = number.unwrap_or(0.0),
                    ("textformat", "rightmargin") => style.right_margin = number.unwrap_or(0.0),
                    ("textformat", "indent") => style.indent = number.unwrap_or(0.0),
                    ("textformat", "leading") => style.leading = number.unwrap_or(0.0),
                    _ => {}
                }
            }
        } else if c == '&'
            && let Some(end) = rest.find(';').filter(|e| *e < 10)
            && let Some(c) = entity(&rest[1..end])
        {
            push(&style, c.encode_utf8(&mut [0; 4]));
            rest = &rest[end + 1..];
        } else {
            if c != '\r' && c != '\n' {
                push(&style, c.encode_utf8(&mut [0; 4]));
            }
            rest = &rest[c.len_utf8()..];
        }
    }
    // the last paragraph ends with the text
    if let Some((_, text)) = out.last_mut()
        && text.ends_with('\n')
    {
        text.pop();
    }
    out.retain(|(_, text)| !text.is_empty());
    out
}

fn attribute_list(mut text: &str) -> Vec<(String, String)> {
    let mut out = Vec::new();
    while let Some((key, after)) = text.split_once('=') {
        let after = after.trim_start();
        let (value, rest) = match after.chars().next() {
            Some(q @ ('"' | '\'')) => after[1..].split_once(q).unwrap_or((&after[1..], "")),
            _ => after.split_once(char::is_whitespace).unwrap_or((after, "")),
        };
        out.push((key.trim().to_ascii_lowercase(), value.to_string()));
        text = rest;
    }
    out
}

#[cfg(test)]
mod tests {
    use super::*;

    fn style() -> Style {
        Style {
            face: String::new(),
            bold: false,
            italic: false,
            underline: false,
            size: 10.0,
            color: [0, 0, 0, 255],
            align: Align::Left,
            left_margin: 0.0,
            right_margin: 0.0,
            indent: 0.0,
            leading: 0.0,
        }
    }

    #[test]
    fn html_makes_styled_pieces() {
        let got = pieces(
            "<P ALIGN=\"CENTER\"><FONT SIZE=\"20\" COLOR=\"#FF8000\">A&amp;B</FONT></P><p>c<b>d</b></p>",
            &style(),
            true,
        );
        let text: Vec<_> = got.iter().map(|(_, t)| t.as_str()).collect();
        assert_eq!(text, ["A&B", "\n", "c", "d"]);
        assert_eq!((got[0].0.size, got[0].0.color, got[0].0.align), (20.0, [255, 128, 0, 255], Align::Center));
        assert!(got[3].0.bold && !got[2].0.bold);
    }

    #[test]
    fn words_that_do_not_fit_go_to_the_next_line() {
        let area = Drawing::new(vec![crate::Paint { fill: crate::Fill::Color([255; 4]), stroke: None, contours: Vec::new() }]);
        let drawing = Arc::new(area);
        let glyph = |c: char| Glyph { code: c as u16, advance: 0.5, drawing: drawing.clone() };
        let font = Font::new("test".into(), 1.0, " abc".chars().map(glyph).collect());
        let mut field = Field { multiline: true, wraps: true, ..Field::new(Rect::new(0.0, 0.0, 24.0, 100.0)) };
        (field.font, field.style) = (Some(Arc::new(font)), style());
        field.set_text("aa bb c");
        // four letters of 5 pixels fit into 20
        let at: Vec<_> = field.layout(&|_| None).letters.iter().map(|l| (l.matrix.0[4], l.matrix.0[5])).collect();
        let (one, two) = (11.0, 22.0);
        assert_eq!(at, [(2.0, one), (7.0, one), (12.0, one), (2.0, two), (7.0, two), (12.0, two), (17.0, two)]);
    }

    #[test]
    fn replacing_letters_keeps_the_look_around_them() {
        let mut field = Field::new(Rect::new(0.0, 0.0, 100.0, 20.0));
        field.set_text("abcd");
        field.restyle(1, 3, |s| s.bold = true);
        field.replace(2, 3, "XY");
        let got: Vec<_> = field.pieces.iter().map(|(s, t)| (s.bold, t.as_str())).collect();
        assert_eq!(got, [(false, "a"), (true, "bXY"), (false, "d")]);
        field.replace(5, 5, "!");
        assert_eq!(field.text(), "abXYd!");
    }
}
