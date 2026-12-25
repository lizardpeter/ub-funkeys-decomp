//! Runs the original's scripts (ActionScript 1 and 2) on a [`Stage`].
//!
//! Scripts reach nothing outside of the movies: what they ask of the program around them (a command, a file) is put into
//! [`Vm::asked`], and the program decides about it. There is no way to the network and none to the computer's files.
mod bitmap;
mod classes;
mod clip;
mod code;
mod globals;
mod heap;
mod pointer;
mod run;
mod sound;
mod textfield;
mod value;
mod xml;

use code::Code;
use funkeys_movie::{Character, Fallback, Happening, Id, Kind as On, Matrix, Movie, Stage, swf::ClipEventFlag};
use heap::{Heap, Kind, Object};
pub use pointer::Key;
use rustc_hash::FxHashMap;
pub use sound::{SoundAsked, Source};
use std::{collections::VecDeque, rc::Rc, sync::Arc};
pub use value::{Obj, Text, Value};

/// Why a script ended early.
#[derive(Debug)]
pub enum Fault {
    /// Thrown by a script, and possibly caught by one.
    Thrown(Value),
    /// It went on for too long, or too deep.
    Stop(String),
}

pub type Native = fn(&mut Vm, &Value, &[Value]) -> Result<Value, Fault>;

/// What scripts ask of the program around them.
#[derive(Debug)]
pub enum Asked {
    /// `fscommand`
    Command(String, String),
    /// A file by its address inside the game's folder. The answer goes to [`Vm::loaded`].
    File(u32, String),
    Sound(SoundAsked),
}

/// The objects that others inherit from.
#[derive(Clone, Copy)]
struct Protos {
    object: Obj,
    function: Obj,
    array: Obj,
    string: Obj,
    number: Obj,
    boolean: Obj,
    date: Obj,
    clip: Obj,
    button: Obj,
    field: Obj,
    xml_node: Obj,
    xml: Obj,
    sound: Obj,
    bitmap: Obj,
    text_format: Obj,
}

/// Something that waits for its turn.
struct Act {
    clip: Obj,
    what: What,
    /// Runs even if the clip is gone.
    always: bool,
}

/// The queue for all but what sets up a clip (its settings, then its constructor), which goes first.
const LATER: usize = 2;

