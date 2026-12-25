//! Pointer, keyboard and what has the focus.
use crate::{
    Act, Vm, What,
    value::{Obj, Value},
};
use funkeys_movie::{ButtonState, Id, Kind as On, Object, swf::ButtonActionCondition as On2, swf::ClipEventFlag as Flag};

#[derive(Default)]
pub struct State {
    /// In pixels of the stage.
    pub at: [f32; 2],
    down: bool,
    over: Option<Obj>,
    /// What the button was pressed on.
    pressed: Option<Obj>,
    pub focus: Option<Obj>,
    /// From and to, counted in UTF-16.
    pub selection: (usize, usize),
    held: Vec<u32>,
    pub last_key: u32,
    pub last_letter: u32,
    pub hidden: bool,
    pub key: Option<Obj>,
    pub mouse: Option<Obj>,
}

impl State {
    pub fn objects(&self) -> impl Iterator<Item = Obj> {
        [self.over, self.pressed, self.focus, self.key, self.mouse].into_iter().flatten()
    }

    pub fn is_held(&self, code: u32) -> bool {
        match code {
            1 => self.down,
            code => self.held.contains(&code),
        }
    }
}

/// A key as Flash knows it.
pub struct Key {
    pub code: u32,
    /// What it types.
    pub letter: Option<char>,
}

const HANDLERS: [&str; 7] = ["onPress", "onRelease", "onRollOver", "onRollOut", "onReleaseOutside", "onDragOver", "onDragOut"];

impl Vm {
    /// Whether the pointer means something to an object.
    fn reacts(&self, o: &Object) -> bool {
        let tag = o.script.map(Obj);
        let own = |name: &str| {
            let mut at = tag;
            for _ in 0..64 {
                let Some(o) = at else { break };
                if let Some(p) = self.own(o, name) {
                    return Some(&p.slot);
                }
                at = self.heap[o].proto;
            }
            None
        };
        if let Some(crate::heap::Slot::Value(v)) = own("enabled")
            && !self.truth(v)
        {
            return false;
        }
        match &o.kind {
            On::Button { .. } => true,
            On::Field(f) => f.editable || f.selectable,
            On::Clip(_) => {
                let flags = Flag::PRESS | Flag::RELEASE | Flag::RELEASE_OUTSIDE | Flag::ROLL_OVER | Flag::ROLL_OUT;
                let flags = flags | Flag::DRAG_OVER | Flag::DRAG_OUT;
                o.events.iter().any(|e| e.on.intersects(flags))
                    || HANDLERS.iter().any(|n| matches!(own(n), Some(crate::heap::Slot::Value(v)) if self.is_function(v)))
            }
            _ => false,
        }
    }

    fn under_pointer(&mut self) -> Option<Obj> {
        let found = self.stage.find(self.stage.root, self.pointer.at, &|_, o| self.reacts(o));
        found.map(|id| self.clip_object(id))
    }

    /// Whether to show a hand, and whether scripts have hidden the pointer.
    pub fn cursor(&self) -> (bool, bool) {
        let hand = self.pointer.over.and_then(|o| self.live(o)).and_then(|id| self.stage.get(id));
        let hand = hand.is_some_and(|o| !matches!(o.kind, On::Field(_)));
        (hand, self.pointer.hidden)
    }

    fn say(&mut self, o: Obj, flag: Flag, method: &'static str, buttons: On2, state: Option<ButtonState>) {
        let Some(id) = self.live(o) else { return };
        let Some(object) = self.stage.get(id) else { return };
        let label = match state {
            Some(s) if s == ButtonState::OVER => "_over",
            Some(s) if s == ButtonState::DOWN => "_down",
            _ => "_up",
        };
        match &object.kind {
            On::Button { button, .. } => {
                let (button, movie, parent) = (button.clone(), object.movie.clone(), object.parent);
                if let Some(state) = state {
                    self.stage.press(id, state);
                    self.sync();
                }
                let sound = match method {
                    "onRollOut" => 0,
                    "onRollOver" => 1,
                    "onPress" => 2,
                    "onRelease" => 3,
                    _ => 4,
                };
                if let Some(Some((character, info))) = button.sounds.get(sound)
                    && let Some(funkeys_movie::Character::Sound(s)) = movie.characters.get(character)
                {
                    self.timeline_sound(s.clone(), *character, info);
                }
                if let Some(parent) = parent {
                    let clip = self.clip_object(parent);
                    for (_, script) in button.actions.iter().filter(|(on, _)| on.intersects(buttons)) {
                        let code = self.code(script, &movie);
                        self.queue[crate::LATER].push_back(Act { clip, what: What::Script(code), always: false });
                    }
                }
            }
            On::Clip(c) if state.is_some() && c.timeline.labels.contains_key(label) => {
                self.guard(label, |vm| vm.goto_label(o, label, false).map(|()| Value::Undefined));
            }
            _ => {}
        }
        self.event(o, flag, method, &[]);
    }

