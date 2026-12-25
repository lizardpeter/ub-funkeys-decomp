//! The language's own classes: Object, Function, Array, String, Number, Boolean, Math and Date, and the global functions.
use crate::{
    Native, Timer, Vm,
    heap::{FIXED, HIDDEN, KEPT, Kind, Prop, Slot},
    run::Res,
    value::{Obj, Text, Value},
};
use std::cmp::Ordering;

const NOTHING: Res = Ok(Value::Undefined);

fn arg(args: &[Value], i: usize) -> Value {
    args.get(i).cloned().unwrap_or_default()
}

impl Vm {
    /// Makes a class: a function with a prototype.
    pub fn class(&mut self, on: Obj, name: &str, proto: Obj, call: Native, make: Native) -> Obj {
        let f = self.native(call, Some(make));
        self.define(f, "prototype", proto, HIDDEN);
        self.define(proto, "constructor", f, HIDDEN);
        self.define(on, name, f, HIDDEN);
        f
    }

    pub fn new_proto(&mut self) -> Obj {
        self.plain()
    }

    pub fn arg_number(&mut self, args: &[Value], i: usize) -> Res<f64> {
        self.number(&arg(args, i))
    }

    pub fn globals(&mut self) {
        let g = self.global;
        let p = self.protos;
        self.define(g, "NaN", f64::NAN, HIDDEN);
        self.define(g, "Infinity", f64::INFINITY, HIDDEN);

        // ---- Object ----
        let object = self.class(
            g,
            "Object",
            p.object,
            |vm, _, args| Ok(boxed(vm, &arg(args, 0))),
            |vm, _, args| Ok(if args.first().is_none_or(Value::is_nothing) { Value::Undefined } else { boxed(vm, &args[0]) }),
        );
        self.method(object, "registerClass", |vm, _, args| {
            let name = vm.text(&arg(args, 0))?;
            let base = vm.base;
            // A movie that is starting gets its own, also through a function of the movie that it was loaded into. The
            // component classes do that: they are shared, and whoever comes first brings their functions.
            let movie = vm.starting.or_else(|| Some(vm.stage.get(vm.live(base)?)?.movie.id));
            if let Some(movie) = movie {
                match arg(args, 1) {
                    v @ Value::Object(_) => _ = vm.classes.insert((movie, name), v),
                    _ => _ = vm.classes.remove(&(movie, name)),
                }
            }
            Ok(true.into())
        });
        self.method(p.object, "toString", |vm, this, _| {
            Ok(if vm.is_function(this) { "[type Function]" } else { "[object Object]" }.into())
        });
        self.method(p.object, "toLocaleString", |vm, this, _| Ok(vm.text(this)?.into()));
        self.method(p.object, "valueOf", |_, this, _| Ok(this.clone()));
        self.method(p.object, "hasOwnProperty", |vm, this, args| {
            let name = vm.text(&arg(args, 0))?;
            Ok(this.object().is_some_and(|o| vm.own(o, &name).is_some()).into())
        });
        self.method(p.object, "isPropertyEnumerable", |vm, this, args| {
            let name = vm.text(&arg(args, 0))?;
            Ok(this.object().is_some_and(|o| vm.own(o, &name).is_some_and(|p| p.flags & HIDDEN == 0)).into())
        });
        self.method(p.object, "isPrototypeOf", |vm, this, args| {
            let mut at = arg(args, 0).object().and_then(|o| vm.heap[o].proto);
            while let Some(o) = at {
                if Some(o) == this.object() {
                    return Ok(true.into());
                }
                at = vm.heap[o].proto;
            }
            Ok(false.into())
        });
        self.method(p.object, "addProperty", |vm, this, args| {
            let name = vm.text(&arg(args, 0))?;
            let (Some(o), Some(get)) = (this.object(), arg(args, 1).object()) else { return Ok(false.into()) };
            let slot = Slot::Virtual(get, arg(args, 2).object());
            vm.heap[o].props.insert(name, Prop { slot, flags: 0 });
            Ok(true.into())
        });
        self.method(p.object, "watch", |vm, this, args| {
            let name = vm.text(&arg(args, 0))?;
            let (Some(o), f) = (this.object(), arg(args, 1)) else { return Ok(false.into()) };
            if !vm.is_function(&f) {
                return Ok(false.into());
            }
            vm.heap[o].watched.retain(|(n, ..)| *n != name);
            vm.heap[o].watched.push((name, f, arg(args, 2)));
            Ok(true.into())
        });
        self.method(p.object, "unwatch", |vm, this, args| {
            let name = vm.text(&arg(args, 0))?;
            let Some(o) = this.object() else { return Ok(false.into()) };
            let before = vm.heap[o].watched.len();
            vm.heap[o].watched.retain(|(n, ..)| *n != name);
            Ok((vm.heap[o].watched.len() < before).into())
        });

        // ---- Function ----
        self.class(g, "Function", p.function, |_, _, args| Ok(arg(args, 0)), |_, _, _| NOTHING);
        self.method(p.function, "call", |vm, this, args| {
            let on = if arg(args, 0).is_nothing() { vm.global.into() } else { args[0].clone() };
            vm.call(this, &on, args.get(1..).unwrap_or_default())
        });
        self.method(p.function, "apply", |vm, this, args| {
            let on = if arg(args, 0).is_nothing() { vm.global.into() } else { args[0].clone() };
            let list = match arg(args, 1).object() {
                Some(o) if matches!(vm.heap[o].kind, Kind::Array(_)) => vm.listed(o),
                Some(o) => items(vm, &o.into())?,
                None => Vec::new(),
            };
            vm.call(this, &on, &list)
        });

        // ---- Boolean and Number ----
        self.class(
            g,
            "Boolean",
            p.boolean,
            |vm, _, args| Ok(vm.truth(&arg(args, 0)).into()),
            |vm, this, args| {
                let v = vm.truth(&arg(args, 0)).into();
                keep(vm, this, Kind::Boxed(v))
            },
        );
        let number = self.class(
            g,
            "Number",
            p.number,
            |vm, _, args| Ok(if args.is_empty() { 0.into() } else { vm.number(&args[0])?.into() }),
            |vm, this, args| {
                let v = if args.is_empty() { 0.0 } else { vm.number(&args[0])? };
                keep(vm, this, Kind::Boxed(v.into()))
            },
        );
        for proto in [p.boolean, p.number, p.string] {
            self.method(proto, "valueOf", |vm, this, _| Ok(unboxed(vm, this)));
        }
        self.method(p.boolean, "toString", |vm, this, _| {
            let v = unboxed(vm, this);
            Ok(vm.text(&v)?.into())
        });
        self.method(p.number, "toString", |vm, this, args| {
            let v = unboxed(vm, this);
            let n = vm.number(&v)?;
            let base = if args.is_empty() { 10.0 } else { vm.number(&args[0])? };
            Ok(if (2.0..=36.0).contains(&base) && base != 10.0 {
                in_base(n, base as u32).into()
            } else {
                crate::value::number_text(n).into()
            })
        });
        let limits = [
            ("MAX_VALUE", f64::MAX),
            ("MIN_VALUE", 5e-324),
            ("NaN", f64::NAN),
            ("POSITIVE_INFINITY", f64::INFINITY),
            ("NEGATIVE_INFINITY", f64::NEG_INFINITY),
        ];
        for (name, v) in limits {
            self.define(number, name, v, HIDDEN | FIXED | KEPT);
        }
        self.strings();
        self.arrays();
        self.math();
        self.dates();
        self.functions();
    }

