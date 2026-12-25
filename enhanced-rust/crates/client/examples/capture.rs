//! Plays original movies without their scripts and without a window, and saves pictures of them:
//!
//!     cargo run --release --example capture -- <folder of the original> <out folder> <scale> <movie.swf>[@frame,frame...]...
//!
//! A frame is how many times the movie moved on before its picture is taken; without any, it is taken at the start.
use funkeys::{files::Files, player::Player, shot::Camera};
use funkeys_game::{FONT_LIBRARY, Reader};

fn main() {
    let args: Vec<String> = std::env::args().skip(1).collect();
    let scale: f32 = args[2].parse().expect("a scale");
    let files = Files(args[0].clone());
    let mut camera = Camera::new().expect("a graphics card or a stand-in");
    let reader = Reader::new(files.read(FONT_LIBRARY).ok().as_deref());
    for arg in &args[3..] {
        let (path, frames) = arg.rsplit_once('@').unwrap_or((arg, "0"));
        let mut player = Player::read(&reader, &files.read(path).expect(path)).expect(path);
        let stage = player.movie.stage;
        let size = ((stage.width() * scale).ceil() as u32, (stage.height() * scale).ceil() as u32);
        let mut now = 0;
        for frame in frames.split(',').map(|f| f.parse::<u32>().expect("a frame")) {
            while now < frame {
                player.stage.tick();
                now += 1;
            }
            let rows = camera.take(size, |r, to| player.draw(r, to, size)).expect("a picture");
            let name = std::path::Path::new(path).file_stem().unwrap_or_default().to_string_lossy();
            let out = format!("{}/{name}-{frame}.png", args[1]);
            image::save_buffer(out, &rows, size.0, size.1, image::ColorType::Rgba8).expect("a file");
        }
    }
}
