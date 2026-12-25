# Roadmap

1. **Inventory.** `python3 tools/inventory.py <game-folder>` identifies every file; `--targets` gives the `target.toml`
   entries. Record which version of the game this is and whether anything is packed.
2. **Analyse.** Ghidra on the native program and any libraries that belong to the game, FFDec on every movie with code.
3. **Map the boundary.** The commands the movies send to the native program and what it answers: files, saves, the USB
   hub, network. This is the interface both reconstructions share.
4. **Data formats.** The game's data files and saves, documented in `docs/`.
5. **Faithful reconstruction.** ActionScript rebuilt and compared with the original byte code; native code verified by
   differential tests.
6. **Enhanced build in Rust.** Native, without Flash. Scope and targets to be decided when the faithful side is far
   enough along.

## Prior art

[OpenFK](https://github.com/GittyMac/OpenFK) is an open-source replacement for the game's executable. It is useful for
checking findings about the boundary and data files. Check its licence before using any code from it; the reconstruction
here comes from the original.
