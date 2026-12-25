//! Flash's other classes: keyboard, pointer, stage, colours, loading, filters and geometry; and what stands in for those that
//! would reach outside.
use crate::{
    Asked, LoadKind, Vm,
    globals::unescape,
    heap::{HIDDEN, Kind},
    run::Res,
    value::{Obj, Value},
};
use funkeys_movie::{Filter, Id, Matrix, Tint, swf};

const NOTHING: Res = Ok(Value::Undefined);

/// Classes that only keep what they are made with: name, and their properties with defaults.
type Plain = (&'static str, &'static [(&'static str, Option<f64>)]);

const FILTERS: [Plain; 5] = [
    ("BlurFilter", &[("blurX", Some(4.0)), ("blurY", Some(4.0)), ("quality", Some(1.0))]),
    (
        "GlowFilter",
        &[
            ("color", Some(0xFF0000 as f64)),
            ("alpha", Some(1.0)),
            ("blurX", Some(6.0)),
            ("blurY", Some(6.0)),
            ("strength", Some(2.0)),
            ("quality", Some(1.0)),
            ("inner", None),
            ("knockout", None),
        ],
    ),
    (
        "DropShadowFilter",
        &[
            ("distance", Some(4.0)),
            ("angle", Some(45.0)),
            ("color", Some(0.0)),
            ("alpha", Some(1.0)),
            ("blurX", Some(4.0)),
            ("blurY", Some(4.0)),
            ("strength", Some(1.0)),
            ("quality", Some(1.0)),
            ("inner", None),
            ("knockout", None),
            ("hideObject", None),
        ],
    ),
    (
        "BevelFilter",
        &[
            ("distance", Some(4.0)),
            ("angle", Some(45.0)),
            ("highlightColor", Some(0xFFFFFF as f64)),
            ("highlightAlpha", Some(1.0)),
            ("shadowColor", Some(0.0)),
            ("shadowAlpha", Some(1.0)),
            ("blurX", Some(4.0)),
            ("blurY", Some(4.0)),
            ("strength", Some(1.0)),
            ("quality", Some(1.0)),
            ("type", None),
            ("knockout", None),
        ],
    ),
    ("ColorMatrixFilter", &[("matrix", None)]),
];

const GEOMETRY: [Plain; 4] = [
    ("Point", &[("x", Some(0.0)), ("y", Some(0.0))]),
    ("Rectangle", &[("x", Some(0.0)), ("y", Some(0.0)), ("width", Some(0.0)), ("height", Some(0.0))]),
    ("Matrix", &[("a", Some(1.0)), ("b", Some(0.0)), ("c", Some(0.0)), ("d", Some(1.0)), ("tx", Some(0.0)), ("ty", Some(0.0))]),
    (
        "ColorTransform",
        &[
            ("redMultiplier", Some(1.0)),
            ("greenMultiplier", Some(1.0)),
            ("blueMultiplier", Some(1.0)),
            ("alphaMultiplier", Some(1.0)),
            ("redOffset", Some(0.0)),
            ("greenOffset", Some(0.0)),
            ("blueOffset", Some(0.0)),
            ("alphaOffset", Some(0.0)),
        ],
    ),
];

/// Fills a new object of a plain class.
fn fill(vm: &mut Vm, this: &Value, args: &[Value], list: &Plain) -> Res {
    if let Some(o) = this.object() {
        for (i, (name, default)) in list.1.iter().enumerate() {
            let default = default.map_or(if *name == "type" { "inner".into() } else { false.into() }, Value::Number);
            let v = args.get(i).filter(|v| !matches!(v, Value::Undefined)).cloned().unwrap_or(default);
            vm.define(o, name, v, 0);
        }
    }
    NOTHING
}

impl Vm {
    /// Lets an object have listeners.
    pub fn broadcaster(&mut self, o: Obj) {
        self.method(o, "addListener", |vm, this, args| {
            let Some(l) = args.first() else { return Ok(false.into()) };
            let list = listeners(vm, this)?;
            let there: Vec<_> = vm.listed(list).into_iter().filter(|v| !vm.same(v, l)).collect();
            vm.heap[list].kind = Kind::Array(there.into_iter().chain([l.clone()]).collect());
            Ok(true.into())
        });
        self.method(o, "removeListener", |vm, this, args| {
            let Some(l) = args.first() else { return Ok(false.into()) };
            let list = listeners(vm, this)?;
            let all = vm.listed(list);
            let left: Vec<_> = all.iter().filter(|v| !vm.same(v, l)).cloned().collect();
            let found = left.len() < all.len();
            vm.heap[list].kind = Kind::Array(left);
            Ok(found.into())
        });
        self.method(o, "broadcastMessage", |vm, this, args| {
            let name = vm.arg_text(args, 0)?;
            let list = listeners(vm, this)?;
            for l in vm.listed(list) {
                vm.call_method(&l, &name, args.get(1..).unwrap_or_default())?;
            }
            Ok(true.into())
        });
    }

    /// A class by its path from the global object.
    pub fn global_class(&mut self, path: &[&str]) -> Res {
        let mut at: Value = self.global.into();
        for name in path {
            at = self.get(&at, name)?;
        }
        Ok(at)
    }

    fn plain_class(&mut self, on: Obj, list: &'static Plain, make: crate::Native) -> Obj {
        let proto = self.plain();
        self.class(on, list.0, proto, |_, _, _| NOTHING, make);
        proto
    }

    fn space(&mut self, on: Obj, name: &str) -> Obj {
        let o = self.plain();
        self.define(on, name, o, HIDDEN);
        o
    }

    pub fn classes(&mut self) {
        let g = self.global;
        let clip = self.protos.clip;
        self.class(g, "MovieClip", clip, |_, _, _| NOTHING, |_, _, _| NOTHING);
        self.clip_class();
        let button = self.protos.button;
        self.class(g, "Button", button, |_, _, _| NOTHING, |_, _, _| NOTHING);
        self.field_class();
        self.sound_class();
        self.xml_class();

        let error = self.plain();
        self.class(
            g,
            "Error",
            error,
            |_, _, _| NOTHING,
            |vm, this, args| {
                let text = if args.is_empty() { "Error".into() } else { vm.arg_text(args, 0)? };
                vm.set(this, "message", text.into())?;
                NOTHING
            },
        );
        self.define(error, "name", "Error", HIDDEN);
        self.method(error, "toString", |vm, this, _| vm.get(this, "message"));

        let caster = self.space(g, "AsBroadcaster");
        self.method(caster, "initialize", |vm, _, args| {
            args.first().and_then(Value::object).into_iter().for_each(|o| vm.broadcaster(o));
            NOTHING
        });

        self.keys();
        self.views();
        self.color_class();
        self.loading();
        self.outside();

        let flash = self.space(g, "flash");
        let display = self.space(flash, "display");
        self.bitmap_class(display);
        let filters = self.space(flash, "filters");
        let base = self.plain();
        self.class(filters, "BitmapFilter", base, |_, _, _| NOTHING, |_, _, _| NOTHING);
        // native functions can't take anything along, so each has its own
        let make: [crate::Native; 5] = [
            |vm, this, args| fill(vm, this, args, &FILTERS[0]),
            |vm, this, args| fill(vm, this, args, &FILTERS[1]),
            |vm, this, args| fill(vm, this, args, &FILTERS[2]),
            |vm, this, args| fill(vm, this, args, &FILTERS[3]),
            |vm, this, args| fill(vm, this, args, &FILTERS[4]),
        ];
        for (list, make) in FILTERS.iter().zip(make) {
            let proto = self.plain_class(filters, list, make);
            self.heap[proto].proto = Some(base);
            self.method(proto, "clone", |vm, this, _| {
                let Some(o) = this.object() else { return NOTHING };
                let (proto, props) = (vm.heap[o].proto, vm.heap[o].props.clone());
                let new = vm.plain();
                (vm.heap[new].proto, vm.heap[new].props) = (proto, props);
                Ok(new.into())
            });
        }
        self.geometry(flash);
    }

    fn keys(&mut self) {
        let key = self.space(self.global, "Key");
        self.pointer.key = Some(key);
        self.broadcaster(key);
        let codes = [
            ("BACKSPACE", 8),
            ("CAPSLOCK", 20),
            ("CONTROL", 17),
            ("DELETEKEY", 46),
            ("DOWN", 40),
            ("END", 35),
            ("ENTER", 13),
            ("ESCAPE", 27),
            ("HOME", 36),
            ("INSERT", 45),
            ("LEFT", 37),
            ("PGDN", 34),
            ("PGUP", 33),
            ("RIGHT", 39),
            ("SHIFT", 16),
            ("SPACE", 32),
            ("TAB", 9),
            ("UP", 38),
        ];
        for (name, code) in codes {
            self.define(key, name, code, HIDDEN);
        }
        self.method(key, "isDown", |vm, _, args| {
            let code = vm.arg_int(args, 0)? as u32;
            Ok(vm.pointer.is_held(code).into())
        });
        self.method(key, "getCode", |vm, _, _| Ok(f64::from(vm.pointer.last_key).into()));
        self.method(key, "getAscii", |vm, _, _| Ok(f64::from(vm.pointer.last_letter).into()));
        self.method(key, "isToggled", |_, _, _| Ok(false.into()));

        let mouse = self.space(self.global, "Mouse");
        self.pointer.mouse = Some(mouse);
        self.broadcaster(mouse);
        self.method(mouse, "hide", |vm, _, _| {
            vm.pointer.hidden = true;
            NOTHING
        });
        self.method(mouse, "show", |vm, _, _| {
            vm.pointer.hidden = false;
            NOTHING
        });

        let selection = self.space(self.global, "Selection");
        self.broadcaster(selection);
        self.method(selection, "setFocus", |vm, _, args| {
            let base = vm.base;
            let to = match args.first() {
                Some(Value::Object(o)) => Some(*o),
                Some(v) if !v.is_nothing() => {
                    let path = vm.text(v)?;
                    vm.resolve_clip(base, &path)?
                }
                _ => None,
            };
            vm.set_focus(to.filter(|o| vm.is_clip(*o)));
            Ok(true.into())
        });
        self.method(selection, "getFocus", |vm, _, _| {
            Ok(vm.pointer.focus.filter(|o| vm.live(*o).is_some()).map_or(Value::Null, |o| vm.clip_path(o).into()))
        });
        self.method(selection, "setSelection", |vm, _, args| {
            let (from, to) = (vm.arg_int(args, 0)?.max(0) as usize, vm.arg_int(args, 1)?.max(0) as usize);
            vm.pointer.selection = (from, to);
            if let Some(f) = vm.pointer.focus.and_then(|o| vm.live(o)).and_then(|id| vm.stage.field_mut(id)) {
                f.caret = f.caret.map(|_| to);
                f.changed();
            }
            NOTHING
        });
        self.method(selection, "getBeginIndex", |vm, _, _| Ok(vm.pointer.selection.0.into()));
        self.method(selection, "getEndIndex", |vm, _, _| Ok(vm.pointer.selection.1.into()));
        self.method(selection, "getCaretIndex", |vm, _, _| {
            let caret = vm.pointer.focus.and_then(|o| vm.live(o)).and_then(|id| vm.stage.field(id)?.caret);
            Ok(caret.map_or(Value::Number(-1.0), Value::from))
        });
    }

    fn views(&mut self) {
        let g = self.global;
        let stage = self.space(g, "Stage");
        self.broadcaster(stage);
        let size = self.stage.get(self.stage.root).map(|o| o.movie.stage);
        self.define(stage, "width", size.map_or(0.0, |s| s.width()), HIDDEN);
        self.define(stage, "height", size.map_or(0.0, |s| s.height()), HIDDEN);
        self.define(stage, "scaleMode", "showAll", HIDDEN);
        self.define(stage, "align", "", HIDDEN);
        self.define(stage, "showMenu", true, HIDDEN);

        let system = self.space(g, "System");
        let capabilities = self.space(system, "capabilities");
        let list: [(&str, Value); 9] = [
            ("screenResolutionX", 1920.into()),
            ("screenResolutionY", 1080.into()),
            ("language", "en".into()),
            ("os", "Windows XP".into()),
            ("version", "WIN 9,0,124,0".into()),
            ("playerType", "ActiveX".into()),
            ("hasAudio", true.into()),
            ("hasMP3", true.into()),
            ("isDebugger", false.into()),
        ];
        for (name, v) in list {
            self.define(capabilities, name, v, HIDDEN);
        }
        let security = self.space(system, "security");
        for name in ["allowDomain", "allowInsecureDomain", "loadPolicyFile"] {
            self.method(security, name, |_, _, _| Ok(true.into()));
        }
        self.method(system, "setClipboard", |_, _, _| NOTHING);
        self.method(system, "showSettings", |_, _, _| NOTHING);
    }

    fn color_class(&mut self) {
        let p = self.plain();
        self.class(
            self.global,
            "Color",
            p,
            |_, _, _| NOTHING,
            |vm, this, args| {
                let base = vm.base;
                let target = match args.first() {
                    Some(Value::Text(t)) => vm.resolve_clip(base, t)?.map_or(Value::Undefined, Value::Object),
                    v => v.cloned().unwrap_or_default(),
                };
                if let Some(o) = this.object() {
                    vm.define(o, "target", target, HIDDEN);
                }
                NOTHING
            },
        );
        fn target(vm: &mut Vm, this: &Value) -> Res<Option<Id>> {
            let t = vm.get(this, "target")?;
            Ok(vm.this_any(&t))
        }
        self.method(p, "setRGB", |vm, this, args| {
            let [r, g, b, _] = crate::clip::color(vm.arg_number(args, 0)?, 100.0).map(|v| f32::from(v) / 255.0);
            if let Some(o) = target(vm, this)?.and_then(|id| vm.stage.get_mut(id)) {
                let a = (o.tint.mul[3], o.tint.add[3]);
                o.tint = Tint { mul: [0.0, 0.0, 0.0, a.0], add: [r, g, b, a.1] };
                o.moved = true;
            }
            NOTHING
        });
        self.method(p, "getRGB", |vm, this, _| {
            let add = target(vm, this)?.and_then(|id| vm.stage.get(id)).map_or([0.0; 4], |o| o.tint.add);
            let [r, g, b, _] = add.map(|v| (v * 255.0).round().clamp(0.0, 255.0) as u8);
            Ok(f64::from(u32::from_be_bytes([0, r, g, b])).into())
        });
        self.method(p, "setTransform", |vm, this, args| {
            let from = args.first().cloned().unwrap_or_default();
            let id = target(vm, this)?;
            let Some(mut tint) = id.and_then(|id| vm.stage.get(id)).map(|o| o.tint) else { return NOTHING };
            for (i, c) in ["r", "g", "b", "a"].into_iter().enumerate() {
                for (end, by) in [("a", 100.0), ("b", 255.0)] {
                    let v = vm.get(&from, &format!("{c}{end}"))?;
                    if !v.is_nothing() {
                        let n = (vm.number(&v)? / by) as f32;
                        if end == "a" { tint.mul[i] = n } else { tint.add[i] = n }
                    }
                }
            }
            if let Some(o) = id.and_then(|id| vm.stage.get_mut(id)) {
                (o.tint, o.moved) = (tint, true);
            }
            NOTHING
        });
        self.method(p, "getTransform", |vm, this, _| {
            let tint = target(vm, this)?.and_then(|id| vm.stage.get(id)).map_or(Tint::NONE, |o| o.tint);
            let out = vm.plain();
            for (i, c) in ["r", "g", "b", "a"].into_iter().enumerate() {
                vm.define(out, &format!("{c}a"), (f64::from(tint.mul[i]) * 100.0).round(), 0);
                vm.define(out, &format!("{c}b"), (f64::from(tint.add[i]) * 255.0).round(), 0);
            }
            Ok(out.into())
        });
    }

    fn loading(&mut self) {
        let g = self.global;
        let p = self.plain();
        self.class(
            g,
            "MovieClipLoader",
            p,
            |_, _, _| NOTHING,
            |vm, this, _| {
                // it listens to itself, as Flash's does
                if let Some(o) = this.object() {
                    let list = vm.array(vec![this.clone()]);
                    vm.define(o, "_listeners", list, HIDDEN);
                }
                NOTHING
            },
        );
        self.broadcaster(p);
        self.method(p, "loadClip", |vm, this, args| {
            let url = vm.arg_text(args, 0)?;
            let base = vm.base;
            let target = match args.get(1) {
                Some(Value::Object(o)) => Some(*o),
                Some(v) => {
                    let path = vm.text(v)?;
                    vm.resolve_clip(base, &path)?
                }
                None => None,
            };
            let Some(t) = target.filter(|t| vm.is_clip(*t)) else { return Ok(false.into()) };
            vm.load_clip(t, &url, this.object());
            Ok(true.into())
        });
        self.method(p, "unloadClip", |vm, _, args| {
            args.first().and_then(Value::object).filter(|o| vm.is_clip(*o)).into_iter().for_each(|o| vm.load_clip(o, "", None));
            Ok(true.into())
        });
        self.method(p, "getProgress", |vm, _, args| {
            let o = vm.plain();
            let clip = args.first().cloned().unwrap_or_default();
            for (name, method) in [("bytesLoaded", "getBytesLoaded"), ("bytesTotal", "getBytesTotal")] {
                let v = vm.call_method(&clip, method, &[])?;
                vm.define(o, name, v, 0);
            }
            Ok(o.into())
        });

        let v = self.plain();
        self.class(g, "LoadVars", v, |_, _, _| NOTHING, |_, _, _| NOTHING);
        self.method(v, "load", |vm, this, args| {
            let url = vm.arg_text(args, 0)?;
            this.object().into_iter().for_each(|o| vm.load(o, LoadKind::Variables, &url, None));
            Ok(true.into())
        });
        self.method(v, "decode", |vm, this, args| {
            let text = vm.arg_text(args, 0)?;
            for pair in text.split('&').filter(|p| !p.is_empty()) {
                let (name, value) = pair.split_once('=').unwrap_or((pair, ""));
                vm.set(this, &unescape(name), unescape(value).into())?;
            }
            NOTHING
        });
        self.method(v, "onData", |vm, this, args| {
            let text = args.first().cloned().unwrap_or_default();
            let good = !text.is_nothing();
            if good {
                vm.call_method(this, "decode", &[text])?;
            }
            vm.call_method(this, "onLoad", &[good.into()])
        });
        // Sending goes nowhere, and says so.
        for name in ["send", "sendAndLoad"] {
            self.method(v, name, |vm, _, args| {
                let url = vm.arg_text(args, 0)?;
                vm.trace(&format!("asked to send to {url}"));
                if let Some(o) = args.get(1).and_then(Value::object) {
                    vm.later(o, "onData", vec![Value::Undefined]);
                }
                Ok(true.into())
            });
        }
        self.method(v, "getBytesLoaded", |_, _, _| Ok(0.into()));
        self.method(v, "getBytesTotal", |_, _, _| Ok(0.into()));
        for (name, clip) in [("loadMovie", true), ("loadMovieNum", true), ("loadVariables", false)] {
            if clip {
                self.method(g, name, |vm, _, args| {
                    let url = vm.arg_text(args, 0)?;
                    let target = args.get(1).cloned().unwrap_or_default();
                    vm.get_url(&url, &target, true)?;
                    NOTHING
                });
            }
        }
        self.method(g, "fscommand", |vm, _, args| {
            let (name, text) = (vm.arg_text(args, 0)?, vm.arg_text(args, 1)?);
            vm.asked.push(Asked::Command(name.to_string(), text.to_string()));
            NOTHING
        });
    }

    /// Classes that would reach other programs or the network. They are there, and never reach anything.
    fn outside(&mut self) {
        let g = self.global;
        let p = self.plain();
        self.class(g, "XMLSocket", p, |_, _, _| NOTHING, |_, _, _| NOTHING);
        self.method(p, "connect", |vm, this, args| {
            let host = vm.arg_text(args, 0)?;
            vm.trace(&format!("asked to connect to {host}"));
            this.object().into_iter().for_each(|o| vm.later(o, "onConnect", vec![false.into()]));
            Ok(true.into())
        });
        for name in ["send", "close"] {
            self.method(p, name, |_, _, _| NOTHING);
        }
        let p = self.plain();
        self.class(g, "LocalConnection", p, |_, _, _| NOTHING, |_, _, _| NOTHING);
        for name in ["connect", "send"] {
            self.method(p, name, |_, _, _| Ok(true.into()));
        }
        self.method(p, "close", |_, _, _| NOTHING);
        self.method(p, "domain", |_, _, _| Ok("localhost".into()));
        let p = self.plain();
        self.class(
            g,
            "ContextMenu",
            p,
            |_, _, _| NOTHING,
            |vm, this, _| {
                let items = vm.array(Vec::new());
                vm.set(this, "customItems", items.into())?;
                NOTHING
            },
        );
        self.method(p, "hideBuiltInItems", |_, _, _| NOTHING);
        let p = self.plain();
        self.class(g, "ContextMenuItem", p, |_, _, _| NOTHING, |_, _, _| NOTHING);

        // What Flash would keep in a file lasts as long as the program.
        let shared = self.plain();
        let class = self.class(g, "SharedObject", shared, |_, _, _| NOTHING, |_, _, _| NOTHING);
        self.method(class, "getLocal", |vm, _, args| {
            let name = vm.arg_text(args, 0)?;
            if let Some(o) = vm.shared.get(&name) {
                return Ok((*o).into());
            }
            let (class, data) = (vm.global_class(&["SharedObject"])?, vm.plain());
            let Value::Object(o) = vm.construct(&class, &[])? else { return NOTHING };
            vm.define(o, "data", data, 0);
            vm.shared.insert(name, o);
            Ok(o.into())
        });
        self.method(shared, "flush", |_, _, _| Ok(true.into()));
        self.method(shared, "getSize", |_, _, _| Ok(0.into()));
        self.method(shared, "clear", |vm, this, _| {
            let data = vm.plain();
            vm.set(this, "data", data.into())?;
            NOTHING
        });
    }

    fn geometry(&mut self, flash: Obj) {
        let geom = self.space(flash, "geom");
        self.plain_class(geom, &GEOMETRY[0], |vm, this, args| fill(vm, this, args, &GEOMETRY[0]));
        self.plain_class(geom, &GEOMETRY[1], |vm, this, args| fill(vm, this, args, &GEOMETRY[1]));
        let m = self.plain_class(geom, &GEOMETRY[2], |vm, this, args| fill(vm, this, args, &GEOMETRY[2]));
        self.plain_class(geom, &GEOMETRY[3], |vm, this, args| fill(vm, this, args, &GEOMETRY[3]));
        fn change(vm: &mut Vm, this: &Value, f: impl FnOnce(Matrix) -> Matrix) -> Res {
            let now = vm.matrix_of(this)?;
            set_matrix(vm, this, f(now))?;
            NOTHING
        }
        self.method(m, "identity", |vm, this, _| change(vm, this, |_| Matrix::IDENTITY));
        self.method(m, "invert", |vm, this, _| change(vm, this, |m| m.invert().unwrap_or_default()));
        self.method(m, "translate", |vm, this, args| {
            let by = Matrix::shift(vm.arg_number(args, 0)? as f32, vm.arg_number(args, 1)? as f32);
            change(vm, this, |m| m.then(&by))
        });
        self.method(m, "scale", |vm, this, args| {
            let by = Matrix::scale(vm.arg_number(args, 0)? as f32, vm.arg_number(args, 1)? as f32);
            change(vm, this, |m| m.then(&by))
        });
        self.method(m, "rotate", |vm, this, args| {
            let (sin, cos) = (vm.arg_number(args, 0)? as f32).sin_cos();
            change(vm, this, |m| m.then(&Matrix([cos, sin, -sin, cos, 0.0, 0.0])))
        });
        self.method(m, "concat", |vm, this, args| {
            let by = vm.matrix_of(args.first().unwrap_or(&Value::Undefined))?;
            change(vm, this, |m| m.then(&by))
        });
        self.method(m, "clone", |vm, this, _| {
            let now = vm.matrix_of(this)?;
            new_matrix(vm, now)
        });
        self.method(m, "createGradientBox", |vm, this, args| {
            let mut n = [0.0f32; 5];
            for (i, n) in n.iter_mut().enumerate() {
                let v = vm.arg_number(args, i)? as f32;
                *n = if v.is_finite() { v } else { 0.0 };
            }
            let [w, h, turn, x, y] = n;
            let (sin, cos) = turn.sin_cos();
            let (sx, sy) = (w / 1638.4, h / 1638.4);
            let m = Matrix([cos * sx, sin * sy, -sin * sx, cos * sy, x + w / 2.0, y + h / 2.0]);
            set_matrix(vm, this, m)?;
            NOTHING
        });

        // Its properties read and write the clip itself.
        let t = self.plain();
        self.class(
            geom,
            "Transform",
            t,
            |_, _, _| NOTHING,
            |vm, this, args| {
                if let Some(o) = this.object() {
                    vm.define(o, "clip", args.first().cloned().unwrap_or_default(), HIDDEN);
                }
                NOTHING
            },
        );
        let get = self.native(
            |vm, this, _| {
                let c = vm.get(this, "clip")?;
                let m = vm.this_any(&c).and_then(|id| vm.stage.get(id)).map_or(Matrix::IDENTITY, |o| o.matrix);
                new_matrix(vm, m)
            },
            None,
        );
        let set = self.native(
            |vm, this, args| {
                let c = vm.get(this, "clip")?;
                let m = vm.matrix_of(args.first().unwrap_or(&Value::Undefined))?;
                if let Some(o) = vm.this_any(&c).and_then(|id| vm.stage.get_mut(id)) {
                    (o.matrix, o.moved) = (m, true);
                }
                NOTHING
            },
            None,
        );
        self.virtual_property(t, "matrix", get, set);
        let get = self.native(
            |vm, this, _| {
                let c = vm.get(this, "clip")?;
                let tint = vm.this_any(&c).and_then(|id| vm.stage.get(id)).map_or(Tint::NONE, |o| o.tint);
                let args: Vec<Value> =
                    tint.mul.iter().map(|v| Value::from(*v)).chain(tint.add.iter().map(|v| (v * 255.0).into())).collect();
                let class = vm.global_class(&["flash", "geom", "ColorTransform"])?;
                vm.construct(&class, &args)
            },
            None,
        );
        let set = self.native(
            |vm, this, args| {
                let c = vm.get(this, "clip")?;
                let from = args.first().cloned().unwrap_or_default();
                let mut n = [0.0f32; 8];
                for (n, (name, _)) in n.iter_mut().zip(GEOMETRY[3].1) {
                    let v = vm.get(&from, name)?;
                    *n = vm.number(&v)? as f32;
                }
                if let Some(o) = vm.this_any(&c).and_then(|id| vm.stage.get_mut(id)).filter(|_| n.iter().all(|n| n.is_finite()))
                {
                    let [r, g, b, a, r2, g2, b2, a2] = n;
                    o.tint = Tint { mul: [r, g, b, a], add: [r2, g2, b2, a2].map(|v| v / 255.0) };
                    o.moved = true;
                }
                NOTHING
            },
            None,
        );
        self.virtual_property(t, "colorTransform", get, set);
    }

    fn virtual_property(&mut self, o: Obj, name: &str, get: Obj, set: Obj) {
        let slot = crate::heap::Slot::Virtual(get, Some(set));
        self.heap[o].props.insert(name.into(), crate::heap::Prop { slot, flags: HIDDEN });
    }

    // ---- filters ----

    /// The filters of an object, as objects of their classes.
    pub fn filters(&mut self, id: Id) -> Value {
        let list = self.stage.get(id).map(|o| o.filters.clone()).unwrap_or_default();
        let mut out = Vec::new();
        for f in list.iter() {
            let c = |c: &swf::Color| -> [Value; 2] {
                [f64::from(u32::from_be_bytes([0, c.r, c.g, c.b])).into(), (f64::from(c.a) / 255.0).into()]
            };
            let n = |v: swf::Fixed16| Value::from(v.to_f64());
            let s = |v: swf::Fixed8| Value::from(f64::from(v.to_f32()));
            let turn = |v: swf::Fixed16| Value::from(v.to_f64().to_degrees());
            let (name, args): (_, Vec<Value>) = match f {
                Filter::BlurFilter(f) => (0, vec![n(f.blur_x), n(f.blur_y), i32::from(f.num_passes()).into()]),
                Filter::GlowFilter(f) => {
                    let [color, alpha] = c(&f.color);
                    let passes = i32::from(f.num_passes()).into();
                    let (inner, alone) = (f.is_inner().into(), f.is_knockout().into());
                    (1, vec![color, alpha, n(f.blur_x), n(f.blur_y), s(f.strength), passes, inner, alone])
                }
                Filter::DropShadowFilter(f) => {
                    let [color, alpha] = c(&f.color);
                    let passes = i32::from(f.num_passes()).into();
                    let flags = [f.is_inner(), f.is_knockout(), f.hide_object()].map(Value::from);
                    let start = [n(f.distance), turn(f.angle), color, alpha, n(f.blur_x), n(f.blur_y), s(f.strength), passes];
                    (2, start.into_iter().chain(flags).collect())
                }
                Filter::BevelFilter(f) => {
                    let ([light, la], [dark, da]) = (c(&f.highlight_color), c(&f.shadow_color));
                    let kind = if f.is_on_top() {
                        "full"
                    } else if f.is_inner() {
                        "inner"
                    } else {
                        "outer"
                    };
                    let end = [n(f.blur_x), n(f.blur_y), s(f.strength), i32::from(f.num_passes()).into(), kind.into()];
                    let start = [n(f.distance), turn(f.angle), light, la, dark, da];
                    (3, start.into_iter().chain(end).chain([f.is_knockout().into()]).collect())
                }
                Filter::ColorMatrixFilter(f) => {
                    let list = f.matrix.iter().map(|v| Value::from(*v)).collect();
                    (4, vec![self.array(list).into()])
                }
                _ => continue,
            };
            let made = self.global_class(&["flash", "filters", FILTERS[name].0]).and_then(|c| self.construct(&c, &args));
            out.extend(made);
        }
        self.array(out).into()
    }

    pub fn set_filters(&mut self, id: Id, v: &Value) -> Res<()> {
        let mut out = Vec::new();
        for f in v.object().map(|o| self.listed(o)).unwrap_or_default() {
            let mut kind = None;
            for (i, (name, _)) in FILTERS.iter().enumerate() {
                let class = self.global_class(&["flash", "filters", name])?;
                if self.is_instance(&f, &class)? {
                    kind = Some(i);
                }
            }
            let Some(kind) = kind else { continue };
            let mut number = |name: &str| -> Res<f64> {
                let v = self.get(&f, name)?;
                let n = self.number(&v)?;
                Ok(if n.is_finite() { n } else { 0.0 })
            };
            let n = |v: f64| swf::Fixed16::from_f64(v.clamp(-32000.0, 32000.0));
            let blur = |v: f64| n(v.clamp(0.0, 255.0));
            let color = |c: f64, a: f64| {
                let [r, g, b, _] = crate::clip::color(c, 100.0);
                swf::Color { r, g, b, a: (a.clamp(0.0, 1.0) * 255.0).round() as u8 }
            };
            let strength = |v: f64| swf::Fixed8::from_f32(v.clamp(0.0, 127.0) as f32);
            if kind == 4 {
                let list = self.get(&f, "matrix")?.object().map(|o| self.listed(o)).unwrap_or_default();
                let mut matrix = swf::ColorMatrixFilter::default().matrix;
                for (m, v) in matrix.iter_mut().zip(&list) {
                    *m = self.number(v)? as f32;
                }
                out.push(Filter::ColorMatrixFilter(Box::new(swf::ColorMatrixFilter { matrix })));
                continue;
            }
            let (blur_x, blur_y) = (blur(number("blurX")?), blur(number("blurY")?));
            let passes = number("quality")?.clamp(1.0, 15.0) as u8;
            if kind == 0 {
                let flags = swf::BlurFilterFlags::from_passes(passes);
                out.push(Filter::BlurFilter(Box::new(swf::BlurFilter { blur_x, blur_y, flags })));
                continue;
            }
            let strength = strength(number("strength")?);
            let alone = number("knockout")? != 0.0;
            if kind == 1 {
                use swf::GlowFilterFlags as F;
                let color = color(number("color")?, number("alpha")?);
                let mut flags = F::from_passes(passes) | F::COMPOSITE_SOURCE;
                flags.set(F::INNER_GLOW, number("inner")? != 0.0);
                flags.set(F::KNOCKOUT, alone);
                out.push(Filter::GlowFilter(Box::new(swf::GlowFilter { color, blur_x, blur_y, strength, flags })));
                continue;
            }
            let (distance, angle) = (n(number("distance")?), n(number("angle")?.to_radians()));
            if kind == 2 {
                use swf::DropShadowFilterFlags as F;
                let color = color(number("color")?, number("alpha")?);
                let mut flags = F::from_passes(passes);
                flags.set(F::COMPOSITE_SOURCE, number("hideObject")? == 0.0);
                flags.set(F::INNER_SHADOW, number("inner")? != 0.0);
                flags.set(F::KNOCKOUT, alone);
                let f = swf::DropShadowFilter { color, blur_x, blur_y, angle, distance, strength, flags };
                out.push(Filter::DropShadowFilter(Box::new(f)));
                continue;
            }
            use swf::BevelFilterFlags as F;
            let shadow_color = color(number("shadowColor")?, number("shadowAlpha")?);
            let highlight_color = color(number("highlightColor")?, number("highlightAlpha")?);
            let kind = self.get(&f, "type")?;
            let kind = self.text(&kind)?;
            let mut flags = F::from_passes(passes) | F::COMPOSITE_SOURCE;
            flags.set(F::INNER_SHADOW, &*kind == "inner");
            flags.set(F::ON_TOP, &*kind == "full");
            flags.set(F::KNOCKOUT, alone);
            let f = swf::BevelFilter { shadow_color, highlight_color, blur_x, blur_y, angle, distance, strength, flags };
            out.push(Filter::BevelFilter(Box::new(f)));
        }
        if let Some(o) = self.stage.get_mut(id) {
            o.filters = out.into();
            o.moved = true;
        }
        Ok(())
    }
}

fn listeners(vm: &mut Vm, this: &Value) -> Res<Obj> {
    // each object has its own, not that of its class
    if let Some(o) = this.object()
        && let Some(crate::heap::Prop { slot: crate::heap::Slot::Value(Value::Object(list)), .. }) = vm.own(o, "_listeners")
    {
        return Ok(*list);
    }
    let list = vm.array(Vec::new());
    if let Some(o) = this.object() {
        vm.define(o, "_listeners", list, HIDDEN);
    }
    Ok(list)
}

fn set_matrix(vm: &mut Vm, on: &Value, m: Matrix) -> Res<()> {
    for ((name, _), v) in GEOMETRY[2].1.iter().zip(m.0) {
        vm.set(on, name, v.into())?;
    }
    Ok(())
}

fn new_matrix(vm: &mut Vm, m: Matrix) -> Res {
    let class = vm.global_class(&["flash", "geom", "Matrix"])?;
    vm.construct(&class, &m.0.map(Value::from))
}
