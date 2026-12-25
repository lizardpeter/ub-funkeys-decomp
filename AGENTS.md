# Working in ub-funkeys-decomp

Decompilation of U.B. Funkeys for Windows. Read this before changing anything. The structure and method come from the
sister repos (`black-ops-3-decomp`, `a-christmas-santa-decomp`; the Flash side from `black-ops-1-press-kit-decomp`).
This repo owns its copy of the tools.

## The one rule: generated vs authored

| Kind | Where | Who writes it |
|---|---|---|
| **Generated** | `analysis/`, `STATUS.md` | Only the scripts in `tools/`. Never hand-edit. |
| **Authored** | `src/`, `include/`, `enhanced/`, `tests/`, `docs/`, `records/` | People and agents. |

If a generated file is wrong, fix the script that wrote it and re-run.

## Layout

```
target.toml                 every original: id, size, sha256; tool versions
analysis/inventory/         GENERATED list of every game file and what it is
analysis/<build>/           GENERATED per native build: functions.tsv, ghidra/ (exports + saved project),
                            pseudocode/, disasm/, logs/
analysis/swf/<id>/          GENERATED per Flash movie: actionscript/, pcode/
records/functions.tsv       status of each reconstructed native function
records/scripts.tsv         status of each reconstructed ActionScript file
records/bugs.tsv            everything in the original worth fixing, for the enhanced build
src/ include/               faithful reconstruction
enhanced/                   (once needed) the Rust build
docs/<topic>.md             method notes and findings: topic names, never dates
tools/                      inventory.py, fetch_originals.py, ghidra/, swf/, model.py, status.py
```

`.work/` and `build/` are local scratch and ignored by git.

## Faithful and enhanced

`src/` reproduces the original, bugs included. Never fix a bug there: add it to `records/bugs.tsv` and fix it in
`enhanced/`, with a row in `records/patches.tsv` (created with the first enhancement).

`records/bugs.tsv`: id (`B` + 4 digits), build, va (or script path), function, source, kind (`security`, `crash`, `hang`,
`logic`, `ub`, `robustness`, `limit`, `precision`, `performance`, `quality`), priority (`high`, `medium`, `low`),
description, evidence, enhanced (`planned`, `fixed <patch id>`, `keep`).

## Addresses

Native: virtual addresses, 8 upper-case hex digits without `0x` (`00401000`). ActionScript: movie id + script path as
in `analysis/swf/<id>/actionscript/`.

## Status ladder

`located -> named -> typed -> decompiled -> compiles -> matches -> integrated`

`matches` needs a passing automated test. Progress is tracked only in `records/`; `STATUS.md` is computed from it.

## Rules

- Analysis stays in git, Ghidra project included.
- There is no graph database for this repo.
- Never run the original executables in CI; tools only read them.
- Libraries and the Flash player itself are not reconstructed.
