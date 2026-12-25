# .rdf data files

Game data and saves are XML in a light disguise. This is the format on the version 1 discs; later versions are said to use
another one (OpenFK calls them RDFv1 and RDFv2).

1. Append zero bytes until the length is 7 more than a multiple of 8, then one byte: how many bytes of that last block are
   data (0 to 7). A length that is already a multiple of 8 gets a whole extra block.
2. XOR with the repeating key `79 7F 95 44 32 6C E5 88`.
3. Base64, on one line.

`tools/formats/rdf.py` reads and writes it. Decoding and re-encoding reproduces all 13 files of both discs exactly. In the
program this is `TCrypt` (unit `uCrypt`); the key does not appear there as plain bytes, and how it is produced is still to
be traced.

| File | Content |
|---|---|
| `guide.rdf` | `game-data`: figures, items, games, stores, messages, sounds |
| `city`, `lava`, `space`, `underwater` | one zone each |
| `crib.rdf`, `station.rdf` | the player's room, the station |
| `profile.rdf` | the profile a new player starts with |
| `users.rdf` | player names, passwords and hints |
| `config.rdf` | server addresses |
| `options`, `promocodes`, `voc` | settings, promotion codes, word list |
