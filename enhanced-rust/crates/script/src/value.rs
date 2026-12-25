//! What a script can hold, and how one kind of value becomes another.
use crate::{Fault, Vm, heap::Kind};
use std::rc::Rc;

pub type Text = Rc<str>;

/// An object in the [heap](crate::heap::Heap).
#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub struct Obj(pub u32);

#[derive(Clone, Debug, Default)]
pub enum Value {
    #[default]
    Undefined,
    Null,
    Bool(bool),
    Number(f64),
    Text(Text),
    Object(Obj),
}

impl From<f64> for Value {
    fn from(v: f64) -> Self {
        Value::Number(v)
    }
}
impl From<f32> for Value {
    fn from(v: f32) -> Self {
        Value::Number(v.into())
    }
}
impl From<i32> for Value {
    fn from(v: i32) -> Self {
        Value::Number(v.into())
    }
}
impl From<usize> for Value {
    fn from(v: usize) -> Self {
        Value::Number(v as f64)
    }
}
impl From<bool> for Value {
    fn from(v: bool) -> Self {
        Value::Bool(v)
    }
}
impl From<Obj> for Value {
    fn from(v: Obj) -> Self {
        Value::Object(v)
    }
}
impl From<&str> for Value {
    fn from(v: &str) -> Self {
        Value::Text(v.into())
    }
}
impl From<String> for Value {
    fn from(v: String) -> Self {
        Value::Text(v.into())
    }
}
impl From<Text> for Value {
    fn from(v: Text) -> Self {
        Value::Text(v)
    }
}

impl Value {
    pub fn object(&self) -> Option<Obj> {
        if let Value::Object(o) = self { Some(*o) } else { None }
    }

    /// Undefined or null.
    pub fn is_nothing(&self) -> bool {
        matches!(self, Value::Undefined | Value::Null)
    }
}

/// A number as ActionScript writes it: up to 15 digits.
pub fn number_text(v: f64) -> String {
    if v.is_nan() {
        return "NaN".into();
    }
    if v.is_infinite() {
        return if v > 0.0 { "Infinity" } else { "-Infinity" }.into();
    }
    if v == 0.0 {
        return "0".into();
    }
    if v.fract() == 0.0 && v.abs() < 1e15 {
        return format!("{}", v as i64);
    }
    let scientific = format!("{:.14e}", v.abs());
    let (digits, power) = scientific.split_once('e').unwrap_or((&scientific, "0"));
    let power: i32 = power.parse().unwrap_or(0);
    let digits: String = digits.chars().filter(|c| *c != '.').collect();
    let digits = digits.trim_end_matches('0');
    let sign = if v < 0.0 { "-" } else { "" };
    let count = digits.len() as i32;
    if (-5..0).contains(&power) {
        format!("{sign}0.{}{digits}", "0".repeat((-power - 1) as usize))
    } else if (0..15).contains(&power) {
        if count <= power + 1 {
            format!("{sign}{digits}{}", "0".repeat((power + 1 - count) as usize))
        } else {
            let (whole, rest) = digits.split_at(power as usize + 1);
            format!("{sign}{whole}.{rest}")
        }
    } else {
        let (first, rest) = digits.split_at(1);
        let dot = if rest.is_empty() { "" } else { "." };
        format!("{sign}{first}{dot}{rest}e{}{}", if power < 0 { "-" } else { "+" }, power.abs())
    }
}

/// The number that a whole text says, or not a number.
pub fn text_number(text: &str) -> f64 {
    let t = text.trim_matches([' ', '\t', '\r', '\n']);
    let hex = |t: &str| t.strip_prefix("0x").or_else(|| t.strip_prefix("0X")).map(str::to_string);
    if let Some(h) = hex(t) {
        return u32::from_str_radix(&h, 16).map_or(f64::NAN, |v| f64::from(v as i32));
    }
    let digits = t.strip_prefix(['-', '+']).unwrap_or(t);
    let octal = digits.len() > 1 && digits.starts_with('0') && digits.bytes().all(|b| (b'0'..b'8').contains(&b));
    if octal && let Ok(v) = i64::from_str_radix(digits, 8) {
        return if t.starts_with('-') { -v as f64 } else { v as f64 };
    }
    if !digits.starts_with(|c: char| c.is_ascii_digit() || c == '.') {
        return f64::NAN;
    }
    t.parse().unwrap_or(f64::NAN)
}

