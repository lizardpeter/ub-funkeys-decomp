//! Where the original game's files come from: a folder on a computer, an address in a browser.

/// The folder or address that holds the original's files (`RadicaGame`).
#[derive(Clone, Debug)]
pub struct Files(pub String);

impl Files {
    fn path(&self, name: &str) -> String {
        format!("{}/{}", self.0.trim_end_matches(['/', '\\']), name.replace('\\', "/"))
    }

    #[cfg(not(target_arch = "wasm32"))]
    pub fn read(&self, name: &str) -> Result<Vec<u8>, String> {
        let path = self.path(name);
        std::fs::read(&path).map_err(|e| format!("{path}: {e}"))
    }

    /// Every movie in the folder, in order.
    #[cfg(not(target_arch = "wasm32"))]
    pub fn movies(&self) -> Vec<String> {
        fn walk(at: &std::path::Path, name: &str, out: &mut Vec<String>) {
            for e in std::fs::read_dir(at).into_iter().flatten().flatten() {
                let name = format!("{name}{}", e.file_name().to_string_lossy());
                if e.path().is_dir() {
                    walk(&e.path(), &format!("{name}/"), out);
                } else if name.to_ascii_lowercase().ends_with(".swf") {
                    out.push(name);
                }
            }
        }
        let mut out = Vec::new();
        walk(std::path::Path::new(&self.0), "", &mut out);
        out.sort();
        out
    }

    #[cfg(target_arch = "wasm32")]
    pub async fn fetch(&self, name: &str) -> Result<Vec<u8>, String> {
        use wasm_bindgen::JsCast;
        use wasm_bindgen_futures::JsFuture;
        let path: String = self.path(name).split('/').map(|p| p.replace(' ', "%20")).collect::<Vec<_>>().join("/");
        let failed = |e: wasm_bindgen::JsValue| format!("{path}: {e:?}");
        let window = web_sys::window().ok_or("no window")?;
        let response: web_sys::Response =
            JsFuture::from(window.fetch_with_str(&path)).await.map_err(failed)?.dyn_into().map_err(failed)?;
        if !response.ok() {
            return Err(format!("{path}: status {}", response.status()));
        }
        let data = JsFuture::from(response.array_buffer().map_err(failed)?).await.map_err(failed)?;
        Ok(js_sys::Uint8Array::new(&data).to_vec())
    }
}
