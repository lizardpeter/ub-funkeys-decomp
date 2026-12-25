//! What is on the screen: the objects that timelines and scripts have put there, and how they change from frame to frame.
//!
//! Scripts are not run here. With [`Stage::scripted`] set, everything that concerns them is noted in [`Stage::happened`], in
//! the order it happens; without it, a frame whose script starts by stopping its clip does just that.
use crate::{
    Button, Canvas, Character, Drawing, Event, Field, Font, Label, Layout, Matrix, Morph, Movie, Op, Place, Rect, Style,
    Timeline, Tint,
};
use std::{collections::BTreeMap, sync::Arc};
use swf::{BlendMode, ButtonState, Filter};

/// What to draw, in order, with later things on top.
pub enum Node {
    Draw {
        drawing: Arc<Drawing>,
        matrix: Matrix,
        tint: Tint,
    },
    /// `content` shows only where `mask` has something, however transparent.
    Mask {
        mask: Vec<Node>,
        content: Vec<Node>,
    },
    /// Drawn on its own first, then filtered, tinted and blended with what is below.
    Layer {
        content: Vec<Node>,
        filters: Arc<[Filter]>,
        tint: Tint,
        blend: BlendMode,
    },
}

/// Never means another object, even after this one is gone.
#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub struct Id {
    index: u32,
    age: u32,
}

/// Timelines count from 1. Scripts see these numbers 16384 lower.
pub type Depth = i32;

pub struct Object {
    pub movie: Arc<Movie>,
    pub parent: Option<Id>,
    pub character: u16,
    pub depth: Depth,
    pub name: Option<Arc<str>>,
    pub matrix: Matrix,
    pub tint: Tint,
    pub ratio: u16,
    /// Masks everything from here up to this depth.
    pub clip_depth: Option<Depth>,
    pub filters: Arc<[Filter]>,
    pub blend: BlendMode,
    pub visible: bool,
    /// Another object that this one shows through.
    pub mask: Option<Id>,
    /// Whether it is another object's mask, which hides it.
    pub masks: bool,
    /// Scripts have moved it, so its timeline no longer does.
    pub moved: bool,
    /// What scripts keep about it.
    pub script: Option<u32>,
    pub events: Arc<[Event]>,
    /// The frame that put it there. None if a script did.
    placed: Option<usize>,
    pub kind: Kind,
}

pub enum Kind {
    Drawing(Arc<Drawing>),
    Morph(Arc<Morph>),
    Label(Arc<Label>),
    Field(Box<Field>),
    Clip(Box<Clip>),
    Button {
        button: Arc<Button>,
        state: ButtonState,
        children: BTreeMap<Depth, Id>,
        /// Its area for the pointer, in its own pixels.
        area: Vec<(Arc<Drawing>, Matrix)>,
    },
}

pub struct Clip {
    pub timeline: Arc<Timeline>,
    /// Counts from 0.
    pub frame: usize,
    pub playing: bool,
    pub children: BTreeMap<Depth, Id>,
    pub canvas: Canvas,
}

impl Clip {
    fn playing(timeline: Arc<Timeline>) -> Kind {
        let (children, canvas) = (BTreeMap::new(), Canvas::default());
        Kind::Clip(Box::new(Clip { timeline, frame: 0, playing: true, children, canvas }))
    }
}

/// Something that scripts have to know.
pub enum Happening {
    /// Anything that can have a name was put on the stage.
    Added(Id),
    /// Something with [`Object::script`] is gone. The path is where it was.
    Removed(u32, String),
    Script(Id, Arc<[u8]>),
    Sound(Arc<Movie>, u16, Box<swf::SoundInfo>),
}

/// Finds a font to stand in for one whose letters are not in the movie.
pub type Fallback = Arc<dyn Fn(&Style) -> Option<Arc<Font>> + Send + Sync>;

pub struct Stage {
    objects: Vec<(u32, Option<Object>)>,
    free: Vec<u32>,
    pub root: Id,
    fallback: Fallback,
    pub scripted: bool,
    pub happened: Vec<Happening>,
    /// Every clip, the newest last. The newest goes first in each frame.
    order: Vec<Id>,
    unnamed: u32,
}

impl Stage {
    pub fn new(movie: Arc<Movie>, fallback: Fallback) -> Stage {
        let mut stage = Stage::waiting(movie, fallback, false);
        stage.enter(stage.root, 0);
        stage
    }

