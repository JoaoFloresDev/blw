"""Compose 1242x2688 App Store marketing screenshot for the BLW PPO experiment.

Replicates the SwiftUI MarketingScreen layout from GambitScreenshotKit:
  - Top zone (400px) with bold white heavy headline, highlighted word
    underlined at the baseline.
  - Device frame (~85% canvas width, titanium body, screen corner radius
    scaled, inner bezel ring) hosting the source app screenshot.
  - Panorama atmospheric blobs in screen-blend mode + diagonal light rays
    + radial vignette over a deep-green base.
"""

from __future__ import annotations

import re
from pathlib import Path
from PIL import Image, ImageChops, ImageDraw, ImageFilter, ImageFont

# ---- Canvas & device specs (iPhone 6.5") -----------------------------------
W, H = 1242, 2688
SCREEN_PT = (414, 896)
BEZEL_PT = 12
SCREEN_CORNER_PT = 48

# ---- Marketing layout (matches MarketingScreen.swift for iPhone 6.5") ------
TOP_ZONE_H = 400
BOTTOM_MARGIN = 40
SIDE_MARGIN = 80
HEADLINE_H_PADDING = 80
HEADLINE_BASE_SIZE = 144

# ---- Clean cream palette (minimalist baby-food) ----------------------------
# Soft warm-cream gradient with dark charcoal headline. No blobs, no sprinkles,
# no rays — only a faint peach radial behind the device for depth. Reads
# premium and editorial, like a baby-food jar label or magazine ad.
GRADIENT_TOP = (252, 244, 232)          # off-white cream
GRADIENT_MID = (246, 230, 210)          # warm cream
GRADIENT_BOTTOM = (235, 210, 188)       # soft peach

TEXT_COLOR = (44, 32, 24)               # warm charcoal brown
HIGHLIGHT_COLOR = (216, 102, 78)        # coral accent for underline
TEXT_SHADOW = (0, 0, 0, 18)             # very subtle depth

FONT_PATH = "/System/Library/Fonts/HelveticaNeue.ttc"
FONT_BOLD_IDX = 1   # Helvetica Neue Bold


# ----------------------------------------------------------------------------
def _device_scale() -> float:
    """Match MarketingScreen.deviceScale: fit the device into the available area, scaled to 97%."""
    native_w = SCREEN_PT[0] + BEZEL_PT * 2
    native_h = SCREEN_PT[1] + BEZEL_PT * 2
    avail_w = W - SIDE_MARGIN * 2
    avail_h = H - TOP_ZONE_H - BOTTOM_MARGIN
    return min(avail_w / native_w, avail_h / native_h) * 0.97


def _device_layout():
    s = _device_scale()
    native_w = (SCREEN_PT[0] + BEZEL_PT * 2)
    native_h = (SCREEN_PT[1] + BEZEL_PT * 2)
    outer_w = round(native_w * s)
    outer_h = round(native_h * s)
    screen_w = round(SCREEN_PT[0] * s)
    screen_h = round(SCREEN_PT[1] * s)
    bezel = round(BEZEL_PT * s)
    screen_corner = round(SCREEN_CORNER_PT * s)
    outer_corner = round((SCREEN_CORNER_PT + BEZEL_PT * 0.55) * s)
    return {
        "outer_w": outer_w,
        "outer_h": outer_h,
        "screen_w": screen_w,
        "screen_h": screen_h,
        "bezel": bezel,
        "screen_corner": screen_corner,
        "outer_corner": outer_corner,
        "x": (W - outer_w) // 2,
        "y": TOP_ZONE_H + (H - TOP_ZONE_H - BOTTOM_MARGIN - outer_h) // 2,
    }


# ----------------------------------------------------------------------------
def _draw_vertical_gradient(img: Image.Image, stops):
    """stops: list of (t in [0,1], (r,g,b))."""
    px = img.load()
    h = img.size[1]
    for y in range(h):
        t = y / (h - 1)
        # find segment
        for i in range(len(stops) - 1):
            t0, c0 = stops[i]
            t1, c1 = stops[i + 1]
            if t0 <= t <= t1:
                u = (t - t0) / (t1 - t0) if t1 > t0 else 0
                c = tuple(int(c0[k] + (c1[k] - c0[k]) * u) for k in range(3))
                break
        else:
            c = stops[-1][1]
        for x in range(img.size[0]):
            px[x, y] = c