enum What {
    Script(Rc<Code>),
    Method(&'static str, Vec<Value>),
    Construct(Obj),
}

struct Timer {
    id: u32,
    function: Value,
    this: Value,
    /// The method to call on `this`, looked up each time.
    method: Option<Text>,
    args: Vec<Value>,
    /// Milliseconds; None for once only.
    every: Option<f64>,
    due: f64,
}

struct Load {
    ticket: u32,
    target: Obj,
    what: LoadKind,
    /// A `MovieClipLoader` to tell about it.
    loader: Option<Obj>,
}

enum LoadKind {
    Clip,
    Xml,
    Variables,
    Sound,
}

/// Scripts of buttons and events, decoded once. By where their bytes are.
type Codes = FxHashMap<usize, (Arc<[u8]>, Rc<Code>)>;

pub struct Vm {
    pub stage: Stage,
    /// For the program around the scripts, in order.
    pub asked: Vec<Asked>,
    /// What scripts said with `trace`, and errors in them.
    pub log: VecDeque<String>,
    pub errors: usize,
    heap: Heap,
    protos: Protos,
    global: Obj,
    stack: Vec<Value>,
    registers: [Value; 4],
    version: u8,
    /// The clip that the running script belongs to.
    base: Obj,
    depth: u32,
    /// How many ops the running script has left.
    budget: u64,
    /// What sets up a clip first, everything else after that (see [`LATER`]).
    queue: [VecDeque<Act>; 3],
    /// The movie that is making its classes.
    starting: Option<u64>,
    timers: Vec<Timer>,
    next_number: u32,
    /// Milliseconds since the start.
    time: f64,
    next_frame: f64,
    frame_time: f64,
    /// Milliseconds since 1970 at the start, and how far local time is ahead of UTC.
    epoch: f64,
    zone: f64,
    seed: u64,
    codes: Codes,
    /// Classes of exported characters, by movie and name.
    classes: FxHashMap<(u64, Text), Value>,
    /// Addresses of the movies.
    addresses: FxHashMap<u64, Text>,
    turns: FxHashMap<Obj, clip::Turn>,
    loads: Vec<Load>,
    reader: Reader,
    drag: Option<clip::Drag>,
    pointer: pointer::State,
    shared: FxHashMap<Text, Obj>,
    sounds: sound::Playing,
}

/// Reads a movie or a picture.
pub type Reader = Box<dyn Fn(&[u8]) -> Result<Movie, String>>;

pub struct Setup {
    pub fallback: Fallback,
    pub reader: Reader,
    /// Milliseconds since 1970, UTC.
    pub now: f64,
    /// Minutes that local time is ahead of UTC.
    pub zone: f64,
    pub seed: u64,
}

/// A script that takes this many steps is taken for one that never ends.
const BUDGET: u64 = 400_000_000;

impl Vm {
    pub fn new(movie: Movie, address: &str, setup: Setup) -> Vm {
        let movie = Arc::new(movie);
        let mut heap = Heap::default();
        let object = heap.add(Object::new(None, Kind::Plain));
        let mut proto = |above| heap.add(Object::new(Some(above), Kind::Plain));
        let xml_node = proto(object);
        let protos = Protos {
            object,
            function: proto(object),
            array: proto(object),
            string: proto(object),
            number: proto(object),
            boolean: proto(object),
            date: proto(object),
            clip: proto(object),
            button: proto(object),
            field: proto(object),
            xml_node,
            xml: proto(xml_node),
            sound: proto(object),
            bitmap: proto(object),
            text_format: proto(object),
        };
        let global = proto(object);
        let frame_time = 1000.0 / f64::from(movie.frame_rate.clamp(1.0, 120.0));
        let mut vm = Vm {
            stage: Stage::scripted(movie.clone(), setup.fallback),
            asked: Vec::new(),
            log: VecDeque::new(),
            errors: 0,
            heap,
            protos,
            global,
            stack: Vec::new(),
            registers: [const { Value::Undefined }; 4],
            version: 8,
            base: global,
            depth: 0,
            budget: BUDGET,
            queue: Default::default(),
            starting: None,
            timers: Vec::new(),
            next_number: 1,
            time: 0.0,
            next_frame: 0.0,
            frame_time,
            epoch: setup.now,
            zone: setup.zone * 60_000.0,
            seed: setup.seed | 1,
            codes: Codes::default(),
            classes: FxHashMap::default(),
            addresses: FxHashMap::from_iter([(movie.id, Text::from(address))]),
            turns: FxHashMap::default(),
            loads: Vec::new(),
            reader: setup.reader,
            drag: None,
            pointer: pointer::State::default(),
            shared: FxHashMap::default(),
            sounds: sound::Playing::default(),
        };
        vm.globals();
        vm.classes();
        let root = vm.stage.root;
        vm.base = vm.clip_object(root);
        vm.begin_movie(root, &movie);
        vm.stage.begin();
        vm.sync();
        vm.run_queue();
        vm.next_frame = frame_time;
        vm
    }

    /// Lets time pass: timers and frames, each at its time.
    pub fn update(&mut self, milliseconds: f64) {
        let end = self.time + milliseconds;
        loop {
            let timer = self.timers.iter().map(|t| t.due).fold(f64::INFINITY, f64::min);
            let next = timer.min(self.next_frame);
            if next > end {
                break;
            }
            self.time = self.time.max(next);
            if timer <= self.next_frame {
                self.run_timer();
            } else {
                self.next_frame += self.frame_time;
                self.frame();
            }
        }
        self.time = end;
        if self.heap.is_full() {
            self.collect();
        }
    }

    /// Until something happens by itself, in milliseconds.
    pub fn wait(&self) -> f64 {
        let timer = self.timers.iter().map(|t| t.due).fold(f64::INFINITY, f64::min);
        (timer.min(self.next_frame) - self.time).max(0.0)
    }

    fn frame(&mut self) {
        for id in self.stage.clips() {
            let Some(tag) = self.stage.get(id).map(|o| o.script) else { continue };
            if let Some(tag) = tag {
                self.event(Obj(tag), ClipEventFlag::ENTER_FRAME, "onEnterFrame", &[]);
            }
            self.stage.advance(id);
            self.sync();
        }
        self.run_queue();
        self.finish_sounds();
        self.follow_variables();
        self.hover();
        self.run_queue();
    }

