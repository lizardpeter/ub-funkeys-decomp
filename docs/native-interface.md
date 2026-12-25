# How the programs talk to each other

Traced in version 1; addresses are for `UBFunkeys_v1` and `MegaByte_v1`. Version 5.0 keeps the same design and adds the
commands `del_file`, `rename_file`, `radicarestart`, `terminatecheck`, `terminateload`, `checktrunkupdate`, `openurl`,
`as3_load`, `as3_close`, `as3_transit` and `as3_setcurrentid`, plus a second Flash window for `MainAS3.swf` (the Paradox
Green games are ActionScript 3).

```
USB hub --(driver)--> MegaByte.exe --(WM_COPYDATA)--> UBFunkeys.exe <--(XML text)--> Main.swf
```

## Hub to game

`MegaByte.exe` (`TfMain`) is started by `UBFunkeys.exe` with the command line from `Config.ini`. It finds the game window
by class and title (`TMainForm`, `U.B. Funkeys`) and sends WM_COPYDATA with `dwData = 0x0E321AB2` and a zero-terminated
string (`00403B98`). The string is 16 characters, two groups of 8. The texts and how the hub is read are in [hub](hub.md). `FFFFFFF0` is the hub itself (U.B.); the other half is the figure, by its
number in `funkeys.rdf`: `00000047` is Scratch, `0000004A` is Lotus.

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

Commands added in version 5.0 (addresses for `UBFunkeys_v5`):

| Command | Method | Purpose |
|---|---|---|
| `del_file path` | `004C372C` | delete a file in the game folder |
| `rename_file url name` | `004C394C` | rename one |
| `radicarestart` | `004C40DC` | the same as `radicaclose` |
| `terminatecheck`, `terminateload` | `004C41AC`, `004C428C` | stop looking for or loading an update |
| `checktrunkupdate` | `004C4250` | look for new parts of the Funkey Trunk ([updates](updates.md)) |
| `openurl url id w h` | `004C4398` | web page in a window of the game |
| `as3_load id path` | `004C4504` | load an ActionScript 3 movie into its own Flash window |
| `as3_close closeid showid` | `004C4658` | close it, show another one (0: the main movie) |
| `as3_transit idto xml` | `004C47C0` | pass a message to it |
| `as3_setcurrentid id` | `004C4918` | show it |

The program answers with `<as3_loaded id path result err/>` (result 0: loaded; 1: the one before is still loading; 2: the id is
taken; 3: no such file; 4: not loaded within 10 seconds), `<as3_closed closeid/>` and `<as3_transit idfrom xml/>`. An
ActionScript 3 movie calls `ExternalInterface.call("as3_loaded")` when it is ready, and gets messages through the function
`WrapperCall`.

A message from the movie that has no `<?xml?>` line is not understood: the program takes the second node of the text as the
root element.

Messages only the program sends: `bitybyte`, `rightclick x y` (the program swallows right clicks so Flash's own menu never
opens), `progress percent`.