    /// A stage for scripts: nothing has happened yet, not even the first frame ([`Stage::begin`]).
    pub fn scripted(movie: Arc<Movie>, fallback: Fallback) -> Stage {
        Stage::waiting(movie, fallback, true)
    }

    fn waiting(movie: Arc<Movie>, fallback: Fallback, scripted: bool) -> Stage {
        let kind = Clip::playing(movie.root.clone());
        let root = Object {
            movie,
            parent: None,
            character: 0,
            depth: 0,
            name: None,
            matrix: Matrix::IDENTITY,
            tint: Tint::NONE,
            ratio: 0,
            clip_depth: None,
            filters: Arc::default(),
            blend: BlendMode::Normal,
            visible: true,
            mask: None,
            masks: false,
            moved: false,
            script: None,
            events: Arc::default(),
            placed: None,
            kind,
        };
        let mut stage = Stage {
            objects: Vec::new(),
            free: Vec::new(),
            root: Id { index: 0, age: 0 },
            fallback,
            scripted,
            happened: Vec::new(),
            order: Vec::new(),
            unnamed: 0,
        };
        stage.root = stage.add(root);
        stage
    }

    pub fn get(&self, id: Id) -> Option<&Object> {
        self.objects.get(id.index as usize).filter(|(age, _)| *age == id.age)?.1.as_ref()
    }

    pub fn get_mut(&mut self, id: Id) -> Option<&mut Object> {
        self.objects.get_mut(id.index as usize).filter(|(age, _)| *age == id.age)?.1.as_mut()
    }

    pub fn clip(&self, id: Id) -> Option<&Clip> {
        if let Kind::Clip(c) = &self.get(id)?.kind { Some(c) } else { None }
    }

    pub fn clip_mut(&mut self, id: Id) -> Option<&mut Clip> {
        if let Kind::Clip(c) = &mut self.get_mut(id)?.kind { Some(c) } else { None }
    }

    pub fn field(&self, id: Id) -> Option<&Field> {
        if let Kind::Field(f) = &self.get(id)?.kind { Some(f) } else { None }
    }

    pub fn field_mut(&mut self, id: Id) -> Option<&mut Field> {
        if let Kind::Field(f) = &mut self.get_mut(id)?.kind { Some(f) } else { None }
    }

    pub fn children(&self, id: Id) -> Option<&BTreeMap<Depth, Id>> {
        match &self.get(id)?.kind {
            Kind::Clip(clip) => Some(&clip.children),
            Kind::Button { children, .. } => Some(children),
            _ => None,
        }
    }

    /// How many objects there are.
    pub fn count(&self) -> usize {
        self.objects.len() - self.free.len()
    }

    /// Everything that scripts keep something about.
    pub fn tags(&self) -> impl Iterator<Item = u32> {
        self.objects.iter().filter_map(|(_, o)| o.as_ref()?.script)
    }

    /// Where an object is, from the root, with dots.
    pub fn path(&self, id: Id) -> String {
        let Some(o) = self.get(id) else { return String::new() };
        match o.parent {
            None => "_level0".to_string(),
            Some(parent) => format!("{}.{}", self.path(parent), o.name.as_deref().unwrap_or_default()),
        }
    }

    /// From an object's own pixels to the stage's.
    pub fn place_of(&self, id: Id) -> Matrix {
        let mut out = Matrix::IDENTITY;
        let mut at = Some(id);
        while let Some(o) = at.and_then(|id| self.get(id)) {
            out = out.then(&o.matrix);
            at = o.parent;
        }
        out
    }

    fn add(&mut self, object: Object) -> Id {
        let clip = matches!(object.kind, Kind::Clip(_));
        let id = if let Some(index) = self.free.pop() {
            let slot = &mut self.objects[index as usize];
            slot.1 = Some(object);
            Id { index, age: slot.0 }
        } else {
            self.objects.push((0, Some(object)));
            Id { index: self.objects.len() as u32 - 1, age: 0 }
        };
        if clip {
            self.order.push(id);
        }
        id
    }

    fn remove(&mut self, id: Id) {
        if let Some(tag) = self.get(id).and_then(|o| o.script) {
            let path = self.path(id);
            self.happened.push(Happening::Removed(tag, path));
        }
        let inside = self.children(id).cloned().unwrap_or_default();
        for child in inside.into_values() {
            self.remove(child);
        }
        let slot = &mut self.objects[id.index as usize];
        if slot.0 == id.age && slot.1.take().is_some() {
            slot.0 += 1;
            self.free.push(id.index);
        }
    }

