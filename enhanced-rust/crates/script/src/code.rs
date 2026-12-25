//! Scripts, decoded once from the movies' bytes.
use crate::value::{Obj, Text, Value};
use funkeys_movie::{
    Movie,
    swf::avm1::types::{Action, CatchVar, FunctionFlags, Value as Constant},
};
use std::{rc::Rc, sync::Arc};

/// Where names are looked up: innermost first.
pub struct Scope {
    pub object: Obj,
    pub parent: Option<Rc<Scope>>,
    /// Made by `with`, so new variables don't go here.
    pub with: bool,
}

/// The movie that a script comes from.
pub struct Home {
    pub movie: Arc<Movie>,
    pub version: u8,
}

/// A function together with where it was made.
pub struct Function {
    pub body: Rc<Body>,
    pub scope: Rc<Scope>,
    /// The clip that it belongs to.
    pub base: Obj,
}

pub struct Body {
    pub name: Text,
    /// With the register that each goes to; 0 for a variable.
    pub params: Vec<(Text, u8)>,
    pub registers: u8,
    pub flags: FunctionFlags,
    pub code: Rc<Code>,
}

pub struct Code {
    pub ops: Vec<Op>,
    /// Where each op is in the script, to find where jumps go.
    offsets: Vec<u32>,
    pub home: Rc<Home>,
}

impl Code {
    /// The op at a place in the script. None if that is outside of this piece.
    pub fn find(&self, offset: u32) -> Option<usize> {
        if self.offsets.last() == Some(&offset) {
            return Some(self.ops.len());
        }
        let i = self.offsets.partition_point(|o| *o < offset);
        (self.offsets.get(i) == Some(&offset)).then_some(i)
    }
}

pub enum Op {
    Push(Value),
    PushRegister(u8),
    Store(u8),
    /// To an op of this piece, or to a place outside of it.
    Jump(Target),
    If(Target),
    Function(Rc<Body>),
    With(Rc<Code>),
    Try(Box<Try>),
    GotoFrame(u16),
    GotoLabel(Text),
    Goto2 {
        play: bool,
        offset: u16,
    },
    SetTarget(Text),
    GetUrl(Text, Text),
    /// Whether it loads into a clip, and whether it reads variables.
    GetUrl2(bool, bool),
    Simple(Simple),
}

#[derive(Clone, Copy)]
pub enum Target {
    Here(usize),
    Outside(u32),
}

pub struct Try {
    pub body: Rc<Code>,
    pub catch: Option<(Catch, Rc<Code>)>,
    pub finally: Option<Rc<Code>>,
}

pub enum Catch {
    Variable(Text),
    Register(u8),
}

macro_rules! simple {
    ($($name:ident),* $(,)?) => {
        /// Ops without anything of their own.
        #[derive(Clone, Copy, Debug)]
        pub enum Simple { $($name),* }

        impl Simple {
            fn from(action: &Action) -> Option<Simple> {
                Some(match action { $(Action::$name => Simple::$name,)* _ => return None })
            }
        }
    };
}

simple!(
    Add,
    Add2,
    And,
    AsciiToChar,
    BitAnd,
    BitLShift,
    BitOr,
    BitRShift,
    BitURShift,
    BitXor,
    Call,
    CallFunction,
    CallMethod,
    CastOp,
    CharToAscii,
    CloneSprite,
    Decrement,
    DefineLocal,
    DefineLocal2,
    Delete,
    Delete2,
    Divide,
    EndDrag,
    Enumerate,
    Enumerate2,
    Equals,
    Equals2,
    Extends,
    GetMember,
    GetProperty,
    GetTime,
    GetVariable,
    Greater,
    ImplementsOp,
    Increment,
    InitArray,
    InitObject,
    InstanceOf,
    Less,
    Less2,
    MBAsciiToChar,
    MBCharToAscii,
    MBStringExtract,
    MBStringLength,
    Modulo,
    Multiply,
    NewMethod,
    NewObject,
    NextFrame,
    Not,
    Or,
    Play,
    Pop,
    PreviousFrame,
    PushDuplicate,
    RandomNumber,
    RemoveSprite,
    Return,
    SetMember,
    SetProperty,
    SetTarget2,
    SetVariable,
    StackSwap,
    StartDrag,
    Stop,
    StopSounds,
    StrictEquals,
    StringAdd,
    StringEquals,
    StringExtract,
    StringGreater,
    StringLength,
    StringLess,
    Subtract,
    TargetPath,
    Throw,
    ToInteger,
    ToNumber,
    ToString,
    ToggleQuality,
    Trace,
    TypeOf,
);

struct Decoder<'a> {
    whole: &'a [u8],
    home: Rc<Home>,
    /// The names that pushes refer to by number.
    pool: Vec<Text>,
}

/// Decodes a script with everything in it.
pub fn decode(script: &[u8], movie: &Arc<Movie>) -> Rc<Code> {
    let home = Rc::new(Home { movie: movie.clone(), version: movie.version });
    let mut decoder = Decoder { whole: script, home, pool: Vec::new() };
    Rc::new(decoder.piece(script))
}

