"""Plays the start of the game in Chrome, with WebGPU and with WebGL: makes a player and walks into Funkeystown.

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
SOFTWARE = ["--use-angle=swiftshader", "--enable-unsafe-swiftshader", "--ignore-gpu-blocklist", "--mute-audio"]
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
            shots = {}

            def picture(name):
                data = page.screenshot()
                if len(sys.argv) > 1:
                    (pathlib.Path(sys.argv[1]) / f"{way}-{name}.png").write_bytes(data)
                shots[name] = Image.open(io.BytesIO(data)).convert("RGB")

            def until(text, seconds=120):
                page.wait_for_function(text, timeout=seconds * 1000)

            stored = "Object.keys(localStorage)"
            try:
                until("document.body.dataset.ready === 'yes'")
                page.wait_for_timeout(15_000)
                picture("menu")
                page.mouse.click(235, 251)  # create player
                page.wait_for_timeout(4000)
                for y, text in [(271, "Peter"), (309, "abcd"), (347, "abcd"), (391, "pet"), (430, "dog")]:
                    page.mouse.click(436, y)
                    page.keyboard.type(text, delay=50)
                page.wait_for_timeout(500)
                picture("player")
                page.mouse.click(300, 526)
                until(f"{stored}.some(k => k === 'ub-funkeys/peter/profile.rdf')")
                page.wait_for_timeout(30_000)
                picture("town")
            except Exception as e:  # the pictures say more than the error
                said.append(str(e))
                picture("stuck")
            files = page.evaluate(stored)
            backend = next((s for s in said if "AdapterInfo" in s), "")
            right = "BrowserWebGpu" in backend if way == "webgpu" else "Gl" in backend
            # the sky of the menu is blue
            r, _, b = shots["menu"].getpixel((400, 20)) if "menu" in shots else (0, 0, 0)
            ok = "town" in shots and b > r and right and not any("panicked" in s for s in said)
            print(f"{way}: {'ok' if ok else 'WRONG'}, saved {', '.join(sorted(files))}")
            if not ok:
                bad += 1
                print("\n".join(said[-12:]))
            browser.close()
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