    /// Every clip, in the order that they go in a frame.
    pub fn clips(&mut self) -> Vec<Id> {
        let mut order = std::mem::take(&mut self.order);
        order.retain(|id| self.get(*id).is_some());
        self.order = order;
        self.order.iter().rev().copied().collect()
    }

    /// Moves every clip that plays to its next frame.
    pub fn tick(&mut self) {
        // a clip that this step adds starts with the next one
        for id in self.clips() {
            self.advance(id);
        }
    }

    /// Shows the first frame.
    pub fn begin(&mut self) {
        self.enter(self.root, 0);
    }

    /// Moves a clip to its next frame, if it plays.
    pub fn advance(&mut self, id: Id) {
        let Some(clip) = self.clip(id).filter(|c| c.playing && c.timeline.frames.len() > 1) else { return };
        let next = clip.frame + 1;
        if next < clip.timeline.frames.len() {
            self.enter(id, next);
        } else {
            self.go(id, 0);
        }
    }

    /// Jumps to a frame, counted from 0. What stays on the screen from here to there is kept as it is.
    pub fn go(&mut self, id: Id, frame: usize) {
        let Some(clip) = self.clip(id) else { return };
        let timeline = clip.timeline.clone();
        let frame = frame.min(timeline.frames.len() - 1);
        if frame == clip.frame {
            return;
        }
        // Work out what each depth holds in the end, then change what is there.
        let from = if frame > clip.frame { clip.frame + 1 } else { 0 };
        let mut end: BTreeMap<u16, (Place, usize)> = BTreeMap::new();
        let mut gone = Vec::new();
        for (i, f) in timeline.frames[..=frame].iter().enumerate().skip(from) {
            for op in &f.ops {
                match op {
                    Op::Remove(depth) => {
                        end.remove(depth);
                        gone.push(*depth);
                    }
                    Op::Place(p) => match end.get_mut(&p.depth) {
                        Some((old, _)) if p.moves => merge(old, p),
                        Some(_) => {}
                        None => _ = end.insert(p.depth, ((**p).clone(), i)),
                    },
                    Op::Script(_) | Op::Sound(..) => {}
                }
            }
        }
        if from == 0 {
            // Backwards: only what the same frame puts there again may stay, and what scripts have put there.
            let old: Vec<_> = clip.children.iter().map(|(d, id)| (*d, *id)).collect();
            for (depth, child) in old {
                let stays = self.get(child).is_some_and(|o| {
                    o.placed.is_none()
                        || u16::try_from(depth)
                            .ok()
                            .and_then(|d| end.get(&d))
                            .is_some_and(|(p, placed)| Some(*placed) == o.placed && p.character == Some(o.character))
                });
                if !stays {
                    self.take(id, depth);
                }
            }
        } else {
            for depth in gone {
                self.take(id, depth.into());
            }
        }
        if let Some(clip) = self.clip_mut(id) {
            clip.frame = frame;
        }
        for (place, placed) in end.values() {
            let there = self.clip(id).is_some_and(|c| c.children.contains_key(&place.depth.into()));
            self.place(id, &Place { moves: there || place.moves, ..place.clone() }, *placed);
        }
        for op in &timeline.frames[frame].ops {
            self.effect(id, op);
        }
        self.obey(id);
    }

    /// Goes to the next frame.
    fn enter(&mut self, id: Id, frame: usize) {
        let Some(clip) = self.clip_mut(id) else { return };
        clip.frame = frame;
        let timeline = clip.timeline.clone();
        let Some(f) = timeline.frames.get(frame) else { return };
        for op in &f.ops {
            match op {
                Op::Place(p) => self.place(id, p, frame),
                Op::Remove(depth) => self.take(id, (*depth).into()),
                Op::Script(_) | Op::Sound(..) => self.effect(id, op),
            }
        }
        self.obey(id);
    }

    fn effect(&mut self, id: Id, op: &Op) {
        let Some(object) = self.get(id).filter(|_| self.scripted) else { return };
        let happening = match op {
            Op::Script(s) => Happening::Script(id, s.clone()),
            Op::Sound(character, info) => Happening::Sound(object.movie.clone(), *character, info.clone()),
            Op::Place(_) | Op::Remove(_) => return,
        };
        self.happened.push(happening);
    }

