//! What scripts see of the things on the stage, and what they can do with them.
use crate::{
    Act, Asked, Load, LoadKind, Vm, What,
    heap::{HIDDEN, Kind, Object},
    run::Res,
    value::{Obj, Text, Value},
};
use funkeys_movie::{BlendMode, Fill, Id, Kind as On, Matrix, Rect, Spread};
use std::sync::Arc;

/// How much lower than on the stage scripts see depths.
pub const BELOW: i32 = 16384;

/// Size and turn of an object as scripts have set them: they can't always be read back from the matrix.
#[derive(Clone, Copy)]
pub struct Turn {
    matrix: [f32; 4],
    scale: [f64; 2],
    /// Of the two sides, in degrees.
    turn: [f64; 2],
}

pub struct Drag {
    pub clip: Obj,
    /// From the pointer to the clip.
    offset: [f32; 2],
    limits: Option<[f64; 4]>,
}

fn number(args: &[Value], i: usize, vm: &mut Vm) -> Res<f64> {
    args.get(i).map_or(Ok(f64::NAN), |v| vm.number(v))
}

fn given(args: &[Value], i: usize) -> Option<&Value> {
    args.get(i).filter(|v| !v.is_nothing())
}

/// To the twentieths of a pixel that Flash counts in.
fn twips(v: f64) -> f32 {
    ((v * 20.0).trunc() / 20.0) as f32
}

fn pixels(v: f32) -> Value {
    ((f64::from(v) * 20.0).round() / 20.0).into()
}

pub fn color(rgb: f64, alpha: f64) -> [u8; 4] {
    let [_, r, g, b] = (crate::value::to_int(rgb) as u32).to_be_bytes();
    [r, g, b, (alpha.clamp(0.0, 100.0) * 2.55).round() as u8]
}

impl Vm {
    pub fn is_clip(&self, o: Obj) -> bool {
        matches!(self.heap[o].kind, Kind::Clip(..))
    }

    /// Where a clip's object is on the stage. One that is gone stands for whatever has its path now.
    pub fn live(&self, o: Obj) -> Option<Id> {
        let Kind::Clip(id, path) = &self.heap[o].kind else { return None };
        if self.stage.get(*id).is_some() {
            return Some(*id);
        }
        let mut at = self.stage.root;
        for name in path.split('.').skip(1) {
            at = self.child(at, name)?;
        }
        (!path.is_empty()).then_some(at)
    }

    fn child(&self, id: Id, name: &str) -> Option<Id> {
        let fits = |n: &str| if self.version < 7 { n.eq_ignore_ascii_case(name) } else { n == name };
        self.stage
            .children(id)?
            .values()
            .copied()
            .find(|c| self.stage.get(*c).and_then(|c| c.name.as_deref()).is_some_and(fits))
    }

    pub fn is_movie_clip(&self, o: Obj) -> bool {
        self.live(o).is_some_and(|id| self.stage.clip(id).is_some())
    }

    pub fn same_clip(&self, a: Obj, b: Obj) -> bool {
        self.is_clip(a) && self.is_clip(b) && self.live(a).is_some_and(|a| self.live(b) == Some(a))
    }

    pub fn clip_path(&self, o: Obj) -> Text {
        match (self.live(o), &self.heap[o].kind) {
            (Some(id), _) => self.stage.path(id).into(),
            (None, _) => "".into(),
        }
    }

    /// The scripts' object for something on the stage.
    pub fn clip_object(&mut self, id: Id) -> Obj {
        let Some(o) = self.stage.get(id) else { return self.global };
        if let Some(tag) = o.script {
            return Obj(tag);
        }
        let proto = match o.kind {
            On::Button { .. } => self.protos.button,
            On::Field(_) => self.protos.field,
            _ => self.protos.clip,
        };
        let clip = self.heap.add(Object::new(Some(proto), Kind::Clip(id, "".into())));
        if let Some(o) = self.stage.get_mut(id) {
            o.script = Some(clip.0);
        }
        clip
    }

    pub fn root_of(&mut self, o: Obj) -> Value {
        let Some(mut id) = self.live(o) else { return Value::Undefined };
        loop {
            let tag = self.stage.get(id).and_then(|o| o.script);
            let locked = tag.and_then(|t| self.own(Obj(t), "_lockroot")).map(|p| p.slot.clone());
            if let Some(crate::heap::Slot::Value(v)) = locked
                && self.truth(&v)
            {
                break;
            }
            match self.stage.get(id).and_then(|o| o.parent) {
                Some(parent) => id = parent,
                None => break,
            }
        }
        self.clip_object(id).into()
    }

    fn turn(&self, o: Obj, id: Id) -> Turn {
        let [a, b, c, d, ..] = self.stage.get(id).map_or(Matrix::IDENTITY, |o| o.matrix).0;
        if let Some(t) = self.turns.get(&o).filter(|t| t.matrix == [a, b, c, d]) {
            return *t;
        }
        let [x, y, z, w] = [a, b, c, d].map(f64::from);
        let turn = [y.atan2(x).to_degrees(), (-z).atan2(w).to_degrees()];
        Turn { matrix: [a, b, c, d], scale: [x.hypot(y), z.hypot(w)], turn }
    }

