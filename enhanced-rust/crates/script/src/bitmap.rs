//! `BitmapData`: pictures that scripts make.
use crate::{
    Vm,
    globals::keep,
    heap::{HIDDEN, Kind},
    run::Res,
    value::{Obj, Value},
};
use funkeys_movie::{Bitmap, Character, Pixels};
use std::sync::Arc;

pub struct Canvas {
    pub width: u32,
    pub height: u32,
    clear: bool,
    /// As Flash's numbers: alpha, red, green, blue; not multiplied.
    pixels: Vec<u32>,
    /// For the renderer, until something changes.
    made: Option<Arc<Bitmap>>,
}

impl Canvas {
    fn new(width: u32, height: u32, clear: bool, color: u32) -> Canvas {
        let color = if clear { color } else { color | 0xFF00_0000 };
        Canvas { width, height, clear, pixels: vec![color; (width * height) as usize], made: None }
    }

    fn at(&self, x: i32, y: i32) -> Option<usize> {
        let inside = x >= 0 && y >= 0 && (x as u32) < self.width && (y as u32) < self.height;
        inside.then(|| (y as u32 * self.width + x as u32) as usize)
    }
}

impl Vm {
    fn canvas(&mut self, v: &Value) -> Option<&mut Canvas> {
        if let Kind::Bitmap(c) = &mut self.heap[v.object()?].kind { Some(c) } else { None }
    }

    /// The picture for the renderer.
    pub fn bitmap_of(&mut self, o: Obj) -> Option<Arc<Bitmap>> {
        let c = self.canvas(&o.into())?;
        if c.made.is_none() {
            let mut rgba = Vec::with_capacity(c.pixels.len() * 4);
            for p in &c.pixels {
                let [a, r, g, b] = p.to_be_bytes();
                let times = |v: u8| (u16::from(v) * u16::from(a) / 255) as u8;
                rgba.extend([times(r), times(g), times(b), a]);
            }
            c.made = Some(Arc::new(Bitmap::new(Pixels { width: c.width, height: c.height, rgba })));
        }
        c.made.clone()
    }