    fn obey(&mut self, id: Id) {
        let Some(object) = self.get(id).filter(|_| !self.scripted) else { return };
        let version = object.movie.version;
        let Some(clip) = self.clip_mut(id) else { return };
        let ops = clip.timeline.frames.get(clip.frame).map_or(&[][..], |f| &f.ops);
        if ops.iter().any(|op| matches!(op, Op::Script(s) if stops(s, version))) {
            clip.playing = false;
        }
    }

    /// Removes what is on a depth of a clip.
    pub fn take(&mut self, id: Id, depth: Depth) {
        if let Some(child) = self.clip_mut(id).and_then(|c| c.children.remove(&depth)) {
            self.remove(child);
        }
    }

    fn place(&mut self, id: Id, p: &Place, frame: usize) {
        let Some(movie) = self.get(id).map(|o| o.movie.clone()) else { return };
        let depth = Depth::from(p.depth);
        let old = self.clip(id).and_then(|c| c.children.get(&depth).copied());
        match (old, p.character) {
            (Some(child), character) if p.moves => {
                let Some(o) = self.get(child) else { return };
                // a clip can't become something else, and nothing else a clip
                let swap = character.filter(|c| o.character != *c && !matches!(o.kind, Kind::Clip(_)));
                if let Some(character) = swap {
                    let Some(kind) = self.make(&movie, character).filter(|k| !matches!(k, Kind::Clip(_))) else { return };
                    let inside = self.children(child).cloned().unwrap_or_default();
                    for grandchild in inside.into_values() {
                        self.remove(grandchild);
                    }
                    if let Some(o) = self.get_mut(child) {
                        (o.character, o.kind, o.placed) = (character, kind, Some(frame));
                        o.ratio = p.ratio.unwrap_or(0);
                    }
                }
                if let Some(o) = self.get_mut(child)
                    && !o.moved
                {
                    change(o, p);
                }
                if swap.is_some() {
                    self.start(child);
                }
            }
            (None, Some(character)) => {
                let Some(kind) = self.make(&movie, character) else { return };
                let name = p.name.clone();
                let child = self.put(id, movie, character, depth, name, kind, Some(frame));
                if let Some(o) = self.get_mut(child) {
                    change(o, p);
                    o.events = p.events.clone();
                }
                self.introduce(child);
                self.start(child);
            }
            // Something is there already, or there is nothing to change.
            _ => {}
        }
    }

    #[allow(clippy::too_many_arguments)]
    fn put(
        &mut self,
        parent: Id,
        movie: Arc<Movie>,
        character: u16,
        depth: Depth,
        name: Option<Arc<str>>,
        kind: Kind,
        placed: Option<usize>,
    ) -> Id {
        let named = matches!(kind, Kind::Clip(_) | Kind::Button { .. } | Kind::Field(_));
        let name = name.or_else(|| {
            named.then(|| {
                self.unnamed += 1;
                format!("instance{}", self.unnamed).into()
            })
        });
        let child = self.add(Object {
            movie,
            parent: Some(parent),
            character,
            depth,
            name,
            matrix: Matrix::IDENTITY,
            tint: Tint::NONE,
            ratio: 0,
            clip_depth: None,
            filters: Arc::default(),
            blend: BlendMode::Normal,
            visible: true,
            mask: None,
            masks: false,
            moved: false,
            script: None,
            events: Arc::default(),
            placed,
            kind,
        });
        if let Some(Kind::Clip(clip)) = self.get_mut(parent).map(|o| &mut o.kind) {
            clip.children.insert(depth, child);
        }
        child
    }

    fn introduce(&mut self, id: Id) {
        if self.scripted && matches!(self.get(id).map(|o| &o.kind), Some(Kind::Clip(_) | Kind::Button { .. } | Kind::Field(_)))
        {
            self.happened.push(Happening::Added(id));
        }
    }

    /// Puts a character of `movie` into a clip, in place of what is on that depth. Its first frame waits for
    /// [`Stage::start`], so that scripts can prepare it.
    pub fn attach(&mut self, parent: Id, movie: &Arc<Movie>, character: u16, depth: Depth, name: &str) -> Option<Id> {
        let kind = self.make(movie, character)?;
        self.clip(parent)?;
        self.take(parent, depth);
        Some(self.put(parent, movie.clone(), character, depth, Some(name.into()), kind, None))
    }

