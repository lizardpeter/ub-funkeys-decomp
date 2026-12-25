//! Keys as Flash numbers them.
use funkeys_game::Key;
use winit::{
    event::KeyEvent,
    keyboard::{KeyCode, PhysicalKey},
};

pub fn key(event: &KeyEvent) -> Option<Key> {
    use KeyCode::*;
    let letter = event.text.as_ref().and_then(|t| t.chars().next());
    let PhysicalKey::Code(code) = event.physical_key else {
        return letter.map(|c| Key { code: c.to_ascii_uppercase().into(), letter });
    };
    let number = match code {
        Backspace => 8,
        Tab => 9,
        Enter | NumpadEnter => 13,
        ShiftLeft | ShiftRight => 16,
        ControlLeft | ControlRight => 17,
        CapsLock => 20,
        Escape => 27,
        Space => 32,
        PageUp => 33,
        PageDown => 34,
        End => 35,
        Home => 36,
        ArrowLeft => 37,
        ArrowUp => 38,
        ArrowRight => 39,
        ArrowDown => 40,
        Insert => 45,
        Delete => 46,
        Semicolon => 186,
        Equal => 187,
        Comma => 188,
        Minus => 189,
        Period => 190,
        Slash => 191,
        Backquote => 192,
        // Games are played by the place of a key and text is typed by its letter; Flash has one number for both.
        _ => letter.filter(char::is_ascii_alphanumeric).map_or(0, |c| c.to_ascii_uppercase().into()),
    };
    Some(Key { code: number, letter })
}
