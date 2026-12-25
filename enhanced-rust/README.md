# Enhanced build in Rust

U.B. Funkeys without Flash and without Windows: one program in Rust that draws with [wgpu](https://wgpu.rs). It runs on a
computer (Vulkan, DirectX 12, Metal) and in a browser (WebAssembly with WebGPU, or WebGL 2 where that is missing).

It reads the original game's files and runs their scripts in an interpreter of our own. None of the game is built in. The
native program around the movie (data files, saves, commands) is ported to Rust.

**Works:** new players, saves and login, Funkeystown and its characters, the crib, 45 of the 47 mini-games, sound and music,
and choosing a figure without the hub. **Not yet:** Lillytadd Tiles, Rasteroids and the other parts in ActionScript 3; the
game goes back to where you were instead. What needed Mattel's servers stays closed. The plan is in
[the roadmap](../docs/roadmap.md).

## Only original files, and no way out

The game loads a file only if its SHA-256 is in [`originals.tsv`](crates/game/src/originals.tsv): 5,595 files of version 5.0
that we could account for ([how](../docs/builds.md)), listed by `tools/trusted.py`. The trunk's window
(`trunk/popup_trunk.swf`) was changed by somebody in 2018, so it is refused until an original copy turns up. Scripts can only
draw, play sounds, ask for files on that list, and store players. They can't reach the network, other files or programs.

## Running

```
cargo run --release                              plays, with the files from ../originals/v5/RadicaGame
cargo run --release -- <RadicaGame folder>       plays, with the files from another folder
cargo run --release -- <folder> misc/splash.swf  shows one movie without its scripts; Page Down and Page Up for the others
```

| Key | |
|---|---|
| Page Down, Page Up | puts the next figure on the hub, or the one before |
| End | takes it off |
| F11 | whole screen |

Players are kept in the usual folder for programs' files, as `UB Funkeys` (Windows: `%APPDATA%`), in the original's format, or
in the browser's storage. The game is saved when it says so, every minute, and when the window loses the focus.

Linux needs a graphics driver and, to build, `libasound2-dev`.

For a browser, `crates/client/build-web.sh` makes `dist/`, which any web server can serve. The page takes the original's files
from this repository on GitHub, or from the address after `?files=`; `?movie=zones/layout_space.swf` shows one movie.

## Source

| Crate | What |
|---|---|
| `crates/movie` | Reads `.swf` files (with the `swf` crate) and keeps what is on the stage. `drawing.rs` joins Flash's loose edges into areas, `text.rs` lays out text. Knows nothing of windows or graphics cards. |
| `crates/render` | Draws that. `mesh.rs` makes triangles for the size that is shown, `lib.rs` plans and records the passes, `effect.rs` and `filter.wgsl` are Flash's filters. |
| `crates/script` | Runs ActionScript 1 and 2: `code.rs` decodes, `run.rs` executes, `heap.rs` clears up, the others are Flash's own classes. |
| `crates/game` | The game without a window: `program.rs` is the native program (from `src/native/`), `rdf.rs` the data files, `saves.rs` the players, `originals.rs` what may be loaded, `fonts.rs` the stand-in fonts. |
| `crates/client` | The window, sound, files, and the web page. |

Fonts: 4 in 10 text fields use a font that is not in their own movie. Comic Sans is complete in the game's own `misc/font_lib.swf`;
Liberation Sans and Serif ([licence](crates/game/assets/OFL.txt)) stand in for the rest.

## Checking

```
cargo test --release --workspace          reads every movie of the original, tests the interpreter, and plays (crates/game/tests/play.rs)
python3 tests/browser.py <out>            the start of the game in Chrome, with WebGPU and with WebGL
python3 tests/compare_ffdec.py <out>      first frames next to FFDec's
python3 tests/language.py                 compiles the interpreter's test program again after a change
cargo run --release --example play -- ../originals/v5/RadicaGame wait:5 shot:menu.png      plays by commands, without a window
cargo run --release --example capture -- ../originals/v5/RadicaGame <out> 1.5 misc/MainMenu.swf@0,30    pictures of frames
```

All 47 mini-games were opened, and the 45 that can run get past their instructions, to the game or the notice of its first
round, without a script error.
They were not played to the end.

Of 200 random movies, 194 differ from FFDec's picture in at most 0.5% of their pixels. The others were looked at: small
pictures that we smooth and the original doesn't, and the edges of glows. In a first sample, FFDec itself was wrong three
times (flags left out, scaled boxes cut into pieces, a fade to black not applied). Real Flash Player has not been compared
yet.

What differs from the original on purpose is in [`records/patches.tsv`](../records/patches.tsv).
