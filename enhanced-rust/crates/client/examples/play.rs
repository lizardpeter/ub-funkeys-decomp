//! Plays the game without a window, says what goes on and saves pictures:
//!
//!     cargo run --release --example play -- <RadicaGame folder> <command>...
//!
//! Commands: `wait:<seconds>`, `tree`, `log`, `look:<a.b.c>`, `poke:<a.b.method>,<text>...`, `click:<name or x,y>`,
//! `type:<text>`, `figure:<hexadecimal number>`, `counts`, `shot:<file.png>`. `saves:<folder>` starts with the players in there.
use funkeys::{keep::Keep, player::fit, shot::Camera};
use funkeys_game::{Clock, FONT_LIBRARY, Game, Key, MAIN, Reader, Saves};
use std::{path::Path, time::Instant};

fn main() {
    let args: Vec<String> = std::env::args().skip(1).collect();
    let folder = Path::new(&args[0]);
    let read = |name: &str| std::fs::read(folder.join(name)).map_err(|e| format!("{name}: {e}"));
    let reader = Reader::new(read(FONT_LIBRARY).ok().as_deref());
    let clock = Clock { now: 1.25e12, zone: -300.0 };
    let saves = args.iter().find_map(|a| a.strip_prefix("saves:"));
    let saves = saves.map_or_else(Saves::default, |f| Keep::new(Some(f.into())).load());
    let mut game = Game::new(&read(MAIN).expect(MAIN), reader, saves, clock, 1).expect("the game");
    let wait = |game: &mut Game, seconds: f64| {
        let start = Instant::now();
        for _ in 0..(seconds * 30.0) as u32 {
            game.update(1000.0 / 30.0);
            for w in std::mem::take(&mut game.wanted) {
                println!("  reads {}", w.name);
                game.arrived(&w, read(w.name));
            }
            for s in std::mem::take(&mut game.sounds) {
                println!("  sound {s:?}");
            }
        }
        println!("{seconds} s took {:.2} s", start.elapsed().as_secs_f64());
    };
    let mut camera = None;
    for command in &args[1..] {
        let (name, value) = command.split_once(':').unwrap_or((command, ""));
        println!("> {command}");
        match name {
            "saves" => {}
            "wait" => wait(&mut game, value.parse().expect("seconds")),
            "tree" => game.vm.tree().iter().filter(|l| l.contains(value)).for_each(|l| println!("{l}")),
            "log" => game.vm.log.drain(..).for_each(|l| println!("  {l}")),
            "look" => println!("{}", game.vm.look(value)),
            "poke" => {
                let mut parts = value.split(',');
                let path = parts.next().unwrap_or_default();
                println!("{}", game.vm.poke(path, &parts.collect::<Vec<_>>()));
            }
            "click" => {
                let at = value.split_once(',').and_then(|(x, y)| Some([x.parse().ok()?, y.parse().ok()?]));
                let Some([x, y]) = at.or_else(|| game.vm.find_named(value)) else {
                    println!("nothing is called {value}");
                    continue;
                };
                println!("at {x},{y}");
                game.vm.pointer_moved(x, y);
                game.vm.pointer_pressed(true);
                wait(&mut game, 0.1);
                game.vm.pointer_pressed(false);
            }
            "type" => {
                for c in value.chars() {
                    let key = Key { code: c.to_ascii_uppercase().into(), letter: Some(c) };
                    game.vm.key(&key, true);
                    game.vm.key(&key, false);
                }
            }
            "figure" => game.figure(u32::from_str_radix(value, 16).ok()),
            "counts" => println!("{:?}", game.vm.counts()),
            "shot" => {
                let camera = camera.get_or_insert_with(|| Camera::new().expect("a graphics card or a stand-in"));
                let (stage, back) = (game.stage(), game.background());
                let (w, h) = (stage.width() as u32, stage.height() as u32);
                let (view, scene) = (fit(stage, (w, h)), game.scene());
                let rows = camera.take((w, h), |r, to| r.draw(to, (w, h), &scene, &view, stage, back)).expect("a picture");
                image::save_buffer(value, &rows, w, h, image::ColorType::Rgba8).expect("a file");
            }
            _ => panic!("no command {name}"),
        }
    }
    println!("{} errors in scripts", game.vm.errors);
}
