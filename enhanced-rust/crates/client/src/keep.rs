//! Where saves are kept between two games: a folder of the player's on a computer, the browser's own storage on the web.
use funkeys_game::Saves;

#[derive(Default)]
pub struct Keep {
    #[cfg(not(target_arch = "wasm32"))]
    folder: Option<std::path::PathBuf>,
}

#[cfg(not(target_arch = "wasm32"))]
impl Keep {
    /// `folder` is None for a game that is not saved.
    pub fn new(folder: Option<std::path::PathBuf>) -> Keep {
        Keep { folder }
    }

    /// The usual place for a program's files.
    pub fn usual() -> Option<std::path::PathBuf> {
        let var = |name: &str| std::env::var_os(name).map(std::path::PathBuf::from);
        let base = if cfg!(windows) {
            var("APPDATA")
        } else if cfg!(target_os = "macos") {
            var("HOME").map(|h| h.join("Library/Application Support"))
        } else {
            var("XDG_DATA_HOME").or_else(|| var("HOME").map(|h| h.join(".local/share")))
        };
        base.map(|b| b.join("UB Funkeys"))
    }

    pub fn load(&self) -> Saves {
        fn walk(at: &std::path::Path, name: &str, out: &mut Vec<(String, Vec<u8>)>) {
            for e in std::fs::read_dir(at).into_iter().flatten().flatten() {
                let name = format!("{name}{}", e.file_name().to_string_lossy());
                if e.path().is_dir() {
                    walk(&e.path(), &format!("{name}/"), out);
                } else if !name.ends_with(".part")
                    && let Ok(data) = std::fs::read(e.path())
                {
                    out.push((name, data));
                }
            }
        }
        let mut files = Vec::new();
        self.folder.iter().for_each(|f| walk(f, "", &mut files));
        Saves::new(files)
    }

    /// Stores what has changed. Each file is complete before it takes the place of the old one.
    pub fn store(&self, saves: &mut Saves) {
        let Some(folder) = &self.folder else { return };
        for name in saves.changed() {
            let path = folder.join(&name);
            let done = match saves.get(&name) {
                Some(data) => {
                    let part = path.with_added_extension("part");
                    let made = path.parent().map_or(Ok(()), std::fs::create_dir_all);
                    made.and_then(|()| std::fs::write(&part, data)).and_then(|()| std::fs::rename(&part, &path))
                }
                None => std::fs::remove_file(&path),
            };
            if let Err(e) = done {
                log::error!("{}: {e}", path.display());
            }
        }
    }
}

#[cfg(target_arch = "wasm32")]
const START: &str = "ub-funkeys/";

#[cfg(target_arch = "wasm32")]
impl Keep {
    fn storage() -> Option<web_sys::Storage> {
        web_sys::window()?.local_storage().ok()?
    }

    pub fn load(&self) -> Saves {
        let mut files = Vec::new();
        if let Some(s) = Keep::storage() {
            for i in 0..s.length().unwrap_or(0) {
                let Ok(Some(key)) = s.key(i) else { continue };
                let Some(name) = key.strip_prefix(START) else { continue };
                // a letter for each byte
                if let Ok(Some(text)) = s.get_item(&key) {
                    files.push((name.to_string(), text.chars().map(|c| c as u8).collect()));
                }
            }
        }
        Saves::new(files)
    }

    pub fn store(&self, saves: &mut Saves) {
        let Some(s) = Keep::storage() else { return };
        for name in saves.changed() {
            let key = format!("{START}{name}");
            let done = match saves.get(&name) {
                Some(data) => s.set_item(&key, &data.iter().map(|b| char::from(*b)).collect::<String>()),
                None => s.remove_item(&key),
            };
            if let Err(e) = done {
                log::error!("{name} can't be saved: {e:?}");
            }
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn saves_come_back() {
        let folder = std::env::temp_dir().join(format!("ub-funkeys-test-{}", std::process::id()));
        let keep = Keep::new(Some(folder.clone()));
        let mut saves = keep.load();
        saves.put("peter/profile.rdf", vec![1, 2, 3]);
        saves.put("system/users.rdf", vec![4]);
        keep.store(&mut saves);
        saves.remove("system/users.rdf");
        keep.store(&mut saves);
        let again = keep.load();
        assert_eq!((again.get("Peter/profile.rdf"), again.get("system/users.rdf")), (Some(&[1, 2, 3][..]), None));
        std::fs::remove_dir_all(folder).unwrap();
    }
}
