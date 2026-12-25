//! The objects of the scripts. Those that nothing leads to any more are thrown away between frames.
use crate::{
    Native, Vm,
    code::Function,
    value::{Obj, Text, Value},
    xml::Node,
};
use funkeys_movie::Id;
use indexmap::IndexMap;
use rustc_hash::FxBuildHasher;
use std::rc::Rc;

pub const HIDDEN: u8 = 1;
pub const KEPT: u8 = 2;
pub const FIXED: u8 = 4;

#[derive(Clone, Debug)]
pub enum Slot {
    Value(Value),
    /// Read and written through functions.
    Virtual(Obj, Option<Obj>),
}

#[derive(Clone, Debug)]
pub struct Prop {
    pub slot: Slot,
    pub flags: u8,
}

pub enum Kind {
    Plain,
    Array(Vec<Value>),
    Function(Rc<Function>),
    Native(NativeFunction),
    /// Something on the stage, and where it was when it was last there.
    Clip(Id, Text),
    /// A simple value made into an object.
    Boxed(Value),
    /// Milliseconds since 1970, UTC.
    Date(f64),
    Xml(Box<Node>),
    /// `super`: whose object it is, and the object that the running function was found on.
    Super(Value, Obj),
    Sound(Box<crate::sound::Sound>),
    Bitmap(Box<crate::bitmap::Canvas>),
}

#[derive(Clone, Copy)]
pub struct NativeFunction {
    pub call: Native,
    /// For `new` and `super(...)`: prepares the object that is there.
    pub make: Option<Native>,
}

type Props = IndexMap<Text, Prop, FxBuildHasher>;

pub struct Object {
    pub proto: Option<Obj>,
    /// In the order they were made.
    pub props: Props,
    pub kind: Kind,
    /// Functions that are asked before a property changes.
    pub watched: Vec<(Text, Value, Value)>,
}

impl Object {
    pub fn new(proto: Option<Obj>, kind: Kind) -> Object {
        Object { proto, props: Props::default(), kind, watched: Vec::new() }
    }
}

#[derive(Default)]
pub struct Heap {
    slots: Vec<Option<Object>>,
    free: Vec<u32>,
    /// How many to have before looking for some to throw away.
    limit: usize,
}

impl std::ops::Index<Obj> for Heap {
    type Output = Object;

    fn index(&self, o: Obj) -> &Object {
        self.slots[o.0 as usize].as_ref().expect("an object that is in use")
    }
}

impl std::ops::IndexMut<Obj> for Heap {
    fn index_mut(&mut self, o: Obj) -> &mut Object {
        self.slots[o.0 as usize].as_mut().expect("an object that is in use")
    }
}

impl Heap {
    pub fn add(&mut self, object: Object) -> Obj {
        if let Some(i) = self.free.pop() {
            self.slots[i as usize] = Some(object);
            return Obj(i);
        }
        self.slots.push(Some(object));
        Obj(self.slots.len() as u32 - 1)
    }

    pub fn count(&self) -> usize {
        self.slots.len() - self.free.len()
    }

    pub fn is_full(&self) -> bool {
        self.count() > self.limit.max(20_000)
    }
}

/// Finds everything that can still be reached.
struct Marker<'a> {
    slots: &'a [Option<Object>],
    seen: Vec<bool>,
    todo: Vec<Obj>,
}

impl Marker<'_> {
    fn object(&mut self, o: Obj) {
        if !std::mem::replace(&mut self.seen[o.0 as usize], true) {
            self.todo.push(o);
        }
    }

    fn value(&mut self, v: &Value) {
        if let Value::Object(o) = v {
            self.object(*o);
        }
    }

    fn finish(&mut self) {
        while let Some(o) = self.todo.pop() {
            let slots = self.slots;
            let Some(object) = &slots[o.0 as usize] else { continue };
            object.proto.iter().for_each(|o| self.object(*o));
            for p in object.props.values() {
                match &p.slot {
                    Slot::Value(v) => self.value(v),
                    Slot::Virtual(get, set) => {
                        self.object(*get);
                        set.iter().for_each(|o| self.object(*o));
                    }
                }
            }
            for (_, f, data) in &object.watched {
                self.value(f);
                self.value(data);
            }
            match &object.kind {
                Kind::Array(list) => list.iter().for_each(|v| self.value(v)),
                Kind::Function(f) => {
                    self.object(f.base);
                    let mut scope = Some(&f.scope);
                    while let Some(s) = scope {
                        self.object(s.object);
                        scope = s.parent.as_ref();
                    }
                }
                Kind::Boxed(v) => self.value(v),
                Kind::Super(this, home) => {
                    self.value(this);
                    self.object(*home);
                }
                Kind::Xml(n) => {
                    n.parent.iter().chain(&n.attributes).chain(&n.list).chain(&n.children).for_each(|o| self.object(*o));
                }
                Kind::Sound(s) => s.target.iter().for_each(|o| self.object(*o)),
                Kind::Plain | Kind::Native(_) | Kind::Clip(..) | Kind::Date(_) | Kind::Bitmap(_) => {}
            }
        }
    }
}

impl Vm {
    /// Throws away what nothing leads to. Only while no script runs.
    pub fn collect(&mut self) {
        let mut roots = Vec::new();
        self.roots(&mut |o| roots.push(o));
        let mut m = Marker { seen: vec![false; self.heap.slots.len()], slots: &self.heap.slots, todo: Vec::new() };
        roots.into_iter().for_each(|o| m.object(o));
        self.stage.tags().for_each(|t| m.object(Obj(t)));
        m.finish();
        let seen = m.seen;
        for (i, slot) in self.heap.slots.iter_mut().enumerate() {
            if !seen[i] && slot.take().is_some() {
                self.heap.free.push(i as u32);
            }
        }
        self.heap.limit = self.heap.count() * 2;
    }
}