    /// Puts an empty clip into a clip.
    pub fn create(&mut self, parent: Id, depth: Depth, name: &str) -> Option<Id> {
        let movie = self.get(parent)?.movie.clone();
        self.clip(parent)?;
        self.take(parent, depth);
        let kind = Clip::playing(Movie::empty().root.clone());
        Some(self.put(parent, movie, 0, depth, Some(name.into()), kind, None))
    }

    /// Puts a new text field into a clip.
    pub fn create_field(&mut self, parent: Id, depth: Depth, name: &str, bounds: Rect) -> Option<Id> {
        let movie = self.get(parent)?.movie.clone();
        self.clip(parent)?;
        self.take(parent, depth);
        Some(self.put(parent, movie, 0, depth, Some(name.into()), Kind::Field(Box::new(Field::new(bounds))), None))
    }

    /// Moves an object to another depth of its clip, and what is there to its own.
    pub fn swap(&mut self, id: Id, to: Depth) {
        let Some((parent, from)) = self.get(id).and_then(|o| Some((o.parent?, o.depth))) else { return };
        let Some(clip) = self.clip_mut(parent).filter(|_| from != to) else { return };
        let other = clip.children.insert(to, id);
        match other {
            Some(other) => clip.children.insert(from, other),
            None => clip.children.remove(&from),
        };
        for (id, depth) in [(Some(id), to), (other, from)] {
            if let Some(o) = id.and_then(|id| self.get_mut(id)) {
                o.depth = depth;
                // from now on its timeline leaves it alone
                o.placed = None;
            }
        }
    }

    /// Replaces what is in a clip by a movie. [`Stage::start`] shows its first frame.
    pub fn load(&mut self, id: Id, movie: Arc<Movie>) {
        self.empty(id);
        if let Some(o) = self.get_mut(id) {
            o.kind = Clip::playing(movie.root.clone());
            (o.movie, o.character) = (movie, 0);
        }
    }

    /// Takes everything out of a clip.
    pub fn empty(&mut self, id: Id) {
        let inside = self.children(id).cloned().unwrap_or_default();
        for child in inside.into_values() {
            self.remove(child);
        }
        if let Some(o) = self.get_mut(id) {
            o.kind = Clip::playing(Movie::empty().root.clone());
        }
    }

    fn make(&self, movie: &Arc<Movie>, character: u16) -> Option<Kind> {
        Some(match movie.characters.get(&character)? {
            Character::Drawing(d) => Kind::Drawing(d.clone()),
            Character::Morph(m) => Kind::Morph(m.clone()),
            Character::Label(l) => Kind::Label(l.clone()),
            Character::Field(f) => Kind::Field(Box::new((**f).clone())),
            Character::Clip(t) => Clip::playing(t.clone()),
            Character::Button(b) => {
                let mut area = Vec::new();
                for r in b.records.iter().filter(|r| r.states.contains(ButtonState::HIT_TEST)) {
                    outline(movie, r.character, &r.matrix, &mut area);
                }
                Kind::Button { button: b.clone(), state: ButtonState::UP, children: BTreeMap::new(), area }
            }
            Character::Bitmap(_) | Character::Font(_) | Character::Sound(_) => return None,
        })
    }

    /// Shows the first frame of a new object.
    pub fn start(&mut self, id: Id) {
        match self.get(id).map(|o| &o.kind) {
            Some(Kind::Clip(_)) => self.enter(id, 0),
            Some(Kind::Button { state, .. }) => self.press(id, *state),
            _ => {}
        }
    }

    /// Shows a button in another state.
    pub fn press(&mut self, id: Id, to: ButtonState) {
        let Some(object) = self.get_mut(id) else { return };
        let movie = object.movie.clone();
        let Kind::Button { button, state, children, .. } = &mut object.kind else { return };
        *state = to;
        let (button, old) = (button.clone(), std::mem::take(children));
        for child in old.into_values() {
            self.remove(child);
        }
        for r in button.records.iter().filter(|r| r.states.intersects(to)) {
            let Some(kind) = self.make(&movie, r.character) else { continue };
            let depth = r.depth.into();
            let child = self.put(id, movie.clone(), r.character, depth, None, kind, Some(0));
            if let Some(o) = self.get_mut(child) {
                (o.matrix, o.tint, o.filters, o.blend) = (r.matrix, r.tint, r.filters.clone(), r.blend);
            }
            if let Some(Kind::Button { children, .. }) = self.get_mut(id).map(|o| &mut o.kind) {
                children.insert(depth, child);
            }
            self.introduce(child);
            self.start(child);
        }
    }

