# The USB hub

What `MegaByte.exe` 5.0 does, so that another program can read the hub. Addresses are for `MegaByte_v5`. The reading is
reconstructed in `src/native/megabyte/` and tested against the original with every possible figure
(`tests/native/test_hub.py`).

## Finding it

Vendor id `0E4C` (Radica). Two kinds, both built into this version:

| Product id | Access | Code |
|---|---|---|
| `0004` | an ordinary HID device: no driver needed | unit `Hidctrl` |
| `7288` | through Jungo WinDriver, which must be installed | unit `Windriverctrl` |

The program looks for the HID device first.

## The report

The HID report is one byte of report number and 8 bytes of data. WinDriver gives the same 8 bytes.

| Byte | Meaning |
|---|---|
| 0 to 3 | low 8 bits of four measurements |
| 4 | their high 2 bits, the first measurement in bits 0 and 1 |
| 5, 6 | zero level, low byte first |
| 7 | not used |

A figure holds four resistors, one digit each. With `m` a measurement (0 to 1023) and `z` the zero level:

1. `z` below 10: nothing is on the hub.
2. `value = (m - z) * 100000 / (1023 - m)`, whole number; 0 if `m` is 1023.
3. The digit is the range that holds the value:

| Digit | From | To |
|---|---:|---:|
| 0 | 7820 | 19180 |
| 1 | 23460 | 37540 |
| 2 | 42780 | 60220 |
| 3 | 69460 | 91540 |
| 4 | 108100 | 136900 |
| 5 | 154100 | 190900 |
| 6 | 227700 | 277300 |
| 7 | 338100 | 406900 |
| 8 | 522100 | 642900 |
| 9 | 844100 | 1035900 |

4. The last digit of the sum of the first three must be the fourth. If not, or if a value is in no range, the figure cannot be
   read.
5. The number of the figure is `first + 10 * second + 100 * third`: 0 to 999. `funkeys.rdf` lists figures by this number in
   hexadecimal: 149 of its 162 entries. The other 13 have ids above 3FFFFFFF that no figure can give.

## Telling the game

The game gets a text of 16 characters by WM_COPYDATA ([native-interface](native-interface.md)):

| Text | Meaning |
|---|---|
| `0000000000000000` | no hub |
| `FFFFFFFFFFFFFFFF` | the hub does not answer |
| `FFFFFFF000000000` | hub without a figure |
| `FFFFFFF0FFFFFFFF` | the figure cannot be read |
| `FFFFFFF0` + 8 hexadecimal digits | the number of the figure |

After four checks in a row without the game's window it ends itself, and when its window is closed it asks the game to close.
