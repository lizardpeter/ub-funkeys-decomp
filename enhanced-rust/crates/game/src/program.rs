//! What `UBFunkeys.exe` did for its movie (`docs/native-interface.md`): data files, players and messages. Ported from
//! `uFlashManager` and `uDataProcessing` in `src/native/`.
use crate::{Figure, For, Game, Wanted, originals, rdf};
use roxmltree::{Document, Node};

const PROLOG: &str = "<?xml version=\"1.0\" encoding=\"UTF-8\"?>";

/// A command that waits for a file.
pub struct Command {
    attributes: String,
}

fn escape(t: &str) -> String {
    t.replace('&', "&amp;").replace('<', "&lt;").replace('>', "&gt;").replace('"', "&quot;")
}

/// The attributes of a command, as every answer repeats them.
fn attributes(n: Node) -> String {
    let own = n.attributes().filter(|a| !matches!(a.name(), "result" | "reason"));
    own.map(|a| format!(" {}=\"{}\"", a.name(), escape(a.value()))).collect()
}

/// An element without the line that starts a document.
fn body(xml: &str) -> &str {
    let xml = xml.trim_start_matches('\u{feff}').trim();
    match xml.strip_prefix("<?") {
        Some(rest) => rest.split_once("?>").map_or("", |(_, after)| after.trim_start()),
        None => xml,
    }
}

impl Game {
    /// The first message, which waits until the movie is ready.
    pub(crate) fn version(&mut self) {
        // The numbers of the last release: the program's own, and that of its list of files.
        self.send("<version exebuild=\"0\" filesbuild=\"544\"/>".into());
    }

    /// Queues a message for the movie.
    pub(crate) fn send(&mut self, text: String) {
        self.queue.push_back(format!("{PROLOG}{text}"));
    }

    /// Gives the movie the next message, once it has asked for it.
    pub(crate) fn send_next(&mut self) {
        if self.waiting || !self.loaded {
            return;
        }
        if let Some(text) = self.queue.pop_front() {
            self.waiting = true;
            log::debug!("to the movie: {}", text.chars().take(300).collect::<String>());
            // the movie watches this variable
            self.vm.set_variable("msg", &text);
        }
    }

    /// A message from the movie.
    pub(crate) fn receive(&mut self, text: &str) {
        log::debug!("from the movie: {}", text.chars().take(300).collect::<String>());
        let document = match Document::parse(text) {
            Ok(d) => d,
            Err(e) => return log::warn!("a message that is not XML: {e}"),
        };
        let root = document.root_element();
        if root.has_tag_name("netcommands") {
            // The servers are gone, and nothing is sent. The answer is that of the original without a connection.
            if root.attribute("confirm") != Some("0") {
                let inside: String = root.children().filter(Node::is_element).map(|c| &text[c.range()]).collect();
                self.send(format!("<netcommands{}><error result=\"2\">{inside}</error></netcommands>", attributes(root)));
            }
            return;
        }
        for c in root.children().filter(Node::is_element) {
            self.command(c, text);
        }
    }

    fn answer(&mut self, name: &str, attributes: &str, result: u32, reason: &str, inside: &str) {
        let reason = escape(reason);
        self.send(format!(
            "<commands><{name}{attributes} result=\"{result}\" reason=\"{reason}\">{inside}</{name}></commands>"
        ));
    }

