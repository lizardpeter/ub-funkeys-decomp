//! Runs the scripts' code.
use crate::{
    Fault, Vm,
    code::{Body, Catch, Code, Function, Op, Scope, Simple, Target},
    heap::{FIXED, HIDDEN, Kind, NativeFunction, Object, Prop, Slot},
    value::{Obj, Text, Value, text_number, to_int},
};
use funkeys_movie::swf::avm1::types::FunctionFlags as Flags;
use std::rc::Rc;

/// How a piece of code ended.
enum Flow {
    End,
    Return(Value),
    /// To a place outside of the piece.
    Jump(u32),
}

/// A script or function that is running.
struct Run {
    this: Value,
    scope: Rc<Scope>,
    registers: Vec<Value>,
    /// The clip that it belongs to.
    base: Obj,
    /// The clip that it speaks to at the moment (`tellTarget`).
    target: Obj,
    /// Where its part of the stack starts.
    floor: usize,
    code: Rc<Code>,
    function: bool,
}

pub type Res<T = Value> = Result<T, Fault>;

impl Vm {
    // ---- objects ----

    pub fn plain(&mut self) -> Obj {
        let proto = Some(self.protos.object);
        self.heap.add(Object::new(proto, Kind::Plain))
    }

    pub fn array(&mut self, list: Vec<Value>) -> Obj {
        let proto = Some(self.protos.array);
        self.heap.add(Object::new(proto, Kind::Array(list)))
    }

    /// An object that a class of the scripts or a native one makes, without running its constructor.
    pub fn instance(&mut self, proto: Obj, kind: Kind) -> Obj {
        self.heap.add(Object::new(Some(proto), kind))
    }

    pub fn is_function(&self, v: &Value) -> bool {
        v.object().is_some_and(|o| matches!(self.heap[o].kind, Kind::Function(_) | Kind::Native(_)))
    }

    fn proto_of(&self, v: &Value) -> Option<Obj> {
        Some(match v {
            Value::Undefined | Value::Null => return None,
            Value::Bool(_) => self.protos.boolean,
            Value::Number(_) => self.protos.number,
            Value::Text(_) => self.protos.string,
            Value::Object(o) => *o,
        })
    }

    /// A property of this object itself, found as the running script's version finds names.
    pub fn own(&self, o: Obj, name: &str) -> Option<&Prop> {
        let props = &self.heap[o].props;
        let exact = props.get(name);
        if exact.is_some() || self.version >= 7 {
            return exact;
        }
        props.iter().find(|(n, _)| n.eq_ignore_ascii_case(name)).map(|(_, p)| p)
    }

    /// What an object has by its nature, such as the items of an array.
    fn natural(&mut self, o: Obj, name: &str) -> Res<Option<Value>> {
        Ok(match &self.heap[o].kind {
            Kind::Array(list) => {
                if name == "length" {
                    Some(list.len().into())
                } else {
                    index(name).and_then(|i| list.get(i).cloned())
                }
            }
            Kind::Clip(..) => return self.clip_get(o, name),
            Kind::Xml(_) => self.xml_get(o, name),
            Kind::Boxed(Value::Text(t)) if name == "length" => Some(t.encode_utf16().count().into()),
            Kind::Bitmap(b) => match name {
                "width" => Some(f64::from(b.width).into()),
                "height" => Some(f64::from(b.height).into()),
                _ => None,
            },
            Kind::Sound(_) => self.sound_get(o, name),
            _ => None,
        })
    }

    /// Finds a property on an object or what it inherits from, and says where.
    fn find(&mut self, start: Obj, name: &str) -> Res<Option<(Obj, Slot)>> {
        let mut at = Some(start);
        for _ in 0..256 {
            let Some(o) = at else { return Ok(None) };
            if let Kind::Super(_, home) = self.heap[o].kind {
                // `super.x` starts above the class that asks
                at = self.heap[home].proto;
                continue;
            }
            // An array's own items come first, but a clip's variables hide what it has by nature.
            if matches!(self.heap[o].kind, Kind::Array(_))
                && let Some(v) = self.natural(o, name)?
            {
                return Ok(Some((o, Slot::Value(v))));
            }
            if let Some(p) = self.own(o, name) {
                return Ok(Some((o, p.slot.clone())));
            }
            if !matches!(self.heap[o].kind, Kind::Plain | Kind::Array(_))
                && let Some(v) = self.natural(o, name)?
            {
                return Ok(Some((o, Slot::Value(v))));
            }
            at = self.heap[o].proto;
        }
        Err(Fault::Stop("an object inherits from itself".into()))
    }

    pub fn get(&mut self, from: &Value, name: &str) -> Res {
        Ok(self.get_with_home(from, name)?.0)
    }

    /// Also says which object had it.
    fn get_with_home(&mut self, from: &Value, name: &str) -> Res<(Value, Option<Obj>)> {
        if let Value::Text(t) = from
            && name == "length"
        {
            return Ok((t.encode_utf16().count().into(), None));
        }
        let Some(start) = self.proto_of(from) else { return Ok((Value::Undefined, None)) };
        if name == "__proto__" {
            let proto = if from.object().is_some() { self.heap[start].proto } else { Some(start) };
            return Ok((proto.map_or(Value::Undefined, Value::from), None));
        }
        let Some((home, slot)) = self.find(start, name)? else { return Ok((Value::Undefined, None)) };
        Ok(match slot {
            Slot::Value(v) => (v, Some(home)),
            Slot::Virtual(get, _) => {
                let this = self.behind_super(from);
                (self.invoke(get, this, &[], Some(home))?, Some(home))
            }
        })
    }

