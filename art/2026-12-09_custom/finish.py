#!/usr/bin/env python3
"""Mechanical finish of a keyed illustration (no shape is redrawn).

key.py leaves a binary alpha and a 1 px lighter rim where the art met the white background; over the green
onboarding gradient that rim reads as a white halo. This script:
  1. erodes the alpha by 1 px (drops the rim),
  2. bleeds the interior colours outwards under the edge (premultiplied blur, then un-premultiply),
  3. feathers the alpha by ~0.6 px,
  4. crops to a centred square around the art (pad 2%) so the piece fills the 600 px canvas like onb2/onb3.

    finish.py keyed/<name>.png keyed/<name>_fit.png
Then: sips -z 600 600 keyed/<name>_fit.png --out <app>/blw/assets/images/<asset>.png
"""
import sys
from PIL import Image, ImageChops, ImageFilter

src, dst = sys.argv[1], sys.argv[2]
im = Image.open(src).convert("RGBA")
r, g, b, a0 = im.split()

a1 = a0.filter(ImageFilter.MinFilter(3))                 # 1 px erosion: the light rim goes away
a2 = a1.filter(ImageFilter.MinFilter(3))                 # interior used as the colour source
pre = [ImageChops.multiply(c, a2).filter(ImageFilter.GaussianBlur(2.5)) for c in (r, g, b)]
bleed = Image.merge("RGBa", (*pre, a2.filter(ImageFilter.GaussianBlur(2.5)))).convert("RGBA")
rgb = Image.composite(im.convert("RGB"), bleed.convert("RGB"), a2)   # interior stays untouched
soft = a1.filter(ImageFilter.GaussianBlur(0.6))
out = rgb.convert("RGBA")
out.putalpha(soft)

x0, y0, x1, y1 = soft.point(lambda v: 255 if v > 8 else 0).getbbox()
side = int(max(x1 - x0, y1 - y0) * 1.04)
cx, cy = (x0 + x1) // 2, (y0 + y1) // 2
canvas = Image.new("RGBA", (side, side), (0, 0, 0, 0))
canvas.alpha_composite(out, (side // 2 - cx, side // 2 - cy))
canvas.save(dst)
print(f"{dst}: bbox {(x0, y0, x1, y1)} -> square {side}px")
