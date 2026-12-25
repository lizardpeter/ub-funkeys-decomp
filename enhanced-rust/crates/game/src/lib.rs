//! The game: the original's movies and scripts, and around them the program that `UBFunkeys.exe` was. Knows nothing of
//! windows, graphics cards or where files come from.
//!
//! What goes in and out of the scripts passes through here, and there is little of it: files that are known to be original
//! ([`originals`]), saves ([`Saves`]), and sounds. Nothing is ever sent anywhere, and no other file is read or written.
mod fonts;
pub mod originals;
mod program;
mod rdf;
mod saves;

use funkeys_movie::{Fallback, Movie, Node, Rect};
use funkeys_script::{Asked, Setup, Vm};
pub use funkeys_script::{Key, SoundAsked, Source};
pub use saves::Saves;
use std::{collections::VecDeque, sync::Arc};

/// The movie that everything starts with.
pub const MAIN: &str = "Main.swf";
/// The original's own movie with fonts for the others.
pub const FONT_LIBRARY: &str = "misc/font_lib.swf";

/// Reads movies, with the fonts that they share.
#[derive(Clone)]
pub struct Reader {
    library: Option<Arc<Movie>>,
    pub fallback: Fallback,
}

impl Reader {
    /// `library` is the file of [`FONT_LIBRARY`], if it was found.
    pub fn new(library: Option<&[u8]>) -> Reader {
        let library = library.and_then(|data| {
            let read = Movie::read(data, &|_| None);
            read.inspect_err(|e| log::warn!("{FONT_LIBRARY}: {e}")).ok().map(Arc::new)
        });
        Reader { fallback: fonts::fallback(library.clone()), library }
    }

    /// Reads a movie, or a picture as a movie that shows it.
    pub fn read(&self, file: &[u8]) -> Result<Movie, String> {
        if !file.starts_with(b"FWS") && !file.starts_with(b"CWS") && !file.starts_with(b"ZWS") {
            return Movie::picture(file);
        }
        let library = |name: &str| if name.eq_ignore_ascii_case(FONT_LIBRARY) { self.library.clone() } else { None };
        Movie::read(file, &library)
    }
}

/// Who asked for a file.
#[derive(Clone, Copy, Debug)]
pub enum For {
    Script(u32),
    Program(u32),
}

/// A file of the original that the game waits for. The answer goes to [`Game::arrived`].
#[derive(Debug)]
pub struct Wanted {
    pub what: For,
    /// As it is spelt on the disk.
    pub name: &'static str,
}

/// Date and time where the player is.
#[derive(Clone, Copy)]
pub struct Clock {
    /// Milliseconds since 1970, UTC.
    pub now: f64,
    /// Minutes that local time is ahead of UTC.
    pub zone: f64,
}

/// One of the toys.
#[derive(Clone, Debug)]
pub struct Figure {
    pub id: u32,
    pub name: String,
}

pub struct Game {
    pub vm: Vm,
    /// Every figure, once the game has read its list.
    pub figures: Vec<Figure>,
    pub saves: Saves,
    /// Files to read next. Whoever runs the game takes them out.
    pub wanted: Vec<Wanted>,
    /// Sounds to start, change and stop, likewise.
    pub sounds: Vec<SoundAsked>,
    pub closed: bool,
    /// Whether the scripts want the whole screen, when they have said something new about it.
    pub full_screen: Option<bool>,
    stage: Rect,
    background: [u8; 4],
    /// Messages for the movie, sent one at a time.
    queue: VecDeque<String>,
    waiting: bool,
    loaded: bool,
    commands: Vec<(u32, program::Command)>,
    next: u32,
}

impl Game {
    /// `main` is the file of [`MAIN`].
    pub fn new(main: &[u8], reader: Reader, saves: Saves, clock: Clock, seed: u64) -> Result<Game, String> {
        originals::check(MAIN, main)?;
        let movie = reader.read(main)?;
        let (stage, background) = (movie.stage, movie.background);
        let fallback = reader.fallback.clone();
        let read = Box::new(move |file: &[u8]| reader.read(file));
        let setup = Setup { fallback, reader: read, now: clock.now, zone: clock.zone, seed };
        let mut game = Game {
            vm: Vm::new(movie, MAIN, setup),
            figures: Vec::new(),
            saves,
            wanted: Vec::new(),
            sounds: Vec::new(),
            closed: false,
            full_screen: None,
            stage,
            background,
            queue: VecDeque::new(),
            waiting: false,
            loaded: false,
            commands: Vec::new(),
            next: 1,
        };
        game.version();
        // There is no need for the real hub: this one is always there, empty at first.
        game.figure(None);
        game.asked();
        Ok(game)
    }

    pub fn update(&mut self, milliseconds: f64) {
        self.vm.update(milliseconds);
        self.asked();
        self.send_next();
    }

    /// Hands on what the scripts have asked for.
    fn asked(&mut self) {
        while !self.vm.asked.is_empty() {
            for asked in std::mem::take(&mut self.vm.asked) {
                match asked {
                    Asked::Command(name, text) => {
                        if name.eq_ignore_ascii_case("SendMsg") {
                            self.receive(&text);
                        }
                    }
                    Asked::File(ticket, name) => match originals::find(&name) {
                        Some(name) => self.wanted.push(Wanted { what: For::Script(ticket), name }),
                        None => {
                            log::info!("no original file is called {name}");
                            self.vm.loaded(ticket, &name, Err("no such file".into()));
                        }
                    },
                    Asked::Sound(s) => self.sounds.push(s),
                }
            }
        }
    }

    /// The answer to something in [`Game::wanted`]. A file that is not the original counts as missing.
    pub fn arrived(&mut self, wanted: &Wanted, file: Result<Vec<u8>, String>) {
        let file = file.and_then(|f| originals::check(wanted.name, &f).map(|()| f));
        if let Err(e) = &file {
            log::warn!("{e}");
        }
        match wanted.what {
            For::Script(ticket) => self.vm.loaded(ticket, wanted.name, file),
            For::Program(ticket) => self.data_arrived(ticket, file.ok()),
        }
        self.asked();
    }

    /// What to draw, in the pixels of [`Game::stage`].
    pub fn scene(&self) -> Vec<Node> {
        self.vm.stage.scene()
    }

    pub fn stage(&self) -> Rect {
        self.stage
    }

    pub fn background(&self) -> [u8; 4] {
        self.background
    }

    /// A figure is put on the hub, by its number in `funkeys.rdf`. None takes it off.
    pub fn figure(&mut self, figure: Option<u32>) {
        let id = figure.map_or("FFFFFFF000000000".into(), |f| format!("FFFFFFF0{f:08X}"));
        self.send(format!("<commands><bitybyte id=\"{id}\"/></commands>"));
    }

    /// The right button, which the original kept from Flash and told the scripts about.
    pub fn right_click(&mut self, x: f32, y: f32) {
        self.send(format!("<commands><rightclick x=\"{}\" y=\"{}\"/></commands>", x.round(), y.round()));
    }

    /// Saves the player at once. The scripts save after everything that counts and when the game is closed, but a tab of a
    /// browser is just gone.
    pub fn save(&mut self) {
        self.vm.poke("User.forceSaveProfile", &[]);
        self.asked();
    }

    /// The player wants to close the window. The scripts save first, and then close it.
    pub fn close(&mut self) {
        self.send("<commands><radicaclose/></commands>".into());
    }
}
