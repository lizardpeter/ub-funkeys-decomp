//! Plays the original without a window: a new player, a mini-game, and the same player after a restart.
use funkeys_game::{Clock, FONT_LIBRARY, Game, Key, MAIN, Reader, Saves};
use std::path::PathBuf;

struct Play(Game);

fn read(name: &str) -> Result<Vec<u8>, String> {
    let folder = PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../../../originals/v5/RadicaGame");
    std::fs::read(folder.join(name)).map_err(|e| e.to_string())
}

impl Play {
    fn start(saves: Saves) -> Play {
        let reader = Reader::new(read(FONT_LIBRARY).ok().as_deref());
        let clock = Clock { now: 1.25e12, zone: -300.0 };
        let mut play = Play(Game::new(&read(MAIN).unwrap(), reader, saves, clock, 1).unwrap());
        play.wait(8.0);
        play
    }

    fn wait(&mut self, seconds: f64) {
        for _ in 0..(seconds * 30.0) as u32 {
            self.0.update(1000.0 / 30.0);
            for w in std::mem::take(&mut self.0.wanted) {
                self.0.arrived(&w, read(w.name));
            }
            self.0.sounds.clear();
        }
    }

    fn click(&mut self, x: f32, y: f32) {
        self.0.vm.pointer_moved(x, y);
        self.0.vm.pointer_pressed(true);
        self.wait(0.1);
        self.0.vm.pointer_pressed(false);
        self.wait(1.0);
    }

    fn write(&mut self, x: f32, y: f32, text: &str) {
        self.click(x, y);
        for c in text.chars() {
            let key = Key { code: c.to_ascii_uppercase().into(), letter: Some(c) };
            self.0.vm.key(&key, true);
            self.0.vm.key(&key, false);
        }
    }

    fn look(&mut self, path: &str) -> String {
        self.0.vm.look(path)
    }

    fn open_game(&mut self, id: u32) {
        self.0.vm.poke("screenMng_mc.openNewScreen", &["game", &format!("id={id};zoneid=city;mode=0")]);
        self.wait(6.0);
    }

    fn no_errors(&self) {
        assert_eq!(self.0.vm.errors, 0, "{:?}", self.0.vm.log);
    }
}

#[test]
fn a_player_starts_plays_and_comes_back() {
    let mut play = Play::start(Saves::default());
    play.click(235.0, 251.0);
    for (y, text) in [(271.0, "Peter"), (309.0, "abcd"), (347.0, "abcd"), (391.0, "pet"), (430.0, "dog")] {
        play.write(436.0, y, text);
    }
    play.click(300.0, 526.0);
    play.wait(18.0);
    assert_eq!(play.look("User.sName"), "string PETER");
    play.click(731.0, 45.0); // enough of the mayor

    // Funkey Fighters needs a fighter on the hub (Raj), and loads it only into a clip that says it is empty
    play.0.figure(Some(0x103));
    play.wait(6.0);
    play.open_game(43);
    play.click(400.0, 498.0);
    play.wait(5.0);
    assert!(play.0.vm.tree().iter().any(|l| l.trim_start().starts_with("you clip")), "nobody fights");

    // an ActionScript 3 game can't run: it goes back instead of leaving a black screen
    play.open_game(46);
    assert_eq!(play.look("screenMng_mc.game_mc"), "undefined undefined");
    play.0.save();
    play.no_errors();
    assert!(play.0.saves.get("peter/profile.rdf").is_some());

    // the saves as they come from the disk
    let names = ["system/users.rdf", "peter/profile.rdf", "peter/created"];
    let saves = names.map(|n| (n.to_string(), play.0.saves.get(n).unwrap().to_vec()));
    let mut play = Play::start(Saves::new(saves.to_vec()));
    play.click(235.0, 303.0);
    let list = "popupMng_mc.login_player_mc.content_mc.login_cb";
    play.click(496.0, 218.0);
    play.click(430.0, 262.0);
    assert_eq!(play.look(&format!("{list}.text")), "string PETER");
    play.click(294.0, 328.0);
    play.wait(6.0);
    assert_eq!(play.look("User.sName"), "string PETER");
    play.no_errors();
}

#[test]
fn settings_of_components_come_before_what_others_set() {
    let mut play = Play::start(Saves::default());
    play.click(240.0, 453.0);
    play.wait(1.0);
    let label = play.look("popupMng_mc.game_options_mc.content_mc.update_lbl.text");
    assert_eq!(label, "string CHECK FOR UPDATES:");
    play.no_errors();
}
