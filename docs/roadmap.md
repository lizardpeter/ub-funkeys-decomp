# Roadmap

1. **Done:** both version 1 discs unpacked and compared ([builds](builds.md)); native programs through Ghidra with their
   original class, method and unit names; all Flash code decompiled; the interface between them
   ([native-interface](native-interface.md)); the data file format ([rdf](rdf.md)).
2. **Find a trustworthy 5.0** and repeat the analysis on it ([builds](builds.md)).
3. **Native side:** attribute the remaining game units (`uFlashManager`, `uCrypt`, `uNetManager`, `uCheckUpdate`,
   `uLoadUpdate`, `uSettings`), then reconstruct them, starting with `TCrypt`, which `tools/formats/rdf.py` can test. Read
   the hub protocol in `MegaByte.exe`.
4. **Flash side:** rebuild the ActionScript so that it compiles, starting with the shared classes in `Main.swf`, and
   compare it with the original byte code.
5. **Enhanced build in Rust.** Native, without Flash, reading the original game files. Scope and targets to be decided
   when the faithful side is far enough along.

## Prior art

[OpenFK](https://github.com/GittyMac/OpenFK) is an open-source replacement for the game's executable. It is useful for
checking findings about the boundary and data files. Check its licence before using any code from it; the reconstruction
here comes from the original.