    /// Finds the font for a look of text in a movie.
    pub fn font(&self, movie: &Movie, style: &Style, own: Option<&Arc<Font>>) -> Option<Arc<Font>> {
        let face = if style.face.is_empty() { own.map_or("", |f| &f.name) } else { &style.face };
        let named = || Style { face: face.to_string(), ..style.clone() };
        movie.font(face, style.bold, style.italic).cloned().or_else(|| (self.fallback)(&named()))
    }

    /// The letters of a text field in their places.
    pub fn layout(&self, id: Id) -> Option<&Layout> {
        let o = self.get(id)?;
        let Kind::Field(f) = &o.kind else { return None };
        Some(f.layout(&|s| self.font(&o.movie, s, f.font.as_ref())))
    }

    /// The box around an object and everything in it, after `matrix`.
    pub fn bounds(&self, id: Id, matrix: &Matrix) -> Rect {
        let Some(o) = self.get(id) else { return Rect::EMPTY };
        match &o.kind {
            Kind::Drawing(d) => d.bounds.through(matrix),
            Kind::Morph(m) => m.at(o.ratio).bounds.through(matrix),
            Kind::Label(l) => l.bounds.through(matrix),
            Kind::Field(_) => self.layout(id).map_or(Rect::EMPTY, |l| l.bounds.through(matrix)),
            Kind::Clip(_) | Kind::Button { .. } => {
                let canvas = self.clip(id).and_then(|c| c.canvas.drawing()).map_or(Rect::EMPTY, |d| d.bounds.through(matrix));
                self.children(id).into_iter().flat_map(|c| c.values()).fold(canvas, |all, child| {
                    let Some(c) = self.get(*child) else { return all };
                    all.union(&self.bounds(*child, &c.matrix.then(matrix)))
                })
            }
        }
    }

    /// Whether an object has something at a point of its own pixels.
    pub fn covers(&self, id: Id, at: [f32; 2]) -> bool {
        let Some(o) = self.get(id) else { return false };
        match &o.kind {
            Kind::Drawing(d) => d.hit(at),
            Kind::Morph(m) => m.at(o.ratio).hit(at),
            Kind::Label(l) => l.bounds.contains(at),
            Kind::Field(_) => self.layout(id).is_some_and(|l| l.bounds.contains(at)),
            Kind::Button { area, .. } => area.iter().any(|(d, m)| m.invert().is_some_and(|m| d.hit(m.apply(at)))),
            Kind::Clip(clip) => {
                if clip.canvas.drawing().is_some_and(|d| d.hit(at)) {
                    return true;
                }
                let inside = |id: Id| {
                    let place = self.get(id).and_then(|o| o.matrix.invert());
                    place.is_some_and(|m| self.covers(id, m.apply(at)))
                };
                let mut masks: Vec<(Depth, Id)> = Vec::new();
                clip.children.iter().any(|(depth, child)| {
                    let Some(c) = self.get(*child) else { return false };
                    masks.retain(|(to, _)| to >= depth);
                    if let Some(to) = c.clip_depth {
                        masks.push((to, *child));
                        return false;
                    }
                    c.visible && inside(*child) && masks.iter().all(|(_, m)| inside(*m))
                })
            }
        }
    }