def make_background(slot_index: int = 0, total_slots: int = 5) -> Image.Image:
    """Minimalist cream gradient — no blobs, no rays, no sprinkles.

    `slot_index`/`total_slots` are accepted for signature compatibility but
    not used (the clean look is the same across all 5 slots — the carousel
    cohesion comes from the consistent palette, not panorama blobs).
    """
    base = Image.new("RGB", (W, H), GRADIENT_MID)
    _draw_vertical_gradient(base, [
        (0.0, GRADIENT_TOP),
        (0.55, GRADIENT_MID),
        (1.0, GRADIENT_BOTTOM),
    ])
    return base.convert("RGBA")


# ----------------------------------------------------------------------------
def parse_headline(raw: str):
    """Return (plain_text, highlight_start, highlight_end) by stripping **markers**."""
    m = re.search(r"\*\*(.+?)\*\*", raw)
    if not m:
        return raw, None, None
    before = raw[: m.start()]
    word = m.group(1)
    after = raw[m.end():]
    plain = before + word + after
    return plain, len(before), len(before) + len(word)


def _fit_font(text: str, max_width: int, max_lines: int):
    """Pick the largest font size that wraps `text` into ≤ max_lines within max_width."""
    for size in (HEADLINE_BASE_SIZE, 132, 124, 116, 108, 100, 92, 86, 80):
        font = ImageFont.truetype(FONT_PATH, size, index=FONT_BOLD_IDX)
        lines = _wrap(text, font, max_width)
        if len(lines) <= max_lines:
            return font, size, lines
    # fallback to smallest
    return font, size, _wrap(text, font, max_width)


def _wrap(text: str, font, max_w: int):
    words = text.split(" ")
    lines = [[]]
    for w in words:
        candidate = " ".join(lines[-1] + [w])
        bbox = font.getbbox(candidate)
        if bbox[2] - bbox[0] <= max_w or not lines[-1]:
            lines[-1].append(w)
        else:
            lines.append([w])
    return [" ".join(line) for line in lines]


