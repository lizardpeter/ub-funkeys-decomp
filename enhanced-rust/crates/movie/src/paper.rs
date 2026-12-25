//! Draws nodes into memory, without a graphics card: for scripts that draw into pictures and then look at the result.
//! Filters are left out.
use crate::{Drawing, Fill, Matrix, Node, Paint, Segment, Spread, Tint};

/// A picture as Flash's numbers: alpha, red, green, blue; not multiplied.
pub struct Paper {
    pub width: u32,
    pub height: u32,
    pub pixels: Vec<u32>,
}

/// Steps in each direction of a pixel, for smooth edges.
const FINE: usize = 4;

impl Paper {
    pub fn draw(&mut self, nodes: &[Node]) {
        self.nodes(nodes, None);
    }

    fn nodes(&mut self, nodes: &[Node], through: Option<&[u8]>) {
        for node in nodes {
            match node {
                Node::Draw { drawing, matrix, tint } => self.drawing(drawing, matrix, tint, through),
                Node::Layer { content, .. } => self.nodes(content, through),
                Node::Mask { mask, content } => {
                    let mut seen = vec![0; self.pixels.len()];
                    self.outline(mask, &mut seen);
                    if let Some(outer) = through {
                        seen.iter_mut().zip(outer).for_each(|(s, o)| *s = (*s).min(*o));
                    }
                    self.nodes(content, Some(&seen));
                }
            }
        }
    }

    fn outline(&self, nodes: &[Node], out: &mut [u8]) {
        for node in nodes {
            match node {
                Node::Draw { drawing, matrix, .. } => {
                    for p in &drawing.paints {
                        self.cover(p, matrix, &mut |i, _, c| out[i] = out[i].max(c));
                    }
                }
                Node::Layer { content, .. } | Node::Mask { content, .. } => self.outline(content, out),
            }
        }
    }

    fn drawing(&mut self, drawing: &Drawing, matrix: &Matrix, tint: &Tint, through: Option<&[u8]>) {
        let Some(back) = matrix.invert() else { return };
        for paint in &drawing.paints {
            let mut found = Vec::new();
            self.cover(paint, matrix, &mut |i, at, c| found.push((i, at, c)));
            for (i, at, cover) in found {
                let cover = f32::from(cover.min(through.map_or(255, |t| t[i]))) / 255.0;
                let c = color(&paint.fill, back.apply(at));
                let c: [f32; 4] = std::array::from_fn(|k| (c[k] * tint.mul[k] + tint.add[k]).clamp(0.0, 1.0));
                let a = c[3] * cover;
                if a <= 0.0 {
                    continue;
                }
                let [ba, br, bg, bb] = self.pixels[i].to_be_bytes().map(|v| f32::from(v) / 255.0);
                let whole = a + ba * (1.0 - a);
                let mix = |f: f32, b: f32| (f * a + b * ba * (1.0 - a)) / whole;
                let out = [whole, mix(c[0], br), mix(c[1], bg), mix(c[2], bb)];
                self.pixels[i] = u32::from_be_bytes(out.map(|v| (v * 255.0).round() as u8));
            }
        }
    }

    /// Calls `f` for each pixel that a paint touches: its number, its middle, and how much is covered.
    fn cover(&self, paint: &Paint, matrix: &Matrix, f: &mut dyn FnMut(usize, [f32; 2], u8)) {
        let mut lines: Vec<([f32; 2], [f32; 2])> = Vec::new();
        for c in &paint.contours {
            let mut at = c.start;
            let mut go = |to: [f32; 2]| {
                lines.push((matrix.apply(at), matrix.apply(to)));
                at = to;
            };
            for s in &c.segments {
                match *s {
                    Segment::Line(p) => go(p),
                    Segment::Curve(control, p) => {
                        let mut from = c.start;
                        if let Some(l) = lines_end(&c.segments, s) {
                            from = l;
                        }
                        for i in 1..=8 {
                            let (t, u) = (i as f32 / 8.0, 1.0 - i as f32 / 8.0);
                            go([0, 1].map(|k| u * u * from[k] + 2.0 * u * t * control[k] + t * t * p[k]));
                        }
                    }
                }
            }
            if paint.stroke.is_none() {
                go(c.start);
            }
        }
        // a line is as many thin boxes as it has parts
        let shapes: Vec<Vec<([f32; 2], [f32; 2])>> = match &paint.stroke {
            None => vec![lines],
            Some(s) => {
                let half = (s.width * if s.scales { matrix.size() } else { 1.0 }).max(1.0) / 2.0;
                lines.iter().map(|(a, b)| thick(*a, *b, half)).collect()
            }
        };
        let (w, h) = (self.width as usize, self.height as usize);
        let low = |v: f32, most: usize| (v.floor().max(0.0) as usize).min(most);
        let all = || shapes.iter().flatten().flat_map(|(a, b)| [a, b]);
        let top = low(all().map(|p| p[1]).fold(f32::INFINITY, f32::min), h);
        let bottom = low(all().map(|p| p[1]).fold(0.0, f32::max) + 1.0, h);
        let mut row = vec![false; w * FINE];
        for y in top..bottom {
            let mut count = vec![0u8; w];
            for step in 0..FINE {
                row.fill(false);
                let at = y as f32 + (step as f32 + 0.5) / FINE as f32;
                for shape in &shapes {
                    let crossing = |(a, b): &([f32; 2], [f32; 2])| {
                        ((a[1] > at) != (b[1] > at)).then(|| a[0] + (at - a[1]) * (b[0] - a[0]) / (b[1] - a[1]))
                    };
                    let mut x: Vec<f32> = shape.iter().filter_map(crossing).collect();
                    x.sort_by(f32::total_cmp);
                    for pair in x.as_chunks::<2>().0 {
                        let to = |v: f32| ((v * FINE as f32 - 0.5).ceil().max(0.0) as usize).min(w * FINE);
                        row[to(pair[0])..to(pair[1]).max(to(pair[0]))].fill(true);
                    }
                }
                for (count, fine) in count.iter_mut().zip(row.as_chunks::<FINE>().0) {
                    *count += fine.iter().filter(|b| **b).count() as u8;
                }
            }
            for (x, n) in count.iter().enumerate().filter(|(_, n)| **n > 0) {
                f(y * w + x, [x as f32 + 0.5, y as f32 + 0.5], (u32::from(*n) * 255 / (FINE * FINE) as u32) as u8);
            }
        }
    }
}

