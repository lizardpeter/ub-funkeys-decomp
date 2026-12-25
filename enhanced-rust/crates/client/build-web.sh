#!/bin/sh
# Builds the browser version into enhanced-rust/dist. Needs the wasm32-unknown-unknown target, and wasm-bindgen-cli of the
# version in Cargo.lock. Any web server can serve dist/; it holds nothing of the original game, which index.html fetches from
# this repository, or from the address after ?files=.
set -e
cd "$(dirname "$0")/../.."
cargo build --release --lib --target wasm32-unknown-unknown
rm -rf dist
wasm-bindgen --target web --no-typescript --out-name funkeys --out-dir dist target/wasm32-unknown-unknown/release/funkeys.wasm
cp crates/client/web/index.html crates/client/assets/OFL.txt dist/
ls -l dist