    pub fn pointer_moved(&mut self, x: f32, y: f32) {
        self.pointer.at = [x, y];
        self.follow_pointer();
        self.everywhere(Flag::MOUSE_MOVE, "onMouseMove", &[]);
        self.hover();
        self.run_queue();
    }

    /// Finds what the pointer is over now. Also after frames, as things move below it.
    pub fn hover(&mut self) {
        let new = self.under_pointer();
        let old = self.pointer.over.filter(|o| self.live(*o).is_some());
        let same = match (old, new) {
            (Some(a), Some(b)) => a == b || self.same_clip(a, b),
            (a, b) => a.is_none() && b.is_none(),
        };
        if same {
            return;
        }
        self.pointer.over = new;
        if self.pointer.down {
            // only what was pressed takes notice
            let Some(p) = self.pointer.pressed else { return };
            if Some(p) == old {
                self.say(p, Flag::DRAG_OUT, "onDragOut", On2::OVER_DOWN_TO_OUT_DOWN, Some(ButtonState::OVER));
            } else if Some(p) == new {
                self.say(p, Flag::DRAG_OVER, "onDragOver", On2::OUT_DOWN_TO_OVER_DOWN, Some(ButtonState::DOWN));
            }
            return;
        }
        if let Some(o) = old {
            self.say(o, Flag::ROLL_OUT, "onRollOut", On2::OVER_UP_TO_IDLE, Some(ButtonState::UP));
        }
        if let Some(o) = new {
            self.say(o, Flag::ROLL_OVER, "onRollOver", On2::IDLE_TO_OVER_UP, Some(ButtonState::OVER));
        }
    }

    pub fn pointer_pressed(&mut self, down: bool) {
        if self.pointer.down == down {
            return;
        }
        self.pointer.down = down;
        if down {
            self.everywhere(Flag::MOUSE_DOWN, "onMouseDown", &[]);
            self.hover();
            let over = self.pointer.over;
            self.pointer.pressed = over;
            let field = over.filter(|o| self.live(*o).is_some_and(|id| self.stage.field(id).is_some()));
            self.set_focus(field);
            if let Some(f) = field {
                self.place_caret(f);
            } else if let Some(o) = over {
                self.say(o, Flag::PRESS, "onPress", On2::OVER_UP_TO_OVER_DOWN, Some(ButtonState::DOWN));
            }
        } else {
            self.everywhere(Flag::MOUSE_UP, "onMouseUp", &[]);
            if let Some(p) = self.pointer.pressed.take() {
                if self.pointer.over == Some(p) {
                    self.say(p, Flag::RELEASE, "onRelease", On2::OVER_DOWN_TO_OVER_UP, Some(ButtonState::OVER));
                } else {
                    self.say(p, Flag::RELEASE_OUTSIDE, "onReleaseOutside", On2::OUT_DOWN_TO_IDLE, Some(ButtonState::UP));
                    if let Some(o) = self.pointer.over {
                        self.say(o, Flag::ROLL_OVER, "onRollOver", On2::IDLE_TO_OVER_UP, Some(ButtonState::OVER));
                    }
                }
            }
        }
        self.run_queue();
        self.hover();
        self.run_queue();
    }

    pub fn wheel(&mut self, lines: f64) {
        let over = self.pointer.over.map_or(Value::Undefined, Value::from);
        if let Some(m) = self.pointer.mouse {
            self.tell(m, "onMouseWheel", &[lines.into(), over]);
        }
        self.run_queue();
    }

    /// Tells every clip and every listener of `Mouse` or `Key`.
    fn everywhere(&mut self, flag: Flag, method: &'static str, args: &[Value]) {
        for id in self.stage.clips() {
            if let Some(tag) = self.stage.get(id).and_then(|o| o.script) {
                self.event(Obj(tag), flag, method, args);
            }
        }
        let keys = matches!(method, "onKeyDown" | "onKeyUp");
        if let Some(o) = if keys { self.pointer.key } else { self.pointer.mouse } {
            self.run_queue();
            self.tell(o, method, args);
        }
    }

