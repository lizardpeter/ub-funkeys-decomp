# Roadmap

1. **Done:** version 5.0 verified file by file, version 1 discs unpacked and compared ([builds](builds.md)); native programs through Ghidra with their
   original class, method and unit names; all Flash code decompiled; the interface between them
   ([native-interface](native-interface.md)); the data file format ([rdf](rdf.md)).
2. **Compile like Macromedia's compiler** so that the large classes match too ([verification](verification.md) has the
   list), starting with the shared ones in `Main.swf`.
3. **Trace what 5.0 added** to the interface: ActionScript 3 window, multiplayer (`Arkone` server), Funkey Trunk, updater.
4. **Native side:** attribute the remaining game units (`analysis/UBFunkeys_v5/delphi/units.txt`, names starting with `u`), then reconstruct them as was done for `TCrypt`. Read
   the hub protocol in `MegaByte.exe`.
5. **ActionScript 3:** the Paradox Green games. Needs its own compiler and comparison.
6. **Enhanced build in Rust.** Native, without Flash, reading the original game files. Scope and targets to be decided
   when the faithful side is far enough along.

## Prior art

[OpenFK](https://github.com/GittyMac/OpenFK) is an open-source replacement for the game's executable. It is useful for
checking findings about the boundary and data files. Check its licence before using any code from it; the reconstruction
here comes from the original.
