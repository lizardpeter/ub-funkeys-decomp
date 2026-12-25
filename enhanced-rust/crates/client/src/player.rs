//! One movie playing in a window of any size, without its scripts. For looking at the art.
use funkeys_game::Reader;
use funkeys_movie::{ButtonState, Id, Matrix, Movie, Rect, Stage};
use funkeys_render::Renderer;
use std::sync::Arc;

pub struct Player {
    pub movie: Arc<Movie>,
    pub stage: Stage,
    /// Time since the last frame, in seconds.
    late: f64,
    /// Until the next frame, in seconds.
    pub wait: f64,
    over: Option<Id>,
    down: bool,
}

impl Player {
    pub fn read(reader: &Reader, file: &[u8]) -> Result<Player, String> {
        let movie = Arc::new(reader.read(file)?);
        let stage = Stage::new(movie.clone(), reader.fallback.clone());
        Ok(Player { movie, stage, late: 0.0, wait: 0.0, over: None, down: false })
    }

    /// Lets time pass. Movies keep their own speed whatever the display's is.
    pub fn update(&mut self, seconds: f64) {
        let frame = 1.0 / f64::from(self.movie.frame_rate.max(1.0));
        // after a long break it goes on, instead of catching up
        self.late = (self.late + seconds).min(frame * 5.0);
        while self.late >= frame {
            self.late -= frame;
            self.stage.tick();
        }
        self.wait = frame - self.late;
        // what the pointer was over may have gone
        if self.over.is_some_and(|id| self.stage.get(id).is_none()) {
            self.over = None;
        }
    }

    /// Tells where the pointer is in the window, and whether it's pressed. Says whether that changed the picture.
    pub fn point(&mut self, at: [f32; 2], down: bool, size: (u32, u32)) -> bool {
        let place = fit(self.movie.stage, size).invert().map(|m| m.apply(at));
        let over = place.filter(|p| self.movie.stage.contains(*p)).and_then(|p| self.stage.button_at(p));
        if (over, down) == (self.over, self.down) {
            return false;
        }
        if let Some(old) = self.over.filter(|o| Some(*o) != over) {
            self.stage.press(old, ButtonState::UP);
        }
        if let Some(new) = over {
            self.stage.press(new, if down { ButtonState::DOWN } else { ButtonState::OVER });
        }
        (self.over, self.down) = (over, down);
        true
    }

    pub fn over_button(&self) -> bool {
        self.over.is_some()
    }

    pub fn draw(&self, renderer: &mut Renderer, to: &wgpu::TextureView, size: (u32, u32)) {
        let view = fit(self.movie.stage, size);
        let inside: Rect = self.movie.stage.through(&view);
        renderer.draw(to, size, &self.stage.scene(), &view, inside, self.movie.background);
    }
}

/// From a stage's pixels to the window's, as large as fits.
pub fn fit(stage: Rect, (w, h): (u32, u32)) -> Matrix {
    let scale = (w as f32 / stage.width()).min(h as f32 / stage.height());
    let (left, top) = ((w as f32 - stage.width() * scale) / 2.0, (h as f32 - stage.height() * scale) / 2.0);
    Matrix::shift(-stage.min[0], -stage.min[1]).then(&Matrix::scale(scale, scale)).then(&Matrix::shift(left, top))
}
