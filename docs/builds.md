# Builds

| Disc | Pressed | Source |
|---|---|---|
| `v1_us` | April 2007 | US starter kit CD, [Internet Archive](https://archive.org/details/UBFunkeys) |
| `v1_eu` | October 2007 | European CD, [Internet Archive](https://archive.org/details/redump-id-78984), Redump 78984 |

Each CD holds one NSIS 2.25 installer with about 1,400 files. 1,398 are byte-identical on both. The differences:

- `MegaByte.exe`: the code is the same. The European file adds a Mattel code signature (3,696 bytes at the end, 7 header
  bytes).
- `config.rdf`, `options.rdf`, `users.rdf`: same settings, different white space, `FileStore` spelt `Filestore`.
- `items/146.swf` and `items/146_i.swf` are only on the US disc.
- The USB driver files are separate on the US disc and inside `FKInstaller.exe` on the European one.

`UBFunkeys.exe` and `Main.swf` are identical, so one analysis covers both discs.

## Final version

5.0 (Paradox Green, July 2009) is the last release. It was an online update and Mattel's servers are gone. Fan copies
exist, but none found so far says where it came from or whether it was modified. A candidate can be checked by comparing
its files with these discs: matching files are original, and only the rest needs inspection.
