"""Opens the browser version in Chrome, with WebGPU and with WebGL, and checks that it draws the main menu.

    python3 enhanced-rust/tests/browser.py [folder for the pictures]

Needs enhanced-rust/dist (crates/client/build-web.sh), Playwright and Chrome.
"""
import functools
import http.server
import io
import pathlib
import sys
import threading

from PIL import Image
from playwright.sync_api import sync_playwright

ROOT = pathlib.Path(__file__).resolve().parents[2]
SOFTWARE = ["--use-angle=swiftshader", "--enable-unsafe-swiftshader", "--ignore-gpu-blocklist"]
WAYS = {
    # Without a graphics card, Chrome shows what WebGPU drew only when all of these agree.
    "webgpu": SOFTWARE
    + ["--enable-unsafe-webgpu", "--use-webgpu-adapter=swiftshader", "--enable-features=Vulkan", "--use-vulkan=swiftshader"],
    "webgl": SOFTWARE + ["--disable-features=WebGPU", "--disable-blink-features=WebGPU"],
}


class Quiet(http.server.SimpleHTTPRequestHandler):
    def log_message(self, *_):
        pass


def main() -> int:
    server = http.server.ThreadingHTTPServer(("127.0.0.1", 0), functools.partial(Quiet, directory=ROOT))
    threading.Thread(target=server.serve_forever, daemon=True).start()
    site = f"http://127.0.0.1:{server.server_port}"
    bad = 0
    with sync_playwright() as p:
        for way, flags in WAYS.items():
            browser = p.chromium.launch(channel="chrome", args=flags)
            page = browser.new_page(viewport={"width": 800, "height": 600})
            said = []
            page.on("console", lambda m: said.append(m.text))
            page.on("pageerror", lambda e: said.append(str(e)))
            page.goto(f"{site}/enhanced-rust/dist/index.html?files=/originals/v5/RadicaGame")
            try:
                page.wait_for_function("document.body.dataset.ready === 'yes'", timeout=90_000)
                page.wait_for_timeout(1000)
            except Exception as e:  # the picture below says more than the error
                said.append(str(e))
            data = page.screenshot()
            if len(sys.argv) > 1:
                (pathlib.Path(sys.argv[1]) / f"{way}.png").write_bytes(data)
            picture = Image.open(io.BytesIO(data)).convert("RGB")
            colors = len(picture.resize((100, 75)).getcolors(100 * 75))
            # a blue sky, and far more colours than a message has
            r, g, b = picture.getpixel((400, 20))
            backend = next((s for s in said if "AdapterInfo" in s), "")
            right = "BrowserWebGpu" in backend if way == "webgpu" else "Gl" in backend
            ok = colors > 1000 and b > r and right
            print(f"{way}: {'ok' if ok else 'WRONG'}, {colors} colours")
            if not ok:
                bad += 1
                print("\n".join(said[-12:]))
            browser.close()
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