    fn run_timer(&mut self) {
        let Some(i) = (0..self.timers.len()).min_by(|a, b| self.timers[*a].due.total_cmp(&self.timers[*b].due)) else { return };
        let t = &mut self.timers[i];
        let (mut function, this, method, args) = (t.function.clone(), t.this.clone(), t.method.clone(), t.args.clone());
        match t.every {
            // a very short interval must not keep time from passing
            Some(every) => t.due = (t.due + every.max(1.0)).max(self.time),
            None => _ = self.timers.remove(i),
        }
        self.guard("a timer", |vm| {
            if let Some(method) = &method {
                function = vm.get(&this, method)?;
            }
            vm.call(&function, &this, &args)
        });
        self.run_queue();
    }

    /// Runs something and notes its error, if it has one.
    fn guard(&mut self, what: &str, f: impl FnOnce(&mut Vm) -> Result<Value, Fault>) -> Value {
        self.budget = BUDGET;
        let (stack, depth, version, base) = (self.stack.len(), self.depth, self.version, self.base);
        match f(self) {
            Ok(v) => v,
            Err(fault) => {
                self.stack.truncate(stack);
                (self.depth, self.version, self.base) = (depth, version, base);
                let text = match fault {
                    Fault::Thrown(v) => format!("{what}: thrown and not caught: {}", self.text(&v).unwrap_or_default()),
                    Fault::Stop(why) => format!("{what}: stopped: {why}"),
                };
                self.errors += 1;
                self.trace(&text);
                Value::Undefined
            }
        }
    }

    fn trace(&mut self, text: &str) {
        log::debug!("{text}");
        if self.log.len() >= 2000 {
            self.log.pop_front();
        }
        self.log.push_back(text.to_string());
    }

    fn code(&mut self, script: &Arc<[u8]>, movie: &Arc<Movie>) -> Rc<Code> {
        let key = script.as_ptr() as usize;
        self.codes.entry(key).or_insert_with(|| (script.clone(), code::decode(script, movie))).1.clone()
    }

    fn run_queue(&mut self) {
        while let Some(act) = self.queue.iter_mut().find_map(VecDeque::pop_front) {
            let on_stage = matches!(self.heap[act.clip].kind, Kind::Clip(id, _) if self.stage.get(id).is_some());
            if !on_stage && !act.always {
                continue;
            }
            let clip = act.clip;
            let name = self.clip_path(clip);
            self.guard(&name, |vm| match act.what {
                What::Script(code) => vm.run_script(clip, &code),
                What::Method(name, args) => vm.call_method(&clip.into(), name, &args),
                What::Construct(class) => {
                    let proto = vm.heap[clip].proto;
                    vm.construct_with(class, &clip.into(), &[], proto)
                }
            });
            self.sync();
        }
    }

    /// Queues what a clip does on an event: its `onClipEvent` scripts and its method.
    fn event(&mut self, clip: Obj, flag: ClipEventFlag, method: &'static str, args: &[Value]) {
        let Kind::Clip(id, _) = self.heap[clip].kind else { return };
        let Some(object) = self.stage.get(id) else { return };
        let movie = object.parent.and_then(|p| self.stage.get(p)).unwrap_or(object).movie.clone();
        let queue = match flag {
            ClipEventFlag::INITIALIZE => 0,
            ClipEventFlag::CONSTRUCT => 1,
            _ => LATER,
        };
        for e in object.events.clone().iter().filter(|e| e.on.intersects(flag)) {
            let code = self.code(&e.script, &movie);
            self.queue[queue].push_back(Act { clip, what: What::Script(code), always: false });
        }
        // only those that have one: most clips have nothing to say most of the time
        if matches!(self.has(clip, method), Ok(true)) {
            self.queue[LATER].push_back(Act { clip, what: What::Method(method, args.to_vec()), always: false });
        }
    }

    /// Queues the scripts that a movie runs before anything else.
    fn begin_movie(&mut self, id: Id, movie: &Arc<Movie>) {
        let clip = self.clip_object(id);
        let before = self.starting.replace(movie.id);
        for (_, script) in &movie.init_scripts {
            let code = self.code(script, movie);
            self.guard("a class", |vm| vm.run_script(clip, &code));
        }
        self.starting = before;
    }