def draw_headline(canvas: Image.Image, raw: str):
    plain, hi_start, hi_end = parse_headline(raw)
    max_w = W - HEADLINE_H_PADDING * 2
    font, size, lines = _fit_font(plain, max_w, max_lines=2)

    asc, desc = font.getmetrics()
    line_h = asc + desc
    line_gap = int(size * -0.04)  # tight, matches lineSpacing(-12) at 144pt
    total_h = line_h * len(lines) + line_gap * (len(lines) - 1)

    # vertical-center inside top zone
    y_top = (TOP_ZONE_H - total_h) // 2

    draw = ImageDraw.Draw(canvas, "RGBA")

    # Compute character index ranges per line (for highlight underline)
    char_cursor = 0
    line_spans = []
    for line in lines:
        line_spans.append((char_cursor, char_cursor + len(line)))
        char_cursor += len(line) + 1  # +1 for the space joiner we removed

    for li, line in enumerate(lines):
        bbox = font.getbbox(line)
        line_w = bbox[2] - bbox[0]
        x = (W - line_w) // 2
        y = y_top + li * (line_h + line_gap)

        # Very subtle depth shadow (almost imperceptible — keeps the clean look)
        depth_layer = Image.new("RGBA", (W, H), (0, 0, 0, 0))
        ImageDraw.Draw(depth_layer).text((x, y + 3), line, font=font, fill=TEXT_SHADOW)
        depth_layer = depth_layer.filter(ImageFilter.GaussianBlur(3))
        canvas.alpha_composite(depth_layer)

        # Main charcoal text
        draw.text((x, y), line, font=font, fill=TEXT_COLOR)

        # Underline highlight word — coral accent for warmth
        if hi_start is not None:
            ls, le = line_spans[li]
            ov_s = max(hi_start, ls)
            ov_e = min(hi_end, le)
            if ov_s < ov_e:
                pre = line[: ov_s - ls]
                hi = line[ov_s - ls : ov_e - ls]
                pre_w = font.getbbox(pre)[2] - font.getbbox(pre)[0] if pre else 0
                hi_w = font.getbbox(hi)[2] - font.getbbox(hi)[0]
                ul_x0 = x + pre_w
                ul_y = y + asc + max(2, size // 22)
                ul_thick = max(3, size // 18)
                draw.rectangle(
                    (ul_x0, ul_y, ul_x0 + hi_w, ul_y + ul_thick),
                    fill=HIGHLIGHT_COLOR,
                )


# ----------------------------------------------------------------------------
def _titanium_gradient(w: int, h: int) -> Image.Image:
    """5-stop vertical gradient mimicking titanium iPhone body."""
    img = Image.new("RGB", (w, h), (40, 40, 42))
    stops = [
        (0.00, (61, 61, 64)),
        (0.25, (41, 41, 43)),
        (0.50, (26, 26, 28)),
        (0.75, (33, 33, 36)),
        (1.00, (46, 46, 48)),
    ]
    _draw_vertical_gradient(img, stops)
    return img


def _rounded_mask(w: int, h: int, radius: int) -> Image.Image:
    m = Image.new("L", (w, h), 0)
    ImageDraw.Draw(m).rounded_rectangle((0, 0, w, h), radius=radius, fill=255)
    return m


def draw_device(canvas: Image.Image, screen_png: Path):
    L = _device_layout()

    # 1. Contact shadow under device (sibling, blurred RoundedRectangle)
    shadow = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    sd = ImageDraw.Draw(shadow)
    sx = L["x"] + int(L["outer_w"] * 0.03)
    sy = L["y"] + 18
    sd.rounded_rectangle(
        (sx, sy, sx + int(L["outer_w"] * 0.94), sy + L["outer_h"]),
        radius=L["outer_corner"],
        fill=(0, 0, 0, 160),
    )
    shadow = shadow.filter(ImageFilter.GaussianBlur(28))
    canvas.alpha_composite(shadow)

    # 2. Device body (titanium gradient) with rounded mask
    body = _titanium_gradient(L["outer_w"], L["outer_h"])
    body_mask = _rounded_mask(L["outer_w"], L["outer_h"], L["outer_corner"])
    body_rgba = body.convert("RGBA")
    body_rgba.putalpha(body_mask)
    canvas.alpha_composite(body_rgba, dest=(L["x"], L["y"]))

    # 3. Top rim highlight (light gradient stroke)
    rim = Image.new("RGBA", (L["outer_w"], L["outer_h"]), (0, 0, 0, 0))
    rd = ImageDraw.Draw(rim)
    # draw stroke as two stacked rounded rects (outline + inset)
    rd.rounded_rectangle(
        (0, 0, L["outer_w"] - 1, L["outer_h"] - 1),
        radius=L["outer_corner"],
        outline=(255, 255, 255, 70),
        width=3,
    )
    # fade lower half: mask top-half via gradient alpha
    rim_mask = Image.new("L", (L["outer_w"], L["outer_h"]), 0)
    rmd = rim_mask.load()
    for y in range(L["outer_h"]):
        t = 1 - min(1, y / (L["outer_h"] * 0.5))
        a = int(220 * t)
        for x in range(L["outer_w"]):
            rmd[x, y] = a
    rim.putalpha(ImageChops.multiply(rim.split()[3], rim_mask))
    canvas.alpha_composite(rim, dest=(L["x"], L["y"]))

    # 4. Inner bezel ring (dark)
    inner = Image.new("RGBA", (L["screen_w"] + 6, L["screen_h"] + 6), (0, 0, 0, 0))
    ImageDraw.Draw(inner).rounded_rectangle(
        (0, 0, L["screen_w"] + 5, L["screen_h"] + 5),
        radius=L["screen_corner"] + 2,
        outline=(0, 0, 0, 180),
        width=3,
    )
    inner = inner.filter(ImageFilter.GaussianBlur(1.2))
    canvas.alpha_composite(
        inner,
        dest=(L["x"] + L["bezel"] - 3, L["y"] + L["bezel"] - 3),
    )

    # 5. Source screenshot, clipped to screen corner radius
    src = Image.open(screen_png).convert("RGB").resize(
        (L["screen_w"], L["screen_h"]), Image.LANCZOS
    )
    src_rgba = src.convert("RGBA")
    src_rgba.putalpha(_rounded_mask(L["screen_w"], L["screen_h"], L["screen_corner"]))
    canvas.alpha_composite(
        src_rgba,
        dest=(L["x"] + L["bezel"], L["y"] + L["bezel"]),
    )


# ----------------------------------------------------------------------------
def render_one(headline: str, screen_png: Path, out_path: Path, slot_index: int = 0):
    canvas = make_background(slot_index=slot_index, total_slots=5)
    draw_device(canvas, screen_png)
    draw_headline(canvas, headline)
    out_path.parent.mkdir(parents=True, exist_ok=True)
    canvas.convert("RGB").save(out_path, "PNG", optimize=True)
    return out_path


if __name__ == "__main__":
    import sys
    if len(sys.argv) >= 4:
        slot = int(sys.argv[4]) if len(sys.argv) >= 5 else 0
        render_one(sys.argv[1], Path(sys.argv[2]), Path(sys.argv[3]), slot)
        print(f"Rendered {sys.argv[3]}")
