# .rdf data files

Game data and saves are XML in a light disguise. `tools/formats/rdf.py` reads and writes both versions; decoding and
re-encoding reproduces every file of all three copies exactly.

1. Append zero bytes until the length is 7 more than a multiple of 8, then one byte: how many bytes of that last block are
   data (0 to 7). A length that is already a multiple of 8 gets a whole extra block.
2. XOR with the repeating key `79 7F 95 44 32 6C E5 88`.
3. **Version 1:** Base64, on one line. **Version 2:** no Base64, but `FF 00 FF AC EB` in front.

In 5.0 all files are version 2 and their XML starts with a UTF-8 byte order mark, except `station.rdf`, a leftover
from version 1.

## Where the key comes from

`TCrypt` (unit `uCrypt`) meant to encrypt with Blowfish and the 128-bit key `2D 20 01 04 06 02 05 16 0F 33 70 2B 41 01 2D
01`. Its copy of the LockBox library has a bug: each round uses a copy of the block taken before the first round, so the
rounds cancel out and only `block xor constant` is left (B0005). For this key the constant is the one above. The
reconstruction in `src/native/lib/LbCipher.pas` shows it, and computes the constant from the key.

`index.rdf` lists the 5.0 data files. The version 1 `guide.rdf` was split into `items`, `funkeys`, `messages`, `sounds`,
`gamerooms`, `games`, `marts`, `milestones`, `helps` and `guide`.