    fn strings(&mut self) {
        let (g, p) = (self.global, self.protos.string);
        let string = self.class(
            g,
            "String",
            p,
            |vm, _, args| Ok(if args.is_empty() { "".into() } else { vm.text(&args[0])?.into() }),
            |vm, this, args| {
                let t: Value = if args.is_empty() { "".into() } else { vm.text(&args[0])?.into() };
                keep(vm, this, Kind::Boxed(t))
            },
        );
        self.method(string, "fromCharCode", |vm, _, args| {
            let mut out = Vec::new();
            for a in args {
                out.push(vm.int(a)? as u16);
            }
            Ok(String::from_utf16_lossy(&out).into())
        });
        self.method(p, "toString", |vm, this, _| {
            let v = unboxed(vm, this);
            Ok(vm.text(&v)?.into())
        });
        self.method(p, "charAt", |vm, this, args| {
            let (t, i) = (vm.text(this)?, vm.arg_number(args, 0)?);
            Ok(cut(&t, i.max(-1.0) as isize, i as isize + 1).into())
        });
        self.method(p, "charCodeAt", |vm, this, args| {
            let (t, i) = (vm.text(this)?, vm.arg_number(args, 0)?);
            let code = if i.is_nan() || i < 0.0 { None } else { t.encode_utf16().nth(i as usize) };
            Ok(code.map_or(f64::NAN, f64::from).into())
        });
        self.method(p, "concat", |vm, this, args| {
            let mut t = vm.text(this)?.to_string();
            for a in args {
                t.push_str(&vm.text(a)?);
            }
            Ok(t.into())
        });
        self.method(p, "toUpperCase", |vm, this, _| Ok(vm.text(this)?.to_uppercase().into()));
        self.method(p, "toLowerCase", |vm, this, _| Ok(vm.text(this)?.to_lowercase().into()));
        self.method(p, "indexOf", |vm, this, args| {
            let (t, what) = (units(&vm.text(this)?), units(&vm.text(&arg(args, 0))?));
            let from = if args.len() > 1 { vm.arg_number(args, 1)?.max(0.0) as usize } else { 0 };
            let last = t.len().checked_sub(what.len());
            let found = last.and_then(|last| (from..=last).find(|i| t[*i..].starts_with(&what)));
            Ok(found.map_or(-1.0, |i| i as f64).into())
        });
        self.method(p, "lastIndexOf", |vm, this, args| {
            let (t, what) = (units(&vm.text(this)?), units(&vm.text(&arg(args, 0))?));
            let from = if args.len() > 1 { vm.arg_number(args, 1)? } else { f64::INFINITY };
            let Some(last) = t.len().checked_sub(what.len()).filter(|_| from >= 0.0) else { return Ok((-1).into()) };
            let last = last.min(if from.is_finite() { from as usize } else { usize::MAX });
            Ok((0..=last).rev().find(|i| t[*i..].starts_with(&what)).map_or(-1.0, |i| i as f64).into())
        });
        self.method(p, "slice", |vm, this, args| {
            let t = vm.text(this)?;
            let (from, to) = range(vm, args, t.encode_utf16().count())?;
            Ok(cut(&t, from as isize, to as isize).into())
        });
        self.method(p, "substring", |vm, this, args| {
            let t = vm.text(this)?;
            let len = t.encode_utf16().count() as f64;
            let mut read = |i: usize, other: f64| -> Res<f64> {
                Ok(if args.get(i).is_none_or(|v| matches!(v, Value::Undefined)) {
                    other
                } else {
                    let n = vm.number(&args[i])?;
                    if n.is_nan() { 0.0 } else { n.clamp(0.0, len) }
                })
            };
            let (a, b) = (read(0, 0.0)?, read(1, len)?);
            Ok(cut(&t, a.min(b) as isize, a.max(b) as isize).into())
        });
        self.method(p, "substr", |vm, this, args| {
            let t = vm.text(this)?;
            let len = t.encode_utf16().count() as f64;
            let start = vm.arg_number(args, 0)?.trunc();
            let start = if start.is_nan() { 0.0 } else { start };
            let start = if start < 0.0 { (len + start).max(0.0) } else { start.min(len) };
            let count = if args.get(1).is_none_or(|v| matches!(v, Value::Undefined)) { len } else { vm.number(&args[1])? };
            // a negative length counts from the end
            let end = if count < 0.0 { len + count } else { start + count };
            Ok(cut(&t, start as isize, end.min(len) as isize).into())
        });
        self.method(p, "split", |vm, this, args| {
            let t = vm.text(this)?;
            let most = if args.len() > 1 { vm.arg_number(args, 1)?.max(0.0) as usize } else { usize::MAX };
            let parts: Vec<Value> = match args.first() {
                None | Some(Value::Undefined) => vec![t.into()],
                Some(v) => {
                    let by = vm.text(v)?;
                    if by.is_empty() {
                        t.chars().take(most).map(|c| c.to_string().into()).collect()
                    } else {
                        t.split(&*by).take(most).map(Value::from).collect()
                    }
                }
            };
            Ok(vm.array(parts).into())
        });
    }

