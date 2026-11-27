#!/usr/bin/env python3
"""App icons for Android and iOS from one 1024x1024 PNG (needs Pillow: `python3 -m pip install pillow`).

    python3 tool/make_icons.py            # uses assets/icon.png; creates a placeholder there if it is missing
    python3 tool/make_icons.py --placeholder   # (re)draws the placeholder: a white "L" on the app's indigo

Replace assets/icon.png with a real design (square, 1024 px, no transparency for iOS) and run it again.
"""
import json
import sys
from pathlib import Path

from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parent.parent
SOURCE = ROOT / "assets" / "icon.png"
INDIGO = (63, 81, 181)  # Colors.indigo, the app's Material 3 seed colour
ANDROID = {"mdpi": 48, "hdpi": 72, "xhdpi": 96, "xxhdpi": 144, "xxxhdpi": 192}
IOS_SET = ROOT / "ios" / "Runner" / "Assets.xcassets" / "AppIcon.appiconset"


def placeholder(size=1024) -> Image.Image:
    img = Image.new("RGB", (size, size), INDIGO)
    d = ImageDraw.Draw(img)
    s = size / 1024
    # a bold, slightly rounded "L"
    d.rounded_rectangle([352 * s, 232 * s, 472 * s, 792 * s], radius=24 * s, fill="white")
    d.rounded_rectangle([352 * s, 672 * s, 712 * s, 792 * s], radius=24 * s, fill="white")
    # a small speech dot: conversation / tutor
    d.ellipse([612 * s, 232 * s, 712 * s, 332 * s], fill=(255, 202, 40))
    return img


def main() -> None:
    if "--placeholder" in sys.argv or not SOURCE.exists():
        SOURCE.parent.mkdir(parents=True, exist_ok=True)
        placeholder().save(SOURCE)
        print(f"placeholder written to {SOURCE.relative_to(ROOT)}")
    src = Image.open(SOURCE).convert("RGB")  # iOS rejects icons with alpha

    for density, px in ANDROID.items():
        out = ROOT / "android" / "app" / "src" / "main" / "res" / f"mipmap-{density}" / "ic_launcher.png"
        src.resize((px, px), Image.LANCZOS).save(out)

    contents = json.loads((IOS_SET / "Contents.json").read_text())
    for image in contents["images"]:
        name = image.get("filename")
        if not name:
            continue
        points = float(image["size"].split("x")[0])
        scale = int(image["scale"].rstrip("x"))
        px = round(points * scale)
        src.resize((px, px), Image.LANCZOS).save(IOS_SET / name)
    print("Android and iOS icons updated")


if __name__ == "__main__":
    main()
