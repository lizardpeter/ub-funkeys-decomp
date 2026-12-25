//! What scripts draw into a clip with lines, curves and fills.
use crate::{Bitmap, Cap, Contour, Drawing, Fill, Join, Matrix, Paint, Segment, Stroke};
use std::{cell::OnceCell, sync::Arc};

#[derive(Default)]
pub struct Canvas {
    done: Vec<Paint>,
    fill: Option<(Fill, Vec<Contour>)>,
    /// The lines since the fill began, which end up above it.
    lines: Vec<Paint>,
    line: Option<(Stroke, [u8; 4])>,
    pen: [f32; 2],
    made: OnceCell<Option<Arc<Drawing>>>,
}

impl Canvas {
    pub fn clear(&mut self) {
        *self = Canvas::default();
    }

    /// None for no lines.
    pub fn line_style(&mut self, style: Option<(f32, [u8; 4])>) {
        self.line = style.map(|(width, color)| {
            (Stroke { width, scales: true, start: Cap::Round, end: Cap::Round, join: Join::Round }, color)
        });
        self.lines.retain(|p| !p.contours.is_empty());
        if let Some((stroke, color)) = self.line {
            self.lines.push(Paint { fill: Fill::Color(color), stroke: Some(stroke), contours: Vec::new() });
        }
    }

    pub fn begin_fill(&mut self, fill: Fill) {
        self.end_fill();
        self.fill = Some((fill, vec![Contour { start: self.pen, segments: Vec::new() }]));
    }

    pub fn end_fill(&mut self) {
        self.made = OnceCell::new();
        if let Some((fill, mut contours)) = self.fill.take() {
            contours.retain(|c| !c.segments.is_empty());
            if !contours.is_empty() {
                self.done.push(Paint { fill, stroke: None, contours });
            }
        }
        self.done.extend(self.lines.drain(..).filter(|p| !p.contours.is_empty()));
        if let Some((stroke, color)) = self.line {
            self.lines.push(Paint { fill: Fill::Color(color), stroke: Some(stroke), contours: Vec::new() });
        }
    }

    pub fn move_to(&mut self, to: [f32; 2]) {
        self.pen = to;
        if let Some((_, contours)) = &mut self.fill {
            contours.push(Contour { start: to, segments: Vec::new() });
        }
        if let Some(line) = self.lines.last_mut().filter(|p| !p.contours.is_empty()) {
            line.contours.push(Contour { start: to, segments: Vec::new() });
        }
    }

    pub fn line_to(&mut self, to: [f32; 2]) {
        self.go(Segment::Line(to), to);
    }

    pub fn curve_to(&mut self, control: [f32; 2], to: [f32; 2]) {
        self.go(Segment::Curve(control, to), to);
    }

    fn go(&mut self, segment: Segment, to: [f32; 2]) {
        self.made = OnceCell::new();
        if let Some(c) = self.fill.as_mut().and_then(|(_, c)| c.last_mut()) {
            c.segments.push(segment);
        }
        if let Some(line) = self.lines.last_mut() {
            if line.contours.is_empty() {
                line.contours.push(Contour { start: self.pen, segments: Vec::new() });
            }
            if let Some(c) = line.contours.last_mut() {
                c.segments.push(segment);
            }
        }
        self.pen = to;
    }

    /// Shows a picture at the clip's own place.
    pub fn picture(&mut self, bitmap: Arc<Bitmap>) {
        self.made = OnceCell::new();
        self.done.push(picture(bitmap));
    }

    pub fn drawing(&self) -> Option<&Arc<Drawing>> {
        self.made
            .get_or_init(|| {
                let mut paints = self.done.clone();
                // A fill shows before it is ended.
                if let Some((fill, contours)) = &self.fill {
                    let contours: Vec<_> = contours.iter().filter(|c| !c.segments.is_empty()).cloned().collect();
                    if !contours.is_empty() {
                        paints.push(Paint { fill: fill.clone(), stroke: None, contours });
                    }
                }
                paints.extend(self.lines.iter().filter(|p| p.contours.iter().any(|c| !c.segments.is_empty())).cloned());
                (!paints.is_empty()).then(|| Arc::new(Drawing::new(paints)))
            })
            .as_ref()
    }
}

/// A picture as an area of its own size.
pub(crate) fn picture(bitmap: Arc<Bitmap>) -> Paint {
    let (w, h) = (bitmap.pixels().width as f32, bitmap.pixels().height as f32);
    let sides = [[w, 0.0], [w, h], [0.0, h], [0.0, 0.0]].map(Segment::Line).to_vec();
    Paint {
        fill: Fill::Picture { bitmap, matrix: Matrix::IDENTITY, repeat: false },
        stroke: None,
        contours: vec![Contour { start: [0.0, 0.0], segments: sides }],
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn a_fill_with_a_line_is_an_area_below_an_outline() {
        let mut c = Canvas::default();
        assert!(c.drawing().is_none());
        c.line_style(Some((2.0, [0, 0, 0, 255])));
        c.begin_fill(Fill::Color([255, 0, 0, 255]));
        c.move_to([10.0, 10.0]);
        for p in [[20.0, 10.0], [20.0, 20.0], [10.0, 20.0], [10.0, 10.0]] {
            c.line_to(p);
        }
        // before and after the end of the fill it looks alike
        for _ in 0..2 {
            let d = c.drawing().unwrap();
            assert_eq!(d.paints.iter().map(|p| p.stroke.is_some()).collect::<Vec<_>>(), [false, true]);
            assert_eq!((d.bounds.min, d.bounds.max), ([9.0, 9.0], [21.0, 21.0]));
            c.end_fill();
        }
    }
}