    fn set_turn(&mut self, o: Obj, id: Id, mut t: Turn) {
        let ([sx, sy], [rx, ry]) = (t.scale, t.turn.map(f64::to_radians));
        t.matrix = [sx * rx.cos(), sx * rx.sin(), -sy * ry.sin(), sy * ry.cos()].map(|v| v as f32);
        if let Some(object) = self.stage.get_mut(id) {
            object.moved = true;
            let [a, b, c, d] = t.matrix;
            let [.., x, y] = object.matrix.0;
            object.matrix = Matrix([a, b, c, d, x, y]);
        }
        self.turns.insert(o, t);
    }

    /// What a clip, button or field has by its nature.
    pub fn clip_get(&mut self, o: Obj, name: &str) -> Res<Option<Value>> {
        let Some(id) = self.live(o) else { return Ok(None) };
        if let Some(rest) = name.strip_prefix('_') {
            let lower;
            let rest = if self.version < 7 {
                lower = rest.to_ascii_lowercase();
                &lower
            } else {
                rest
            };
            if let Some(v) = self.underscore(o, id, rest) {
                return Ok(Some(v));
            }
        }
        if let Some(child) = self.child(id, name) {
            return Ok(Some(self.clip_object(child).into()));
        }
        if self.stage.field(id).is_some() {
            return Ok(self.field_get(o, id, name));
        }
        Ok(match name {
            "filters" => Some(self.filters(id)),
            "transform" => {
                let class = self.global_class(&["flash", "geom", "Transform"])?;
                Some(self.construct(&class, &[o.into()])?)
            }
            "blendMode" => self.stage.get(id).map(|o| format!("{:?}", o.blend).to_lowercase().into()),
            "scrollRect" | "opaqueBackground" => Some(Value::Undefined),
            "cacheAsBitmap" => Some(false.into()),
            _ => None,
        })
    }

    fn underscore(&mut self, o: Obj, id: Id, name: &str) -> Option<Value> {
        let object = self.stage.get(id)?;
        let [.., x, y] = object.matrix.0;
        Some(match name {
            "x" | "y" => {
                let at = if self.stage.field(id).is_some() {
                    // a field's place is the corner of its box
                    let b = self.stage.bounds(id, &object.matrix);
                    [b.min[0], b.min[1]]
                } else {
                    [x, y]
                };
                pixels(at[usize::from(name == "y")])
            }
            "xscale" => (self.turn(o, id).scale[0] * 100.0).into(),
            "yscale" => (self.turn(o, id).scale[1] * 100.0).into(),
            "rotation" => {
                let t = self.turn(o, id).turn[0];
                (t - 360.0 * ((t + 180.0) / 360.0).floor()).into()
            }
            "alpha" => (f64::from(object.tint.mul[3]) * 256.0 / 2.56).into(),
            "visible" => object.visible.into(),
            "width" | "height" => {
                let b = self.stage.bounds(id, &object.matrix);
                pixels(if name == "width" { b.width() } else { b.height() })
            }
            "currentframe" => (self.stage.clip(id)?.frame + 1).into(),
            "totalframes" | "framesloaded" => self.stage.clip(id)?.timeline.frames.len().into(),
            "name" => object.name.as_deref().unwrap_or_default().into(),
            "target" => self.stage.path(id).replacen("_level0", "", 1).replace('.', "/").into(),
            "url" => self.addresses.get(&object.movie.id).cloned().unwrap_or_default().into(),
            "xmouse" => pixels(self.pointer_in(id)[0]),
            "ymouse" => pixels(self.pointer_in(id)[1]),
            "parent" => match object.parent {
                Some(p) => self.clip_object(p).into(),
                None => Value::Undefined,
            },
            "root" => self.root_of(o),
            "level0" => {
                let root = self.stage.root;
                self.clip_object(root).into()
            }
            "global" => self.global.into(),
            "droptarget" => "".into(),
            "quality" => "HIGH".into(),
            "highquality" => 1.0.into(),
            "soundbuftime" => 5.0.into(),
            "focusrect" => Value::Null,
            _ => return None,
        })
    }

    /// Sets what a clip has by its nature. False if it's an ordinary variable.
    pub fn clip_set(&mut self, o: Obj, name: &str, value: &Value) -> Res<bool> {
        let Some(id) = self.live(o) else { return Ok(true) };
        if let Some(rest) = name.strip_prefix('_') {
            let rest = if self.version < 7 { rest.to_ascii_lowercase() } else { rest.to_string() };
            return self.set_underscore(o, id, &rest, value);
        }
        if self.stage.field(id).is_some() {
            return self.field_set(o, id, name, value);
        }
        match name {
            "filters" => self.set_filters(id, value)?,
            "blendMode" => {
                let mode = match value {
                    Value::Number(n) => BlendMode::from_u8(*n as u8),
                    v => self.text(v)?.parse().ok(),
                };
                if let (Some(o), Some(mode)) = (self.stage.get_mut(id), mode) {
                    o.blend = mode;
                }
            }
            "transform" => {}
            _ => return Ok(false),
        }
        Ok(true)
    }