    /// Takes note of what has happened on the stage.
    fn sync(&mut self) {
        while !self.stage.happened.is_empty() {
            for h in std::mem::take(&mut self.stage.happened) {
                match h {
                    Happening::Added(id) => self.added(id),
                    Happening::Removed(tag, path) => {
                        let clip = Obj(tag);
                        if let Kind::Clip(_, old) = &mut self.heap[clip].kind {
                            *old = path.into();
                        }
                        self.turns.remove(&clip);
                    }
                    Happening::Script(id, script) => {
                        let Some(movie) = self.stage.get(id).map(|o| o.movie.clone()) else { continue };
                        let (clip, code) = (self.clip_object(id), self.code(&script, &movie));
                        self.queue[LATER].push_back(Act { clip, what: What::Script(code), always: false });
                    }
                    Happening::Sound(movie, character, info) => {
                        if let Some(Character::Sound(s)) = movie.characters.get(&character) {
                            self.timeline_sound(s.clone(), character, &info);
                        }
                    }
                }
            }
        }
    }

    /// Something was put on the stage by a timeline.
    fn added(&mut self, id: Id) {
        if self.stage.get(id).is_none_or(|o| o.script.is_some()) {
            return;
        }
        let clip = self.clip_object(id);
        if self.stage.clip(id).is_none() {
            return;
        }
        let class = self.class_of(id);
        let has_class = class.is_some();
        if let Some(class) = &class
            && let Ok(Value::Object(proto)) = self.get(class, "prototype")
        {
            self.heap[clip].proto = Some(proto);
        }
        self.event(clip, ClipEventFlag::INITIALIZE, "", &[]);
        // its settings come right before its own constructor: a later clip's may already change them
        self.event(clip, ClipEventFlag::CONSTRUCT, "", &[]);
        if let Some(Value::Object(class)) = class {
            self.queue[1].push_back(Act { clip, what: What::Construct(class), always: false });
        }
        self.loaded_event(clip, has_class);
    }

    fn loaded_event(&mut self, clip: Obj, has_class: bool) {
        self.event(clip, ClipEventFlag::LOAD, if has_class { "" } else { "onLoad" }, &[]);
        if has_class {
            // its constructor can still bring the method
            self.queue[LATER].push_back(Act { clip, what: What::Method("onLoad", Vec::new()), always: false });
        }
    }

    /// The class that a script has given to a clip's character.
    fn class_of(&self, id: Id) -> Option<Value> {
        let o = self.stage.get(id)?;
        let name = o.movie.exports.iter().filter(|(_, c)| **c == o.character);
        name.filter_map(|(n, _)| self.classes.get(&(o.movie.id, n.as_str().into()))).next().cloned()
    }

    /// Everything that scripts can still reach.
    fn roots(&self, f: &mut dyn FnMut(Obj)) {
        let p = self.protos;
        for o in [
            self.global,
            self.base,
            p.object,
            p.function,
            p.array,
            p.string,
            p.number,
            p.boolean,
            p.date,
            p.clip,
            p.button,
            p.field,
            p.xml_node,
            p.xml,
            p.sound,
            p.bitmap,
            p.text_format,
        ] {
            f(o);
        }
        let mut value = |v: &Value| v.object().into_iter().for_each(&mut *f);
        self.stack.iter().chain(&self.registers).chain(self.classes.values()).for_each(&mut value);
        for t in &self.timers {
            value(&t.function);
            value(&t.this);
            t.args.iter().for_each(&mut value);
        }
        for act in self.queue.iter().flatten() {
            value(&act.clip.into());
            match &act.what {
                What::Method(_, args) => args.iter().for_each(&mut value),
                What::Construct(o) => value(&(*o).into()),
                What::Script(_) => {}
            }
        }
        for load in &self.loads {
            value(&load.target.into());
            load.loader.iter().for_each(|o| value(&(*o).into()));
        }
        self.shared.values().for_each(|o| value(&(*o).into()));
        self.sounds.objects().for_each(|o| value(&o.into()));
        self.pointer.objects().for_each(|o| value(&o.into()));
        self.drag.iter().for_each(|d| value(&d.clip.into()));
    }

