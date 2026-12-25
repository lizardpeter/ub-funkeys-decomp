//! Which files of the original may be used: only those that are known to be original, byte for byte (`tools/trusted.py`).
use sha2::{Digest, Sha256};
use std::{collections::HashMap, sync::OnceLock};

/// By name in lower case: the name as the file has it, and its SHA-256.
fn list() -> &'static HashMap<String, (&'static str, &'static str)> {
    static LIST: OnceLock<HashMap<String, (&str, &str)>> = OnceLock::new();
    LIST.get_or_init(|| {
        let lines = include_str!("originals.tsv").lines();
        lines.filter_map(|l| l.split_once('\t')).map(|(name, sha)| (name.to_lowercase(), (name, sha))).collect()
    })
}

/// The name of a file as it is spelt on the disk. The original runs on Windows, which doesn't care.
pub fn find(name: &str) -> Option<&'static str> {
    let name = name.replace('\\', "/").to_lowercase();
    list().get(name.trim_start_matches("./")).map(|(name, _)| *name)
}

/// Says what is wrong if a file is not the original.
pub fn check(name: &str, file: &[u8]) -> Result<(), String> {
    let (_, sha) = list().get(&name.to_lowercase()).ok_or_else(|| format!("{name} is not a file of the original"))?;
    let found: String = Sha256::digest(file).iter().map(|b| format!("{b:02x}")).collect();
    if found == *sha { Ok(()) } else { Err(format!("{name} is not the original file")) }
}

/// Every name, in order.
pub fn names() -> Vec<&'static str> {
    let mut out: Vec<_> = list().values().map(|(name, _)| *name).collect();
    out.sort_unstable();
    out
}