    fn set_underscore(&mut self, o: Obj, id: Id, name: &str, value: &Value) -> Res<bool> {
        match name {
            "visible" => {
                let v = match value {
                    Value::Bool(b) => *b,
                    v => {
                        let n = self.number(v)?;
                        if n.is_nan() {
                            return Ok(true);
                        }
                        n != 0.0
                    }
                };
                if let Some(o) = self.stage.get_mut(id) {
                    o.visible = v;
                }
                return Ok(true);
            }
            "name" => {
                let v = self.text(value)?;
                if let Some(o) = self.stage.get_mut(id) {
                    o.name = Some((*v).into());
                }
                return Ok(true);
            }
            "x" | "y" | "xscale" | "yscale" | "rotation" | "alpha" | "width" | "height" => {}
            "quality" | "highquality" | "soundbuftime" | "focusrect" | "parent" | "root" | "currentframe" | "totalframes"
            | "framesloaded" | "target" | "url" | "xmouse" | "ymouse" | "droptarget" | "global" | "level0" => return Ok(true),
            _ => return Ok(false),
        }
        let v = self.number(value)?;
        // Flash ignores numbers that are none
        if !v.is_finite() {
            return Ok(true);
        }
        let mut t = self.turn(o, id);
        match name {
            "x" | "y" => {
                let i = usize::from(name == "y");
                let corner = self.stage.field(id).map_or(0.0, |_| {
                    let m = self.stage.get(id).map_or(Matrix::IDENTITY, |o| o.matrix);
                    let b = self.stage.bounds(id, &Matrix([m.0[0], m.0[1], m.0[2], m.0[3], 0.0, 0.0]));
                    b.min[i]
                });
                if let Some(o) = self.stage.get_mut(id) {
                    o.matrix.0[4 + i] = twips(v) - corner;
                    o.moved = true;
                }
            }
            "alpha" => {
                if let Some(o) = self.stage.get_mut(id) {
                    o.tint.mul[3] = ((v * 2.56).trunc() / 256.0) as f32;
                    o.moved = true;
                }
            }
            "xscale" => {
                t.scale[0] = v / 100.0;
                self.set_turn(o, id, t);
            }
            "yscale" => {
                t.scale[1] = v / 100.0;
                self.set_turn(o, id, t);
            }
            "rotation" => {
                let v = v % 360.0;
                t.turn = [v, t.turn[1] + v - t.turn[0]];
                self.set_turn(o, id, t);
            }
            _ => {
                let wide = name == "width";
                if let Some(f) = self.stage.field_mut(id) {
                    // a field gets more room, not larger letters
                    let v = (v.max(0.0) / t.scale[usize::from(!wide)].abs().max(1e-6)) as f32;
                    let i = usize::from(!wide);
                    f.bounds.max[i] = f.bounds.min[i] + v;
                    f.changed();
                    return Ok(true);
                }
                let matrix = self.stage.get(id).map_or(Matrix::IDENTITY, |o| o.matrix);
                let b = self.stage.bounds(id, &matrix);
                let now = f64::from(if wide { b.width() } else { b.height() });
                let i = usize::from(!wide);
                if now > 0.0 && v >= 0.0 {
                    t.scale[i] *= v / now;
                } else {
                    // from nothing it can only be measured at full size
                    let whole = self.stage.bounds(id, &Matrix::IDENTITY);
                    let whole = f64::from(if wide { whole.width() } else { whole.height() });
                    t.scale[i] = if whole > 0.0 { v.max(0.0) / whole } else { 0.0 };
                }
                self.set_turn(o, id, t);
            }
        }
        Ok(true)
    }

    // ---- timelines ----

    pub fn play(&mut self, o: Obj, playing: bool) {
        if let Some(clip) = self.live(o).and_then(|id| self.stage.clip_mut(id)) {
            clip.playing = playing;
        }
    }

    /// Goes to a frame counted from 0, and plays or stops there.
    pub fn goto(&mut self, o: Obj, frame: usize, play: Option<bool>) {
        let Some(id) = self.live(o) else { return };
        if let (Some(clip), Some(play)) = (self.stage.clip_mut(id), play) {
            clip.playing = play;
        }
        self.stage.go(id, frame);
        self.sync();
    }

    pub fn goto_label(&mut self, o: Obj, label: &str, play: bool) -> Res<()> {
        self.goto_value(o, &label.into(), play, 0)
    }

    pub fn goto_value(&mut self, o: Obj, to: &Value, play: bool, offset: usize) -> Res<()> {
        let Some(id) = self.live(o) else { return Ok(()) };
        let frame = match to {
            Value::Number(n) => Some(*n),
            Value::Text(t) => {
                let found = self.stage.clip(id).and_then(|c| c.timeline.labels.get(&t.to_lowercase()).copied());
                match found {
                    Some(f) => Some(f as f64 + 1.0),
                    None => Some(crate::value::text_number(t)).filter(|n| !n.is_nan()),
                }
            }
            Value::Object(_) => {
                let t = self.text(to)?;
                return self.goto_value(o, &t.into(), play, offset);
            }
            _ => None,
        };
        // An unknown label leaves the clip as it is.
        if let Some(frame) = frame.filter(|f| *f >= 1.0) {
            self.goto(o, frame as usize - 1 + offset, Some(play));
        }
        Ok(())
    }

    pub fn step(&mut self, o: Obj, by: isize) {
        if let Some(clip) = self.live(o).and_then(|id| self.stage.clip(id))
            && let Some(frame) = clip.frame.checked_add_signed(by)
            && frame < clip.timeline.frames.len()
        {
            self.goto(o, frame, Some(false));
        } else {
            self.play(o, false);
        }
    }

    // ---- making and removing ----