    fn arrays(&mut self) {
        let (g, p) = (self.global, self.protos.array);
        let array = self.class(
            g,
            "Array",
            p,
            |vm, _, args| {
                let list = array_items(vm, args)?;
                Ok(vm.array(list).into())
            },
            |vm, this, args| {
                let list = array_items(vm, args)?;
                keep(vm, this, Kind::Array(list))
            },
        );
        let flags = [("CASEINSENSITIVE", 1), ("DESCENDING", 2), ("UNIQUESORT", 4), ("RETURNINDEXEDARRAY", 8), ("NUMERIC", 16)];
        for (name, v) in flags {
            self.define(array, name, v, HIDDEN);
        }
        self.method(p, "push", |vm, this, args| {
            with(vm, this, |list| {
                list.extend(args.iter().cloned());
                list.len().into()
            })
        });
        self.method(p, "pop", |vm, this, _| with(vm, this, |list| list.pop().unwrap_or_default()));
        self.method(p, "shift", |vm, this, _| {
            with(vm, this, |list| if list.is_empty() { Value::Undefined } else { list.remove(0) })
        });
        self.method(p, "unshift", |vm, this, args| {
            with(vm, this, |list| {
                list.splice(0..0, args.iter().cloned());
                list.len().into()
            })
        });
        self.method(p, "reverse", |vm, this, _| {
            with(vm, this, |list| {
                list.reverse();
                Value::Undefined
            })?;
            Ok(this.clone())
        });
        self.method(p, "concat", |vm, this, args| {
            let mut out = this.object().map(|o| vm.listed(o)).unwrap_or_default();
            for a in args {
                match a.object() {
                    Some(o) if matches!(vm.heap[o].kind, Kind::Array(_)) => out.extend(vm.listed(o)),
                    _ => out.push(a.clone()),
                }
            }
            Ok(vm.array(out).into())
        });
        self.method(p, "slice", |vm, this, args| {
            let list = this.object().map(|o| vm.listed(o)).unwrap_or_default();
            let (from, to) = range(vm, args, list.len())?;
            let part = list.get(from..to.max(from)).unwrap_or_default().to_vec();
            Ok(vm.array(part).into())
        });
        self.method(p, "splice", |vm, this, args| {
            if args.is_empty() {
                return NOTHING;
            }
            let len = this.object().map_or(0, |o| vm.listed(o).len());
            let from = vm.int(&args[0])?;
            let from = if from < 0 { (len as i64 + i64::from(from)).max(0) as usize } else { (from as usize).min(len) };
            let count = if args.len() > 1 { vm.int(&args[1])?.max(0) as usize } else { len };
            let new = args.get(2..).unwrap_or_default().to_vec();
            let Some(o) = this.object() else { return NOTHING };
            let Kind::Array(list) = &mut vm.heap[o].kind else { return NOTHING };
            let out = list.splice(from..(from.saturating_add(count)).min(len), new).collect();
            Ok(vm.array(out).into())
        });
        self.method(p, "join", |vm, this, args| {
            let by = if arg(args, 0).is_nothing() { ",".into() } else { vm.text(&args[0])? };
            join(vm, this, &by)
        });
        self.method(p, "toString", |vm, this, _| join(vm, this, ","));
        self.method(p, "sort", |vm, this, args| {
            let compare = args.first().filter(|v| vm.is_function(v)).cloned();
            let flags = if compare.is_some() { vm.arg_int(args, 1)? } else { vm.arg_int(args, 0)? };
            let list = this.object().map(|o| vm.listed(o)).unwrap_or_default();
            sorted(vm, this, list.clone(), flags, &mut |vm, a, b| {
                Ok(match &compare {
                    Some(f) => {
                        let v = vm.call(f, &Value::Undefined, &[list[a].clone(), list[b].clone()])?;
                        let n = vm.number(&v)?;
                        let o = n.partial_cmp(&0.0).unwrap_or(Ordering::Equal);
                        if flags & 2 != 0 { o.reverse() } else { o }
                    }
                    None => by_flags(vm, &list[a], &list[b], flags)?,
                })
            })
        });
        self.method(p, "sortOn", |vm, this, args| {
            let read = |vm: &mut Vm, v: Value| match v.object() {
                Some(o) if matches!(vm.heap[o].kind, Kind::Array(_)) => (vm.listed(o), true),
                _ => (vec![v], false),
            };
            let (names, _) = read(vm, arg(args, 0));
            let (flags, own) = read(vm, arg(args, 1));
            let mut keys: Vec<(Text, i32)> = Vec::new();
            for (i, name) in names.iter().enumerate() {
                let f = if own { arg(&flags, i) } else { arg(&flags, 0) };
                keys.push((vm.text(name)?, vm.int(&f)?));
            }
            let list = this.object().map(|o| vm.listed(o)).unwrap_or_default();
            let whole = keys.first().map_or(0, |k| k.1);
            sorted(vm, this, list.clone(), whole, &mut |vm, a, b| {
                for (name, flags) in &keys {
                    let (x, y) = (vm.get(&list[a], name)?, vm.get(&list[b], name)?);
                    let o = by_flags(vm, &x, &y, *flags)?;
                    if o.is_ne() {
                        return Ok(o);
                    }
                }
                Ok(Ordering::Equal)
            })
        });
    }