    /// The object that `super` stands for, or the value itself.
    fn behind_super(&self, v: &Value) -> Value {
        if let Value::Object(o) = v
            && let Kind::Super(this, _) = &self.heap[*o].kind
        {
            return this.clone();
        }
        v.clone()
    }

    pub fn has(&mut self, o: Obj, name: &str) -> Res<bool> {
        Ok(self.find(o, name)?.is_some())
    }

    pub fn set(&mut self, on: &Value, name: &str, value: Value) -> Res<()> {
        let on = self.behind_super(on);
        let Value::Object(o) = on else { return Ok(()) };
        let mut value = value;
        if let Some((_, f, data)) = self.heap[o].watched.iter().find(|(n, ..)| **n == *name).cloned() {
            let old = self.get(&on, name)?;
            value = self.call(&f, &on, &[name.into(), old, value, data])?;
        }
        if name == "__proto__" {
            self.heap[o].proto = value.object();
            return Ok(());
        }
        // where the running script's version finds it
        let own = self.own(o, name).map(|p| (p.slot.clone(), p.flags));
        match own {
            Some((Slot::Virtual(_, set), _)) => {
                if let Some(set) = set {
                    self.invoke(set, on, &[value], Some(o))?;
                }
                return Ok(());
            }
            Some((_, flags)) if flags & FIXED != 0 => return Ok(()),
            Some(_) => {
                self.define_value(o, name, value);
                return Ok(());
            }
            None => {}
        }
        match &mut self.heap[o].kind {
            Kind::Array(list) => {
                if name == "length" {
                    let n = self.number(&value)?;
                    if let Kind::Array(list) = &mut self.heap[o].kind {
                        list.resize(to_int(n).clamp(0, 10_000_000) as usize, Value::Undefined);
                    }
                    return Ok(());
                }
                // far apart items would only fill the memory
                if let Some(i) = index(name).filter(|i| *i < list.len() + 1_000_000) {
                    if i >= list.len() {
                        list.resize(i + 1, Value::Undefined);
                    }
                    list[i] = value;
                    return Ok(());
                }
            }
            Kind::Clip(..) => {
                if self.clip_set(o, name, &value)? {
                    return Ok(());
                }
            }
            Kind::Xml(_) => {
                if self.xml_set(o, name, &value)? {
                    return Ok(());
                }
            }
            _ => {}
        }
        // a setter that it inherits
        let mut at = self.heap[o].proto;
        for _ in 0..256 {
            let Some(p) = at else { break };
            if let Some(Prop { slot: Slot::Virtual(_, set), .. }) = self.own(p, name) {
                if let Some(set) = *set {
                    self.invoke(set, on, &[value], Some(p))?;
                }
                return Ok(());
            }
            at = self.heap[p].proto;
        }
        self.define_value(o, name, value);
        Ok(())
    }

    /// Sets a property without asking anyone. One that is there keeps its nature.
    pub fn define_value(&mut self, o: Obj, name: &str, value: Value) {
        let slot = Slot::Value(value);
        let old = self.version < 7 && !self.heap[o].props.contains_key(name);
        let same = old.then(|| self.heap[o].props.keys().find(|n| n.eq_ignore_ascii_case(name)).cloned()).flatten();
        let props = &mut self.heap[o].props;
        match props.get_mut(same.as_deref().unwrap_or(name)) {
            Some(p) => p.slot = slot,
            None => _ = props.insert(name.into(), Prop { slot, flags: 0 }),
        }
    }

    pub fn define(&mut self, o: Obj, name: &str, value: impl Into<Value>, flags: u8) {
        self.heap[o].props.insert(name.into(), Prop { slot: Slot::Value(value.into()), flags });
    }

    /// Adds a native function that scripts don't see when they list an object.
    pub fn method(&mut self, o: Obj, name: &str, call: crate::Native) -> Obj {
        let f = self.native(call, None);
        self.define(o, name, f, HIDDEN);
        f
    }

    pub fn native(&mut self, call: crate::Native, make: Option<crate::Native>) -> Obj {
        let proto = Some(self.protos.function);
        self.heap.add(Object::new(proto, Kind::Native(NativeFunction { call, make })))
    }

    pub fn delete(&mut self, o: Obj, name: &str) -> bool {
        if let Kind::Array(list) = &mut self.heap[o].kind
            && let Some(item) = index(name).and_then(|i| list.get_mut(i))
        {
            *item = Value::Undefined;
            return true;
        }
        self.heap[o].props.shift_remove(name).is_some()
    }