    pub fn key(&mut self, key: &Key, down: bool) {
        self.pointer.last_key = key.code;
        self.pointer.last_letter = key.letter.map_or(0, u32::from);
        self.pointer.held.retain(|k| *k != key.code);
        if down {
            self.pointer.held.push(key.code);
            self.everywhere(Flag::KEY_DOWN, "onKeyDown", &[]);
            self.key_scripts(key);
            self.type_key(key);
        } else {
            self.everywhere(Flag::KEY_UP, "onKeyUp", &[]);
        }
        self.run_queue();
    }

    /// Scripts of buttons and clips that wait for one key.
    fn key_scripts(&mut self, key: &Key) {
        // Flash numbers some keys on their own here
        let number = match key.code {
            37 => 1,
            39 => 2,
            36 => 3,
            35 => 4,
            45 => 5,
            46 => 6,
            8 => 8,
            13 => 13,
            38 => 14,
            40 => 15,
            33 => 16,
            34 => 17,
            9 => 18,
            27 => 19,
            _ => key.letter.map_or(0, u32::from),
        };
        let tags: Vec<_> = self.stage.tags().map(Obj).collect();
        for o in tags {
            let Some((id, object)) = self.live(o).and_then(|id| Some((id, self.stage.get(id)?))) else { continue };
            let (movie, parent) = (object.movie.clone(), object.parent);
            let mut run: Vec<(Id, std::sync::Arc<[u8]>)> = Vec::new();
            if let On::Button { button, .. } = &object.kind {
                let fits = |c: On2| u32::from((c & On2::KEY_PRESS).bits() >> 9) == number && number != 0;
                run.extend(button.actions.iter().filter(|(c, _)| fits(*c)).filter_map(|(_, s)| Some((parent?, s.clone()))));
            }
            let fits = |e: &&funkeys_movie::Event| e.on.contains(Flag::KEY_PRESS) && e.key.map(u32::from) == Some(number);
            run.extend(object.events.iter().filter(fits).map(|e| (id, e.script.clone())));
            for (clip, script) in run {
                let (clip, code) = (self.clip_object(clip), self.code(&script, &movie));
                self.queue[crate::LATER].push_back(Act { clip, what: What::Script(code), always: false });
            }
        }
    }

    pub fn set_focus(&mut self, to: Option<Obj>) {
        let old = self.pointer.focus;
        if old == to {
            return;
        }
        self.pointer.focus = to;
        let value = |o: Option<Obj>| o.map_or(Value::Null, Value::Object);
        if let Some(o) = old {
            if let Some(f) = self.live(o).and_then(|id| self.stage.field_mut(id)) {
                f.caret = None;
                f.changed();
            }
            self.later(o, "onKillFocus", vec![value(to)]);
        }
        if let Some(o) = to {
            if let Some(f) = self.live(o).and_then(|id| self.stage.field_mut(id)) {
                let end = f.text().encode_utf16().count();
                f.caret = f.editable.then_some(end);
                f.changed();
                self.pointer.selection = (0, end);
            }
            self.later(o, "onSetFocus", vec![value(old)]);
        }
    }

    fn place_caret(&mut self, o: Obj) {
        let Some(id) = self.live(o) else { return };
        let at = self.pointer_in(id);
        let Some(l) = self.stage.layout(id) else { return };
        let row = l.lines.iter().find(|l| at[1] < l.top + l.height).or(l.lines.last());
        let caret = row.map_or(0, |r| {
            let near = |a: &(usize, &f32), b: &(usize, &f32)| (a.1 - at[0]).abs().total_cmp(&(b.1 - at[0]).abs());
            r.start + r.stops.iter().enumerate().min_by(near).map_or(0, |(i, _)| i)
        });
        if let Some(f) = self.stage.field_mut(id).filter(|f| f.editable) {
            f.caret = Some(caret);
            f.changed();
            self.pointer.selection = (caret, caret);
        }
    }

