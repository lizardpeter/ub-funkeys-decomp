//! What players have saved: the files that the original writes below its `data` folder. Kept in memory; whoever runs the game
//! stores what [`Saves::changed`] names.
use std::collections::BTreeMap;

#[derive(Default)]
pub struct Saves {
    /// By name below `data`, such as `Peter/profile.rdf`, always in lower case.
    files: BTreeMap<String, Vec<u8>>,
    changed: Vec<String>,
}

/// A name below `data`, made safe: no way out of the folder and nothing that a file system would trip over.
fn clean(name: &str) -> Option<String> {
    let name = name.replace('\\', "/").to_lowercase();
    let good = |part: &str| {
        let letters = |c: char| c.is_alphanumeric() || "%_-. !()+&$~@#".contains(c);
        !part.is_empty() && part.len() <= 120 && !part.starts_with('.') && !part.ends_with('.') && part.chars().all(letters)
    };
    let name = name.trim_matches('/');
    (name.split('/').count() <= 4 && name.split('/').all(good)).then(|| name.to_string())
}

impl Saves {
    pub fn new(files: impl IntoIterator<Item = (String, Vec<u8>)>) -> Saves {
        let files = files.into_iter().filter_map(|(name, data)| Some((clean(&name)?, data))).collect();
        Saves { files, changed: Vec::new() }
    }

    pub fn get(&self, name: &str) -> Option<&[u8]> {
        self.files.get(&clean(name)?).map(Vec::as_slice)
    }

    /// False if the name is not allowed.
    pub fn put(&mut self, name: &str, data: Vec<u8>) -> bool {
        let Some(name) = clean(name) else { return false };
        self.changed.push(name.clone());
        self.files.insert(name, data);
        true
    }

    pub fn remove(&mut self, name: &str) -> bool {
        let Some(name) = clean(name).filter(|n| self.files.contains_key(n)) else { return false };
        self.files.remove(&name);
        self.changed.push(name);
        true
    }

    /// Whether anything is in a folder.
    pub fn has_folder(&self, name: &str) -> bool {
        clean(name).is_some_and(|n| self.files.keys().any(|k| k.strip_prefix(&n).is_some_and(|r| r.starts_with('/'))))
    }

    /// The names that have changed since the last time, each once. One that is no longer there was deleted.
    pub fn changed(&mut self) -> Vec<String> {
        let mut out = std::mem::take(&mut self.changed);
        out.sort();
        out.dedup();
        out
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn no_name_leads_out_of_the_folder() {
        for bad in ["../x", "a/../../x", "/", "", "c:\\x", "a//b", "a/.hidden", "a\0b", "a/b/c/d/e", "con:"] {
            assert_eq!(clean(bad), None, "{bad}");
        }
        assert_eq!(clean("System\\Users.rdf").as_deref(), Some("system/users.rdf"));
        assert_eq!(clean("/mary%20ann/profile.rdf").as_deref(), Some("mary%20ann/profile.rdf"));
    }

    #[test]
    fn changes_are_told_once() {
        let mut s = Saves::default();
        s.put("a/b.rdf", vec![1]);
        s.put("A/b.rdf", vec![2]);
        assert!(s.has_folder("a") && !s.has_folder("b"));
        assert_eq!(s.changed(), ["a/b.rdf"]);
        assert!(s.changed().is_empty());
        assert!(s.remove("a/b.rdf") && !s.remove("a/b.rdf"));
        assert_eq!(s.changed(), ["a/b.rdf"]);
    }
}