    /// The names that `for..in` goes through, the first one first.
    pub fn names(&mut self, start: Obj) -> Vec<Text> {
        let mut out: Vec<Text> = Vec::new();
        let mut seen = rustc_hash::FxHashSet::default();
        let mut at = Some(start);
        for _ in 0..256 {
            let Some(o) = at else { break };
            let mut add = |name: Text, hidden: bool| {
                if seen.insert(name.clone()) && !hidden {
                    out.push(name);
                }
            };
            for (name, p) in self.heap[o].props.iter().rev() {
                add(name.clone(), p.flags & HIDDEN != 0);
            }
            match &self.heap[o].kind {
                Kind::Array(list) => (0..list.len()).rev().for_each(|i| add(i.to_string().into(), false)),
                Kind::Clip(id, _) => {
                    for child in self.stage.children(*id).into_iter().flat_map(|c| c.values().rev()) {
                        if let Some(name) = self.stage.get(*child).and_then(|c| c.name.clone()) {
                            add((*name).into(), false);
                        }
                    }
                }
                _ => {}
            }
            at = self.heap[o].proto;
        }
        out
    }

    // ---- functions ----

    /// Calls a function on `this`.
    pub fn call(&mut self, f: &Value, this: &Value, args: &[Value]) -> Res {
        let Some(o) = f.object() else { return Ok(Value::Undefined) };
        let this = self.behind_super(this);
        let home = this.object();
        self.invoke(o, this, args, home)
    }

    /// Calls a method by name, as `object.name(...)`.
    pub fn call_method(&mut self, on: &Value, name: &str, args: &[Value]) -> Res {
        let (f, home) = self.get_with_home(on, name)?;
        let Some(o) = f.object() else { return Ok(Value::Undefined) };
        let this = self.behind_super(on);
        let home = home.or(this.object());
        self.invoke(o, this, args, home)
    }

    /// `home` is the object that the function was found on, for `super` in it.
    fn invoke(&mut self, f: Obj, this: Value, args: &[Value], home: Option<Obj>) -> Res {
        match &self.heap[f].kind {
            Kind::Function(function) => {
                let function = function.clone();
                self.run_function(f, &function, this, args, home)
            }
            Kind::Native(n) => {
                let call = n.call;
                self.deeper(|vm| call(vm, &this, args))
            }
            Kind::Super(this, home) => {
                // `super(...)`
                let (this, home) = (this.clone(), *home);
                self.construct_on(&this, home, args)
            }
            _ => Ok(Value::Undefined),
        }
    }

    fn deeper(&mut self, f: impl FnOnce(&mut Vm) -> Res) -> Res {
        if self.depth >= 200 {
            return Err(Fault::Stop("200 functions deep".into()));
        }
        self.depth += 1;
        let got = f(self);
        self.depth -= 1;
        got
    }

    /// Runs the constructor that belongs above `home`.
    fn construct_on(&mut self, this: &Value, home: Obj, args: &[Value]) -> Res {
        let constructor = self.get(&home.into(), "__constructor__")?;
        let Some(f) = constructor.object() else { return Ok(Value::Undefined) };
        let above = self.heap[home].proto;
        self.construct_with(f, this, args, above)
    }

    /// Runs a constructor for an object that is there already.
    pub fn construct_with(&mut self, f: Obj, this: &Value, args: &[Value], home: Option<Obj>) -> Res {
        if let Kind::Native(n) = &self.heap[f].kind {
            let Some(make) = n.make else { return Ok(Value::Undefined) };
            return self.deeper(|vm| make(vm, this, args));
        }
        self.invoke(f, this.clone(), args, home)
    }

    /// `new f(...)`
    pub fn construct(&mut self, f: &Value, args: &[Value]) -> Res {
        let Some(o) = f.object().filter(|_| self.is_function(f)) else { return Ok(Value::Undefined) };
        let proto = self.get(f, "prototype")?.object();
        let object = self.heap.add(Object::new(proto, Kind::Plain));
        self.define(object, "__constructor__", o, HIDDEN);
        if self.version < 7 {
            self.define(object, "constructor", o, HIDDEN);
        }
        let this = Value::Object(object);
        let got = self.construct_with(o, &this, args, proto)?;
        // only native ones may answer with something else
        Ok(if got.object().is_some() && matches!(self.heap[o].kind, Kind::Native(_)) { got } else { this })
    }

    fn run_function(&mut self, f: Obj, function: &Rc<Function>, this: Value, args: &[Value], home: Option<Obj>) -> Res {
        let body = &function.body;
        let locals = self.heap.add(Object::new(None, Kind::Plain));
        let scope = Rc::new(Scope { object: locals, parent: Some(function.scope.clone()), with: false });
        let mut registers = vec![Value::Undefined; usize::from(body.registers)];
        // Older code finds these by name, newer code in registers, one after the other from the first.
        let arguments = |vm: &mut Vm| {
            let list = vm.array(args.to_vec());
            vm.define(list, "callee", f, HIDDEN);
            Value::Object(list)
        };
        let old = body.registers == 0 && body.flags.is_empty();
        let upper = |vm: &mut Vm| match home {
            Some(home) => vm.heap.add(Object::new(None, Kind::Super(this.clone(), home))).into(),
            None => Value::Undefined,
        };
        let mut next = 1;
        let mut preload = |flag: bool, v: Value| {
            if flag {
                if let Some(r) = registers.get_mut(next) {
                    *r = v;
                }
                next += 1;
            }
        };
        let has = |flag| body.flags.contains(flag);
        preload(has(Flags::PRELOAD_THIS), this.clone());
        if has(Flags::PRELOAD_ARGUMENTS) {
            preload(true, arguments(self));
        } else if old || !has(Flags::SUPPRESS_ARGUMENTS) {
            let list = arguments(self);
            self.define(locals, "arguments", list, HIDDEN);
        }
        if has(Flags::PRELOAD_SUPER) {
            preload(true, upper(self));
        } else if old || !has(Flags::SUPPRESS_SUPER) {
            let upper = upper(self);
            self.define(locals, "super", upper, HIDDEN);
        }
        if has(Flags::PRELOAD_ROOT) {
            let root = self.root_of(function.base);
            preload(true, root);
        }
        if has(Flags::PRELOAD_PARENT) {
            let parent = self.clip_get(function.base, "_parent")?.unwrap_or_default();
            preload(true, parent);
        }
        preload(has(Flags::PRELOAD_GLOBAL), self.global.into());
        for (i, (name, register)) in body.params.iter().enumerate() {
            let v = args.get(i).cloned().unwrap_or_default();
            match registers.get_mut(usize::from(*register)).filter(|_| *register != 0) {
                Some(r) => *r = v,
                None => self.define(locals, name, v, 0),
            }
        }
        let run = Run {
            this,
            scope,
            registers,
            base: function.base,
            target: function.base,
            floor: self.stack.len(),
            code: body.code.clone(),
            function: true,
        };
        self.deeper(|vm| vm.go(run))
    }

