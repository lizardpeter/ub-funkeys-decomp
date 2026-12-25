//! The game in a window, on a computer or in a browser.
pub mod app;
pub mod files;
pub mod fonts;
pub mod player;
#[cfg(target_arch = "wasm32")]
mod web;