/// As the shift operators and the like see a number.
pub fn to_int(v: f64) -> i32 {
    if !v.is_finite() {
        return 0;
    }
    (v.trunc() % 4_294_967_296.0) as i64 as i32
}

impl Vm {
    pub fn truth(&self, v: &Value) -> bool {
        match v {
            Value::Undefined | Value::Null => false,
            Value::Bool(b) => *b,
            Value::Number(n) => *n != 0.0 && !n.is_nan(),
            Value::Text(t) if self.version < 7 => {
                let n = text_number(t);
                n != 0.0 && !n.is_nan()
            }
            Value::Text(t) => !t.is_empty(),
            Value::Object(_) => true,
        }
    }

    /// Turns objects into something simple.
    pub fn primitive(&mut self, v: &Value, number: bool) -> Result<Value, Fault> {
        let Value::Object(o) = v else { return Ok(v.clone()) };
        if self.is_clip(*o) {
            return Ok(self.clip_path(*o).into());
        }
        let date = matches!(self.heap[*o].kind, Kind::Date(_)) && !number;
        for name in if date { ["toString", "valueOf"] } else { ["valueOf", "toString"] } {
            let f = self.get(v, name)?;
            if self.is_function(&f) {
                let got = self.call(&f, v, &[])?;
                if !matches!(got, Value::Object(_)) {
                    return Ok(got);
                }
            }
        }
        Ok(Value::Undefined)
    }

    pub fn number(&mut self, v: &Value) -> Result<f64, Fault> {
        Ok(match v {
            Value::Undefined | Value::Null => {
                if self.version < 7 {
                    0.0
                } else {
                    f64::NAN
                }
            }
            Value::Bool(b) => f64::from(u8::from(*b)),
            Value::Number(n) => *n,
            Value::Text(t) => text_number(t),
            Value::Object(_) => match self.primitive(v, true)? {
                Value::Object(_) => f64::NAN,
                v => self.number(&v)?,
            },
        })
    }

    pub fn int(&mut self, v: &Value) -> Result<i32, Fault> {
        Ok(to_int(self.number(v)?))
    }

    pub fn text(&mut self, v: &Value) -> Result<Text, Fault> {
        Ok(match v {
            Value::Undefined => if self.version < 7 { "" } else { "undefined" }.into(),
            Value::Null => "null".into(),
            Value::Bool(b) => if *b { "true" } else { "false" }.into(),
            Value::Number(n) => number_text(*n).into(),
            Value::Text(t) => t.clone(),
            Value::Object(o) => {
                if self.is_clip(*o) {
                    return Ok(self.clip_path(*o));
                }
                let f = self.get(v, "toString")?;
                let got = if self.is_function(&f) { self.call(&f, v, &[])? } else { Value::Undefined };
                match got {
                    Value::Text(t) => t,
                    Value::Object(_) | Value::Undefined if self.is_function(v) => "[type Function]".into(),
                    Value::Object(_) | Value::Undefined => "[type Object]".into(),
                    v => self.text(&v)?,
                }
            }
        })
    }