    fn math(&mut self) {
        let m = self.plain();
        self.define(self.global, "Math", m, HIDDEN);
        use std::f64::consts as c;
        let numbers = [
            ("E", c::E),
            ("LN10", c::LN_10),
            ("LN2", c::LN_2),
            ("LOG10E", c::LOG10_E),
            ("LOG2E", c::LOG2_E),
            ("PI", c::PI),
            ("SQRT1_2", c::FRAC_1_SQRT_2),
            ("SQRT2", c::SQRT_2),
        ];
        for (name, v) in numbers {
            self.define(m, name, v, HIDDEN | FIXED | KEPT);
        }
        macro_rules! one {
            ($($name:literal => $f:expr),* $(,)?) => {
                $(self.method(m, $name, |vm, _, args| {
                    let f: fn(f64) -> f64 = $f;
                    Ok(f(vm.arg_number(args, 0)?).into())
                });)*
            };
        }
        one!(
            "abs" => f64::abs, "acos" => f64::acos, "asin" => f64::asin, "atan" => f64::atan, "ceil" => f64::ceil,
            "cos" => f64::cos, "exp" => f64::exp, "floor" => f64::floor, "log" => f64::ln, "sin" => f64::sin,
            "sqrt" => f64::sqrt, "tan" => f64::tan, "round" => |v| (v + 0.5).floor(),
        );
        self.method(m, "atan2", |vm, _, args| Ok(vm.arg_number(args, 0)?.atan2(vm.arg_number(args, 1)?).into()));
        self.method(m, "pow", |vm, _, args| Ok(vm.arg_number(args, 0)?.powf(vm.arg_number(args, 1)?).into()));
        self.method(m, "random", |vm, _, _| Ok(vm.random().into()));
        self.method(m, "max", |vm, _, args| extreme(vm, args, f64::NEG_INFINITY, |a, b| a > b));
        self.method(m, "min", |vm, _, args| extreme(vm, args, f64::INFINITY, |a, b| a < b));
    }

