# How the programs talk to each other

```
USB hub --(driver)--> MegaByte.exe --(WM_COPYDATA)--> UBFunkeys.exe <--(XML text)--> Main.swf
```

## Hub to game

`MegaByte.exe` (`TfMain`) is started by `UBFunkeys.exe` with the command line from `Config.ini`. It finds the game window
by class and title (`TMainForm`, `U.B. Funkeys`) and sends WM_COPYDATA with `dwData = 0x0E321AB2` and a zero-terminated
string (`00403B98`). The string is 16 characters, two groups of 8:

| String | Meaning |
|---|---|
| `0000000000000000` | sent while `004A6D14` is 0, probably "no hub open" |
| `FFFFFFFFFFFFFFFF` | sent from the device code, meaning not traced yet |
| `FFFFFFF0FFFFFFFF` | hub reads `FFFF` |
| `FFFFFFF000000000` | hub reads `FFF0` |
| `FFFFFFF0` + 8 hex digits | the figure with this id |

Ids match `guide.rdf`: `FFFFFFF0` is the hub itself (U.B.), `00000047` is Scratch, `0000004A` is Lotus. The exact meaning
of the `FFFF` and `FFF0` readings needs the device-reading code.

`TMainForm.WMCopyData` (`004947B8`) ignores a repeat of the last string and otherwise passes it on. `004953D0` turns it
into `<commands><bitybyte id="..."/></commands>`, and `CParser.parseBittyByte` splits the id into its two halves.

## Game to Flash and back

The movie calls `fscommand("SendMsg", xml)`; `TMainForm.FlashContainerFSCommand` (`0049443C`) handles only that name.

- `<commands>`: handled locally. Each child element is dispatched to the published `TDataProcessing` method of the same
  name.
- `<netcommands installationid= userid= confirm=>`: sent to the server (`00499E8C`).

Replies go through a queue (`00495CF4`). One message is delivered at a time; the movie answers `<readytoreceive/>` before
the next is sent. Messages that come before the movie has sent `<loaded/>` are held back (B0002).

| Command from the movie | Method | Purpose |
|---|---|---|
| `load name section` | `00495FEC` | read `<section>.rdf` for a player or `system` |
| `save name section` | `0049638C` | write it |
| `login`, `createuser` | `004966F4`, `0049693C` | players in `users.rdf` |
| `checkupdate`, `loadupdate` | `0049751C`, `00497658` | online update |
| `fullscreen state` | `004976A0` | |
| `radicaclose` | `004974E8` | save finished, close the window |
| `readytoreceive` | `00497738` | deliver the next message |

`CCommunicator` can also send `opendialog`, `windowclose` and `cancelupdate`. No published method has those names in
version 1, so they appear to do nothing.

Commands for the server: `registercrib`, `savecrib`, `loadcrib`, `statistics`, `ping`.

Messages only the program sends: `bitybyte`, `rightclick x y` (the program swallows right clicks so Flash's own menu never
opens), `progress percent`.
