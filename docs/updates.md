# How the game updates itself

Version 5.0; addresses are for `UBFunkeys_v5`. The addresses of the servers are `store` and `trunkstore` in
`data\system\config.rdf`. The Funkey Trunk uses the same code for additional content.

1. The movie sends `<checkupdate type="fast"/>` or `<checktrunkupdate/>`. `TDataProcessing.RequestUpdate` (`004C288C`)
   lets one update run at a time: a request for the game stops one for the trunk, others wait for a timer (`004C2C58`).
2. `TCheckUpdate` downloads `Store.xml` (`Trunk.xml`) to the folder `update` (`trunkupdate`). The fast check compares
   `date` and `version` with the game's own `Store.xml`. If they differ, and always for the trunk, the full check
   compares every file by CRC-32, or by MD5 if the list has no CRC. The answer is `<checkupdate result reason version
   size .../>` with result 0: nothing new, 1: error, 2: new files, 3: no internet.
3. `<loadupdate/>` starts `TLoadUpdate`. It stores each file in that folder under a new GUID, tries six times, and
   writes after each one what it has to `Loaded.enc`, so a broken download can go on later. For the trunk this step
   follows by itself.
4. Files for the trunk are copied to their places at once. Files for the game wait until it closes: `TMainForm.Quit`
   copies the program (the new one, if there is one) to `UBFunkeys_Update.exe` and starts that. `PrepareStart`
   (`004C1E4C`) in the copy replaces `UBFunkeys.exe`, copies the files by `Loaded.enc`, deletes `update`, and starts the
   game again.

`Store.xml`:

```xml
<files date="2009_07_16" version="544" extversion="5.0" extname="Series 5 Paradox Green">
  <file path="crib/crib.swf" hash="..." crc="2546074632" size="255237"/>
```

`hash` is the MD5 with every byte written without a leading zero; for the exe it can be a build number instead.

Found on the way: B0003 and B0027 (nothing protects or checks a download), B0015, B0020 to B0026.