    /// Runs a script of a clip's timeline or of a button.
    pub fn run_script(&mut self, clip: Obj, code: &Rc<Code>) -> Res {
        self.go(Run {
            this: clip.into(),
            scope: Rc::new(Scope { object: clip, parent: None, with: false }),
            registers: Vec::new(),
            base: clip,
            target: clip,
            floor: self.stack.len(),
            code: code.clone(),
            function: false,
        })
    }

    fn go(&mut self, mut run: Run) -> Res {
        let version = std::mem::replace(&mut self.version, run.code.home.version);
        let base = std::mem::replace(&mut self.base, run.base);
        let code = run.code.clone();
        let flow = self.piece(&code, &mut run);
        self.stack.truncate(run.floor);
        (self.version, self.base) = (version, base);
        Ok(if let Flow::Return(v) = flow? { v } else { Value::Undefined })
    }

    // ---- code ----

    fn pop(&mut self, run: &Run) -> Value {
        if self.stack.len() > run.floor { self.stack.pop().unwrap_or_default() } else { Value::Undefined }
    }

    fn pop_args(&mut self, run: &Run) -> Res<Vec<Value>> {
        let n = self.pop(run);
        let n = self.number(&n)?.max(0.0) as usize;
        let there = self.stack.len() - run.floor;
        Ok((0..n.min(there)).map(|_| self.pop(run)).collect())
    }

    fn pop_text(&mut self, run: &Run) -> Res<Text> {
        let v = self.pop(run);
        self.text(&v)
    }

    fn pop_number(&mut self, run: &Run) -> Res<f64> {
        let v = self.pop(run);
        self.number(&v)
    }

    fn register(&mut self, run: &mut Run, r: u8, v: Value) {
        // Code outside of functions has four that everyone shares.
        let list = if run.registers.is_empty() { &mut self.registers[..] } else { &mut run.registers[..] };
        if let Some(slot) = list.get_mut(usize::from(r)) {
            *slot = v;
        }
    }