    /// Finishes something new that a script has put on the stage: its first frame, then its own values, then its class.
    fn introduce(&mut self, id: Id, given: Option<&Value>) -> Res {
        let clip = self.clip_object(id);
        let class = self.class_of(id).filter(|_| self.stage.clip(id).is_some());
        if let Some(class) = &class
            && let Value::Object(proto) = self.get(class, "prototype")?
        {
            self.heap[clip].proto = Some(proto);
        }
        self.loaded_event(clip, class.is_some());
        self.stage.start(id);
        self.sync();
        if let Some(Value::Object(from)) = given {
            for name in self.names(*from) {
                let v = self.get(&(*from).into(), &name)?;
                self.set(&clip.into(), &name, v)?;
            }
        }
        if let Some(Value::Object(class)) = class {
            let proto = self.heap[clip].proto;
            self.construct_with(class, &clip.into(), &[], proto)?;
        }
        Ok(clip.into())
    }

    fn next_depth(&self, id: Id) -> i32 {
        let top = self.stage.children(id).and_then(|c| c.keys().next_back().copied());
        top.map_or(0, |d| (d - BELOW + 1).max(0))
    }

    pub fn duplicate(&mut self, source: Obj, name: &str, depth: i32, given: Option<&Value>) -> Res {
        let Some(id) = self.live(source) else { return Ok(Value::Undefined) };
        let Some(o) = self.stage.get(id) else { return Ok(Value::Undefined) };
        let Some(parent) = o.parent else { return Ok(Value::Undefined) };
        let (movie, character, matrix, tint, events) = (o.movie.clone(), o.character, o.matrix, o.tint, o.events.clone());
        let new = if character == 0 {
            self.stage.create(parent, depth, name)
        } else {
            self.stage.attach(parent, &movie, character, depth, name)
        };
        let Some(new) = new else { return Ok(Value::Undefined) };
        if let Some(o) = self.stage.get_mut(new) {
            (o.matrix, o.tint, o.events) = (matrix, tint, events);
        }
        self.sync();
        self.introduce(new, given)
    }

    pub fn remove_clip(&mut self, o: Obj) {
        let Some(id) = self.live(o) else { return };
        let Some((parent, depth)) = self.stage.get(id).and_then(|o| Some((o.parent?, o.depth))) else { return };
        // what the editor put there stays, unless it was moved to a depth for scripts
        if depth >= BELOW {
            self.stage.take(parent, depth);
            self.sync();
        }
    }

    // ---- loading ----

    pub fn get_url(&mut self, url: &str, target: &Value, clip: bool) -> Res<()> {
        let prefix = "fscommand:";
        if url.get(..prefix.len()).is_some_and(|p| p.eq_ignore_ascii_case(prefix)) {
            let text = if target.is_nothing() { "".into() } else { self.text(target)? };
            self.asked.push(Asked::Command(url[prefix.len()..].to_string(), text.to_string()));
            return Ok(());
        }
        if !clip {
            // A web page. There is nothing to open one with, on purpose.
            self.trace(&format!("asked for the page {url}"));
            return Ok(());
        }
        if let Some(o) = target.object().filter(|o| self.is_clip(*o)) {
            self.load_clip(o, url, None);
        }
        Ok(())
    }

    pub fn load_clip(&mut self, target: Obj, url: &str, loader: Option<Obj>) {
        self.loads.retain(|l| l.target != target);
        if url.is_empty() {
            if let Some(id) = self.live(target) {
                self.stage.empty(id);
                self.sync();
            }
            return;
        }
        self.load(target, LoadKind::Clip, url, loader);
    }

    pub(crate) fn load(&mut self, target: Obj, what: LoadKind, url: &str, loader: Option<Obj>) {
        let ticket = self.number_of();
        self.loads.push(Load { ticket, target, what, loader });
        // what comes after a question mark only keeps browsers from remembering the file
        let url = url.split('?').next().unwrap_or_default().replace('\\', "/");
        self.asked.push(Asked::File(ticket, url));
    }

    /// The answer to [`Asked::File`].
    pub fn loaded(&mut self, ticket: u32, address: &str, file: Result<Vec<u8>, String>) {
        let Some(i) = self.loads.iter().position(|l| l.ticket == ticket) else { return };
        let load = self.loads.remove(i);
        match load.what {
            LoadKind::Clip => self.loaded_clip(&load, address, file),
            LoadKind::Xml | LoadKind::Variables => {
                let text: Value = match file {
                    Ok(f) => String::from_utf8_lossy(&f).trim_start_matches('\u{feff}').into(),
                    Err(_) => Value::Undefined,
                };
                let on = load.target.into();
                self.guard("onData", |vm| vm.call_method(&on, "onData", &[text]));
            }
            LoadKind::Sound => self.sound_loaded(load.target, file),
        }
        self.sync();
        self.run_queue();
    }

