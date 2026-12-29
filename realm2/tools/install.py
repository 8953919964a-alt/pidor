"""Install Realm II into an existing world folder.

    python3 install.py <world_dir> [--name "Осколки Эйвара 7"] [--zip out.zip]

What it does:
  1. copies ./datapack into <world>/datapacks/eivar2
  2. adds "file/eivar2" to DataPacks.Enabled inside level.dat
     (the world has cheats disabled, so the pack has to be enabled from the
      save file — /datapack enable is not available to the player)
  3. optionally sets the world name and packs the result into a zip

level.dat is re-serialised with full tag-type preservation and verified to be
byte-identical before the single list entry is added.
"""
from __future__ import annotations

import gzip
import os
import shutil
import sys
import zipfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import nbt  # noqa: E402

HERE = os.path.dirname(os.path.abspath(__file__))
PACK_SRC = os.path.normpath(os.path.join(HERE, "..", "datapack"))
PACK_ID = "file/eivar2"
FOLDER = "eivar2"


def patch_level_dat(world_dir: str, new_name: str | None):
    path = os.path.join(world_dir, "level.dat")
    raw = open(path, "rb").read()
    original = gzip.decompress(raw)
    tree = nbt.read_typed(raw)

    if nbt.write(tree, "") != original:
        raise SystemExit("refusing to touch level.dat: round trip is not lossless")

    data = tree["Data"]
    packs = data["DataPacks"]
    enabled = [str(p) for p in packs["Enabled"]]
    if PACK_ID not in enabled:
        enabled.append(PACK_ID)
        packs["Enabled"] = [str(p) for p in enabled]
    if new_name:
        data["LevelName"] = new_name

    out = nbt.write(tree, "")
    with open(path, "wb") as fh:
        fh.write(gzip.compress(out, 6))
    return enabled


def install(world_dir: str, new_name: str | None):
    dst = os.path.join(world_dir, "datapacks", FOLDER)
    if os.path.isdir(dst):
        shutil.rmtree(dst)
    shutil.copytree(PACK_SRC, dst)
    enabled = patch_level_dat(world_dir, new_name)
    n_files = sum(len(f) for _r, _d, f in os.walk(dst))
    print(f"installed {n_files} files -> {dst}")
    print(f"DataPacks.Enabled = {enabled}")


def make_zip(world_dir: str, out_zip: str):
    root = os.path.dirname(os.path.abspath(world_dir))
    base = os.path.basename(os.path.abspath(world_dir))
    os.makedirs(os.path.dirname(os.path.abspath(out_zip)) or ".", exist_ok=True)
    with zipfile.ZipFile(out_zip, "w", zipfile.ZIP_DEFLATED, compresslevel=6) as zf:
        for dirpath, _dirs, names in os.walk(world_dir):
            for n in names:
                full = os.path.join(dirpath, n)
                arc = os.path.join(base, os.path.relpath(full, world_dir))
                zf.write(full, arc)
    print(f"packed {out_zip} ({os.path.getsize(out_zip) / 1e6:.1f} MB)")


if __name__ == "__main__":
    if len(sys.argv) < 2:
        raise SystemExit(__doc__)
    world = sys.argv[1]
    name = None
    out_zip = None
    args = sys.argv[2:]
    for i, a in enumerate(args):
        if a == "--name":
            name = args[i + 1]
        elif a == "--zip":
            out_zip = args[i + 1]
    install(world, name)
    if out_zip:
        make_zip(world, out_zip)
