//! The game in a window, on a computer or in a browser.
pub mod app;
mod audio;
pub mod files;
pub mod keep;
mod keys;
pub mod player;
mod session;
pub mod shot;
#[cfg(target_arch = "wasm32")]
mod web;