/// Where the segment before `this` one ends.
fn lines_end(list: &[Segment], this: &Segment) -> Option<[f32; 2]> {
    let i = list.iter().position(|s| std::ptr::eq(s, this))?;
    match list.get(i.checked_sub(1)?)? {
        Segment::Line(p) | Segment::Curve(_, p) => Some(*p),
    }
}

fn thick(a: [f32; 2], b: [f32; 2], half: f32) -> Vec<([f32; 2], [f32; 2])> {
    let (dx, dy) = (b[0] - a[0], b[1] - a[1]);
    let long = dx.hypot(dy).max(1e-6);
    let (x, y) = (dx / long * half, dy / long * half);
    // half a width longer at both ends, so that corners close
    let p = [
        [a[0] - x - y, a[1] - y + x],
        [b[0] + x - y, b[1] + y + x],
        [b[0] + x + y, b[1] + y - x],
        [a[0] - x + y, a[1] - y - x],
    ];
    (0..4).map(|i| (p[i], p[(i + 1) % 4])).collect()
}

/// Not multiplied, 0 to 1.
fn color(fill: &Fill, at: [f32; 2]) -> [f32; 4] {
    let plain = |c: [u8; 4]| c.map(|v| f32::from(v) / 255.0);
    match fill {
        Fill::Color(c) => plain(*c),
        Fill::Gradient { radial, spread, stops, matrix, .. } => {
            let p = matrix.apply(at);
            let t = if *radial { p[0].hypot(p[1]) } else { p[0] * 0.5 + 0.5 };
            let t = match spread {
                Spread::Pad => t.clamp(0.0, 1.0),
                Spread::Repeat => t.rem_euclid(1.0),
                Spread::Reflect => 1.0 - ((t / 2.0).rem_euclid(1.0) * 2.0 - 1.0).abs(),
            } * 255.0;
            let after = stops.iter().position(|(r, _)| f32::from(*r) >= t);
            match after {
                None => stops.last().map_or([0.0; 4], |s| plain(s.1)),
                Some(0) => plain(stops[0].1),
                Some(i) => {
                    let ((a, from), (b, to)) = (stops[i - 1], stops[i]);
                    let f = (t - f32::from(a)) / f32::from(b - a);
                    std::array::from_fn(|k| plain(from)[k] + (plain(to)[k] - plain(from)[k]) * f)
                }
            }
        }
        Fill::Picture { bitmap, matrix, repeat } => {
            let p = matrix.apply(at);
            let b = bitmap.pixels();
            let place = |v: f32, size: u32| {
                if *repeat { v.floor().rem_euclid(size as f32) as u32 } else { (v.max(0.0) as u32).min(size - 1) }
            };
            let i = ((place(p[1], b.height) * b.width + place(p[0], b.width)) * 4) as usize;
            let c: [f32; 4] = std::array::from_fn(|k| f32::from(b.rgba[i + k]) / 255.0);
            if c[3] > 0.0 { [c[0] / c[3], c[1] / c[3], c[2] / c[3], c[3]] } else { [0.0; 4] }
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::{Canvas, Fill};

    #[test]
    fn half_a_pixel_is_half_covered() {
        let mut c = Canvas::default();
        c.begin_fill(Fill::Color([255, 0, 0, 255]));
        for p in [[1.5, 0.0], [1.5, 1.0], [0.0, 1.0], [0.0, 0.0]] {
            c.line_to(p);
        }
        c.end_fill();
        let node = Node::Draw { drawing: c.drawing().unwrap().clone(), matrix: Matrix::IDENTITY, tint: Tint::NONE };
        let mut paper = Paper { width: 3, height: 1, pixels: vec![0; 3] };
        paper.draw(&[node]);
        assert_eq!(paper.pixels[0], 0xFFFF_0000);
        assert_eq!(paper.pixels[1] >> 24, 127);
        assert_eq!(paper.pixels[2], 0);
    }
}
