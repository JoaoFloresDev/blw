#!/usr/bin/env python3
"""Onboarding mock: each art at 188 pt inside the two soft white circles (196/164 pt, white 13%/20%),
over the real onboarding gradient (#3FD168 -> #2BB554 -> #1B9A43, topLeft -> bottomRight), @3x, plus a 1x row.

    composite.py out.png label=path [label=path ...]
"""
import sys
from PIL import Image, ImageDraw, ImageFont

SCALE = 3
SW, SH = 393 * SCALE, 852 * SCALE          # iPhone 16 points @3x
STOPS = [(0x3F, 0xD1, 0x68), (0x2B, 0xB5, 0x54), (0x1B, 0x9A, 0x43)]


def gradient(w, h):
    small = Image.new("RGB", (w // 6, h // 6))
    px = small.load()
    sw, sh = small.size
    for y in range(sh):
        for x in range(sw):
            # CSS-like diagonal: projection on the topLeft->bottomRight axis
            t = (x * sw + y * sh) / float(sw * sw + sh * sh)
            a, b, u = (STOPS[0], STOPS[1], t * 2) if t < 0.5 else (STOPS[1], STOPS[2], (t - 0.5) * 2)
            px[x, y] = tuple(int(a[i] + (b[i] - a[i]) * u) for i in range(3))
    return small.resize((w, h), Image.Resampling.BICUBIC)


def tile(path, label, screen):
    # the art block sits in the upper half of the page: centre ~ y=300 pt
    cx, cy = SW // 2, 300 * SCALE
    box = (cx - 150 * SCALE, cy - 140 * SCALE, cx + 150 * SCALE, cy + 190 * SCALE)
    t = screen.crop(box).convert("RGBA")
    w, h = t.size
    ox, oy = w // 2, 140 * SCALE
    for d, alpha in ((196, 0.13), (164, 0.20)):
        layer = Image.new("RGBA", t.size, (0, 0, 0, 0))
        r = d * SCALE // 2
        ImageDraw.Draw(layer).ellipse([ox - r, oy - r, ox + r, oy + r], fill=(255, 255, 255, int(255 * alpha)))
        t = Image.alpha_composite(t, layer)
    art = Image.open(path).convert("RGBA").resize((188 * SCALE, 188 * SCALE), Image.Resampling.LANCZOS)
    t.alpha_composite(art, (ox - art.width // 2, oy - art.height // 2))
    d = ImageDraw.Draw(t)
    try:
        f = ImageFont.truetype("/System/Library/Fonts/SFNS.ttf", 44)
    except Exception:
        f = ImageFont.load_default()
    # stand-ins for the title/description so the art is judged in context (not real copy)
    d.rounded_rectangle([ox - 300, oy + 330, ox + 300, oy + 380], 25, fill=(255, 255, 255, 235))
    d.rounded_rectangle([ox - 360, oy + 420, ox + 360, oy + 446], 13, fill=(255, 255, 255, 170))
    d.rounded_rectangle([ox - 280, oy + 470, ox + 280, oy + 496], 13, fill=(255, 255, 255, 170))
    d.text((24, h - 70), label, font=f, fill=(255, 255, 255, 255))
    return t.convert("RGB")


def main():
    out, items = sys.argv[1], [a.split("=", 1) for a in sys.argv[2:]]
    screen = gradient(SW, SH)
    tiles = [tile(p, l, screen) for l, p in items]
    w, h = tiles[0].size
    gap = 12
    one = [t.resize((w // SCALE, h // SCALE), Image.Resampling.LANCZOS) for t in tiles]
    sheet = Image.new("RGB", (len(tiles) * (w + gap) - gap, h + gap + h // SCALE), (20, 20, 24))
    for i, t in enumerate(tiles):
        sheet.paste(t, (i * (w + gap), 0))
        sheet.paste(one[i], (i * (w + gap) + (w - one[i].width) // 2, h + gap))
    sheet.save(out)
    print(out, sheet.size)


if __name__ == "__main__":
    main()