    fn dates(&mut self) {
        let (g, p) = (self.global, self.protos.date);
        let date = self.class(
            g,
            "Date",
            p,
            |vm, _, _| {
                let t = Kind::Date(vm.now());
                let o = vm.instance(vm.protos.date, t);
                Ok(date_text(vm, &o.into())?.into())
            },
            |vm, this, args| {
                let t = match args.len() {
                    0 => vm.now(),
                    1 => vm.number(&args[0])?,
                    _ => from_parts(vm, args)? - vm.zone,
                };
                keep(vm, this, Kind::Date(t))
            },
        );
        self.method(date, "UTC", |vm, _, args| Ok(from_parts(vm, args)?.into()));
        macro_rules! part {
            ($($get:literal, $utc:literal, $set:literal, $set_utc:literal, $i:literal);* $(;)?) => {
                $(
                    self.method(p, $get, |vm, this, _| Ok(parts(time_of(vm, this) + vm.zone)[$i].into()));
                    self.method(p, $utc, |vm, this, _| Ok(parts(time_of(vm, this))[$i].into()));
                    self.method(p, $set, |vm, this, args| set_part(vm, this, args, $i, vm.zone));
                    self.method(p, $set_utc, |vm, this, args| set_part(vm, this, args, $i, 0.0));
                )*
            };
        }
        part!(
            "getFullYear", "getUTCFullYear", "setFullYear", "setUTCFullYear", 0;
            "getMonth", "getUTCMonth", "setMonth", "setUTCMonth", 1;
            "getDate", "getUTCDate", "setDate", "setUTCDate", 2;
            "getHours", "getUTCHours", "setHours", "setUTCHours", 3;
            "getMinutes", "getUTCMinutes", "setMinutes", "setUTCMinutes", 4;
            "getSeconds", "getUTCSeconds", "setSeconds", "setUTCSeconds", 5;
            "getMilliseconds", "getUTCMilliseconds", "setMilliseconds", "setUTCMilliseconds", 6;
        );
        self.method(p, "getDay", |vm, this, _| Ok(weekday(time_of(vm, this) + vm.zone).into()));
        self.method(p, "getUTCDay", |vm, this, _| Ok(weekday(time_of(vm, this)).into()));
        self.method(p, "getYear", |vm, this, _| Ok((parts(time_of(vm, this) + vm.zone)[0] - 1900.0).into()));
        for name in ["getTime", "valueOf"] {
            self.method(p, name, |vm, this, _| Ok(time_of(vm, this).into()));
        }
        self.method(p, "setTime", |vm, this, args| {
            let t = vm.arg_number(args, 0)?;
            keep(vm, this, Kind::Date(t))?;
            Ok(t.into())
        });
        self.method(p, "getTimezoneOffset", |vm, _, _| Ok((-vm.zone / 60_000.0).into()));
        self.method(p, "toString", |vm, this, _| Ok(date_text(vm, this)?.into()));
    }

    /// Milliseconds since 1970, UTC.
    pub fn now(&self) -> f64 {
        (self.epoch + self.time).floor()
    }

    fn functions(&mut self) {
        let g = self.global;
        self.method(g, "trace", |vm, _, args| {
            let t = vm.text(&arg(args, 0))?;
            vm.trace(&t);
            NOTHING
        });
        self.method(g, "getTimer", |vm, _, _| Ok(vm.time.floor().into()));
        self.method(g, "isNaN", |vm, _, args| Ok(vm.arg_number(args, 0)?.is_nan().into()));
        self.method(g, "isFinite", |vm, _, args| Ok(vm.arg_number(args, 0)?.is_finite().into()));
        self.method(g, "parseFloat", |vm, _, args| Ok(leading_number(&vm.text(&arg(args, 0))?).into()));
        self.method(g, "parseInt", |vm, _, args| {
            let t = vm.text(&arg(args, 0))?;
            let base = if args.len() > 1 { vm.int(&args[1])? } else { 0 };
            Ok(leading_int(&t, base).into())
        });
        self.method(g, "escape", |vm, _, args| {
            let t = vm.text(&arg(args, 0))?;
            let mut out = String::new();
            for b in t.bytes() {
                if b.is_ascii_alphanumeric() { out.push(b.into()) } else { out.push_str(&format!("%{b:02X}")) }
            }
            Ok(out.into())
        });
        self.method(g, "unescape", |vm, _, args| Ok(unescape(&vm.text(&arg(args, 0))?).into()));
        self.method(g, "ASSetPropFlags", |vm, _, args| {
            let Some(o) = arg(args, 0).object() else { return NOTHING };
            let names: Option<Vec<Text>> = match arg(args, 1) {
                Value::Undefined | Value::Null => None,
                Value::Object(list) => {
                    let mut out = Vec::new();
                    for v in vm.listed(list) {
                        out.push(vm.text(&v)?);
                    }
                    Some(out)
                }
                v => Some(vm.text(&v)?.split(',').map(|n| n.trim().into()).collect()),
            };
            let (set, clear) = (vm.arg_int(args, 2)? as u8, vm.arg_int(args, 3)? as u8);
            for (name, p) in &mut vm.heap[o].props {
                if names.as_ref().is_none_or(|n| n.contains(name)) {
                    p.flags = (p.flags & !clear) | set;
                }
            }
            NOTHING
        });
        for (name, once) in [("setInterval", false), ("setTimeout", true)] {
            // two functions, as they can't take anything along
            let f: Native = if once { |vm, _, args| timer(vm, args, true) } else { |vm, _, args| timer(vm, args, false) };
            self.method(g, name, f);
        }
        for name in ["clearInterval", "clearTimeout"] {
            self.method(g, name, |vm, _, args| {
                let id = vm.arg_number(args, 0)?;
                vm.timers.retain(|t| f64::from(t.id) != id);
                NOTHING
            });
        }
        self.method(g, "updateAfterEvent", |_, _, _| NOTHING);
    }
}