    fn piece(&mut self, code: &Rc<Code>, run: &mut Run) -> Result<Flow, Fault> {
        let mut at = 0;
        while let Some(op) = code.ops.get(at) {
            at += 1;
            if self.budget == 0 {
                return Err(Fault::Stop("a script runs without end".into()));
            }
            self.budget -= 1;
            match op {
                Op::Push(v) => self.stack.push(v.clone()),
                Op::PushRegister(r) => {
                    let list = if run.registers.is_empty() { &self.registers[..] } else { &run.registers[..] };
                    let v = list.get(usize::from(*r)).cloned().unwrap_or_default();
                    self.stack.push(v);
                }
                Op::Store(r) => {
                    let v = if self.stack.len() > run.floor { self.stack.last().cloned() } else { None };
                    self.register(run, *r, v.unwrap_or_default());
                }
                Op::Jump(Target::Here(to)) => at = *to,
                Op::Jump(Target::Outside(to)) => return Ok(Flow::Jump(*to)),
                Op::If(to) => {
                    let v = self.pop(run);
                    if self.truth(&v) {
                        match to {
                            Target::Here(to) => at = *to,
                            Target::Outside(to) => return Ok(Flow::Jump(*to)),
                        }
                    }
                }
                Op::Function(body) => {
                    let f = self.function(body, run);
                    if body.name.is_empty() {
                        self.stack.push(f.into());
                    } else {
                        self.declare(run, &body.name, f.into())?;
                    }
                }
                Op::With(inside) => {
                    let v = self.pop(run);
                    if let Value::Object(object) = v {
                        let outer = run.scope.clone();
                        run.scope = Rc::new(Scope { object, parent: Some(outer.clone()), with: true });
                        let flow = self.piece(inside, run);
                        run.scope = outer;
                        match self.land(flow?, code) {
                            Ok(to) => at = to.unwrap_or(at),
                            Err(flow) => return Ok(flow),
                        }
                    }
                }
                Op::Try(t) => {
                    let mut flow = self.piece(&t.body, run);
                    if let Err(Fault::Thrown(v)) = &flow
                        && let Some((name, body)) = &t.catch
                    {
                        let v = v.clone();
                        match name {
                            Catch::Variable(name) => self.declare(run, name, v)?,
                            Catch::Register(r) => self.register(run, *r, v),
                        }
                        flow = self.piece(body, run);
                    }
                    if let Some(finally) = &t.finally
                        && !matches!(flow, Err(Fault::Stop(_)))
                    {
                        match self.piece(finally, run)? {
                            Flow::End => {}
                            other => flow = Ok(other),
                        }
                    }
                    match self.land(flow?, code) {
                        Ok(to) => at = to.unwrap_or(at),
                        Err(flow) => return Ok(flow),
                    }
                }
                Op::GotoFrame(frame) => self.goto(run.target, usize::from(*frame), Some(false)),
                Op::GotoLabel(label) => self.goto_label(run.target, label, false)?,
                Op::Goto2 { play, offset } => {
                    let v = self.pop(run);
                    self.goto_value(run.target, &v, *play, usize::from(*offset))?;
                }
                Op::SetTarget(path) => {
                    let to = if path.is_empty() { Some(run.base) } else { self.resolve_clip(run.base, path)? };
                    run.target = to.unwrap_or(run.base);
                }
                Op::GetUrl(url, target) => {
                    let (url, target) = (url.clone(), target.clone());
                    self.get_url(&url, &target.into(), false)?;
                }
                Op::GetUrl2(clip, variables) => {
                    let target = self.pop(run);
                    let url = self.pop(run);
                    let url = if url.is_nothing() { "".into() } else { self.text(&url)? };
                    if !variables {
                        let target = match target {
                            Value::Text(t) if *clip => self.resolve_clip(run.target, &t)?.map_or(Value::Text(t), Value::Object),
                            t => t,
                        };
                        self.get_url(&url, &target, *clip)?;
                    }
                }
                Op::Simple(Simple::Return) => return Ok(Flow::Return(self.pop(run))),
                Op::Simple(Simple::Throw) => return Err(Fault::Thrown(self.pop(run))),
                Op::Simple(s) => self.simple(*s, run)?,
            }
        }
        Ok(Flow::End)
    }

    /// Where to go on after a piece inside of `code`: None for right after it. An error passes the flow on.
    fn land(&self, flow: Flow, code: &Code) -> Result<Option<usize>, Flow> {
        match flow {
            Flow::End => Ok(None),
            Flow::Jump(to) => code.find(to).map(Some).ok_or(Flow::Jump(to)),
            other => Err(other),
        }
    }

    fn function(&mut self, body: &Rc<Body>, run: &Run) -> Obj {
        let function = Function { body: body.clone(), scope: run.scope.clone(), base: run.base };
        let f = self.heap.add(Object::new(Some(self.protos.function), Kind::Function(Rc::new(function))));
        let prototype = self.plain();
        self.define(prototype, "constructor", f, HIDDEN);
        self.define(f, "prototype", prototype, HIDDEN);
        f
    }

    /// Makes a variable where `var` does.
    fn declare(&mut self, run: &Run, name: &str, v: Value) -> Res<()> {
        let mut scope = &run.scope;
        while let Some(parent) = scope.parent.as_ref().filter(|_| scope.with) {
            scope = parent;
        }
        let object = if run.function { scope.object } else { run.target };
        if run.function {
            self.define_value(object, name, v);
            return Ok(());
        }
        self.set(&object.into(), name, v)
    }

    /// The value of a variable, and the object to call it on.
    fn variable(&mut self, run: &Run, name: &str) -> Res<(Value, Option<Obj>)> {
        if let Some(v) = self.special(run, name)? {
            return Ok((v, None));
        }
        if name.contains(['.', ':', '/']) {
            return self.resolve(run, name);
        }
        let mut scope = Some(&run.scope);
        while let Some(s) = scope {
            // `tellTarget` puts another clip in the place of the script's own
            let object = if s.object == run.base { run.target } else { s.object };
            if self.has(object, name)? {
                let v = self.get(&object.into(), name)?;
                let local = matches!(self.heap[object].kind, Kind::Plain) && !s.with;
                return Ok((v, (!local).then_some(object)));
            }
            scope = s.parent.as_ref();
        }
        let global = self.global;
        Ok((self.get(&global.into(), name)?, None))
    }

    fn special(&mut self, run: &Run, name: &str) -> Res<Option<Value>> {
        Ok(Some(match name {
            "this" => run.this.clone(),
            "_global" => self.global.into(),
            "_root" => self.root_of(run.target),
            "_level0" => self.clip_object(self.stage.root).into(),
            "_parent" => self.clip_get(run.target, "_parent")?.unwrap_or_default(),
            _ => return Ok(None),
        }))
    }

    /// Follows `a.b.c`, `/a/b:c` and the like.
    fn resolve(&mut self, run: &Run, path: &str) -> Res<(Value, Option<Obj>)> {
        let mut at: Value = run.target.into();
        let mut holder = None;
        let mut rest = path;
        if let Some(r) = rest.strip_prefix('/') {
            (at, rest) = (self.root_of(run.target), r);
        }
        let mut first = !path.starts_with('/');
        for part in rest.split(['.', ':', '/']) {
            if part.is_empty() {
                continue;
            }
            holder = at.object();
            at = if first && !part.starts_with("..") {
                let (v, h) = self.variable(run, part)?;
                holder = h;
                v
            } else {
                self.get(&at, part)?
            };
            first = false;
        }
        Ok((at, holder))
    }

