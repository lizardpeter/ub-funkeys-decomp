# Requests to the servers

Unit `uNetManagerThread`; addresses are for `UBFunkeys_v5`. The movie sends

```xml
<netcommands installationid="" userid="" name="" pass="" h="" confirm="">...</netcommands>
```

and `TFlashManager.Receive` starts a thread for it. One request runs at a time; a second one is answered with error 10.
A request may take 30 seconds.

- **`h` is not 1:** the packet goes to `host` from `config.rdf` as it is (POST), and the answer comes back as it is:
  `registercrib`, `savecrib`, `loadcrib`, `statistics`, `ping`.
- **`h="1"`:** the first command becomes an address on `host1`, the server for levels made by players. Names marked `*` are
  Base64 with `@` for `/`.

| Command | Request |
|---|---|
| `add_level gn n` | GET `/usergames/gn*/n*` |
| `save_level id uid tnurl` | POST `/usergames/save?levelid=id&userid=uid`: the element with the content of `level_data` as CDATA and the picture `tnurl` as Base64 in `<tn>` |
| `get_sh_levels gn uid tnpath save` | GET `/usergames/gn*?userid=uid` |
| `get_top gn t c` | GET `/usergames/gn*/t/c` |
| `search gn t w ps pn` | GET `/usergames/gn*/search/t?word=w*&size=ps&page=pn` |
| `get_level id` | GET `/usergames/id` |
| `get_level_info id tnpath save` | GET `/usergames/info?levelid=id` |
| `del_level id` | GET `/usergames/delete?levelid=id` |
| `end_level id uid rat end` | GET `/usergames/id/endlevel?userid=uid&rating=rat&endlevel=end` |
| `get_coins uid` | GET `/usergames/getcoins?userid=uid` |
| `load_tn n tnpath tnurl` | downloads the picture `tnurl` to `tnpath/n`; the answer is the command with `r="0"` |

Requests carry HTTP basic authentication with `name` and, as the password, the path of the request (B0032).

The answer needs an `<?xml?>` line; the program takes the element after it and puts it into the original `<netcommands>`.
For `get_sh_levels` and `get_level_info` with `r="0"` it also downloads the picture of each `<level n tnurl>` to
`tnpath/n.jpg` and changes `tnurl` to that file, unless `save` is 0.

On an error the movie gets its commands back inside `<error result="...">`: 1 no internet (never arrives, B0029), 2 server or
connection, 3 no picture to send, 4 unknown command, 5 wrong answer, 6 no folder, 7 download failed, 8 file in use, 9 time out,
10 busy, 11 no address in `config.rdf`. With `confirm="0"` errors are dropped.