fn timer(vm: &mut Vm, args: &[Value], once: bool) -> Res {
    let first = arg(args, 0);
    let (function, this, method, rest) = if vm.is_function(&first) {
        (first, Value::Undefined, None, 1)
    } else if first.object().is_some() {
        let name = vm.text(&arg(args, 1))?;
        (Value::Undefined, first, Some(name), 2)
    } else {
        return NOTHING;
    };
    let wait = vm.arg_number(args, rest)?;
    let wait = if wait.is_nan() { 0.0 } else { wait.max(0.0) };
    let id = vm.number_of();
    let args = args.get(rest + 1..).unwrap_or_default().to_vec();
    let (every, due) = ((!once).then_some(wait), vm.time + wait.max(1.0));
    vm.timers.push(Timer { id, function, this, method, args, every, due });
    Ok(f64::from(id).into())
}

/// Gives the object that a constructor works on its nature.
pub fn keep(vm: &mut Vm, this: &Value, kind: Kind) -> Res {
    if let Value::Object(o) = this
        && !vm.is_clip(*o)
    {
        vm.heap[*o].kind = kind;
    }
    NOTHING
}

fn boxed(vm: &mut Vm, v: &Value) -> Value {
    let proto = match v {
        Value::Undefined | Value::Null => return vm.plain().into(),
        Value::Object(_) => return v.clone(),
        Value::Bool(_) => vm.protos.boolean,
        Value::Number(_) => vm.protos.number,
        Value::Text(_) => vm.protos.string,
    };
    vm.instance(proto, Kind::Boxed(v.clone())).into()
}

fn unboxed(vm: &Vm, v: &Value) -> Value {
    if let Value::Object(o) = v
        && let Kind::Boxed(v) = &vm.heap[*o].kind
    {
        return v.clone();
    }
    v.clone()
}

/// The items of something like an array.
fn items(vm: &mut Vm, v: &Value) -> Res<Vec<Value>> {
    let n = vm.get(v, "length")?;
    let n = vm.number(&n)?;
    (0..n.clamp(0.0, 1e6) as usize).map(|i| vm.get(v, &i.to_string())).collect()
}

fn array_items(vm: &mut Vm, args: &[Value]) -> Res<Vec<Value>> {
    Ok(match args {
        [Value::Number(n)] => vec![Value::Undefined; n.clamp(0.0, 1e7) as usize],
        list => {
            let _ = vm;
            list.to_vec()
        }
    })
}

fn with(vm: &mut Vm, this: &Value, f: impl FnOnce(&mut Vec<Value>) -> Value) -> Res {
    if let Value::Object(o) = this
        && let Kind::Array(list) = &mut vm.heap[*o].kind
    {
        return Ok(f(list));
    }
    NOTHING
}

fn join(vm: &mut Vm, this: &Value, by: &str) -> Res {
    let list = this.object().map(|o| vm.listed(o)).unwrap_or_default();
    let mut out = String::new();
    for (i, v) in list.iter().enumerate() {
        if i > 0 {
            out.push_str(by);
        }
        out.push_str(&vm.text(v)?);
    }
    Ok(out.into())
}

fn by_flags(vm: &mut Vm, a: &Value, b: &Value, flags: i32) -> Res<Ordering> {
    let o = if flags & 16 != 0 {
        let (a, b) = (vm.number(a)?, vm.number(b)?);
        a.partial_cmp(&b).unwrap_or(Ordering::Equal)
    } else {
        let (a, b) = (vm.text(a)?, vm.text(b)?);
        if flags & 1 != 0 { a.to_lowercase().cmp(&b.to_lowercase()) } else { a.encode_utf16().cmp(b.encode_utf16()) }
    };
    Ok(if flags & 2 != 0 { o.reverse() } else { o })
}

type Compare<'a> = &'a mut dyn FnMut(&mut Vm, usize, usize) -> Res<Ordering>;

/// Sorts by numbers of items. A merge sort of our own: scripts may compare as they like, without rules.
fn sorted(vm: &mut Vm, this: &Value, list: Vec<Value>, flags: i32, compare: Compare) -> Res {
    let mut order: Vec<usize> = (0..list.len()).collect();
    let mut width = 1;
    while width < order.len() {
        let mut next = Vec::with_capacity(order.len());
        for pair in order.chunks(width * 2) {
            let (a, b) = pair.split_at(width.min(pair.len()));
            let (mut i, mut j) = (0, 0);
            while i < a.len() && j < b.len() {
                if compare(vm, a[i], b[j])?.is_le() {
                    next.push(a[i]);
                    i += 1;
                } else {
                    next.push(b[j]);
                    j += 1;
                }
            }
            next.extend(&a[i..]);
            next.extend(&b[j..]);
        }
        order = next;
        width *= 2;
    }
    if flags & 4 != 0 {
        for w in order.windows(2) {
            if compare(vm, w[0], w[1])?.is_eq() {
                return Ok(0.into());
            }
        }
    }
    if flags & 8 != 0 {
        let numbers = order.into_iter().map(Value::from).collect();
        return Ok(vm.array(numbers).into());
    }
    with(vm, this, |l| {
        *l = order.into_iter().map(|i| list[i].clone()).collect();
        Value::Undefined
    })?;
    Ok(this.clone())
}

