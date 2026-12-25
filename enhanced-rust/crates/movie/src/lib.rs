//! Reads the game's original movies and plays their timelines. Knows nothing of windows or graphics cards.
mod bitmap;
mod canvas;
mod drawing;
mod geom;
mod movie;
mod paper;
mod stage;
mod text;

pub use bitmap::{Bitmap, Pixels};
pub use canvas::Canvas;
pub use drawing::{Cap, Contour, Drawing, Fill, Join, Morph, Paint, Segment, Spread, Stroke};
pub use geom::{Matrix, Rect, Tint};
pub use movie::{Button, ButtonRecord, Character, Event, Frame, Library, Movie, Op, Place, Sound, Stream, Timeline};
pub use paper::Paper;
pub use stage::{Clip, Depth, Fallback, Happening, Id, Kind, Node, Object, Stage, bounds};
pub use swf;
pub use swf::{BlendMode, ButtonState, Filter};
pub use text::{Align, AutoSize, Field, Font, Glyph, Label, Layout, Letter, Line, Style};
