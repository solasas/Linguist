#!/usr/bin/env python3
"""Draws the Linguist logo and makes the app icons for Android and iOS (needs Pillow: `python3 -m pip install pillow`).

    python3 tool/make_icons.py

The logo is an "L" that ends in a speech bubble's tail, with a dot: the word being said. Ink on the
yellow that marks new words in the app. The same shape is drawn in
lib/design/components.dart (LogoMark) and android/app/src/main/res/drawable/ic_launcher_foreground.xml (the adaptive
icon of Android 8 and later): change all three together.
"""
import json
from pathlib import Path

from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parent.parent
SOURCE = ROOT / "assets" / "icon.png"
INK, SIGNAL = (20, 20, 20), (255, 204, 0)  # lib/design/tokens.dart
ANDROID = {"mdpi": 48, "hdpi": 72, "xhdpi": 96, "xxhdpi": 144, "xxxhdpi": 192}
IOS_SET = ROOT / "ios" / "Runner" / "Assets.xcassets" / "AppIcon.appiconset"


def logo(size: int = 1024) -> Image.Image:
    """The mark (500 x 672 units) on yellow. Drawn four times larger, then reduced, for smooth edges."""
    big = size * 4
    img = Image.new("RGB", (big, big), SIGNAL)
    d = ImageDraw.Draw(img)
    k = 0.98 * big / 1024
    left, top = big / 2 - 250 * k, 520 * big / 1024 - 336 * k

    def at(x, y):
        return left + x * k, top + y * k

    def circle(x, y, r, fill):
        d.ellipse([*at(x - r, y - r), *at(x + r, y + r)], fill=fill)

    corners = [(18, 18), (158, 18), (158, 390), (482, 390), (482, 530), (172, 530), (18, 654)]
    d.polygon([at(*c) for c in corners], fill=INK)
    for start, end in zip(corners, corners[1:] + corners[:1]):  # a line of 36 units rounds the outer corners
        d.line([at(*start), at(*end)], fill=INK, width=round(36 * k))
        circle(*start, 18, INK)
    circle(400, 152, 100, INK)
    return img.resize((size, size), Image.LANCZOS)


def main() -> None:
    src = logo()  # RGB: iOS rejects icons with alpha
    SOURCE.parent.mkdir(parents=True, exist_ok=True)
    src.save(SOURCE)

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
