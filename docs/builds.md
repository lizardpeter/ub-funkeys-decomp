# Builds

## 5.0, the target

`v5` is version 5.0 (Paradox Green, July 2009), the last release. It was an online update, so no disc has it. This is a
fan-preserved installation (`U.B. Funkeys 5.0 Full Game.zip`, 5,621 files), last updated in 2011 and repacked in 2020.

The game keeps the update server's file list in `RadicaGame/Store.xml`: version 544, 16 July 2009, "Series 5 Paradox
Green", with size, CRC-32 and MD5 for 5,119 files. `tools/verify_store.py` checks the copy against it
(`analysis/inventory/v5_verified.tsv`):

| Result | Files |
|---|---:|
| match the list | 5,117 |
| `UBFunkeys.exe`: size and CRC match, its MD5 in the list is damaged (`219`) | 1 |
| **modified**: `trunk/popup_trunk.swf` | 1 |
| not listed, identical to the version 1 disc | 305 |
| not listed, named by the game's data files (mostly Funkey Trunk items, which had their own server) | 174 |
| not listed, unexplained: `Store.xml` itself and 10 small movies | 11 |

The list came with the copy, so this shows the files belong together, not who made them. Two things support it: the one
modified file does not match, so whoever changed it did not adjust the list, and 1,259 files are identical to the 2007 disc.

`popup_trunk.swf` was changed in June 2018. Its `CTrunkData` adds every familiar with an id below 90,000 to the player at
start; the unmodified class is in `popup_wizard_lab.swf`. An original copy (177,663 bytes, MD5 `4291CC7FE2E982571AC53C69865AB0D5`)
is still wanted.

The list does not cover `MegaByte/`. `FKInstaller.exe` there has a Mattel signature whose digest matches. `MegaByte.EXE`
(built March 2009) is unsigned. The driver files are the 64-bit ones, dated 2020 when the copy was installed.

The files are in `originals/v5/`, including the modified one.

## Version 1, for comparison

| Disc | Pressed | Source |
|---|---|---|
| `v1_us` | April 2007 | US starter kit CD, [Internet Archive](https://archive.org/details/UBFunkeys) |
| `v1_eu` | October 2007 | European CD, [Internet Archive](https://archive.org/details/redump-id-78984), Redump 78984 |

The images are in `originals/v1_us/` and `originals/v1_eu/` through Git LFS.

Each CD holds one NSIS 2.25 installer with about 1,400 files. 1,398 are byte-identical on both. The differences:

- `MegaByte.exe`: the code is the same. The European file adds a Mattel code signature (3,696 bytes at the end, 7 header
  bytes).
- `config.rdf`, `options.rdf`, `users.rdf`: same settings, different white space, `FileStore` spelt `Filestore`.
- `items/146.swf` and `items/146_i.swf` are only on the US disc.
- The USB driver files are separate on the US disc and inside `FKInstaller.exe` on the European one.

`UBFunkeys.exe` and `Main.swf` are identical, so one analysis covers both discs.