    fn command(&mut self, c: Node, text: &str) {
        let name = c.tag_name().name();
        let get = |n: &str| c.attribute(n).unwrap_or_default();
        let all = attributes(c);
        match name {
            "loaded" => self.loaded = true,
            "readytoreceive" => self.waiting = false,
            "load" => {
                let file = format!("{}/{}.rdf", get("name"), get("section"));
                if let Some(data) = self.saves.get(&file) {
                    let data = data.to_vec();
                    return self.answer_load(&all, Some(data));
                }
                match originals::find(&format!("data/{file}")) {
                    Some(name) => {
                        let ticket = self.next;
                        self.next += 1;
                        self.commands.push((ticket, Command { attributes: all }));
                        self.wanted.push(Wanted { what: For::Program(ticket), name });
                    }
                    None => self.answer_load(&all, None),
                }
            }
            "save" => {
                let inside = c.children().find(Node::is_element);
                let file = format!("{}/{}.rdf", get("name"), get("section"));
                let good = inside.is_some_and(|i| self.saves.put(&file, rdf::encode(&text[i.range()])));
                self.answer(name, &all, u32::from(!good), "", "");
            }
            "createuser" => {
                let folder = get("name");
                if self.saves.has_folder(folder) {
                    return self.answer(name, &all, 1, "Sorry, someone has already taken that name", "");
                }
                // a folder is there as long as something is in it
                let good = self.saves.put(&format!("{folder}/created"), Vec::new());
                self.answer(name, &all, u32::from(!good), if good { "" } else { "Error occured creating user" }, "");
            }
            "del_file" | "rename_file" => {
                // only what the player has made; the original's files stay as they are
                let path = if name == "del_file" { get("path") } else { get("url") };
                let own = path.replace('\\', "/").to_lowercase();
                let own = own.trim_start_matches('/').strip_prefix("data/").map(str::to_string);
                let good = own.is_some_and(|own| {
                    if name == "del_file" {
                        return self.saves.remove(&own);
                    }
                    let folder = own.rsplit_once('/').map_or("", |(f, _)| f);
                    let new = format!("{folder}/{}", get("name"));
                    let Some(data) = self.saves.get(&own).map(<[u8]>::to_vec) else { return false };
                    self.saves.put(&new, data) && self.saves.remove(&own)
                });
                self.answer(name, &all, u32::from(!good), "", "");
            }
            "radicaclose" | "radicarestart" => self.closed = true,
            "fullscreen" => self.full_screen = Some(get("state") != "0"),
            // Updates came from a server that is gone: no connection.
            "checkupdate" | "checktrunkupdate" | "loadupdate" => self.answer(name, &all, 3, "", ""),
            "as3_load" => {
                // The Paradox Green games are ActionScript 3, which doesn't run yet.
                let (id, path) = (escape(get("id")), escape(get("path")));
                self.send(format!("<commands><as3_loaded id=\"{id}\" path=\"{path}\" result=\"3\" err=\"\"/></commands>"));
                // The movie would wait for the game on a black screen, so say what the game says when the player leaves it.
                self.send(format!("<commands><as3_transit idfrom=\"{id}\"><leavegame/></as3_transit></commands>"));
            }
            // Web pages of servers that are gone, and what belongs to updates and ActionScript 3.
            _ => log::info!("nothing to do for {name}"),
        }
    }

    fn answer_load(&mut self, attributes: &str, file: Option<Vec<u8>>) {
        let xml = file.and_then(|f| rdf::decode(&f));
        // a damaged file must not damage the message around it
        let good = xml.as_deref().map(body).filter(|b| Document::parse(b).is_ok());
        if let Some(b) = good.filter(|b| b.starts_with("<funkeys")) {
            self.read_figures(b);
        }
        match good {
            Some(b) => self.answer("load", attributes, 0, "", b),
            None => self.answer("load", attributes, 1, "", ""),
        }
    }

    pub(crate) fn data_arrived(&mut self, ticket: u32, file: Option<Vec<u8>>) {
        if let Some(i) = self.commands.iter().position(|(t, _)| *t == ticket) {
            let (_, command) = self.commands.remove(i);
            self.answer_load(&command.attributes, file);
        }
    }

    /// Notes which figures there are, for choosing one without the hub.
    fn read_figures(&mut self, xml: &str) {
        let Ok(document) = Document::parse(xml) else { return };
        let figure = |n: Node| {
            let id = u32::from_str_radix(n.attribute("id")?, 16).ok()?;
            // a real figure can say no higher number (docs/hub.md)
            (1..1000).contains(&id).then(|| Figure { id, name: n.attribute("name").unwrap_or_default().to_string() })
        };
        self.figures = document.descendants().filter(|n| n.has_tag_name("funkey")).filter_map(figure).collect();
    }
}
