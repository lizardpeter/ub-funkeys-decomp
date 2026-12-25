# How the reconstruction is checked

A record says `matches` only if a test proves it, and CI repeats the tests on every push.

## Native code: `src/native/`

Object Pascal, like the original. No free compiler reproduces Delphi's machine code, so the test compares behaviour:
`tests/native/original.py` runs functions of the original program in an emulator (Unicorn) without starting it, answers
the Windows calls they make, and keeps files in memory. The same inputs go to our code, built with Free Pascal.

`tests/native/test_crypt.py` covers `TCrypt` and everything below it: all original data files plus made-up text, damaged
files, files cut at every length, and random keys. Files whose last byte makes the original write out its own stack
(B0006) have no fixed answer and are skipped.

`tests/native/test_program.py` covers the units around the messages between movie and program: commands, settings, helpers,
the queue to the movie, the list of downloaded files. Both sides get the same files and the same sequence of messages, some
random, and must send the same answers, write the same log and leave the same files behind. Windows is answered as above,
including exceptions, so the original's own error handling runs. Three things are stand-ins on both sides and not tested:

- XML: `src/native/lib/XmlNodes.pas` and `tests/native/fakexml.py` replace Delphi's XMLDoc unit and Microsoft's parser.
  The test compares them with each other. Details of how Microsoft writes XML are not checked against Windows.
- Timers and Flash Player: `src/native/lib/Timers.pas`; the test decides when time is up.
- The texts of Delphi's own error messages, which are only compared up to the colon.

`tests/native/test_hub.py` gives `MegaByte.exe` and our C++ code the same reports from the hub: one for each of the 1,000
possible figures and about 40,000 others.

## Flash code: `src/actionscript/`

`tests/swf/match.py` compiles every file and compares the result byte for byte with every movie that has the script. A
script counts only if all its copies are identical. FFDec just takes the byte code out of the movies; the compiler is ours
(`docs/as2c.md`).

The source comes from our decompiler, so a match proves that it says the same as the original, not that Mattel's own source
looked like it: names of local variables, types and comments are gone.

ActionScript 3 (the Paradox Green games) needs another compiler and is not covered.
