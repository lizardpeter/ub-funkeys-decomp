//! `UB-Funkeys [folder of the original game] [movie to look at]`
#[cfg(not(target_arch = "wasm32"))]
fn main() -> Result<(), String> {
    env_logger::init();
    let mut args = std::env::args().skip(1);
    // the game's folder, or the one in this repository when run from here
    let places = ["RadicaGame", ".", "originals/v5/RadicaGame", "../originals/v5/RadicaGame"];
    let there = |p: &&str| std::path::Path::new(p).join("Main.swf").exists();
    let folder = args.next().or_else(|| places.iter().find(|p| there(p)).map(|p| p.to_string()));
    let folder = folder.ok_or("Start this in the folder of the original game (RadicaGame), or name that folder.")?;
    let keep = funkeys::keep::Keep::new(funkeys::keep::Keep::usual());
    funkeys::app::run(funkeys::app::Setup { files: funkeys::files::Files(folder), movie: args.next(), keep })
}

#[cfg(target_arch = "wasm32")]
fn main() {}