    fn loaded_clip(&mut self, load: &Load, address: &str, file: Result<Vec<u8>, String>) {
        let target = load.target;
        let Some(id) = self.live(target) else { return };
        let read = file.and_then(|f| (self.reader)(&f).map(|m| (m, f.len())));
        let read = read.and_then(|(m, size)| if m.script3 { Err("is ActionScript 3".into()) } else { Ok((m, size)) });
        let tell = |vm: &mut Vm, name: &'static str, args: &[Value]| {
            if let Some(loader) = load.loader {
                vm.tell(loader, name, args);
            }
        };
        let (movie, size) = match read {
            Ok(m) => m,
            Err(e) => {
                self.trace(&format!("{address}: {e}"));
                tell(self, "onLoadError", &[target.into(), "URLNotFound".into()]);
                return;
            }
        };
        let movie = Arc::new(movie);
        self.addresses.insert(movie.id, address.into());
        // The clip starts anew: what scripts had put into it is gone.
        self.heap[target].props.clear();
        self.heap[target].proto = Some(self.protos.clip);
        self.stage.load(id, movie.clone());
        self.sync();
        tell(self, "onLoadStart", &[target.into()]);
        tell(self, "onLoadProgress", &[target.into(), size.into(), size.into()]);
        tell(self, "onLoadComplete", &[target.into(), 0.into()]);
        self.begin_movie(id, &movie);
        self.loaded_event(target, false);
        self.stage.start(id);
        self.sync();
        if load.loader.is_some() {
            self.run_queue();
            tell(self, "onLoadInit", &[target.into()]);
        }
    }

    /// Tells an object and those that listen to it about something.
    pub fn tell(&mut self, o: Obj, name: &'static str, args: &[Value]) {
        let on: Value = o.into();
        self.guard(name, |vm| {
            let own = vm.get(&on, "_listeners")?;
            vm.call_method(&on, name, args)?;
            if let Value::Object(list) = own {
                for l in vm.listed(list) {
                    // most loaders listen to themselves
                    if l.object() != Some(o) {
                        vm.call_method(&l, name, args)?;
                    }
                }
            }
            Ok(Value::Undefined)
        });
    }

    pub(crate) fn is_waiting(&self, o: Obj) -> bool {
        self.loads.iter().any(|l| l.target == o || self.same_clip(l.target, o))
    }

    // ---- dragging ----

    pub fn start_drag(&mut self, clip: Obj, centered: bool, limits: Option<[f64; 4]>) {
        let Some(o) = self.live(clip).and_then(|id| self.stage.get(id)) else { return };
        let at = o.parent.map_or(self.pointer.at, |p| self.pointer_in(p));
        let offset = if centered { [0.0; 2] } else { [o.matrix.0[4] - at[0], o.matrix.0[5] - at[1]] };
        self.drag = Some(Drag { clip, offset, limits });
        self.follow_pointer();
    }

    pub fn follow_pointer(&mut self) {
        let Some(d) = &self.drag else { return };
        let Some(id) = self.live(d.clip) else { return };
        let Some(parent) = self.stage.get(id).and_then(|o| o.parent) else { return };
        let at = self.pointer_in(parent);
        let mut to = [at[0] + d.offset[0], at[1] + d.offset[1]];
        if let Some([left, top, right, bottom]) = d.limits.map(|l| l.map(|v| v as f32)) {
            to = [to[0].min(right).max(left), to[1].min(bottom).max(top)];
        }
        if let Some(o) = self.stage.get_mut(id) {
            (o.matrix.0[4], o.matrix.0[5], o.moved) = (to[0], to[1], true);
        }
    }

    // ---- the methods of MovieClip ----

    pub fn clip_class(&mut self) {
        let p = self.protos.clip;
        self.method(p, "attachMovie", attach_movie);
        self.method(p, "createEmptyMovieClip", |vm, this, args| {
            let Some(id) = vm.this_clip(this) else { return Ok(Value::Undefined) };
            let (name, depth) = (vm.arg_text(args, 0)?, vm.arg_int(args, 1)? + BELOW);
            let Some(new) = vm.stage.create(id, depth, &name) else { return Ok(Value::Undefined) };
            vm.sync();
            vm.stage.start(new);
            Ok(vm.clip_object(new).into())
        });
        self.method(p, "createTextField", |vm, this, args| {
            let Some(id) = vm.this_clip(this) else { return Ok(Value::Undefined) };
            let (name, depth) = (vm.arg_text(args, 0)?, vm.arg_int(args, 1)? + BELOW);
            let mut n = [0.0f32; 4];
            for (i, n) in n.iter_mut().enumerate() {
                *n = number(args, i + 2, vm)? as f32;
            }
            let Some(new) = vm.stage.create_field(id, depth, &name, Rect::new(0.0, 0.0, n[2], n[3])) else {
                return Ok(Value::Undefined);
            };
            if let Some(o) = vm.stage.get_mut(new) {
                o.matrix = Matrix::shift(n[0], n[1]);
            }
            vm.sync();
            Ok(vm.clip_object(new).into())
        });
        self.method(p, "duplicateMovieClip", |vm, this, args| {
            let (name, depth) = (vm.arg_text(args, 0)?, vm.arg_int(args, 1)? + BELOW);
            match this.object() {
                Some(o) => vm.duplicate(o, &name, depth, args.get(2)),
                None => Ok(Value::Undefined),
            }
        });
        for on in [p, self.protos.field] {
            for name in ["removeMovieClip", "removeTextField"] {
                self.method(on, name, |vm, this, _| {
                    this.object().into_iter().for_each(|o| vm.remove_clip(o));
                    Ok(Value::Undefined)
                });
            }
        }
        for on in [p, self.protos.field, self.protos.button] {
            self.method(on, "getDepth", |vm, this, _| {
                let o = vm.this_any(this).and_then(|id| vm.stage.get(id));
                Ok(o.map_or(Value::Undefined, |o| (o.depth - BELOW).into()))
            });
        }
        self.method(p, "getNextHighestDepth", |vm, this, _| {
            Ok(vm.this_clip(this).map_or(Value::Undefined, |id| vm.next_depth(id).into()))
        });
        self.method(p, "getInstanceAtDepth", |vm, this, args| {
            let depth = vm.arg_int(args, 0)? + BELOW;
            let child = vm.this_clip(this).and_then(|id| vm.stage.children(id)?.get(&depth).copied());
            Ok(child.map_or(Value::Undefined, |c| vm.clip_object(c).into()))
        });
        self.method(p, "swapDepths", swap_depths);
        self.method(p, "play", |vm, this, _| {
            this.object().into_iter().for_each(|o| vm.play(o, true));
            Ok(Value::Undefined)
        });
        self.method(p, "stop", |vm, this, _| {
            this.object().into_iter().for_each(|o| vm.play(o, false));
            Ok(Value::Undefined)
        });
        self.method(p, "gotoAndPlay", |vm, this, args| goto(vm, this, args, true));
        self.method(p, "gotoAndStop", |vm, this, args| goto(vm, this, args, false));
        self.method(p, "nextFrame", |vm, this, _| {
            this.object().into_iter().for_each(|o| vm.step(o, 1));
            Ok(Value::Undefined)
        });
        self.method(p, "prevFrame", |vm, this, _| {
            this.object().into_iter().for_each(|o| vm.step(o, -1));
            Ok(Value::Undefined)
        });
        self.method(p, "loadMovie", |vm, this, args| {
            let url = vm.arg_text(args, 0)?;
            this.object().filter(|o| vm.is_clip(*o)).into_iter().for_each(|o| vm.load_clip(o, &url, None));
            Ok(Value::Undefined)
        });
        self.method(p, "unloadMovie", |vm, this, _| {
            this.object().filter(|o| vm.is_clip(*o)).into_iter().for_each(|o| vm.load_clip(o, "", None));
            Ok(Value::Undefined)
        });
        self.method(p, "getURL", |vm, _, args| {
            let url = vm.arg_text(args, 0)?;
            vm.get_url(&url, args.get(1).unwrap_or(&Value::Undefined), false)?;
            Ok(Value::Undefined)
        });
        for name in ["getBytesLoaded", "getBytesTotal"] {
            self.method(p, name, |vm, this, _| {
                let Some(o) = this.object() else { return Ok(Value::Undefined) };
                if vm.is_waiting(o) {
                    return Ok(0.into());
                }
                let Some(id) = vm.live(o) else { return Ok(Value::Undefined) };
                let size = vm.stage.get(id).zip(vm.stage.clip(id)).map(|(o, clip)| {
                    if Arc::ptr_eq(&clip.timeline, &o.movie.root) { o.movie.size } else { clip.timeline.bytes }
                });
                Ok(size.map_or(Value::Undefined, Into::into))
            });
        }
        self.method(p, "hitTest", hit_test);
        self.method(p, "getBounds", get_bounds);
        self.method(p, "getRect", get_bounds);
        self.method(p, "localToGlobal", |vm, this, args| convert(vm, this, args, false));
        self.method(p, "globalToLocal", |vm, this, args| convert(vm, this, args, true));
        self.method(p, "startDrag", |vm, this, args| {
            let centered = args.first().is_some_and(|v| vm.truth(v));
            let mut limits = [0.0; 4];
            for (i, l) in limits.iter_mut().enumerate() {
                *l = number(args, i + 1, vm)?;
            }
            let [left, top, right, bottom] = limits;
            let limits = [left.min(right), top.min(bottom), left.max(right), top.max(bottom)];
            if let Some(o) = this.object().filter(|o| vm.is_clip(*o)) {
                vm.start_drag(o, centered, (args.len() >= 5).then_some(limits));
            }
            Ok(Value::Undefined)
        });
        self.method(p, "stopDrag", |vm, _, _| {
            vm.drag = None;
            Ok(Value::Undefined)
        });
        self.method(p, "setMask", |vm, this, args| {
            let Some(id) = vm.this_clip(this) else { return Ok(false.into()) };
            let mask = args.first().and_then(|v| vm.this_any(v));
            let old = vm.stage.get_mut(id).and_then(|o| std::mem::replace(&mut o.mask, mask));
            for (m, masks) in [(old, false), (mask, true)] {
                if let Some(o) = m.and_then(|m| vm.stage.get_mut(m)) {
                    o.masks = masks;
                }
            }
            Ok(true.into())
        });
        self.method(p, "attachBitmap", |vm, this, args| {
            let Some(id) = vm.this_clip(this) else { return Ok(Value::Undefined) };
            let depth = vm.arg_int(args, 1)? + BELOW;
            let bitmap = given(args, 0).and_then(Value::object).and_then(|b| vm.bitmap_of(b));
            if let Some((bitmap, new)) = bitmap.zip(vm.stage.create(id, depth, "")) {
                if let Some(c) = vm.stage.clip_mut(new) {
                    c.canvas.picture(bitmap);
                }
                vm.sync();
            }
            Ok(Value::Undefined)
        });
        self.method(p, "getSWFVersion", |vm, this, _| {
            Ok(vm.this_any(this).and_then(|id| vm.stage.get(id)).map_or(-1, |o| i32::from(o.movie.version)).into())
        });
        self.drawing_methods(p);
        self.define(p, "useHandCursor", true, HIDDEN);
        self.define(p, "enabled", true, HIDDEN);
        for on in [self.protos.button, self.protos.field] {
            self.define(on, "useHandCursor", true, HIDDEN);
            self.define(on, "enabled", true, HIDDEN);
        }
    }

    fn drawing_methods(&mut self, p: Obj) {
        self.method(p, "clear", |vm, this, _| draw(vm, this, &mut |c| c.clear()));
        self.method(p, "endFill", |vm, this, _| draw(vm, this, &mut |c| c.end_fill()));
        self.method(p, "moveTo", |vm, this, args| {
            let to = [number(args, 0, vm)? as f32, number(args, 1, vm)? as f32];
            draw(vm, this, &mut |c| c.move_to(to))
        });
        self.method(p, "lineTo", |vm, this, args| {
            let to = [number(args, 0, vm)? as f32, number(args, 1, vm)? as f32];
            draw(vm, this, &mut |c| {
                if to[0].is_finite() && to[1].is_finite() {
                    c.line_to(to)
                }
            })
        });
        self.method(p, "curveTo", |vm, this, args| {
            let mut n = [0.0; 4];
            for (i, n) in n.iter_mut().enumerate() {
                *n = number(args, i, vm)? as f32;
            }
            draw(vm, this, &mut |c| {
                if n.iter().all(|n| n.is_finite()) {
                    c.curve_to([n[0], n[1]], [n[2], n[3]])
                }
            })
        });
        self.method(p, "lineStyle", |vm, this, args| {
            let style = match given(args, 0) {
                Some(_) => {
                    let (width, rgb) = (number(args, 0, vm)?, number(args, 1, vm)?);
                    let alpha = if args.len() > 2 { number(args, 2, vm)? } else { 100.0 };
                    Some((width.clamp(0.0, 255.0) as f32, color(rgb, alpha)))
                }
                None => None,
            };
            draw(vm, this, &mut |c| c.line_style(style))
        });
        self.method(p, "beginFill", |vm, this, args| {
            let rgb = number(args, 0, vm)?;
            let alpha = if args.len() > 1 { number(args, 1, vm)? } else { 100.0 };
            draw(vm, this, &mut |c| c.begin_fill(Fill::Color(color(rgb, alpha))))
        });
        self.method(p, "beginBitmapFill", |vm, this, args| {
            let Some(bitmap) = given(args, 0).and_then(Value::object).and_then(|b| vm.bitmap_of(b)) else {
                return Ok(Value::Undefined);
            };
            let matrix = match given(args, 1) {
                Some(m) => vm.matrix_of(m)?.invert().unwrap_or_default(),
                None => Matrix::IDENTITY,
            };
            let repeat = args.get(2).is_none_or(|v| vm.truth(v));
            draw(vm, this, &mut |c| c.begin_fill(Fill::Picture { bitmap: bitmap.clone(), matrix, repeat }))
        });
        self.method(p, "beginGradientFill", |vm, this, args| {
            let radial = &*vm.arg_text(args, 0)? == "radial";
            let mut lists = [const { Vec::new() }; 3];
            for (i, list) in lists.iter_mut().enumerate() {
                for v in args.get(i + 1).and_then(Value::object).map(|o| vm.listed(o)).unwrap_or_default() {
                    list.push(vm.number(&v)?);
                }
            }
            let [colors, alphas, ratios] = lists;
            let stops = colors.iter().zip(&alphas).zip(&ratios).map(|((c, a), r)| (r.clamp(0.0, 255.0) as u8, color(*c, *a)));
            let stops: Vec<_> = stops.collect();
            let matrix = match given(args, 4) {
                Some(m) => vm.matrix_of(m)?,
                None => Matrix::IDENTITY,
            };
            let matrix = matrix.invert().unwrap_or_default().then(&Matrix::scale(1.0 / 819.2, 1.0 / 819.2));
            draw(vm, this, &mut |c| {
                if !stops.is_empty() {
                    c.begin_fill(Fill::Gradient { radial, focal: 0.0, spread: Spread::Pad, stops: stops.clone(), matrix });
                }
            })
        });
    }

    /// A matrix from an object with `a` to `ty`, or a box for a gradient.
    pub fn matrix_of(&mut self, v: &Value) -> Res<Matrix> {
        let mut read = |name: &str| -> Res<f64> {
            let v = self.get(v, name)?;
            self.number(&v)
        };
        if let Value::Object(_) = v
            && read("w")?.is_finite()
        {
            let (x, y, w, h, r) = (read("x")?, read("y")?, read("w")?, read("h")?, read("r")?);
            let (x, y, w, h) = (x as f32, y as f32, w as f32, h as f32);
            let (sin, cos) = (if r.is_nan() { 0.0 } else { r as f32 }).sin_cos();
            let turn = Matrix([cos, sin, -sin, cos, 0.0, 0.0]);
            return Ok(turn.then(&Matrix::scale(w / 1638.4, h / 1638.4)).then(&Matrix::shift(x + w / 2.0, y + h / 2.0)));
        }
        let mut m = Matrix::IDENTITY;
        for (i, name) in ["a", "b", "c", "d", "tx", "ty"].into_iter().enumerate() {
            let n = read(name)?;
            if n.is_finite() {
                m.0[i] = n as f32;
            }
        }
        Ok(m)
    }

    pub fn this_any(&self, v: &Value) -> Option<Id> {
        v.object().and_then(|o| self.live(o))
    }

    pub fn this_clip(&self, v: &Value) -> Option<Id> {
        self.this_any(v).filter(|id| self.stage.clip(*id).is_some())
    }

    pub fn arg_text(&mut self, args: &[Value], i: usize) -> Res<Text> {
        given(args, i).cloned().map_or(Ok("".into()), |v| self.text(&v))
    }

    pub fn arg_int(&mut self, args: &[Value], i: usize) -> Res<i32> {
        args.get(i).map_or(Ok(0), |v| self.int(v))
    }

    /// Queues a method of an object that may not be on the stage.
    pub fn later(&mut self, o: Obj, name: &'static str, args: Vec<Value>) {
        self.queue[crate::LATER].push_back(Act { clip: o, what: What::Method(name, args), always: true });
    }
}