    /// The clip at a path, seen from another one.
    pub fn resolve_clip(&mut self, from: Obj, path: &str) -> Res<Option<Obj>> {
        let path = path.replace("../", "_parent/").replace("..", "_parent");
        let mut at = Value::Object(from);
        let mut rest = &path[..];
        if let Some(r) = rest.strip_prefix('/') {
            (at, rest) = (self.root_of(from), r);
        }
        for part in rest.split(['.', ':', '/']).filter(|p| !p.is_empty()) {
            at = match part {
                "this" => at,
                "_root" => self.root_of(from),
                "_level0" => self.clip_object(self.stage.root).into(),
                "_global" => self.global.into(),
                _ => self.get(&at, part)?,
            };
        }
        Ok(at.object().filter(|o| self.is_clip(*o)))
    }

    fn assign(&mut self, run: &Run, name: &str, v: Value) -> Res<()> {
        if let Some(cut) = name.rfind(['.', ':']).filter(|_| self.is_path(name)) {
            let (holder, name) = (&name[..cut], &name[cut + 1..]);
            let holder = match self.special(run, holder)? {
                Some(v) => v,
                None => self.resolve(run, holder)?.0,
            };
            return self.set(&holder, name, v);
        }
        let mut scope = Some(&run.scope);
        while let Some(s) = scope {
            let object = if s.object == run.base { run.target } else { s.object };
            if s.parent.is_none() || self.has(object, name)? {
                return self.set(&object.into(), name, v);
            }
            scope = s.parent.as_ref();
        }
        Ok(())
    }

    fn is_path(&self, name: &str) -> bool {
        !name.starts_with(['.', ':'])
    }