impl Decoder<'_> {
    fn string(&self, s: &funkeys_movie::swf::SwfStr) -> Text {
        s.to_str_lossy(funkeys_movie::swf::SwfStr::encoding_for_version(self.home.version)).into()
    }

    fn piece(&mut self, bytes: &[u8]) -> Code {
        let start = (bytes.as_ptr() as usize - self.whole.as_ptr() as usize) as u32;
        let mut reader = funkeys_movie::swf::avm1::read::Reader::new(bytes, self.home.version);
        let mut code = Code { ops: Vec::new(), offsets: Vec::new(), home: self.home.clone() };
        loop {
            let at = start + (bytes.len() - reader.get_ref().len()) as u32;
            if reader.get_ref().is_empty() {
                code.offsets.push(at);
                break;
            }
            // A damaged script ends where the damage starts.
            let Ok(action) = reader.read_action() else {
                code.offsets.push(at);
                break;
            };
            let next = start + (bytes.len() - reader.get_ref().len()) as u32;
            let to = |offset: i16| Target::Outside(next.wrapping_add_signed(offset.into()));
            let mut op = |op| {
                code.offsets.push(at);
                code.ops.push(op);
            };
            match action {
                Action::End => {
                    code.offsets.push(at);
                    break;
                }
                Action::Push(p) => {
                    for v in p.values {
                        op(match v {
                            Constant::Undefined => Op::Push(Value::Undefined),
                            Constant::Null => Op::Push(Value::Null),
                            Constant::Bool(b) => Op::Push(b.into()),
                            Constant::Int(i) => Op::Push(i.into()),
                            Constant::Float(f) => Op::Push(f.into()),
                            Constant::Double(d) => Op::Push(d.into()),
                            Constant::Str(s) => Op::Push(self.string(s).into()),
                            Constant::Register(r) => Op::PushRegister(r),
                            Constant::ConstantPool(i) => {
                                Op::Push(self.pool.get(usize::from(i)).map_or(Value::Undefined, |t| t.clone().into()))
                            }
                        });
                    }
                }
                Action::ConstantPool(p) => self.pool = p.strings.iter().map(|s| self.string(s)).collect(),
                Action::StoreRegister(r) => op(Op::Store(r.register)),
                Action::Jump(j) => op(Op::Jump(to(j.offset))),
                Action::If(j) => op(Op::If(to(j.offset))),
                Action::DefineFunction(f) => {
                    let params = f.params.iter().map(|p| (self.string(p), 0)).collect();
                    let (name, flags) = (self.string(f.name), FunctionFlags::empty());
                    let code = Rc::new(self.piece(f.actions));
                    op(Op::Function(Rc::new(Body { name, params, registers: 0, flags, code })));
                }
                Action::DefineFunction2(f) => {
                    let register = |p: &funkeys_movie::swf::avm1::types::FunctionParam| p.register_index.map_or(0, |r| r.get());
                    let params = f.params.iter().map(|p| (self.string(p.name), register(p))).collect();
                    let name = self.string(f.name);
                    let code = Rc::new(self.piece(f.actions));
                    op(Op::Function(Rc::new(Body { name, params, registers: f.register_count, flags: f.flags, code })));
                }
                Action::With(w) => {
                    let code = Rc::new(self.piece(w.actions));
                    op(Op::With(code));
                }
                Action::Try(t) => {
                    let body = Rc::new(self.piece(t.try_body));
                    let catch = t.catch_body.map(|(name, code)| {
                        let name = match name {
                            CatchVar::Var(n) => Catch::Variable(self.string(n)),
                            CatchVar::Register(r) => Catch::Register(r),
                        };
                        (name, Rc::new(self.piece(code)))
                    });
                    let finally = t.finally_body.map(|code| Rc::new(self.piece(code)));
                    op(Op::Try(Box::new(Try { body, catch, finally })));
                }
                Action::GotoFrame(g) => op(Op::GotoFrame(g.frame)),
                Action::GotoLabel(g) => op(Op::GotoLabel(self.string(g.label))),
                Action::GotoFrame2(g) => op(Op::Goto2 { play: g.set_playing, offset: g.scene_offset }),
                Action::SetTarget(t) => op(Op::SetTarget(self.string(t.target))),
                Action::GetUrl(g) => op(Op::GetUrl(self.string(g.url), self.string(g.target))),
                Action::GetUrl2(g) => op(Op::GetUrl2(g.is_target_sprite(), g.is_load_vars())),
                // Everything is loaded before it runs, so there is nothing to wait for.
                Action::WaitForFrame(_) => {}
                Action::WaitForFrame2(_) => op(Op::Simple(Simple::Pop)),
                other => {
                    if let Some(s) = Simple::from(&other) {
                        op(Op::Simple(s));
                    }
                }
            }
        }
        for i in 0..code.ops.len() {
            if let Op::Jump(Target::Outside(to)) | Op::If(Target::Outside(to)) = code.ops[i]
                && let Some(here) = code.find(to)
            {
                let target = Target::Here(here);
                code.ops[i] = if matches!(code.ops[i], Op::Jump(_)) { Op::Jump(target) } else { Op::If(target) };
            }
        }
        code
    }
}
