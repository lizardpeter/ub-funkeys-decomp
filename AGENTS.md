# Working in ub-funkeys-decomp

Decompilation of U.B. Funkeys for Windows. Read this before changing anything. The structure and method come from the
sister repos (`black-ops-3-decomp`, `a-christmas-santa-decomp`; the Flash side from `black-ops-1-press-kit-decomp`).
This repo owns its copy of the tools.

The target is version 5.0 (`v5`, builds `*_v5`). Version 1 is analysed too, for comparison.

## The one rule: generated vs authored

| Kind | Where | Who writes it |
|---|---|---|
| **Generated** | `analysis/`, `STATUS.md` | Only the scripts in `tools/`. Never hand-edit. |
| **Authored** | `src/`, `include/`, `enhanced-rust/`, `tests/`, `docs/`, `records/` | People and agents. |

If a generated file is wrong, fix the script that wrote it and re-run.

## Layout

```
target.toml                 the discs (URL, sha256), the native builds on them, tool versions
originals/v5/               the original game, version 5.0, untouched
originals/v1_us/, v1_eu/    the version 1 disc images (Git LFS: run `git lfs pull` to get them)
analysis/inventory/<disc>.tsv  GENERATED every installed file: size, sha256, what it is
analysis/inventory/v5_verified.tsv  GENERATED how each 5.0 file was verified
analysis/<build>/           GENERATED per native build: functions.tsv, delphi/ (original class, method and unit names),
                            ghidra/ (exports + saved project), pseudocode/<unit>.c, disasm/, logs/
analysis/swf/<disc>/index.tsv  GENERATED every script of every Flash movie, and which file holds its text
analysis/swf/<disc>/actionscript/  GENERATED each distinct script once, as <movie>/<script>
records/functions.tsv       status of each reconstructed native function
records/names.tsv           names and prototypes we gave to native functions; Ghidra uses them (tools/ghidra/run.sh)
records/units.tsv           names of units that the program itself does not tell
records/scripts.tsv         status of each reconstructed ActionScript file
records/bugs.tsv            everything in the original worth fixing, for the enhanced build
records/patches.tsv         every deliberate difference of the enhanced build
src/native/                 faithful reconstruction of the native programs, in Object Pascal; lib/ has parts of Delphi and
                            Windows they need; megabyte/ is the hub program, in C++
src/actionscript/           faithful reconstruction of the Flash code, as <movie>/<script> (docs/as2c.md)
tests/native/, tests/swf/   the tests behind every `matches` (docs/verification.md)
enhanced-rust/              AUTHORED enhanced build: Rust and wgpu, for computers and browsers (enhanced-rust/README.md).
                            The name enhanced/ is reserved for an enhanced build in C++; never put Rust there
docs/<topic>.md             method notes and findings: topic names, never dates
tools/                      fetch_originals.py, inventory.py, delphi/, ghidra/, swf/ (with our ActionScript compiler), formats/, model.py, status.py,
                            trusted.py (which originals the enhanced build may load)
```

`.work/` and `build/` are local scratch and ignored by git.

## Faithful and enhanced

`src/` reproduces the original, bugs included. Never fix a bug there: add it to `records/bugs.tsv` and fix it in
`enhanced-rust/`, with a row in `records/patches.tsv`.

`records/bugs.tsv`: id (`B` + 4 digits), build, va (or script path), function, source, kind (`security`, `crash`, `hang`,
`logic`, `ub`, `robustness`, `limit`, `precision`, `performance`, `quality`), priority (`high`, `medium`, `low`),
description, evidence, enhanced (`planned`, `fixed <patch id>`, `keep`).

## Addresses

Native: virtual addresses, 8 upper-case hex digits without `0x` (`00401000`). ActionScript: movie + script path as
in `analysis/swf/v5/index.tsv`.

## Status ladder

`located -> named -> typed -> decompiled -> compiles -> matches -> integrated`

`matches` needs a passing automated test. Progress is tracked only in `records/`; `STATUS.md` is computed from it.

## Running the tools

```
pip install pycdlib; apt install p7zip-full
python3 tools/fetch_originals.py            checks the originals, unpacks the discs
GHIDRA=<ghidra 12.2 folder> tools/ghidra/run.sh UBFunkeys_v5        needs JDK 25
FFDEC=<ffdec.jar> python3 tools/swf/export.py v5
python3 tools/status.py
python3 tests/native/test_crypt.py; python3 tests/native/test_program.py    need fpc and the unicorn package
python3 tests/native/test_hub.py                                    needs g++ and the unicorn package
cd enhanced-rust; cargo test --release --workspace; cargo clippy --workspace --all-targets -- -D warnings; cargo fmt
FFDEC=<ffdec.jar> python3 tests/swf/match.py check                   or promote, to decompile the rest and move matches to src/
```

## Rules

- Analysis stays in git, Ghidra project included.
- There is no graph database for this repo.
- `trunk/popup_trunk.swf` in `v5` is modified (docs/builds.md). Never reconstruct from it without checking.
- Never run the original executables in CI; tools only read them.
- `originals/` holds the untouched game files. Never change, add or remove a file there; every tool checks it.
- Libraries (Delphi VCL, Indy, LockBox, as2lib, Macromedia components) and the Flash player itself are not reconstructed.
