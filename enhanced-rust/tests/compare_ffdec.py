"""Draws the first frame of many original movies with our renderer and with FFDec, and lists where they differ most.

    FFDEC=<ffdec.jar> python3 enhanced-rust/tests/compare_ffdec.py <folder for the pictures> [how many]

Not a pass or fail: FFDec makes mistakes of its own (it leaves out some lines and cuts up scaled boxes), so look at the
pictures of the worst ones. Needs Java, `cargo build --release --example capture`, and a graphics card or Mesa's stand-in.
"""
import os
import pathlib
import random
import shutil
import subprocess
import sys

import numpy as np
from PIL import Image, ImageFilter

HERE = pathlib.Path(__file__).resolve().parents[1]
GAME = HERE.parent / "originals" / "v5" / "RadicaGame"


def soft(path):
    """Neighbouring pixels mixed, so that edges may be smoothed differently."""
    return np.asarray(Image.open(path).convert("RGB").filter(ImageFilter.BoxBlur(1))).astype(int)


def main():
    out = pathlib.Path(sys.argv[1])
    count = int(sys.argv[2]) if len(sys.argv) > 2 else 120
    movies = sorted(p for p in GAME.rglob("*.swf") if "AS3" not in p.name and p.stat().st_size < 3_000_000)
    movies = random.Random(7).sample(movies, count)
    for name in ("in/misc", "ffdec", "ours"):
        shutil.rmtree(out / name, ignore_errors=True)
        (out / name).mkdir(parents=True)
    shutil.copy(GAME / "misc" / "font_lib.swf", out / "in" / "misc")
    names = [f"{i:04}" for i in range(count)]
    for name, movie in zip(names, movies):
        shutil.copy(movie, out / "in" / f"{name}.swf")
    subprocess.run(["java", "-Djava.awt.headless=true", "-jar", os.environ["FFDEC"], "-select", "1", "-format", "frame:png",
                    "-onerror", "ignore", "-export", "frame", out / "ffdec", out / "in"], check=True, stdout=subprocess.DEVNULL)
    subprocess.run([HERE / "target/release/examples/capture", out / "in", out / "ours", "1", *(f"{n}.swf" for n in names)],
                   check=True)
    rows = []
    for name, movie in zip(names, movies):
        theirs = next((out / "ffdec").glob(f"{name}*/1.png"), None)
        if theirs is None:
            continue
        a, b = soft(theirs), soft(out / "ours" / f"{name}-0.png")
        h, w = min(a.shape[0], b.shape[0]), min(a.shape[1], b.shape[1])
        rows.append(((np.abs(a[:h, :w] - b[:h, :w]).max(2) > 24).mean(), name, movie.relative_to(GAME)))
    rows.sort(reverse=True)
    print(f"{sum(r[0] <= 0.005 for r in rows)} of {len(rows)} differ in at most 0.5% of their pixels. The most different:")
    for share, name, movie in rows[:15]:
        print(f"{share:7.2%}  {name}  {movie}")


if __name__ == "__main__":
    main()
