//! `Sound`, and the sounds of timelines and buttons. Here only what plays when; the program around makes it heard.
use crate::{
    Asked, LoadKind, Vm,
    globals::keep,
    heap::Kind,
    run::Res,
    value::{Obj, Value},
};
use funkeys_movie::{Character, swf};
use rustc_hash::FxHashMap;
use std::sync::Arc;

#[derive(Clone)]
pub enum Source {
    /// Inside of a movie.
    Movie(Arc<funkeys_movie::Sound>),
    /// An MP3 file.
    File(Arc<[u8]>),
}

impl std::fmt::Debug for Source {
    fn fmt(&self, f: &mut std::fmt::Formatter) -> std::fmt::Result {
        match self {
            Source::Movie(s) => write!(f, "{:?}, {} samples", s.format, s.samples),
            Source::File(d) => write!(f, "file, {} bytes", d.len()),
        }
    }
}

#[derive(Debug)]
pub enum SoundAsked {
    Start {
        voice: u32,
        source: Source,
        /// Where to begin, in seconds, each time round.
        from: f64,
        loops: u32,
        /// Left and right, 1 for as recorded.
        volume: [f32; 2],
    },
    Volume(u32, [f32; 2]),
    Stop(u32),
}

/// What a `Sound` object holds.
#[derive(Default)]
pub struct Sound {
    /// The clip whose sounds it controls. None for all sounds.
    pub target: Option<Obj>,
    source: Option<Source>,
    /// The name it was attached by.
    name: String,
    voice: Option<u32>,
    streams: bool,
}

struct Voice {
    id: u32,
    object: Option<Obj>,
    target: Option<Obj>,
    name: String,
    character: u16,
    started: f64,
    from: f64,
    length: f64,
    loops: u32,
}

/// Volume and balance, both up to 100.
#[derive(Clone, Copy)]
struct Level(f64, f64);

#[derive(Default)]
pub struct Playing {
    voices: Vec<Voice>,
    levels: FxHashMap<Option<Obj>, Level>,
}

impl Playing {
    pub fn objects(&self) -> impl Iterator<Item = Obj> {
        let of = |v: &Voice| [v.object, v.target].into_iter().flatten();
        self.voices.iter().flat_map(of).chain(self.levels.keys().copied().flatten())
    }
}

/// Seconds that a source plays.
fn length(source: &Source) -> f64 {
    match source {
        Source::Movie(s) => f64::from(s.samples) / f64::from(s.format.sample_rate.max(1)),
        Source::File(data) => mp3_length(data),
    }
}

/// Adds up the frames of an MP3 file.
fn mp3_length(data: &[u8]) -> f64 {
    let mut at = 0;
    if data.starts_with(b"ID3") && data.len() > 10 {
        at = 10 + data[6..10].iter().fold(0, |n, b| n << 7 | usize::from(b & 127));
    }
    let mut seconds = 0.0;
    while let Some([a, b, c, _]) = data.get(at..at + 4).and_then(|h| <[u8; 4]>::try_from(h).ok()) {
        let (version, layer) = (b >> 3 & 3, b >> 1 & 3);
        let (rate, frequency) = (usize::from(c >> 4), usize::from(c >> 2 & 3));
        if a != 0xFF || b & 0xE0 != 0xE0 || layer != 1 || version == 1 || rate == 0 || rate == 15 || frequency == 3 {
            at += 1;
            continue;
        }
        let first = version == 3;
        let kilobits = if first {
            [0, 32, 40, 48, 56, 64, 80, 96, 112, 128, 160, 192, 224, 256, 320][rate]
        } else {
            [0, 8, 16, 24, 32, 40, 48, 56, 64, 80, 96, 112, 128, 144, 160][rate]
        };
        let hertz = [44100, 48000, 32000][frequency] >> [2, 0, 1, 0][usize::from(version)];
        let samples = if first { 1152 } else { 576 };
        seconds += f64::from(samples) / f64::from(hertz);
        at += (samples / 8 * kilobits * 1000 / hertz) as usize + usize::from(c >> 1 & 1);
    }
    seconds
}

impl Vm {
    fn sound(&mut self, v: &Value) -> Option<&mut Sound> {
        if let Kind::Sound(s) = &mut self.heap[v.object()?].kind { Some(s) } else { None }
    }

