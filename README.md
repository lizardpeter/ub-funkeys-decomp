# ub-funkeys-decomp

Decompilation of U.B. Funkeys (Radica/Mattel, Windows). The aim is a faithful reconstruction first, then an enhanced
build in Rust.

The game is a Flash game run by a native Windows program, so there are two halves:

- the native program, analysed with Ghidra
- the game itself in Flash movies, decompiled with FFDec

**It can be played**, on a computer and in a browser, without Flash or the hub:
[enhanced-rust](enhanced-rust/README.md).

Progress is in [STATUS.md](STATUS.md), how to work here in [AGENTS.md](AGENTS.md), and the plan in
[docs/roadmap.md](docs/roadmap.md).
