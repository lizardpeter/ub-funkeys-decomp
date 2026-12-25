# Roadmap

1. **Done:** version 5.0 verified file by file, version 1 discs unpacked and compared ([builds](builds.md)); native programs through Ghidra with their
   original class, method and unit names; all Flash code decompiled; the interface between them
   ([native-interface](native-interface.md)); the data file format ([rdf](rdf.md)).
2. **Done, except 24 scripts:** all ActionScript 1 and 2 code compiles back to the original bytes ([as2c](as2c.md) has our
   compiler and what is left).
3. **Trace what 5.0 added:** the commands are done ([native-interface](native-interface.md)); multiplayer (`Arkone` server) is left.
4. **Native side:** every function of the game program now has its unit and a name of ours (`records/units.tsv`,
   `records/names.tsv`). Done: files, settings, commands, messages to and from the movie, windows for ActionScript 3 games
   (`uFlashManagerAS3`), the main window, [updates](updates.md), [requests to the servers](server.md),
   the log files. Left out on purpose: the window for web pages (`uIEWindow`, a frame around Internet Explorer for pages that
   are gone) and the debug window (`uDebugWindow`). Of `MegaByte.exe`, reading the figures is done ([hub](hub.md)); finding the
   device is described there but not reconstructed.
5. **ActionScript 3:** the Paradox Green games. Needs its own compiler and comparison.
6. **Enhanced build in Rust** ([enhanced-rust](../enhanced-rust/README.md)), for computers and browsers from one source:
   1. **Done:** reading and drawing every original movie with wgpu; a window, and a web page.
   2. **Done:** the original scripts (ActionScript 2) in an interpreter of our own, sound, and the native side: data files,
      commands, saves, figures. This is the game to test everything after it against.
   3. The parts in ActionScript 3: Lillytadd Tiles, Rasteroids and the levels that players make.
   4. Playing further: every mini-game to its end, shops, quests, all zones.
   5. The game's logic in Rust, part by part, starting with `Main.swf`, the engine that everything else hangs on. There are
      about 300,000 lines of ActionScript (with duplicates), much of it on timelines inside hundreds of movies.
   6. Fixes from `records/bugs.tsv` and improvements, each with a row in `records/patches.tsv`.

## Prior art

[OpenFK](https://github.com/GittyMac/OpenFK) is an open-source replacement for the game's executable. It is useful for
checking findings about the boundary and data files. Check its licence before using any code from it; the reconstruction
here comes from the original.