    /// What a voice is heard at: the levels of its clip, of every clip around it and of everything.
    fn volume(&self, target: Option<Obj>) -> [f32; 2] {
        let mut out = [1.0, 1.0];
        let mut add = |level: Option<&Level>| {
            if let Some(Level(volume, pan)) = level {
                out[0] *= volume / 100.0 * (1.0 - pan / 100.0).clamp(0.0, 1.0);
                out[1] *= volume / 100.0 * (1.0 + pan / 100.0).clamp(0.0, 1.0);
            }
        };
        add(self.sounds.levels.get(&None));
        let mut at = target.and_then(|t| self.live(t));
        if at.is_none() {
            add(target.and_then(|t| self.sounds.levels.get(&Some(t))));
        }
        while let Some(o) = at.and_then(|id| self.stage.get(id)) {
            add(o.script.and_then(|t| self.sounds.levels.get(&Some(Obj(t)))));
            at = o.parent;
        }
        out.map(|v| v as f32)
    }

    fn set_level(&mut self, target: Option<Obj>, change: impl Fn(&mut Level)) {
        change(self.sounds.levels.entry(target).or_insert(Level(100.0, 0.0)));
        for i in 0..self.sounds.voices.len() {
            let (id, target) = (self.sounds.voices[i].id, self.sounds.voices[i].target);
            let volume = self.volume(target);
            self.asked.push(Asked::Sound(SoundAsked::Volume(id, volume)));
        }
    }

    fn start_voice(&mut self, voice: Voice, source: Source) {
        let volume = self.volume(voice.target);
        let (from, loops) = (voice.from, voice.loops);
        self.asked.push(Asked::Sound(SoundAsked::Start { voice: voice.id, source, from, loops, volume }));
        self.sounds.voices.push(voice);
    }

    fn stop_voices(&mut self, which: impl Fn(&Voice) -> bool) {
        let asked = &mut self.asked;
        self.sounds.voices.retain(|v| {
            let stop = which(v);
            if stop {
                asked.push(Asked::Sound(SoundAsked::Stop(v.id)));
            }
            !stop
        });
    }

    pub fn stop_sounds(&mut self) {
        self.stop_voices(|_| true);
    }

    /// A sound of a timeline or a button.
    pub fn timeline_sound(&mut self, sound: Arc<funkeys_movie::Sound>, character: u16, info: &swf::SoundInfo) {
        match info.event {
            swf::SoundEvent::Stop => return self.stop_voices(|v| v.character == character),
            swf::SoundEvent::Start if self.sounds.voices.iter().any(|v| v.character == character) => return,
            _ => {}
        }
        let source = Source::Movie(sound);
        let from = f64::from(info.in_sample.unwrap_or(0)) / 44100.0;
        let id = self.number_of();
        let loops = u32::from(info.num_loops).max(1);
        let (length, started) = (length(&source), self.time);
        let name = String::new();
        self.start_voice(Voice { id, object: None, target: None, name, character, started, from, length, loops }, source);
    }

    /// Tells the scripts about sounds that have ended.
    pub fn finish_sounds(&mut self) {
        let now = self.time;
        let mut ended = Vec::new();
        self.sounds.voices.retain(|v| {
            let over = now - v.started >= (v.length - v.from).max(0.0) * 1000.0 * f64::from(v.loops);
            if over {
                ended.extend(v.object);
            }
            !over
        });
        for o in ended {
            self.later(o, "onSoundComplete", Vec::new());
        }
        self.run_queue();
    }

    pub fn sound_get(&mut self, o: Obj, name: &str) -> Option<Value> {
        if !matches!(name, "position" | "duration") {
            return None;
        }
        let now = self.time;
        let s = self.sound(&o.into())?;
        let (voice, long) = (s.voice, s.source.as_ref().map(length));
        if name == "duration" {
            return Some(long.map_or(Value::Undefined, |l| (l * 1000.0).round().into()));
        }
        let v = self.sounds.voices.iter().find(|v| Some(v.id) == voice);
        Some(match v {
            Some(v) => (v.from * 1000.0 + (now - v.started) % ((v.length - v.from).max(0.001) * 1000.0)).round().into(),
            None => 0.into(),
        })
    }

    pub(crate) fn sound_loaded(&mut self, o: Obj, file: Result<Vec<u8>, String>) {
        let on = o.into();
        let good = file.is_ok();
        let mut play = false;
        if let (Ok(file), Some(s)) = (file, self.sound(&on)) {
            s.source = Some(Source::File(file.into()));
            play = s.streams;
        }
        if play {
            self.guard("a streaming sound", |vm| start(vm, &on, &[]));
        }
        self.guard("onLoad", |vm| vm.call_method(&on, "onLoad", &[good.into()]));
    }

