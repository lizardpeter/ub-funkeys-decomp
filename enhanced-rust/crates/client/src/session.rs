//! A game with its sound, its saves and its files.
use crate::{audio::Audio, keep::Keep};
use funkeys_game::{Clock, Game, Reader, Wanted};
use funkeys_render::Renderer;

pub struct Session {
    pub game: Game,
    audio: Audio,
    keep: Keep,
    /// The figure on the hub, by its place in the list.
    figure: Option<usize>,
    /// Seconds since the last save.
    unsaved: f64,
}

const SAVE_EVERY: f64 = 60.0;

#[cfg(not(target_arch = "wasm32"))]
fn clock() -> Clock {
    let now = chrono::Local::now();
    Clock { now: now.timestamp_millis() as f64, zone: f64::from(now.offset().local_minus_utc()) / 60.0 }
}

#[cfg(target_arch = "wasm32")]
fn clock() -> Clock {
    let now = js_sys::Date::new_0();
    Clock { now: now.get_time(), zone: -now.get_timezone_offset() }
}

impl Session {
    pub fn new(main: &[u8], reader: Reader, keep: Keep) -> Result<Session, String> {
        let clock = clock();
        let game = Game::new(main, reader, keep.load(), clock, clock.now as u64)?;
        Ok(Session { game, audio: Audio::default(), keep, figure: None, unsaved: 0.0 })
    }

    pub fn update(&mut self, seconds: f64) {
        // after a long break it goes on, instead of catching up
        self.game.update((seconds * 1000.0).min(250.0));
        self.after();
        self.unsaved += seconds;
        if self.unsaved > SAVE_EVERY {
            self.save();
        }
    }

    pub fn save(&mut self) {
        self.unsaved = 0.0;
        self.game.save();
        self.after();
    }

    /// Does what the game has asked for, except for files.
    fn after(&mut self) {
        std::mem::take(&mut self.game.sounds).into_iter().for_each(|s| self.audio.play(s));
        self.keep.store(&mut self.game.saves);
    }

    pub fn wanted(&mut self) -> Vec<Wanted> {
        std::mem::take(&mut self.game.wanted)
    }

    pub fn arrived(&mut self, wanted: &Wanted, file: Result<Vec<u8>, String>) {
        self.game.arrived(wanted, file);
        self.after();
    }

    pub fn wake(&self) {
        self.audio.wake();
    }

    /// Puts the next figure of the list on the hub, or the one before. Says its name.
    pub fn turn_figure(&mut self, by: isize) -> Option<&str> {
        let count = self.game.figures.len();
        if count == 0 {
            return None;
        }
        let next = match self.figure {
            Some(at) => (at as isize + by).rem_euclid(count as isize) as usize,
            None if by > 0 => 0,
            None => count - 1,
        };
        self.figure = Some(next);
        self.game.figure(Some(self.game.figures[next].id));
        Some(&self.game.figures[next].name)
    }

    pub fn take_figure_off(&mut self) {
        self.figure = None;
        self.game.figure(None);
    }

    pub fn draw(&self, renderer: &mut Renderer, to: &wgpu::TextureView, size: (u32, u32)) {
        let stage = self.game.stage();
        let view = crate::player::fit(stage, size);
        renderer.draw(to, size, &self.game.scene(), &view, stage.through(&view), self.game.background());
    }
}