fn draw(vm: &mut Vm, this: &Value, f: &mut dyn FnMut(&mut funkeys_movie::Canvas)) -> Res {
    if let Some(c) = vm.this_clip(this).and_then(|id| vm.stage.clip_mut(id)) {
        f(&mut c.canvas);
    }
    Ok(Value::Undefined)
}

fn goto(vm: &mut Vm, this: &Value, args: &[Value], play: bool) -> Res {
    // the scene, if one is named, is always the only one
    if let (Some(o), Some(to)) = (this.object().filter(|o| vm.is_clip(*o)), args.last()) {
        vm.goto_value(o, to, play, 0)?;
    }
    Ok(Value::Undefined)
}

fn attach_movie(vm: &mut Vm, this: &Value, args: &[Value]) -> Res {
    let Some(id) = vm.this_clip(this) else { return Ok(Value::Undefined) };
    let (export, name, depth) = (vm.arg_text(args, 0)?, vm.arg_text(args, 1)?, vm.arg_int(args, 2)? + BELOW);
    let Some(movie) = vm.stage.get(id).map(|o| o.movie.clone()) else { return Ok(Value::Undefined) };
    let new = movie.exported(&export).and_then(|c| vm.stage.attach(id, &movie, c, depth, &name));
    let Some(new) = new else {
        vm.trace(&format!("nothing to attach is called {export}"));
        return Ok(Value::Undefined);
    };
    vm.sync();
    vm.introduce(new, args.get(3))
}