    pub fn sound_class(&mut self) {
        let (g, p) = (self.global, self.protos.sound);
        self.class(
            g,
            "Sound",
            p,
            |_, _, _| Ok(Value::Undefined),
            |vm, this, args| {
                let base = vm.base;
                let target = match args.first() {
                    None | Some(Value::Undefined | Value::Null) => None,
                    Some(Value::Object(o)) => Some(*o),
                    Some(v) => {
                        let path = vm.text(v)?;
                        vm.resolve_clip(base, &path)?
                    }
                };
                keep(vm, this, Kind::Sound(Box::new(Sound { target, ..Sound::default() })))
            },
        );
        self.method(p, "attachSound", |vm, this, args| {
            let name = vm.arg_text(args, 0)?;
            let base = vm.base;
            let target = vm.sound(this).and_then(|s| s.target);
            // Flash looks in the movie of the clip that it controls
            let find = |vm: &Vm, o: Obj| {
                let movie = &vm.stage.get(vm.live(o)?)?.movie;
                let id = movie.exported(&name)?;
                if let Character::Sound(s) = movie.characters.get(&id)? { Some(s.clone()) } else { None }
            };
            let found = target.and_then(|t| find(vm, t)).or_else(|| find(vm, base));
            if found.is_none() {
                vm.trace(&format!("no sound is called {name}"));
            }
            if let Some(s) = vm.sound(this) {
                (s.source, s.name) = (found.map(Source::Movie), name.to_string());
            }
            Ok(Value::Undefined)
        });
        self.method(p, "loadSound", |vm, this, args| {
            let url = vm.arg_text(args, 0)?;
            let streams = args.get(1).is_some_and(|v| vm.truth(v));
            if let Some(s) = vm.sound(this) {
                (s.streams, s.source) = (streams, None);
            }
            if let Some(o) = this.object() {
                vm.load(o, LoadKind::Sound, &url, None);
            }
            Ok(Value::Undefined)
        });
        self.method(p, "start", start);
        self.method(p, "stop", |vm, this, args| {
            let name = if args.is_empty() { None } else { Some(vm.arg_text(args, 0)?) };
            let Some(s) = vm.sound(this) else { return Ok(Value::Undefined) };
            let (target, own) = (s.target, this.object());
            match (name, target) {
                (Some(n), _) => vm.stop_voices(|v| v.target == target && v.name == *n),
                (None, Some(_)) => vm.stop_voices(|v| v.target == target),
                (None, None) => vm.stop_voices(|v| v.object == own || v.object.is_none()),
            }
            Ok(Value::Undefined)
        });
        self.method(p, "setVolume", |vm, this, args| {
            let n = vm.arg_number(args, 0)?;
            let target = vm.sound(this).and_then(|s| s.target);
            if n.is_finite() {
                vm.set_level(target, |l| l.0 = n);
            }
            Ok(Value::Undefined)
        });
        self.method(p, "setPan", |vm, this, args| {
            let n = vm.arg_number(args, 0)?;
            let target = vm.sound(this).and_then(|s| s.target);
            if n.is_finite() {
                vm.set_level(target, |l| l.1 = n);
            }
            Ok(Value::Undefined)
        });
        self.method(p, "getVolume", |vm, this, _| Ok(level(vm, this).0.into()));
        self.method(p, "getPan", |vm, this, _| Ok(level(vm, this).1.into()));
        for name in ["getBytesLoaded", "getBytesTotal"] {
            self.method(p, name, |vm, this, _| {
                Ok(match vm.sound(this).and_then(|s| s.source.as_ref()) {
                    Some(Source::Movie(s)) => s.data.len().into(),
                    Some(Source::File(d)) => d.len().into(),
                    None => 0.into(),
                })
            });
        }
        self.method(p, "setTransform", |_, _, _| Ok(Value::Undefined));
    }
}

fn level(vm: &mut Vm, this: &Value) -> Level {
    let target = vm.sound(this).and_then(|s| s.target);
    vm.sounds.levels.get(&target).copied().unwrap_or(Level(100.0, 0.0))
}

fn start(vm: &mut Vm, this: &Value, args: &[Value]) -> Res {
    let from = vm.arg_number(args, 0)?;
    let from = if from.is_finite() { from.max(0.0) } else { 0.0 };
    let loops = vm.arg_number(args, 1)?;
    let loops = if loops.is_finite() { loops.clamp(1.0, 1e6) as u32 } else { 1 };
    let id = vm.number_of();
    let started = vm.time;
    let Some(s) = vm.sound(this) else { return Ok(Value::Undefined) };
    let Some(source) = s.source.clone() else { return Ok(Value::Undefined) };
    s.voice = Some(id);
    let (target, name, object) = (s.target, s.name.clone(), this.object());
    let length = length(&source);
    vm.start_voice(Voice { id, object, target, name, character: 0, started, from, length, loops }, source);
    Ok(Value::Undefined)
}