    fn simple(&mut self, op: Simple, run: &mut Run) -> Res<()> {
        use Simple::*;
        let out: Value = match op {
            Pop => {
                self.pop(run);
                return Ok(());
            }
            PushDuplicate => {
                let v = self.pop(run);
                self.stack.push(v.clone());
                v
            }
            StackSwap => {
                let (a, b) = (self.pop(run), self.pop(run));
                self.stack.push(a);
                b
            }
            // ---- names ----
            GetVariable => {
                let name = self.pop_text(run)?;
                self.variable(run, &name)?.0
            }
            SetVariable => {
                let v = self.pop(run);
                let name = self.pop_text(run)?;
                return self.assign(run, &name, v);
            }
            DefineLocal => {
                let v = self.pop(run);
                let name = self.pop_text(run)?;
                return self.declare(run, &name, v);
            }
            DefineLocal2 => {
                let name = self.pop_text(run)?;
                let object = if run.function { run.scope.object } else { run.target };
                if self.own(object, &name).is_none() {
                    self.declare(run, &name, Value::Undefined)?;
                }
                return Ok(());
            }
            GetMember => {
                let name = self.pop(run);
                let on = self.pop(run);
                // items of arrays need no text
                if let (Value::Number(n), Value::Object(o)) = (&name, &on)
                    && let Kind::Array(list) = &self.heap[*o].kind
                    && n.fract() == 0.0
                    && *n >= 0.0
                {
                    list.get(*n as usize).cloned().unwrap_or_default()
                } else {
                    let name = self.text(&name)?;
                    self.get(&on, &name)?
                }
            }
            SetMember => {
                let v = self.pop(run);
                let name = self.pop_text(run)?;
                let on = self.pop(run);
                return self.set(&on, &name, v);
            }
            Delete => {
                let name = self.pop_text(run)?;
                let on = self.pop(run);
                on.object().is_some_and(|o| self.delete(o, &name)).into()
            }
            Delete2 => {
                let name = self.pop_text(run)?;
                let mut scope = Some(&run.scope);
                let mut done = false;
                while let Some(s) = scope.filter(|_| !done) {
                    done = self.delete(s.object, &name);
                    scope = s.parent.as_ref();
                }
                (done || self.delete(self.global, &name)).into()
            }
            Enumerate | Enumerate2 => {
                let v = self.pop(run);
                let v = if matches!(op, Enumerate) {
                    let name = self.text(&v)?;
                    self.variable(run, &name)?.0
                } else {
                    v
                };
                self.stack.push(Value::Null);
                if let Value::Object(o) = v {
                    let names = self.names(o);
                    self.stack.extend(names.into_iter().rev().map(Value::Text));
                }
                return Ok(());
            }
            // ---- calls ----
            CallFunction => {
                let name = self.pop_text(run)?;
                let args = self.pop_args(run)?;
                let (f, holder) = self.variable(run, &name)?;
                let this = holder.unwrap_or(run.target);
                self.call(&f, &this.into(), &args)?
            }
            CallMethod => {
                let name = self.pop(run);
                let on = self.pop(run);
                let args = self.pop_args(run)?;
                let name = if name.is_nothing() { "".into() } else { self.text(&name)? };
                if name.is_empty() { self.call(&on, &Value::Undefined, &args)? } else { self.call_method(&on, &name, &args)? }
            }
            NewObject => {
                let name = self.pop_text(run)?;
                let args = self.pop_args(run)?;
                let f = self.variable(run, &name)?.0;
                self.construct(&f, &args)?
            }
            NewMethod => {
                let name = self.pop(run);
                let on = self.pop(run);
                let args = self.pop_args(run)?;
                let name = if name.is_nothing() { "".into() } else { self.text(&name)? };
                let f = if name.is_empty() { on } else { self.get(&on, &name)? };
                self.construct(&f, &args)?
            }
            InitArray => {
                let list = self.pop_args(run)?;
                self.array(list).into()
            }
            InitObject => {
                let n = self.pop_number(run)? as usize;
                let o = self.plain();
                let mut list = Vec::new();
                for _ in 0..n.min((self.stack.len() - run.floor) / 2) {
                    let v = self.pop(run);
                    list.push((self.pop_text(run)?, v));
                }
                for (name, v) in list {
                    self.set(&o.into(), &name, v)?;
                }
                o.into()
            }
            Extends => {
                let (above, class) = (self.pop(run), self.pop(run));
                let proto = self.get(&above, "prototype")?.object();
                let prototype = self.heap.add(Object::new(proto, Kind::Plain));
                self.define(prototype, "__constructor__", above, HIDDEN);
                self.define(prototype, "constructor", class.clone(), HIDDEN);
                if let Value::Object(class) = class {
                    self.define(class, "prototype", prototype, HIDDEN);
                }
                return Ok(());
            }
            ImplementsOp => {
                // interfaces only matter to the compiler
                self.pop(run);
                self.pop_args(run)?;
                return Ok(());
            }
            InstanceOf => {
                let class = self.pop(run);
                let v = self.pop(run);
                self.is_instance(&v, &class)?.into()
            }
            CastOp => {
                let v = self.pop(run);
                let class = self.pop(run);
                if self.is_instance(&v, &class)? { v } else { Value::Null }
            }
            TypeOf => {
                let v = self.pop(run);
                self.type_of(&v).into()
            }
            // ---- arithmetic ----
            Add2 => {
                let b = self.pop(run);
                let a = self.pop(run);
                self.plus(&a, &b)?
            }
            Add | Subtract | Multiply | Divide | Modulo => {
                let b = self.pop_number(run)?;
                let a = self.pop_number(run)?;
                match op {
                    Add => a + b,
                    Subtract => a - b,
                    Multiply => a * b,
                    Divide => a / b,
                    _ => a % b,
                }
                .into()
            }
            Increment => (self.pop_number(run)? + 1.0).into(),
            Decrement => (self.pop_number(run)? - 1.0).into(),
            BitAnd | BitOr | BitXor | BitLShift | BitRShift | BitURShift => {
                let b = to_int(self.pop_number(run)?);
                let a = to_int(self.pop_number(run)?);
                match op {
                    BitAnd => (a & b).into(),
                    BitOr => (a | b).into(),
                    BitXor => (a ^ b).into(),
                    BitLShift => a.wrapping_shl(b as u32 & 31).into(),
                    BitRShift => a.wrapping_shr(b as u32 & 31).into(),
                    _ => f64::from((a as u32).wrapping_shr(b as u32 & 31)).into(),
                }
            }
            ToInteger => self.pop_number(run)?.trunc().into(),
            ToNumber => self.pop_number(run)?.into(),
            ToString => self.pop_text(run)?.into(),
            RandomNumber => {
                let n = self.pop_number(run)?;
                self.random_below(n).into()
            }
            GetTime => self.time.floor().into(),
            // ---- comparing ----
            Equals2 => {
                let (b, a) = (self.pop(run), self.pop(run));
                self.equal(&a, &b)?.into()
            }
            StrictEquals => {
                let (b, a) = (self.pop(run), self.pop(run));
                self.same(&a, &b).into()
            }
            Less2 => {
                let (b, a) = (self.pop(run), self.pop(run));
                self.less(&a, &b)?
            }
            Greater => {
                let (b, a) = (self.pop(run), self.pop(run));
                self.less(&b, &a)?
            }
            Equals | Less => {
                let b = self.pop_number(run)?;
                let a = self.pop_number(run)?;
                if matches!(op, Equals) { a == b } else { a < b }.into()
            }
            Not => {
                let v = self.pop(run);
                (!self.truth(&v)).into()
            }
            And | Or => {
                let (b, a) = (self.pop(run), self.pop(run));
                let (a, b) = (self.truth(&a), self.truth(&b));
                if matches!(op, And) { a && b } else { a || b }.into()
            }
            // ---- text ----
            StringAdd => {
                let b = self.pop_text(run)?;
                let a = self.pop_text(run)?;
                [&*a, &*b].concat().into()
            }
            StringEquals | StringLess | StringGreater => {
                let b = self.pop_text(run)?;
                let a = self.pop_text(run)?;
                match op {
                    StringEquals => a == b,
                    StringLess => a < b,
                    _ => a > b,
                }
                .into()
            }
            StringLength | MBStringLength => self.pop_text(run)?.encode_utf16().count().into(),
            StringExtract | MBStringExtract => {
                let count = self.pop_number(run)?;
                let start = self.pop_number(run)?.max(1.0) as usize - 1;
                let text = self.pop_text(run)?;
                let count = if count < 0.0 { usize::MAX } else { count as usize };
                text.chars().skip(start).take(count).collect::<String>().into()
            }
            CharToAscii | MBCharToAscii => self.pop_text(run)?.encode_utf16().next().map_or(0, i32::from).into(),
            AsciiToChar | MBAsciiToChar => {
                let n = self.pop_number(run)?;
                char::from_u32(n as u32).map(String::from).unwrap_or_default().into()
            }
            // ---- clips ----
            Play | Stop => {
                self.play(run.target, matches!(op, Play));
                return Ok(());
            }
            NextFrame | PreviousFrame => {
                self.step(run.target, if matches!(op, NextFrame) { 1 } else { -1 });
                return Ok(());
            }
            StopSounds => {
                self.stop_sounds();
                return Ok(());
            }
            SetTarget2 => {
                let v = self.pop(run);
                let to = match &v {
                    Value::Object(o) if self.is_clip(*o) => Some(*o),
                    v => {
                        let path = self.text(v)?;
                        self.resolve_clip(run.base, &path)?
                    }
                };
                run.target = to.unwrap_or(run.base);
                return Ok(());
            }
            GetProperty => {
                let n = self.pop_number(run)?;
                let path = self.pop(run);
                let on = self.clip_from(run.target, &path)?;
                match on.zip(PROPERTIES.get(n as usize)) {
                    Some((on, name)) => self.clip_get(on, name)?.unwrap_or_default(),
                    None => Value::Undefined,
                }
            }
            SetProperty => {
                let v = self.pop(run);
                let n = self.pop_number(run)?;
                let path = self.pop(run);
                if let Some((on, name)) = self.clip_from(run.target, &path)?.zip(PROPERTIES.get(n as usize)) {
                    self.clip_set(on, name, &v)?;
                }
                return Ok(());
            }
            CloneSprite => {
                let depth = self.pop_number(run)?;
                let name = self.pop_text(run)?;
                let source = self.pop(run);
                if let Some(source) = self.clip_from(run.target, &source)? {
                    self.duplicate(source, &name, depth as i32, None)?;
                }
                return Ok(());
            }
            RemoveSprite => {
                let v = self.pop(run);
                if let Some(o) = self.clip_from(run.target, &v)? {
                    self.remove_clip(o);
                }
                return Ok(());
            }
            StartDrag => {
                let target = self.pop(run);
                let centered = self.pop(run);
                let limited = self.pop_number(run)? != 0.0;
                let limits = if limited {
                    let (bottom, right) = (self.pop_number(run)?, self.pop_number(run)?);
                    let (top, left) = (self.pop_number(run)?, self.pop_number(run)?);
                    Some([left, top, right, bottom])
                } else {
                    None
                };
                let centered = self.truth(&centered);
                if let Some(o) = self.clip_from(run.target, &target)? {
                    self.start_drag(o, centered, limits);
                }
                return Ok(());
            }
            EndDrag => {
                self.drag = None;
                return Ok(());
            }
            TargetPath => {
                let v = self.pop(run);
                v.object().filter(|o| self.is_clip(*o)).map_or(Value::Undefined, |o| self.clip_path(o).into())
            }
            Trace => {
                let text = self.pop_text(run)?;
                self.trace(&text);
                return Ok(());
            }
            // runs the script of another frame
            Call => {
                self.pop(run);
                return Ok(());
            }
            ToggleQuality => return Ok(()),
            Return | Throw => return Ok(()),
        };
        self.stack.push(out);
        Ok(())
    }