fn swap_depths(vm: &mut Vm, this: &Value, args: &[Value]) -> Res {
    let Some(id) = vm.this_any(this) else { return Ok(Value::Undefined) };
    let depth = match args.first() {
        Some(Value::Number(n)) => Some(*n as i32 + BELOW),
        Some(v @ Value::Object(_)) => vm.this_any(v).and_then(|o| vm.stage.get(o)).map(|o| o.depth),
        Some(v) => {
            let t = vm.text(v)?;
            let n = crate::value::text_number(&t);
            (!n.is_nan()).then_some(n as i32 + BELOW)
        }
        None => None,
    };
    if let Some(depth) = depth {
        vm.stage.swap(id, depth);
    }
    Ok(Value::Undefined)
}

fn hit_test(vm: &mut Vm, this: &Value, args: &[Value]) -> Res {
    let Some(id) = vm.this_any(this) else { return Ok(false.into()) };
    let whole = |vm: &Vm, id: Id| {
        let parent = vm.stage.get(id).and_then(|o| o.parent).map_or(Matrix::IDENTITY, |p| vm.stage.place_of(p));
        let own = vm.stage.get(id).map_or(Matrix::IDENTITY, |o| o.matrix);
        vm.stage.bounds(id, &own.then(&parent))
    };
    if args.len() >= 2 {
        let at = [number(args, 0, vm)? as f32, number(args, 1, vm)? as f32];
        if args.get(2).is_some_and(|v| vm.truth(v)) {
            let at = vm.stage.place_of(id).invert().map(|m| m.apply(at));
            return Ok(at.is_some_and(|at| vm.stage.covers(id, at)).into());
        }
        return Ok(whole(vm, id).contains(at).into());
    }
    let from = vm.base;
    let other = match args.first() {
        Some(Value::Object(o)) => vm.live(*o),
        Some(v) if !v.is_nothing() => {
            let path = vm.text(v)?;
            vm.resolve_clip(from, &path)?.and_then(|o| vm.live(o))
        }
        _ => None,
    };
    Ok(other.is_some_and(|other| !whole(vm, id).intersect(&whole(vm, other)).is_empty()).into())
}