    pub fn bitmap_class(&mut self, display: Obj) {
        let p = self.protos.bitmap;
        let class = self.class(
            display,
            "BitmapData",
            p,
            |_, _, _| Ok(Value::Undefined),
            |vm, this, args| {
                let (w, h) = (vm.arg_int(args, 0)?, vm.arg_int(args, 1)?);
                // Flash's own limit
                if !(1..=2880).contains(&w) || !(1..=2880).contains(&h) {
                    return Ok(Value::Undefined);
                }
                let clear = args.get(2).is_none_or(|v| vm.truth(v));
                let color = if args.len() > 3 { vm.arg_int(args, 3)? as u32 } else { u32::MAX };
                keep(vm, this, Kind::Bitmap(Box::new(Canvas::new(w as u32, h as u32, clear, color))))
            },
        );
        self.method(class, "loadBitmap", |vm, _, args| {
            let name = vm.arg_text(args, 0)?;
            let base = vm.base;
            let movie = vm.live(base).and_then(|id| vm.stage.get(id)).map(|o| o.movie.clone());
            let found = movie.and_then(|m| match m.characters.get(&m.exported(&name)?)? {
                Character::Bitmap(b) => Some(b.clone()),
                _ => None,
            });
            let Some(b) = found else { return Ok(Value::Undefined) };
            let p = b.pixels();
            let mut canvas = Canvas::new(p.width, p.height, true, 0);
            for (to, [r, g, b, a]) in canvas.pixels.iter_mut().zip(p.rgba.as_chunks::<4>().0) {
                let whole = |v: u8| if *a == 0 { 0 } else { (u32::from(v) * 255 / u32::from(*a)).min(255) as u8 };
                *to = u32::from_be_bytes([*a, whole(*r), whole(*g), whole(*b)]);
            }
            canvas.made = Some(b);
            let proto = vm.protos.bitmap;
            Ok(vm.instance(proto, Kind::Bitmap(Box::new(canvas))).into())
        });
        self.method(p, "getPixel", |vm, this, args| pixel(vm, this, args, 0x00FF_FFFF));
        self.method(p, "getPixel32", |vm, this, args| pixel(vm, this, args, u32::MAX));
        self.method(p, "setPixel", |vm, this, args| set_pixel(vm, this, args, false));
        self.method(p, "setPixel32", |vm, this, args| set_pixel(vm, this, args, true));
        self.method(p, "fillRect", |vm, this, args| {
            let area = args.first().cloned().unwrap_or_default();
            let color = vm.arg_int(args, 1)? as u32;
            let mut n = [0; 4];
            for (n, name) in n.iter_mut().zip(["x", "y", "width", "height"]) {
                let v = vm.get(&area, name)?;
                *n = vm.int(&v)?;
            }
            if let Some(c) = vm.canvas(this) {
                let color = if c.clear { color } else { color | 0xFF00_0000 };
                for y in n[1].max(0)..n[1].saturating_add(n[3]).min(c.height as i32) {
                    for x in n[0].max(0)..n[0].saturating_add(n[2]).min(c.width as i32) {
                        c.pixels[(y as u32 * c.width + x as u32) as usize] = color;
                    }
                }
                c.made = None;
            }
            Ok(Value::Undefined)
        });
        self.method(p, "clone", |vm, this, _| {
            let Some(c) = vm.canvas(this) else { return Ok(Value::Undefined) };
            let new = Canvas { pixels: c.pixels.clone(), made: c.made.clone(), ..*c };
            let proto = vm.protos.bitmap;
            Ok(vm.instance(proto, Kind::Bitmap(Box::new(new))).into())
        });
        self.method(p, "draw", |vm, this, args| {
            let clip = args.first().and_then(|v| vm.this_any(v));
            let matrix = match args.get(1).filter(|v| !v.is_nothing()) {
                Some(m) => vm.matrix_of(m)?,
                None => funkeys_movie::Matrix::IDENTITY,
            };
            let nodes = clip.map(|id| vm.stage.part(id, &matrix)).unwrap_or_default();
            if let Some(c) = vm.canvas(this) {
                let mut paper =
                    funkeys_movie::Paper { width: c.width, height: c.height, pixels: std::mem::take(&mut c.pixels) };
                paper.draw(&nodes);
                (c.pixels, c.made) = (paper.pixels, None);
            }
            Ok(Value::Undefined)
        });
        self.method(p, "dispose", |vm, this, _| {
            if let Some(c) = vm.canvas(this) {
                *c = Canvas::new(0, 0, true, 0);
            }
            Ok(Value::Undefined)
        });
        self.define(p, "transparent", true, HIDDEN);
    }
}

fn pixel(vm: &mut Vm, this: &Value, args: &[Value], mask: u32) -> Res {
    let (x, y) = (vm.arg_int(args, 0)?, vm.arg_int(args, 1)?);
    let v = vm.canvas(this).and_then(|c| c.at(x, y).map(|i| c.pixels[i] & mask)).unwrap_or(0);
    // with its alpha it is a signed number
    Ok(if mask == u32::MAX { (v as i32).into() } else { f64::from(v).into() })
}

fn set_pixel(vm: &mut Vm, this: &Value, args: &[Value], alpha: bool) -> Res {
    let (x, y, color) = (vm.arg_int(args, 0)?, vm.arg_int(args, 1)?, vm.arg_int(args, 2)? as u32);
    if let Some(c) = vm.canvas(this)
        && let Some(i) = c.at(x, y)
    {
        c.pixels[i] = if alpha && c.clear { color } else { color | 0xFF00_0000 };
        c.made = None;
    }
    Ok(Value::Undefined)
}
