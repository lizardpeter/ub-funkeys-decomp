//! What the page (web/index.html) calls.
use crate::{
    app::{self, Setup},
    files::Files,
    keep::Keep,
};
use wasm_bindgen::prelude::*;

#[wasm_bindgen]
extern "C" {
    /// Shows a message in place of the game.
    #[wasm_bindgen(js_name = funkeysFailed)]
    pub fn fail(message: &str);
    /// The first picture is there.
    #[wasm_bindgen(js_name = funkeysReady)]
    pub fn ready();
}

pub fn canvas() -> Option<web_sys::HtmlCanvasElement> {
    web_sys::window()?.document()?.get_element_by_id("game")?.dyn_into().ok()
}

/// `files` is the address of the original's folder, `movie` one of the files in it to look at instead of playing.
#[wasm_bindgen]
pub fn start(files: String, movie: Option<String>) {
    console_error_panic_hook::set_once();
    let _ = console_log::init_with_level(log::Level::Info);
    if let Err(e) = app::run(Setup { files: Files(files), movie, keep: Keep::default() }) {
        fail(&e);
    }
}