fn get_bounds(vm: &mut Vm, this: &Value, args: &[Value]) -> Res {
    let Some(id) = vm.this_any(this) else { return Ok(Value::Undefined) };
    let to = args.first().and_then(|v| vm.this_any(v)).unwrap_or(id);
    let matrix = if to == id {
        Matrix::IDENTITY
    } else {
        vm.stage.place_of(id).then(&vm.stage.place_of(to).invert().unwrap_or_default())
    };
    let b = vm.stage.bounds(id, &matrix);
    let o = vm.plain();
    // Flash's own way to say that there is nothing
    let none = b.min[0] > b.max[0];
    for (name, v) in [("yMax", b.max[1]), ("yMin", b.min[1]), ("xMax", b.max[0]), ("xMin", b.min[0])] {
        let v = if none { 6710886.35.into() } else { pixels(v) };
        vm.define(o, name, v, 0);
    }
    Ok(o.into())
}

fn convert(vm: &mut Vm, this: &Value, args: &[Value], to_local: bool) -> Res {
    let (Some(id), Some(point)) = (vm.this_any(this), args.first()) else { return Ok(Value::Undefined) };
    let mut at = [0.0f32; 2];
    for (at, name) in at.iter_mut().zip(["x", "y"]) {
        let v = vm.get(point, name)?;
        *at = vm.number(&v)? as f32;
    }
    let mut m = vm.stage.place_of(id);
    if to_local {
        m = m.invert().unwrap_or_default();
    }
    let at = m.apply(at);
    vm.set(point, "x", pixels(at[0]))?;
    vm.set(point, "y", pixels(at[1]))?;
    Ok(Value::Undefined)
}