    /// Sets a variable of the main movie, as the program around it does.
    pub fn set_variable(&mut self, name: &str, value: &str) {
        let root = self.clip_object(self.stage.root);
        self.guard("a message", |vm| vm.set(&root.into(), name, value.into()).map(|()| Value::Undefined));
        self.sync();
        self.run_queue();
    }

    /// What an expression like `a.b.c` is, for tests and for looking around.
    pub fn look(&mut self, path: &str) -> String {
        let mut at: Value = self.clip_object(self.stage.root).into();
        for (i, part) in path.split('.').filter(|p| !p.is_empty()).enumerate() {
            at = self.guard("a look", |vm| {
                let v = vm.get(&at, part)?;
                let global = vm.global.into();
                if i == 0 && v.is_nothing() { vm.get(&global, part) } else { Ok(v) }
            });
        }
        let kind = self.type_of(&at);
        let text = self.text(&at).unwrap_or_default();
        format!("{kind} {text}")
    }

    /// Runs a method of the object at a path, for tests. An argument is a text, or an object of texts: `a=1;b=2`.
    pub fn poke(&mut self, path: &str, args: &[&str]) -> String {
        let (on, name) = path.rsplit_once('.').unwrap_or(("", path));
        let mut at: Value = self.clip_object(self.stage.root).into();
        for part in on.split('.').filter(|p| !p.is_empty()) {
            at = self.guard("a poke", |vm| vm.get(&at, part));
        }
        let mut list: Vec<Value> = Vec::new();
        for a in args {
            if !a.contains('=') {
                list.push((*a).into());
                continue;
            }
            let o = self.plain();
            for (name, v) in a.split(';').filter_map(|p| p.split_once('=')) {
                self.define(o, name, v, 0);
            }
            list.push(o.into());
        }
        let got = self.guard("a poke", |vm| vm.call_method(&at, name, &list));
        self.sync();
        self.run_queue();
        self.text(&got).map(|t| t.to_string()).unwrap_or_default()
    }

    fn random(&mut self) -> f64 {
        self.seed ^= self.seed << 13;
        self.seed ^= self.seed >> 7;
        self.seed ^= self.seed << 17;
        (self.seed >> 11) as f64 / (1u64 << 53) as f64
    }

    fn number_of(&mut self) -> u32 {
        self.next_number += 1;
        self.next_number - 1
    }

    /// The point of the stage that the pointer is at, in the pixels of an object.
    fn pointer_in(&self, id: Id) -> [f32; 2] {
        self.stage.place_of(id).invert().unwrap_or(Matrix::IDENTITY).apply(self.pointer.at)
    }

    fn listed(&mut self, o: Obj) -> Vec<Value> {
        if let Kind::Array(list) = &self.heap[o].kind { list.clone() } else { Vec::new() }
    }

    /// How large the scripts' world is, for tests: objects of scripts, and on the stage.
    pub fn counts(&self) -> (usize, usize) {
        (self.heap.count(), self.stage.count())
    }

    /// Paths of everything on the stage that has a name, with its frame, for tests.
    pub fn tree(&self) -> Vec<String> {
        fn walk(stage: &Stage, id: Id, level: usize, out: &mut Vec<String>) {
            let Some(o) = stage.get(id) else { return };
            let what = match &o.kind {
                On::Clip(c) => format!("clip {}/{}", c.frame + 1, c.timeline.frames.len()),
                On::Field(f) => format!("text {:?}", f.text()),
                On::Button { .. } => "button".to_string(),
                _ => return,
            };
            let [.., x, y] = o.matrix.0;
            let seen = if o.visible { "" } else { " hidden" };
            out.push(format!("{}{} {what} at {x},{y}{seen}", "  ".repeat(level), o.name.as_deref().unwrap_or("-")));
            for child in stage.children(id).into_iter().flat_map(|c| c.values()) {
                walk(stage, *child, level + 1, out);
            }
        }
        let mut out = Vec::new();
        walk(&self.stage, self.stage.root, 0, &mut out);
        out
    }

    /// Every address that has a clip waiting for it, for tests.
    pub fn is_loading(&self) -> bool {
        !self.loads.is_empty()
    }
}