    /// The topmost object under a point that the pointer means something to. `reacts` says so for clips, buttons and fields;
    /// `at` is in the pixels of the parent of `id`.
    pub fn find(&self, id: Id, at: [f32; 2], reacts: &dyn Fn(Id, &Object) -> bool) -> Option<Id> {
        let o = self.get(id).filter(|o| o.visible && !o.masks)?;
        let here = o.matrix.invert()?.apply(at);
        if let Some(mask) = o.mask.filter(|m| self.get(*m).is_some()) {
            let place = o.parent.map_or(Matrix::IDENTITY, |p| self.place_of(p));
            let to = place.then(&self.place_of(mask).invert()?).apply(at);
            if !self.covers(mask, to) {
                return None;
            }
        }
        match &o.kind {
            Kind::Button { .. } | Kind::Field(_) => (reacts(id, o) && self.covers(id, here)).then_some(id),
            Kind::Clip(clip) => {
                // a clip that reacts takes everything in it for its own
                if reacts(id, o) {
                    return self.covers(id, here).then_some(id);
                }
                let list: Vec<_> = clip.children.iter().filter_map(|(d, id)| Some((*d, *id, self.get(*id)?))).collect();
                let masks: Vec<_> = list.iter().filter_map(|(d, id, o)| Some((*d, o.clip_depth?, *id))).collect();
                list.iter().rev().filter(|(_, _, o)| o.clip_depth.is_none()).find_map(|(depth, id, _)| {
                    let shown = masks.iter().filter(|(from, to, _)| from < depth && depth <= to).all(|(_, _, mask)| {
                        let place = self.get(*mask).and_then(|o| o.matrix.invert());
                        place.is_some_and(|m| self.covers(*mask, m.apply(here)))
                    });
                    if shown { self.find(*id, here, reacts) } else { None }
                })
            }
            _ => None,
        }
    }

    /// The button under a point of the stage, looking through everything that isn't one.
    pub fn button_at(&self, at: [f32; 2]) -> Option<Id> {
        self.find(self.root, at, &|_, o| matches!(o.kind, Kind::Button { .. }))
    }

    pub fn scene(&self) -> Vec<Node> {
        let mut out = Vec::new();
        self.draw(self.root, &Matrix::IDENTITY, &Tint::NONE, false, &mut out);
        out
    }

    /// What one object shows, with `matrix` in the place of its own, whether it is visible or not.
    pub fn part(&self, id: Id, matrix: &Matrix) -> Vec<Node> {
        let mut out = Vec::new();
        if let Some(o) = self.get(id) {
            self.draw_inside(id, o, matrix, &Tint::NONE, false, &mut out);
        }
        out
    }

    fn draw(&self, id: Id, matrix: &Matrix, tint: &Tint, masking: bool, out: &mut Vec<Node>) {
        let Some(o) = self.get(id).filter(|o| (o.visible && !o.masks) || masking) else { return };
        if !masking && let Some(mask) = o.mask.filter(|m| self.get(*m).is_some()) {
            let (mut shape, mut content) = (Vec::new(), Vec::new());
            let place = self.get(mask).and_then(|m| m.parent).map_or(Matrix::IDENTITY, |p| self.place_of(p));
            self.draw(mask, &place, &Tint::NONE, true, &mut shape);
            self.draw_whole(id, o, matrix, tint, masking, &mut content);
            if !content.is_empty() {
                out.push(Node::Mask { mask: shape, content });
            }
            return;
        }
        self.draw_whole(id, o, matrix, tint, masking, out);
    }

    fn draw_whole(&self, id: Id, o: &Object, matrix: &Matrix, tint: &Tint, masking: bool, out: &mut Vec<Node>) {
        let matrix = o.matrix.then(matrix);
        let tint = o.tint.then(tint);
        if !masking && tint.hides() {
            return;
        }
        if !masking && (!o.filters.is_empty() || !matches!(o.blend, BlendMode::Normal)) {
            // Filters see the object's own colours; other layers are tinted piece by piece, like everything else.
            let (inner, outer) = if o.filters.is_empty() { (tint, Tint::NONE) } else { (Tint::NONE, tint) };
            let mut content = Vec::new();
            self.draw_inside(id, o, &matrix, &inner, masking, &mut content);
            if !content.is_empty() {
                out.push(Node::Layer { content, filters: o.filters.clone(), tint: outer, blend: o.blend });
            }
            return;
        }
        self.draw_inside(id, o, &matrix, &tint, masking, out);
    }

    fn draw_inside(&self, id: Id, o: &Object, matrix: &Matrix, tint: &Tint, masking: bool, out: &mut Vec<Node>) {
        let mut draw = |d: &Arc<Drawing>| out.push(Node::Draw { drawing: d.clone(), matrix: *matrix, tint: *tint });
        match &o.kind {
            Kind::Drawing(d) => draw(d),
            Kind::Morph(m) => draw(&m.at(o.ratio)),
            Kind::Label(l) => out.extend(l.letters.iter().map(|l| l.node(matrix, tint))),
            Kind::Field(_) => {
                let Some(l) = self.layout(id) else { return };
                l.back.iter().for_each(&mut draw);
                l.front.iter().for_each(&mut draw);
                out.extend(l.letters.iter().map(|l| l.node(matrix, tint)));
            }
            Kind::Clip(_) | Kind::Button { .. } => {
                if let Some(d) = self.clip(id).and_then(|c| c.canvas.drawing()) {
                    draw(d);
                }
                let list: Vec<_> = self.children(id).into_iter().flatten().map(|(d, id)| (*d, *id)).collect();
                self.draw_list(&list, matrix, tint, masking, out);
            }
        }
    }

