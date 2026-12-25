# Enhanced build in Rust

U.B. Funkeys without Flash and without Windows: one program in Rust that draws with [wgpu](https://wgpu.rs). It runs on a
computer (Vulkan, DirectX 12, Metal) and in a browser (WebAssembly with WebGPU, or WebGL 2 where that is missing). It reads
the original game's files; nothing of them is built in.

**So far** it plays any single movie of the game: timelines, vector art, pictures, masks, blend modes, filters, text, and
buttons that react to the pointer. **Not yet:** the scripts, so there is no game behind the screens, and sound. The plan is
in [the roadmap](../docs/roadmap.md).

## Running

```
cargo run --release                                          the main menu, from ../originals/v5/RadicaGame
cargo run --release -- <RadicaGame folder> misc/splash.swf   another folder, another movie
```

Page Down and Page Up go through all 2,212 movies, F11 switches to the whole screen. Linux needs nothing but a graphics
driver.

For a browser, `crates/client/build-web.sh` makes `dist/`, which any web server can serve. The page takes the original's files
from this repository on GitHub, or from the address after `?files=`; `?movie=zones/layout_space.swf` picks a movie.

## Source

| Crate | What |
|---|---|
| `crates/movie` | Reads `.swf` files (with the `swf` crate) and plays them. `drawing.rs` joins Flash's loose edges into areas, `text.rs` lays out text, `stage.rs` keeps the objects on the screen and says what to draw. Knows nothing of windows or graphics cards. |
| `crates/render` | Draws that. `mesh.rs` makes triangles for the size that is shown, `lib.rs` plans and records the passes, `effect.rs` and `filter.wgsl` are Flash's filters. |
| `crates/client` | The window, files, stand-in fonts and the web page. |

Fonts: 4 in 10 text fields use a font that is not in their own movie. Comic Sans is complete in the game's own `misc/font_lib.swf`;
Liberation Sans and Serif ([licence](crates/client/assets/OFL.txt)) stand in for the rest.

## Checking

```
cargo test --release --workspace          reads, decodes and plays every movie of the original
cargo run --release --example capture -- ../originals/v5/RadicaGame <out> 1.5 misc/MainMenu.swf@0,30    pictures of frames
python3 tests/browser.py <out>            the browser version in Chrome, with WebGPU and with WebGL
python3 tests/compare_ffdec.py <out>      first frames next to FFDec's
```

Of 200 random movies, 194 differ from FFDec's picture in at most 0.5% of their pixels. The others were looked at: small
pictures that we smooth and the original doesn't, and the edges of glows. In a first sample, FFDec itself was wrong three
times (flags left out, scaled boxes cut into pieces, a fade to black not applied). Real Flash Player has not been compared
yet.

What differs from the original on purpose is in [`records/patches.tsv`](../records/patches.tsv).