    /// A clip that a value names or is.
    fn clip_from(&mut self, from: Obj, v: &Value) -> Res<Option<Obj>> {
        match v {
            Value::Object(o) => Ok(Some(*o).filter(|o| self.is_clip(*o))),
            v => {
                let path = self.text(v)?;
                self.resolve_clip(from, &path)
            }
        }
    }

    pub fn is_instance(&mut self, v: &Value, class: &Value) -> Res<bool> {
        let Some(proto) = self.get(class, "prototype")?.object() else { return Ok(false) };
        let mut at = v.object().and_then(|o| self.heap[o].proto);
        for _ in 0..256 {
            match at {
                Some(o) if o == proto => return Ok(true),
                Some(o) => at = self.heap[o].proto,
                None => break,
            }
        }
        Ok(false)
    }

    pub fn random_below(&mut self, n: f64) -> f64 {
        if n < 1.0 { 0.0 } else { (self.random() * n.floor()).floor() }
    }
}

/// The number of an array's item.
fn index(name: &str) -> Option<usize> {
    let digits = !name.is_empty() && name.len() < 10 && name.bytes().all(|b| b.is_ascii_digit());
    (digits && (name.len() == 1 || !name.starts_with('0'))).then(|| text_number(name) as usize)
}

/// Properties of clips by the numbers that old code uses.
const PROPERTIES: [&str; 22] = [
    "_x",
    "_y",
    "_xscale",
    "_yscale",
    "_currentframe",
    "_totalframes",
    "_alpha",
    "_visible",
    "_width",
    "_height",
    "_rotation",
    "_target",
    "_framesloaded",
    "_name",
    "_droptarget",
    "_url",
    "_highquality",
    "_focusrect",
    "_soundbuftime",
    "_quality",
    "_xmouse",
    "_ymouse",
];
