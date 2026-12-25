//! The game's data files (`docs/rdf.md`): XML, exclusive-or with eight bytes. Ported from `src/native/uCrypt.pas`.

const KEY: [u8; 8] = [0x79, 0x7F, 0x95, 0x44, 0x32, 0x6C, 0xE5, 0x88];
const MAGIC: [u8; 5] = [0xFF, 0x00, 0xFF, 0xAC, 0xEB];

fn change(data: &[u8]) -> Vec<u8> {
    data.iter().zip(KEY.iter().cycle()).map(|(a, b)| a ^ b).collect()
}

/// Version 1 files are Base64.
fn base64(text: &[u8]) -> Option<Vec<u8>> {
    let mut out = Vec::with_capacity(text.len() / 4 * 3);
    let (mut bits, mut count) = (0u32, 0);
    for b in text.iter().filter(|b| !b.is_ascii_whitespace() && **b != b'=') {
        let v = match b {
            b'A'..=b'Z' => b - b'A',
            b'a'..=b'z' => b - b'a' + 26,
            b'0'..=b'9' => b - b'0' + 52,
            b'+' => 62,
            b'/' => 63,
            _ => return None,
        };
        (bits, count) = (bits << 6 | u32::from(v), count + 6);
        if count >= 8 {
            count -= 8;
            out.push((bits >> count) as u8);
        }
    }
    Some(out)
}

pub fn decode(file: &[u8]) -> Option<String> {
    let raw = match file.strip_prefix(&MAGIC) {
        Some(raw) => raw.to_vec(),
        None => base64(file)?,
    };
    if raw.is_empty() || !raw.len().is_multiple_of(8) {
        return None;
    }
    let plain = change(&raw);
    // the last byte says how many of the last eight count
    let used = usize::from(*plain.last()?);
    let text = plain.get(..plain.len() - 8 + used.min(7))?;
    let text = text.strip_prefix(b"\xEF\xBB\xBF").unwrap_or(text);
    Some(String::from_utf8_lossy(text).into_owned())
}

pub fn encode(xml: &str) -> Vec<u8> {
    let mut plain = [b"\xEF\xBB\xBF", xml.as_bytes()].concat();
    let used = plain.len() % 8;
    plain.resize(plain.len() - used + 7, 0);
    plain.push(used as u8);
    [&MAGIC[..], &change(&plain)].concat()
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn the_originals_data_files_come_back_the_same() {
        let folder = concat!(env!("CARGO_MANIFEST_DIR"), "/../../../originals/v5/RadicaGame/data/system");
        let mut count = 0;
        for e in std::fs::read_dir(folder).unwrap().flatten() {
            let file = std::fs::read(e.path()).unwrap();
            let xml = decode(&file).unwrap();
            assert!(xml.starts_with('<'), "{:?}", e.path());
            // one is left over from version 1
            if file.starts_with(&MAGIC) {
                assert!(encode(&xml) == file, "{:?}", e.path());
            }
            count += 1;
        }
        assert_eq!(count, 42);
    }
}