    /// Types into the field that has the focus.
    fn type_key(&mut self, key: &Key) {
        let Some(o) = self.pointer.focus else { return };
        let Some(id) = self.live(o) else { return };
        let restrict = match self.own(o, "restrict").map(|p| &p.slot) {
            Some(crate::heap::Slot::Value(Value::Text(t))) => Some(t.clone()),
            _ => None,
        };
        let (from, to) = self.pointer.selection;
        let Some(f) = self.stage.field_mut(id).filter(|f| f.editable) else { return };
        let count = f.text().encode_utf16().count();
        let (from, to) = (from.min(count), to.min(count));
        let caret = f.caret.unwrap_or(count).min(count);
        let mut new = None;
        let place = match key.code {
            8 | 46 if from != to => {
                new = Some((from, to, String::new()));
                from
            }
            8 => {
                new = caret.checked_sub(1).map(|b| (b, caret, String::new()));
                caret.saturating_sub(1)
            }
            46 => {
                new = Some((caret, (caret + 1).min(count), String::new()));
                caret
            }
            37 => caret.saturating_sub(1),
            39 => (caret + 1).min(count),
            36 => 0,
            35 => count,
            _ => {
                let letter = match key.letter {
                    Some('\r' | '\n') if f.multiline => Some('\n'),
                    c => c.filter(|c| !c.is_control()),
                };
                let Some(c) = letter.and_then(|c| allowed(c, restrict.as_deref())) else { return };
                let (a, b) = if from == to { (caret, caret) } else { (from, to) };
                if f.max_length.is_some_and(|m| count - (b - a) >= m) {
                    return;
                }
                new = Some((a, b, c.to_string()));
                a + c.len_utf16()
            }
        };
        let changed = new.is_some_and(|(a, b, t)| {
            f.replace(a, b, &t);
            true
        });
        f.caret = Some(place);
        f.changed();
        self.pointer.selection = (place, place);
        // the text moves along with the cursor
        if let Some(l) = self.stage.layout(id) {
            let x = l.lines.iter().find(|l| (l.start..=l.end).contains(&place)).map(|l| l.stops[place - l.start]);
            let b = l.bounds;
            if let (Some(x), Some(f)) = (x, self.stage.field_mut(id))
                && !f.multiline
            {
                f.side_scroll = (f.side_scroll + (x - b.max[0] + 3.0).max(0.0) - (b.min[0] + 2.0 - x).max(0.0)).max(0.0);
                f.changed();
            }
        }
        if changed {
            self.field_typed(o, id);
        }
    }

    fn field_typed(&mut self, o: Obj, id: Id) {
        let variable = self.stage.field(id).map(|f| f.variable.clone()).filter(|v| !v.is_empty());
        if let Some(name) = variable
            && let Some(parent) = self.stage.get(id).and_then(|o| o.parent)
        {
            let text = self.stage.field(id).map(funkeys_movie::Field::text).unwrap_or_default();
            let holder = self.clip_object(parent);
            self.guard("a field's variable", |vm| vm.set(&holder.into(), &name, text.into()).map(|()| Value::Undefined));
        }
        self.tell(o, "onChanged", &[o.into()]);
    }

    /// Whether something waits for typed letters, so that a phone can show its keyboard.
    pub fn is_typing(&self) -> bool {
        let field = self.pointer.focus.and_then(|o| self.live(o)).and_then(|id| self.stage.field(id));
        field.is_some_and(|f| f.editable)
    }

    /// The object of a name on the stage, wherever it is, with its middle on the stage; for tests.
    pub fn find_named(&self, name: &str) -> Option<[f32; 2]> {
        let found = self.stage.tags().map(Obj).filter_map(|o| self.live(o)).find(|id| {
            let o = self.stage.get(*id);
            o.is_some_and(|o| o.name.as_deref() == Some(name) || self.stage.path(*id).ends_with(name))
        })?;
        let b = self.stage.bounds(found, &self.stage.place_of(found));
        Some([(b.min[0] + b.max[0]) / 2.0, (b.min[1] + b.max[1]) / 2.0])
    }
}

/// What `restrict` makes of a letter: itself, the other case, or nothing.
fn allowed(c: char, rule: Option<&str>) -> Option<char> {
    let Some(rule) = rule else { return Some(c) };
    let fits = |c: char| {
        let (mut on, mut ok) = (true, rule.starts_with('^'));
        let mut letters = rule.chars().peekable();
        while let Some(mut a) = letters.next() {
            if a == '^' {
                on = !on;
                continue;
            }
            if a == '\\' {
                a = letters.next().unwrap_or(a);
            }
            let mut b = a;
            if letters.peek() == Some(&'-') {
                letters.next();
                b = letters.next().unwrap_or(a);
            }
            if (a..=b).contains(&c) {
                ok = on;
            }
        }
        ok
    };
    let other = |c: char| if c.is_lowercase() { c.to_uppercase().next() } else { c.to_lowercase().next() };
    if fits(c) { Some(c) } else { other(c).filter(|c| !rule.starts_with('^') && fits(*c)) }
}

#[cfg(test)]
mod tests {
    use super::allowed;

    #[test]
    fn restrict_lets_ranges_through() {
        assert_eq!(allowed('b', Some("a-c0-9")), Some('b'));
        assert_eq!(allowed('b', Some("A-C")), Some('B'));
        assert_eq!(allowed('x', Some("a-c")), None);
        assert_eq!(allowed('x', Some("^x")), None);
        assert_eq!(allowed('-', Some("\\-")), Some('-'));
        assert_eq!(allowed('é', None), Some('é'));
    }
}