    fn draw_list(&self, mut list: &[(Depth, Id)], matrix: &Matrix, tint: &Tint, masking: bool, out: &mut Vec<Node>) {
        while let Some(((_, id), rest)) = list.split_first() {
            list = rest;
            let Some(top) = self.get(*id).and_then(|o| o.clip_depth) else {
                self.draw(*id, matrix, tint, masking, out);
                continue;
            };
            let (inside, after) = list.split_at(list.partition_point(|(depth, _)| *depth <= top));
            list = after;
            let (mut mask, mut content) = (Vec::new(), Vec::new());
            self.draw(*id, matrix, &Tint::NONE, true, &mut mask);
            self.draw_list(inside, matrix, tint, masking, &mut content);
            if !content.is_empty() {
                out.push(Node::Mask { mask, content });
            }
        }
    }
}

/// The box around some nodes, without what filters add.
pub fn bounds(nodes: &[Node]) -> Rect {
    nodes.iter().fold(Rect::EMPTY, |all, node| {
        all.union(&match node {
            Node::Draw { drawing, matrix, .. } => drawing.bounds.through(matrix),
            Node::Mask { mask, content } => {
                let r = bounds(mask).intersect(&bounds(content));
                if r.is_empty() { Rect::EMPTY } else { r }
            }
            Node::Layer { content, .. } => bounds(content),
        })
    })
}

/// Everything that a character shows in its first frame.
fn outline(movie: &Movie, character: u16, matrix: &Matrix, out: &mut Vec<(Arc<Drawing>, Matrix)>) {
    let mut block = |r: Rect| {
        let paint = crate::text::block(r, [255; 4], None);
        out.push((Arc::new(Drawing::new(vec![paint])), *matrix));
    };
    match movie.characters.get(&character) {
        Some(Character::Drawing(d)) => out.push((d.clone(), *matrix)),
        Some(Character::Morph(m)) => out.push((m.at(0), *matrix)),
        Some(Character::Label(l)) => block(l.bounds),
        Some(Character::Field(f)) => block(f.bounds),
        Some(Character::Clip(t)) => {
            for op in t.frames.iter().take(1).flat_map(|f| &f.ops) {
                if let Op::Place(p) = op
                    && let Some(c) = p.character
                {
                    outline(movie, c, &p.matrix.unwrap_or_default().then(matrix), out);
                }
            }
        }
        _ => {}
    }
}

fn change(o: &mut Object, p: &Place) {
    o.matrix = p.matrix.unwrap_or(o.matrix);
    o.tint = p.tint.unwrap_or(o.tint);
    o.ratio = p.ratio.unwrap_or(o.ratio);
    o.clip_depth = p.clip_depth.map(Depth::from).or(o.clip_depth);
    o.blend = p.blend.unwrap_or(o.blend);
    o.visible = p.visible.unwrap_or(o.visible);
    if let Some(filters) = &p.filters {
        o.filters = filters.clone();
    }
}

fn merge(old: &mut Place, p: &Place) {
    old.character = p.character.or(old.character);
    old.matrix = p.matrix.or(old.matrix);
    old.tint = p.tint.or(old.tint);
    old.ratio = p.ratio.or(old.ratio);
    old.clip_depth = p.clip_depth.or(old.clip_depth);
    old.blend = p.blend.or(old.blend);
    old.visible = p.visible.or(old.visible);
    old.filters = p.filters.clone().or(old.filters.take());
    old.name = p.name.clone().or(old.name.take());
}

/// Whether a script stops its clip before it decides anything.
fn stops(script: &[u8], version: u8) -> bool {
    use swf::avm1::types::Action;
    let mut reader = swf::avm1::read::Reader::new(script, version);
    while let Ok(action) = reader.read_action() {
        match action {
            Action::Stop => return true,
            Action::End | Action::If(_) | Action::Jump(_) => return false,
            _ => {}
        }
    }
    false
}
