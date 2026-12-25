# How the reconstruction is checked

A record says `matches` only if a test proves it, and CI repeats the tests on every push.

## Native code: `src/native/`

Object Pascal, like the original. No free compiler reproduces Delphi's machine code, so the test compares behaviour:
`tests/native/original.py` runs functions of the original program in an emulator (Unicorn) without starting it, answers
the Windows calls they make, and keeps files in memory. The same inputs go to our code, built with Free Pascal.

`tests/native/test_crypt.py` covers `TCrypt` and everything below it: all original data files plus made-up text, damaged
files, files cut at every length, and random keys. Files whose last byte makes the original write out its own stack
(B0006) have no fixed answer and are skipped.

## Flash code: `src/actionscript/`

Compiled again and compared byte for byte with every movie that has the script: `tests/swf/match.py`. FFDec does the
compiling. The comparison reads the byte code itself, because FFDec returns cached code after a change.

FFDec compiles some things unlike Macromedia's compiler. `Recompile.java` corrects these, found by comparing:

- Zero is written as a double, not as an integer.
- The table of strings contains all strings of a script if any is used twice; otherwise there is no table.

Still to do, and the reason most large classes do not match yet:

- `x++` and `x--` have instructions of their own.
- `var x;` without a value produces no code.
- A parameter that is never used gets no register, and a function that needs none is written the old way.
- Registers are given out in another order.
- Two negations in a row in a condition are left out.
- A class in a package is reached by its package name, without `_global`.

ActionScript 3 (the Paradox Green games) needs another compiler and is not covered.
