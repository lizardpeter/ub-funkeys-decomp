#!/usr/bin/env python3
"""Get the original game files and check them. Nothing is executed.

Version 5.0 is in the repo as it is. The version 1 disc images are in the repo through Git LFS; without LFS (as in CI, to
spare the LFS download allowance) the same images are downloaded from the Internet Archive. Disc and installer are unpacked.

    python3 tools/fetch_originals.py [<disc-id> ...]      all when none is named

Writes .work/originals/<disc>/files/ (the installed game) and .work/originals/<disc>/disc/ (the CD itself).
Needs 7z and the pycdlib package.
"""
import hashlib
import shutil
import subprocess
import sys
import time
import urllib.request
from pathlib import Path

from model import ROOT, config

WORK = ROOT / ".work" / "originals"


def sha256(path):
    with open(path, "rb") as f:
        return hashlib.file_digest(f, "sha256").hexdigest()


def obtain(disc, image):
    """The checked disc image: the repo's own copy, an earlier download, or a new download."""
    stored = ROOT / disc["image"]
    if stored.exists() and stored.stat().st_size == disc["size"]:  # otherwise it is an LFS pointer
        if sha256(stored) != disc["sha256"]:
            sys.exit(f"{disc['image']}: sha256 mismatch")
        return stored
    if image.exists() and sha256(image) == disc["sha256"]:
        return image
    req = urllib.request.Request(disc["url"], headers={"User-Agent": "ub-funkeys-decomp"})
    for attempt in range(4):  # archive.org is sometimes briefly unavailable
        try:
            with urllib.request.urlopen(req, timeout=300) as r, open(image, "wb") as f:
                shutil.copyfileobj(r, f, 1 << 20)
            break
        except OSError as e:
            if attempt == 3:
                raise
            print(f"retrying after {e}")
            time.sleep(15 * (attempt + 1))
    if sha256(image) != disc["sha256"]:
        sys.exit(f"{disc['id']}: sha256 mismatch")
    return image


def to_iso(image, iso):
    """Copy the image as plain 2048-byte sectors; raw dumps hold 2352-byte MODE1 sectors."""
    with open(image, "rb") as f, open(iso, "wb") as out:
        head = f.read(16)
        f.seek(0)
        if not head.startswith(b"\0" + b"\xFF" * 10 + b"\0"):
            shutil.copyfileobj(f, out, 1 << 20)
            return
        if head[15] != 1:
            sys.exit(f"{image.name}: sector mode {head[15]} is not supported")
        while sector := f.read(2352):
            out.write(sector[16:2064])


def unpack_iso(iso_path, dest):
    import pycdlib
    iso = pycdlib.PyCdlib()
    iso.open(str(iso_path))
    kind = "joliet_path" if iso.has_joliet() else "iso_path"
    for folder, _, names in iso.walk(**{kind: "/"}):
        for name in names:
            source = folder.rstrip("/") + "/" + name
            target = (dest / source.split(";")[0].lstrip("/")).resolve()
            if not target.is_relative_to(dest.resolve()):
                sys.exit(f"unsafe path on disc: {source}")
            target.parent.mkdir(parents=True, exist_ok=True)
            iso.get_file_from_iso(str(target), **{kind: source})
    iso.close()


def folder_sha256(top):
    """One hash over the path and content of every file below a folder."""
    total = hashlib.sha256()
    for path in sorted((p for p in top.rglob("*") if p.is_file()), key=lambda p: p.relative_to(top).as_posix()):
        total.update(f"{path.relative_to(top).as_posix()}\0{sha256(path)}\n".encode())
    return total.hexdigest()


def fetch(disc):
    if "folder" in disc:
        folder = ROOT / disc["folder"]
        if folder_sha256(folder) != disc["sha256"]:
            sys.exit(f"{disc['folder']} is not the original: a file is missing, added or changed")
        return folder
    top = WORK / disc["id"]
    done = top / "complete"
    if done.exists() and done.read_text() == disc["sha256"]:
        return top / "files"
    shutil.rmtree(top, ignore_errors=True)
    top.mkdir(parents=True)
    image, iso = WORK / f"{disc['id']}.img", top / "disc.iso"
    image = obtain(disc, image)
    to_iso(image, iso)
    unpack_iso(iso, top / "disc")
    iso.unlink()
    # The installer is NSIS; 7z reads its archive. Exit code 1 is a warning (padding after the archive).
    r = subprocess.run(["7z", "x", "-y", "-tNsis", f"-o{top / 'files'}", str(top / "disc" / "Setup.exe")],
                       capture_output=True, text=True)
    if r.returncode > 1 or "Everything is Ok" not in r.stdout:
        sys.exit(f"{disc['id']}: 7z failed\n{r.stdout[-2000:]}{r.stderr[-2000:]}")
    done.write_text(disc["sha256"])
    return top / "files"


def build_path(ident):
    """The verified executable of a [[build]] entry."""
    cfg = config()
    build = next((b for b in cfg["build"] if b["id"] == ident), None) or sys.exit(f"{ident} is not in target.toml")
    path = fetch(next(d for d in cfg["disc"] if d["id"] == build["disc"])) / build["path"]
    if sha256(path) != build["sha256"]:
        sys.exit(f"{ident}: sha256 mismatch")
    return path


if __name__ == "__main__":
    if sys.argv[1:2] == ["--build"]:
        print(build_path(sys.argv[2]))
    else:
        for d in config()["disc"]:
            if d["id"] in sys.argv[1:] or not sys.argv[1:]:
                print(fetch(d))