    pub fn type_of(&self, v: &Value) -> &'static str {
        match v {
            Value::Undefined => "undefined",
            Value::Null => "null",
            Value::Bool(_) => "boolean",
            Value::Number(_) => "number",
            Value::Text(_) => "string",
            Value::Object(o) => match self.heap[*o].kind {
                Kind::Function(_) | Kind::Native(_) => "function",
                Kind::Clip(..) if self.is_movie_clip(*o) => "movieclip",
                _ => "object",
            },
        }
    }

    /// The same thing: `===`.
    pub fn same(&self, a: &Value, b: &Value) -> bool {
        match (a, b) {
            (Value::Undefined, Value::Undefined) | (Value::Null, Value::Null) => true,
            (Value::Bool(a), Value::Bool(b)) => a == b,
            (Value::Number(a), Value::Number(b)) => a == b || (a.is_nan() && b.is_nan()),
            (Value::Text(a), Value::Text(b)) => a == b,
            (Value::Object(a), Value::Object(b)) => a == b || self.same_clip(*a, *b),
            _ => false,
        }
    }

    /// `==`
    pub fn equal(&mut self, a: &Value, b: &Value) -> Result<bool, Fault> {
        Ok(match (a, b) {
            (Value::Undefined | Value::Null, Value::Undefined | Value::Null) => true,
            (Value::Undefined | Value::Null, _) | (_, Value::Undefined | Value::Null) => false,
            (Value::Number(a), Value::Text(b)) | (Value::Text(b), Value::Number(a)) => *a == text_number(b),
            (Value::Bool(v), other) => {
                let v = Value::Number(f64::from(u8::from(*v)));
                if let Value::Bool(o) = other {
                    return Ok(self.same(&v, &Value::Number(f64::from(u8::from(*o)))));
                }
                self.equal(&v, other)?
            }
            (_, Value::Bool(_)) => self.equal(b, a)?,
            (Value::Object(x), Value::Object(y)) => x == y || self.same_clip(*x, *y),
            (Value::Object(_), _) => {
                let p = self.primitive(a, true)?;
                !matches!(p, Value::Object(_) | Value::Undefined) && self.equal(&p, b)?
            }
            (_, Value::Object(_)) => self.equal(b, a)?,
            _ => self.same(a, b),
        })
    }

    /// `a < b`; undefined if one is not a number.
    pub fn less(&mut self, a: &Value, b: &Value) -> Result<Value, Fault> {
        let (a, b) = (self.primitive(a, true)?, self.primitive(b, true)?);
        if let (Value::Text(a), Value::Text(b)) = (&a, &b) {
            return Ok((a.encode_utf16().lt(b.encode_utf16())).into());
        }
        let (a, b) = (self.number(&a)?, self.number(&b)?);
        Ok(if a.is_nan() || b.is_nan() { Value::Undefined } else { (a < b).into() })
    }

    /// `a + b`
    pub fn plus(&mut self, a: &Value, b: &Value) -> Result<Value, Fault> {
        let (a, b) = (self.plus_part(a)?, self.plus_part(b)?);
        if matches!(a, Value::Text(_)) || matches!(b, Value::Text(_)) {
            let (a, b) = (self.text(&a)?, self.text(&b)?);
            return Ok([&*a, &*b].concat().into());
        }
        Ok((self.number(&a)? + self.number(&b)?).into())
    }

    fn plus_part(&mut self, v: &Value) -> Result<Value, Fault> {
        if !matches!(v, Value::Object(_)) {
            return Ok(v.clone());
        }
        let p = self.primitive(v, false)?;
        // an object that says nothing about itself still has a text
        Ok(if matches!(p, Value::Undefined) { self.text(v)?.into() } else { p })
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn numbers_are_written_like_flash_does() {
        let cases = [
            (0.1 + 0.2, "0.3"),
            (1.0 / 3.0, "0.333333333333333"),
            (100.0, "100"),
            (-2.5, "-2.5"),
            (1e15, "1e+15"),
            (123456789012345680.0, "1.23456789012346e+17"),
            (0.00001, "0.00001"),
            (0.000001, "1e-6"),
            (99999.5, "99999.5"),
        ];
        for (v, text) in cases {
            assert_eq!(number_text(v), text);
        }
    }

    #[test]
    fn only_a_whole_number_is_a_number() {
        assert_eq!(text_number(" 12.5 "), 12.5);
        assert_eq!(text_number("0xff"), 255.0);
        assert_eq!(text_number("010"), 8.0);
        assert_eq!(text_number("08"), 8.0);
        for bad in ["", "12px", "inf", "nan", "-"] {
            assert!(text_number(bad).is_nan(), "{bad}");
        }
        assert_eq!(to_int(4294967295.0), -1);
    }
}
