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

    #[cfg(target_arch = "wasm32")]
    pub async fn fetch(&self, name: &str) -> Result<Vec<u8>, String> {
        use wasm_bindgen::JsCast;
        use wasm_bindgen_futures::JsFuture;
        // letters that mean something in an address
        let code = |b: u8| {
            if b.is_ascii_alphanumeric() || b"/-_.~()!".contains(&b) { char::from(b).into() } else { format!("%{b:02X}") }
        };
        let name: String = name.bytes().map(code).collect();
        let path = self.path(&name);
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