/// The part that `slice` means, from its two arguments.
fn range(vm: &mut Vm, args: &[Value], len: usize) -> Res<(usize, usize)> {
    let mut read = |i: usize, other: f64| -> Res<usize> {
        let n = if args.get(i).is_none_or(|v| matches!(v, Value::Undefined)) { other } else { vm.number(&args[i])? };
        let n = if n.is_nan() { 0.0 } else { n.trunc() };
        Ok((if n < 0.0 { (len as f64 + n).max(0.0) } else { n.min(len as f64) }) as usize)
    };
    Ok((read(0, 0.0)?, read(1, len as f64)?))
}

fn units(t: &str) -> Vec<u16> {
    t.encode_utf16().collect()
}

/// Letters `from` to `to`, counted in UTF-16.
fn cut(t: &str, from: isize, to: isize) -> String {
    let (from, to) = (from.max(0) as usize, to.max(0) as usize);
    if t.is_ascii() {
        return t.get(from.min(t.len())..to.min(t.len())).unwrap_or_default().to_string();
    }
    let u = units(t);
    String::from_utf16_lossy(u.get(from.min(u.len())..to.min(u.len())).unwrap_or_default())
}

fn extreme(vm: &mut Vm, args: &[Value], start: f64, better: fn(f64, f64) -> bool) -> Res {
    let mut out = start;
    for a in args {
        let n = vm.number(a)?;
        if n.is_nan() {
            return Ok(n.into());
        }
        if better(n, out) {
            out = n;
        }
    }
    Ok(out.into())
}

fn in_base(n: f64, base: u32) -> String {
    if !n.is_finite() {
        return crate::value::number_text(n);
    }
    let (mut whole, mut out) = (n.abs().trunc() as u64, Vec::new());
    loop {
        out.push(char::from_digit((whole % u64::from(base)) as u32, base).unwrap_or('0'));
        whole /= u64::from(base);
        if whole == 0 {
            break;
        }
    }
    if n < 0.0 {
        out.push('-');
    }
    out.iter().rev().collect()
}

fn leading_number(t: &str) -> f64 {
    let t = t.trim_start();
    let bytes = t.as_bytes();
    let mut end = usize::from(bytes.first().is_some_and(|b| matches!(b, b'+' | b'-')));
    let digits = |mut i: usize| {
        while bytes.get(i).is_some_and(u8::is_ascii_digit) {
            i += 1;
        }
        i
    };
    let start = end;
    end = digits(end);
    let mut any = end > start;
    if bytes.get(end) == Some(&b'.') {
        let after = digits(end + 1);
        any |= after > end + 1;
        end = after;
    }
    if !any {
        return f64::NAN;
    }
    if matches!(bytes.get(end), Some(b'e' | b'E')) {
        let sign = end + 1 + usize::from(matches!(bytes.get(end + 1), Some(b'+' | b'-')));
        let after = digits(sign);
        if after > sign {
            end = after;
        }
    }
    t[..end].parse().unwrap_or(f64::NAN)
}

fn leading_int(t: &str, base: i32) -> f64 {
    let t = t.trim_start();
    let (minus, t) = match t.strip_prefix('-') {
        Some(t) => (true, t),
        None => (false, t.strip_prefix('+').unwrap_or(t)),
    };
    let hex = t.strip_prefix("0x").or_else(|| t.strip_prefix("0X"));
    let octal = t.len() > 1 && t.starts_with('0') && t.bytes().all(|b| (b'0'..b'8').contains(&b));
    let (base, t) = match (base, hex) {
        (0 | 16, Some(h)) => (16, h),
        (0, None) if octal => (8, t),
        (0, None) => (10, t),
        (b, _) => (b, t),
    };
    if !(2..=36).contains(&base) {
        return f64::NAN;
    }
    let mut out = None;
    for d in t.chars().map_while(|c| c.to_digit(base as u32)) {
        out = Some(out.unwrap_or(0.0) * f64::from(base) + f64::from(d));
    }
    out.map_or(f64::NAN, |v| if minus { -v } else { v })
}

pub fn unescape(t: &str) -> String {
    let b = t.as_bytes();
    let mut out = Vec::with_capacity(b.len());
    let mut i = 0;
    while i < b.len() {
        let hex = |r: std::ops::Range<usize>| {
            b.get(r).and_then(|h| std::str::from_utf8(h).ok()).and_then(|h| u32::from_str_radix(h, 16).ok())
        };
        if b[i] == b'%' {
            if matches!(b.get(i + 1), Some(b'u' | b'U'))
                && let Some(c) = hex(i + 2..i + 6)
            {
                let c = char::from_u32(c).unwrap_or('\u{fffd}');
                out.extend(c.encode_utf8(&mut [0; 4]).as_bytes());
                i += 6;
                continue;
            }
            if let Some(c) = hex(i + 1..i + 3) {
                out.push(c as u8);
                i += 3;
                continue;
            }
        }
        out.push(if b[i] == b'+' { b' ' } else { b[i] });
        i += 1;
    }
    match String::from_utf8(out) {
        Ok(t) => t,
        Err(e) => e.into_bytes().iter().map(|b| char::from(*b)).collect(),
    }
}

// ---- dates ----

const DAY: f64 = 86_400_000.0;

fn time_of(vm: &Vm, v: &Value) -> f64 {
    if let Value::Object(o) = v
        && let Kind::Date(t) = vm.heap[*o].kind
    {
        return t;
    }
    f64::NAN
}

