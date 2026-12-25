#!/usr/bin/env python3
"""Get one original named in target.toml into .work/originals/ and check it. Never runs it.

    python3 tools/fetch_originals.py <id>

A valid copy already in .work/originals/ is reused, so a local file works without any download.
"""
import hashlib
import sys
import urllib.parse
import urllib.request
from pathlib import PurePosixPath

from model import ROOT, config


def entry(ident):
    cfg = config()
    for e in cfg.get("build", []) + cfg.get("swf", []):
        if e["id"] == ident:
            return cfg, e
    sys.exit(f"{ident} is not in target.toml")


def fetch(ident):
    cfg, e = entry(ident)
    out = ROOT / ".work" / "originals" / (ident + PurePosixPath(e["key"]).suffix.lower())
    if out.exists() and hashlib.sha256(out.read_bytes()).hexdigest() == e["sha256"]:
        return out
    if not cfg["originals_url"]:
        sys.exit(f"{out} is missing or wrong, and target.toml has no originals_url")
    req = urllib.request.Request(cfg["originals_url"].rstrip("/") + "/" + urllib.parse.quote(e["key"]),
                                 headers={"User-Agent": "ub-funkeys-decomp"})
    with urllib.request.urlopen(req, timeout=300) as r:
        data = r.read(e["size"] + 1)
    if len(data) != e["size"] or hashlib.sha256(data).hexdigest() != e["sha256"]:
        sys.exit(f"size or sha256 mismatch for {e['key']}")
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_bytes(data)
    return out


if __name__ == "__main__":
    print(fetch(sys.argv[1]))
