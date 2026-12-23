"""Run from repository root, requires Pillow. Read DMI metadata without rewriting the PNG."""
from collections import Counter
from functools import lru_cache
from pathlib import Path
import csv
import re
import sys

from PIL import Image, ImageDraw

ROOT = Path("modular_rimstation/shiptest_weapons/icons")
OUT = Path("data/weapon_audit")


@lru_cache(maxsize=None)
def atlas(path):
    with Image.open(path) as src:
        text = src.info["Description"]
        image = src.convert("RGBA")
    w, h = map(int, re.findall(r"(?:width|height)\s*=\s*(\d+)", text)[:2])
    assert not (image.width % w or image.height % h), path
    cols = image.width // w
    index = 0
    states = {}
    for name, header in re.findall(r'^state = "([^\n]*)"(.*?)(?=^state = |^# END|\Z)',
                                   text, re.M | re.S):
        props = dict(re.findall(r"(\w+)\s*=\s*(\S+)", header))
        dirs = int(props["dirs"])
        count = int(props["frames"])
        assert dirs in (1, 4, 8) and count > 0, (path, name)
        frames = []
        for _ in range(count * dirs):
            x, y = index % cols * w, index // cols * h
            assert y + h <= image.height, (path, name)
            frames.append(image.crop((x, y, x + w, y + h)))
            index += 1
        key = name, int(props.get("movement", 0))
        if key in states:
            print("duplicate", path, key)
        states[key] = (dirs, frames, props)
    assert index, path
    return (w, h), states


def frame(path, state, direction=0, number=0):
    size, states = atlas(path)
    if (state, 0) not in states:
        return None
    dirs, frames, _ = states[state, 0]
    return frames[number * dirs + direction % dirs]


def scan(sheets=False):
    OUT.mkdir(exist_ok=True, parents=True)
    stats = Counter()
    with (OUT / "frames.csv").open("w", newline="", encoding="utf-8") as stream:
        writer = csv.writer(stream)
        writer.writerow(["file", "state", "movement", "frame", "direction", "width", "height", "bounds", "delay"])
        for path in sorted(ROOT.rglob("*.dmi")):
            (w, h), states = atlas(path)
            stats["files"] += 1
            stats["states"] += len(states)
            entries = []
            for (name, move), (dirs, frames, props) in states.items():
                for i, tile in enumerate(frames):
                    bounds = tile.getbbox()
                    direction = "S N E W SE SW NE NW".split()[i % dirs]
                    stats["frames"] += 1
                    stats["blank"] += not bounds
                    writer.writerow([path.name, name, move, i // dirs, direction, w, h, bounds, props.get("delay")])
                    entries.append((name, i // dirs, direction, tile))
            if sheets:
                cw, ch = max(110, w * 2 + 4), h * 2 + 32
                for start in range(0, len(entries), 160):
                    block = entries[start:start + 160]
                    page = Image.new("RGB", (cw * 10, ch * ((len(block) + 9) // 10)), "#262e3a")
                    pen = ImageDraw.Draw(page)
                    for index, (name, num, direction, tile) in enumerate(block):
                        x, y = index % 10 * cw, index // 10 * ch
                        pen.rectangle((x, y, x + 2*w-1, y+2*h-1), "#788291")
                        tile = tile.resize((w * 2, h * 2), Image.Resampling.NEAREST)
                        page.paste(tile, (x, y), tile)
                        pen.text((x, y + h * 2), f"{direction} {num}\n{name[:20]}")
                    page.save(OUT / f"{path.stem}-{start}.png")
    print(dict(stats))


if __name__ == "__main__":
    scan("--sheets" in sys.argv)