/// Days since 1970 of a date; months may be out of range.
fn days(year: f64, month: f64, day: f64) -> f64 {
    let year = year + (month / 12.0).floor();
    let month = month.rem_euclid(12.0);
    let y = if month < 2.0 { year - 1.0 } else { year };
    let era = (y / 400.0).floor();
    let of_era = y - era * 400.0;
    let of_year = ((153.0 * ((month + 10.0) % 12.0) + 2.0) / 5.0).floor() + day - 1.0;
    era * 146_097.0 + of_era * 365.0 + (of_era / 4.0).floor() - (of_era / 100.0).floor() + of_year - 719_468.0
}

/// Year, month from 0, day, hour, minute, second, millisecond.
fn parts(t: f64) -> [f64; 7] {
    if !t.is_finite() {
        return [f64::NAN; 7];
    }
    let day = (t / DAY).floor();
    let rest = t - day * DAY;
    let z = day + 719_468.0;
    let era = (z / 146_097.0).floor();
    let of_era = z - era * 146_097.0;
    let years = of_era - (of_era / 1460.0).floor() + (of_era / 36_524.0).floor() - (of_era / 146_096.0).floor();
    let year = (years / 365.0).floor();
    let of_year = of_era - (365.0 * year + (year / 4.0).floor() - (year / 100.0).floor());
    let m = ((5.0 * of_year + 2.0) / 153.0).floor();
    let month = (m + 2.0) % 12.0;
    let year = year + era * 400.0 + if month < 2.0 { 1.0 } else { 0.0 };
    [
        year,
        month,
        of_year - ((153.0 * m + 2.0) / 5.0).floor() + 1.0,
        (rest / 3_600_000.0).floor(),
        (rest / 60_000.0).floor() % 60.0,
        (rest / 1000.0).floor() % 60.0,
        rest % 1000.0,
    ]
}

fn whole([y, mo, d, h, mi, s, ms]: [f64; 7]) -> f64 {
    days(y, mo, d) * DAY + h * 3_600_000.0 + mi * 60_000.0 + s * 1000.0 + ms
}

fn weekday(t: f64) -> f64 {
    ((t / DAY).floor() + 4.0).rem_euclid(7.0)
}

fn from_parts(vm: &mut Vm, args: &[Value]) -> Res<f64> {
    let mut p = [1970.0, 0.0, 1.0, 0.0, 0.0, 0.0, 0.0];
    for (i, a) in args.iter().take(7).enumerate() {
        p[i] = vm.number(a)?;
    }
    if (0.0..100.0).contains(&p[0]) {
        p[0] += 1900.0;
    }
    Ok(whole(p))
}

fn set_part(vm: &mut Vm, this: &Value, args: &[Value], first: usize, zone: f64) -> Res {
    let mut p = parts(time_of(vm, this) + zone);
    for (i, a) in args.iter().enumerate().take(7 - first) {
        p[first + i] = vm.number(a)?;
    }
    let t = whole(p) - zone;
    keep(vm, this, Kind::Date(t))?;
    Ok(t.into())
}

fn date_text(vm: &mut Vm, this: &Value) -> Res<String> {
    let t = time_of(vm, this) + vm.zone;
    if !t.is_finite() {
        return Ok("Invalid Date".into());
    }
    let [y, mo, d, h, mi, s, _] = parts(t);
    let days = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"];
    let months = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];
    let zone = vm.zone / 60_000.0;
    let sign = if zone < 0.0 { '-' } else { '+' };
    let (day, month) = (days[weekday(t) as usize], months[mo as usize]);
    let zone = format!("{sign}{:02}{:02}", (zone.abs() / 60.0).floor(), zone.abs() % 60.0);
    Ok(format!("{day} {month} {d} {h:02}:{mi:02}:{s:02} GMT{zone} {y}"))
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::value::text_number;

    #[test]
    fn dates_go_back_and_forth() {
        for (t, text) in [(0.0, [1970.0, 0.0, 1.0]), (951_782_400_000.0, [2000.0, 1.0, 29.0]), (-DAY, [1969.0, 11.0, 31.0])] {
            assert_eq!(parts(t)[..3], text);
            assert_eq!(whole(parts(t)), t);
        }
        assert_eq!(weekday(0.0), 4.0);
        // month 12 is January of the next year
        assert_eq!(days(2008.0, 12.0, 1.0), days(2009.0, 0.0, 1.0));
    }

    #[test]
    fn numbers_at_the_start_of_a_text() {
        assert_eq!(leading_int("12px", 0), 12.0);
        assert_eq!(leading_int("0xFFzz", 0), 255.0);
        assert_eq!(leading_int("ff", 16), 255.0);
        assert!(leading_int("px", 0).is_nan());
        assert_eq!(leading_number("-1.5e2x"), -150.0);
        assert_eq!(leading_number("3."), 3.0);
        assert!(leading_number(".").is_nan());
        assert_eq!(in_base(255.0, 16), "ff");
        assert_eq!(unescape("a%20b%C3%A9%u00e9"), "a béé");
        assert_eq!(text_number("1e3"), 1000.0);
    }

    #[test]
    fn letters_are_counted_in_utf16() {
        assert_eq!(cut("aébc", 1, 3), "éb");
        assert_eq!(cut("abc", 2, 9), "c");
    }
}
